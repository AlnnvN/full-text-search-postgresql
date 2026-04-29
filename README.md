# Full-Text Search no PostgreSQL

https://www.infoq.com/br/articles/postgresql-fts/

## tsvector

```sql
SELECT to_tsvector('portuguese', 'Difusão do conhecimento em ambientes virtuais de aprendizagem');
```

## tsquery e @@

```sql
SELECT titulo FROM producoes
WHERE to_tsvector('portuguese', titulo)
   @@ to_tsquery('portuguese', 'modelagem');
```

## AND, OR, NOT, prefixo

```sql
SELECT titulo FROM producoes
WHERE to_tsvector('portuguese', titulo)
   @@ to_tsquery('portuguese', 'inovação | difusão');

SELECT titulo FROM producoes
WHERE to_tsvector('portuguese', titulo)
   @@ to_tsquery('portuguese', 'software & !fábrica');

SELECT titulo FROM producoes
WHERE to_tsvector('portuguese', titulo)
   @@ to_tsquery('portuguese', 'model:*');
```

## Ranking com pesos

```sql
SELECT
    pr.titulo,
    pe.nome,
    ts_rank(
        setweight(to_tsvector('portuguese', pr.titulo), 'A') ||
        setweight(to_tsvector('portuguese', pe.nome),   'B') ||
        setweight(to_tsvector('portuguese', pe.area),   'C') ||
        setweight(to_tsvector('portuguese', pe.resumo), 'D'),
        to_tsquery('portuguese', 'modelagem | difusão | inovação')
    ) AS relevancia
FROM producoes pr
JOIN pesquisadores pe ON pe.id = pr.pesquisador_id
ORDER BY relevancia DESC;
```

## View materializada

```sql
CREATE MATERIALIZED VIEW indice_busca AS
SELECT
    pr.id,
    pr.titulo,
    pr.tipo,
    pr.ano,
    pe.nome AS autor,
    setweight(to_tsvector('portuguese', pr.titulo), 'A') ||
    setweight(to_tsvector('portuguese', pe.nome),   'B') ||
    setweight(to_tsvector('portuguese', pe.area),   'C') ||
    setweight(to_tsvector('portuguese', pe.resumo), 'D') AS documento
FROM producoes pr
JOIN pesquisadores pe ON pe.id = pr.pesquisador_id;

CREATE INDEX idx_indice_busca ON indice_busca USING gin(documento);

SELECT titulo, autor, ano
FROM indice_busca
WHERE documento @@ to_tsquery('portuguese', 'difusão & conhecimento')
ORDER BY ts_rank(documento, to_tsquery('portuguese', 'difusão & conhecimento')) DESC;

REFRESH MATERIALIZED VIEW indice_busca;
```

## Busca aproximada com pg_trgm

```sql
SELECT similarity('modelagem', 'modelajem');

SELECT nome, area FROM pesquisadores
WHERE nome % 'Hugo Saba';

SELECT titulo FROM producoes
WHERE titulo % 'gerenciamento de projeto otimisto';
```
