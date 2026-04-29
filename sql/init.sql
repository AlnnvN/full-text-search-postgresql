CREATE EXTENSION IF NOT EXISTS unaccent;
CREATE EXTENSION IF NOT EXISTS pg_trgm;

CREATE TABLE pesquisadores (
    id     SERIAL PRIMARY KEY,
    nome   TEXT NOT NULL,
    area   TEXT NOT NULL,
    resumo TEXT NOT NULL
);

CREATE TABLE producoes (
    id             SERIAL PRIMARY KEY,
    pesquisador_id INT REFERENCES pesquisadores(id),
    titulo         TEXT NOT NULL,
    tipo           TEXT NOT NULL,
    ano            INT  NOT NULL
);

INSERT INTO pesquisadores (nome, area, resumo) VALUES
(
    'Hugo Saba Pereira Cardoso',
    'Ciência da Computação',
    'Bolsista Produtividade CNPq. Pós Doutorado em Modelagem Computacional no Cimatec (2016), Doutorado em Difusão do Conhecimento na UFBA (2013). Professor Titular na UNEB. Atua em modelagem computacional, robótica educacional e difusão do conhecimento.'
),
(
    'Eduardo Manuel de Freitas Jorge',
    'Ciência da Computação',
    'Doutor em Difusão do Conhecimento pela UFBA e mestre em Ciência da Computação pela UFCG. Professor Titular da UNEB. Atuou como Gerente de Pesquisa da Pró-Reitoria de Pesquisa e Ensino de Pós-Graduação da UNEB.'
);

INSERT INTO producoes (pesquisador_id, titulo, tipo, ano) VALUES
(1, 'A Inovação no Processo Judicial Eletrônico para Administração da Justiça Brasileira', 'artigo', 2015),
(1, 'Produção de patentes na região Nordeste: um estudo comparativo entre instituições de ensino e pesquisa', 'artigo', 2016),
(1, 'Spatio-temporal correlation networks of dengue in the state of Bahia', 'artigo', 2014),
(2, 'Estrutura Organizacional Alternativa Para Desenvolvimento de Software em Fábrica de Software', 'artigo', 2007),
(2, 'Gerenciamento de Projeto Otimista: um método que integra PERT/CPM à CCPM', 'artigo', 2011),
(2, 'Perspectiva teórico epistemológica da modelagem conceitual no contexto da difusão do conhecimento em ambientes virtuais de aprendizagem', 'artigo', 2012);
