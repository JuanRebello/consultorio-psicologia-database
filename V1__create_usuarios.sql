create table usuarios (

id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,

email VARCHAR(100) not null unique,

senha_hash VARCHAR(255) not null,

ativo BOOLEAN NOT NULL DEFAULT TRUE,

criado_em TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,

atualizado_em TIMESTAMP

)