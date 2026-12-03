
 // Projeto: Sistema de Filmes com Neo4j
 // Desafio de Projeto - DIO
 // Autor: Leandro Coqueiro

 // Criacao dos nos e relacionamentos
 CREATE
   (a1:Ator {nome: 'Leonardo DiCaprio'}),
   (a2:Ator {nome: 'Christian Bale'}),
   (a3:Ator {nome: 'Matthew McConaughey'}),

   (d1:Diretor {nome: 'Christopher Nolan'}),

   (f1:Filme {titulo: 'A Origem', ano: 2010}),
   (f2:Filme {titulo: 'Batman: O Cavaleiro das Trevas', ano: 2008}),
   (f3:Filme {titulo: 'Interestelar', ano: 2014}),

   (g1:Genero {nome: 'Ficcao Cientifica'}),
   (g2:Genero {nome: 'Acao'}),

   // Atores e filmes
   (a1)-[:ATUOU {papel: 'Cobb'}]->(f1),
   (a2)-[:ATUOU {papel: 'Bruce Wayne'}]->(f2),
   (a3)-[:ATUOU {papel: 'Cooper'}]->(f3),

   // Diretor e filmes
   (d1)-[:DIRIGIU]->(f1),
   (d1)-[:DIRIGIU]->(f2),
   (d1)-[:DIRIGIU]->(f3),

   // Generos dos filmes
   (f1)-[:TEM_GENERO]->(g1),
   (f2)-[:TEM_GENERO]->(g2),
   (f3)-[:TEM_GENERO]->(g1);
