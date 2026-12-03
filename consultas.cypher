
 // Projeto Neo4j - Consultas de filmes
 // Autor: Leandro Coqueiro

 // CONSULTA 1: Visualizar o grafo completo
 MATCH (n)-[r]->(m)
 RETURN n, r, m;

 // CONSULTA 2: Listar filmes e seus atores
 MATCH (a:Ator)-[:ATUOU]->(f:Filme)
 RETURN a.nome AS ator, f.titulo AS filme;

 // CONSULTA 3: Filmes dirigidos por Christopher Nolan
 MATCH (d:Diretor)-[:DIRIGIU]->(f:Filme)
 WHERE d.nome = 'Christopher Nolan'
 RETURN f.titulo AS filme, f.ano AS ano;

 // CONSULTA 4: Filmes de ficcao cientifica
 MATCH (f:Filme)-[:TEM_GENERO]->(g:Genero)
 WHERE g.nome = 'Ficcao Cientifica'
 RETURN f.titulo AS filme;

 // CONSULTA 5: Recomendacao de filmes por genero
 MATCH (f1:Filme)-[:TEM_GENERO]->(g:Genero)<-[:TEM_GENERO]-(f2:Filme)
 WHERE f1.titulo = 'A Origem'
 AND f1 <> f2
 RETURN DISTINCT f2.titulo AS recomendacao;
