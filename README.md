
# Sistema de Filmes com Neo4j

## Sobre o projeto
Projeto desenvolvido para o desafio Neo4j da DIO.

O objetivo é utilizar um banco de dados em grafos para representar filmes, atores, diretores e gêneros.

## Tecnologias
- Neo4j AuraDB
- Linguagem Cypher
- GitHub

## Estrutura do grafo
- Ator: nome
- Diretor: nome
- Filme: título e ano
- Gênero: nome

## Relacionamentos
- ATUOU: conecta atores aos filmes.
- DIRIGIU: conecta diretores aos filmes.
- TEM_GENERO: conecta filmes aos gêneros.

## Consultas
O projeto permite identificar:
- Quais atores participaram de cada filme.
- Quais filmes foram dirigidos por um diretor.
- Quais filmes pertencem ao mesmo gênero.

## Como executar
1. Crie uma instância gratuita no Neo4j AuraDB.
2. Abra o editor Query.
3. Execute o arquivo dados.cypher.
4. Execute as consultas do arquivo consultas.cypher.
5. Visualize os relacionamentos no formato Graph.

## Autor
Leandro Coqueiro
