## Pré-requisitos

1. Docker Desktop
2. VS Code (recomendado)

## Como executar?

1. Abra o Docker Desktop
2. Abra o arquivo `docker-compose.yml`
3. No terminal, abra na pasta com o arquivo
4. Digite `docker compose up -d --build`
5. Vá até o terminal
   1. `docker exec -it postgres psql -U postgres -d pokemon`
   2. Cole o código de `schema.sql` no terminal
6. Abra no navegador: https://localhost:8443
7. Digite suas credenciais (especificadas no enviroment do nifi no `docker-compose.yml`)
8. Cole o código de `nifi.json` no canvas do NiFi
9. Execute o código do NiFi

## Ver resultados

1. Vá até o terminal
   1. `docker exec -it -u 0 nifi bash`
   2. `cd output`
      - Para ver arquivos pré-inserção:
         1. `cd json`
         2. `ls` <- veja o nome do arquivo
         3. `cat [[NOME_DO_ARQUIVO]] | jq`
      - Para ver log de inserção:
         1. `cd csv`
         2. `ls` <- veja nome do arquivo
         3. `csvlook [[NOME_DO_ARQUIVO]]`