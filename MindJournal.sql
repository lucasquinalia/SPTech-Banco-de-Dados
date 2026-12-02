use mindjournal;

INSERT INTO postagem (titulo, conteudo, id_autor, visibilidade, status_postagem, data_criacao, data_postagem) VALUES
	("Teste de postagem", "Lorem ipsum dolor sit amet", 1, 1, 1, "2026-05-18 00:53:24", "2026-05-12 00:53:24"),
	("Teste de postagem", "Lorem ipsum dolor sit amet", 1, 0, 1, "2026-05-18 00:53:24", "2026-05-12 00:53:24") 
;

update postagem set status_postagem = 1 where status_postagem = 0;
update postagem set data_postagem = "2026-05-18 00:53:24";

SELECT p.id_postagem, p.titulo, p.conteudo, DATE_FORMAT(p.data_postagem, "%e/%m/%Y") AS data_postagem, a.nome AS autor, a.apelido 
FROM postagem p 
JOIN usuario a ON a.id_usuario = p.id_autor 
WHERE visibilidade = 1 AND status_postagem = 1 ORDER BY p.data_postagem DESC;

SELECT id_postagem, titulo, conteudo, DATE_FORMAT(data_criacao, "%e/%m/%Y") AS data, data_postagem, status_postagem, visibilidade, a.nome AS autor 
FROM postagem p 
JOIN usuario a ON a.id_usuario = p.id_autor 
WHERE id_autor = 1 ORDER BY data_criacao DESC;

SELECT DATE_FORMAT(data_postagem, "%e/%m") AS data, COUNT(*) AS contagem FROM postagem WHERE DATE_FORMAT(data_postagem, "%e/%m") BETWEEN DATE_FORMAT(CURRENT_DATE(), "%e/%m") - 7 AND DATE_FORMAT(CURRENT_DATE(), "%e/%m") AND id_autor = 1 GROUP BY DATE_FORMAT(data_postagem, "%e/%m") ORDER BY DATE_FORMAT(data_postagem, "%e/%m");
SELECT visibilidade AS cod, COUNT(*) AS contagem, CASE WHEN visibilidade = 1 THEN "Público" ELSE "Privado" END AS visibilidade FROM postagem WHERE id_autor = 1 GROUP BY visibilidade;
SELECT status_postagem AS cod, COUNT(*) AS contagem, CASE WHEN status_postagem = 1 THEN "Postado" ELSE "Rascunho" END AS status_postagem FROM postagem WHERE id_autor = 1 GROUP BY status_postagem;

SELECT id_postagem, titulo, conteudo, DATE_FORMAT(data_postagem, "%e/%m/%Y") AS data, a.nome AS autor, a.apelido FROM postagem p JOIN usuario a ON a.id_usuario = p.id_autor WHERE id_postagem = 12;

SELECT id_postagem, titulo, conteudo, DATE_FORMAT(data_criacao, "%e/%m/%Y") AS data, data_postagem, status_postagem, visibilidade, a.nome AS autor FROM postagem p JOIN usuario a ON a.id_usuario = p.id_autor WHERE id_autor = 1 ORDER BY data_criacao DESC;

delete from postagem where id_postagem in (7);

select * from postagem;

-- Curtir post
INSERT INTO curtida (id_postagem, id_usuario) VALUES ();

-- Curtir comentário
INSERT INTO curtida (id_comentario, id_usuario) VALUES ();

SELECT IFNULL(MAX(1), 0) AS status FROM curtida WHERE id_postagem = 25 AND id_usuario = 10;

SELECT * FROM curtida;

DELETE FROM curtida WHERE id_postagem = 27 AND id_usuario = 14;

SELECT COUNT(*) AS contagem FROM curtida WHERE id_postagem = 2;

SELECT id_postagem, titulo, conteudo, DATE_FORMAT(data_criacao, "%e/%m/%Y") AS data, data_postagem, a.nome AS autor, a.apelido FROM postagem p JOIN usuario a ON a.id_usuario = p.id_autor WHERE id_autor = 1 AND status_postagem = 1 AND visibilidade = 1 ORDER BY data_criacao DESC;

SELECT p.id_postagem, p.titulo, p.conteudo, DATE_FORMAT(p.data_postagem, "%e/%m/%Y") AS data_postagem, a.id_usuario AS id_autor, a.nome AS autor, a.apelido FROM postagem p JOIN usuario a ON a.id_usuario = p.id_autor WHERE visibilidade = 1 AND status_postagem = 1 ORDER BY p.data_postagem DESC;

select * from usuario;

update usuario set senha = SHA2(senha,256) where id_usuario not in (15,16);

SELECT CASE WHEN COUNT(*) > 0 THEN 1 ELSE 0 END AS validacao FROM usuario WHERE email = 'teste@gmail.com';

select * from postagem where id_autor = 1;

update postagem set data_postagem = "2026-06-02 00:53:24" where id_postagem = 11;
update postagem set titulo = "Post do dia 30" where id_postagem = 12;