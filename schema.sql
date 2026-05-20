CREATE TABLE pokemon(
    id SERIAL PRIMARY KEY,
    nome VARCHAR(60) UNIQUE NOT NULL
);

INSERT INTO pokemon (nome) VALUES ('bulbasaur');