FROM pgvector/pgvector:pg17

ENV POSTGRES_USER=postgres
ENV POSTGRES_PASSWORD=12345678
ENV POSTGRES_DB=BD_PESQUISADOR
ENV POSTGRES_HOST_AUTH_METHOD=trust

# O PostgreSQL executa automaticamente qualquer .sql dentro desta pasta na primeira inicialização
COPY sql/init.sql /docker-entrypoint-initdb.d/init.sql

EXPOSE 5432
