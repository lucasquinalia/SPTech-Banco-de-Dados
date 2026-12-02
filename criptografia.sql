/*
Biblioteca usada no java
A criptografia MD5 (Message Digest Algorithm 5) é uma função 
hash criptográfica de 128 bits
*/
create database sprint3;
-- criptografia com sha2
use sprint3;

CREATE TABLE usuarios (
id INT AUTO_INCREMENT PRIMARY KEY,
nome VARCHAR(100) NOT NULL,
senha_hash VARCHAR(255) NOT NULL
);


set @senha = 'senha123';
set @senha1 = 'Teste@2025';

select @senha, @senha1;

--  sha2
INSERT INTO usuarios (nome, senha_hash)
VALUES ('Maria', SHA2(@senha, 256)),
       ('Joao', sha2(@senha1, 256));
--
select * from usuarios;
-- tentar mostrar a senha
select nome, sha2(senha_hash, 256) from usuarios;
-- validar a senha


SELECT nome,
       case when senha_hash = SHA2('senha123 ', 256) then 'SENHA OK'
            else 'SENHA ERRADA' END senha
FROM usuarios 
WHERE nome = 'Maria';

SELECT nome,
       case when senha_hash = SHA2('senha123', 256) then 'SENHA OK'
            else 'SENHA ERRADA' END senha
FROM usuarios 
WHERE nome = 'Maria';
--
SELECT nome,
       case when senha_hash = SHA2('senha123', 256) then 'SENHA OK'
            else 'SENHA ERRADA' END senha
FROM usuarios WHERE nome = 'Maria' 
AND senha_hash = SHA2('senha123', 256);


--  AES_ENCRYPT / AES_DECRYPT usando chave de criptografia

CREATE TABLE dados_confidenciais (
id INT AUTO_INCREMENT PRIMARY KEY,
info VARCHAR(255),
info_criptografada BLOB);


SET @chave_secreta = 'minhaChaveSuperSecreta';

INSERT INTO dados_confidenciais (info, info_criptografada)
VALUES ('Este é a senha', 
        AES_ENCRYPT('senha123', @chave_secreta));
--
SELECT * FROM  dados_confidenciais;

SELECT id, info, 
      cast(info_criptografada as char(500)) 
         AS info_descriptografada
FROM dados_confidenciais;

--
SELECT id, info, 
      cast(AES_DECRYPT(info_criptografada, 
           @chave_secreta) as char(500)) AS info_descriptografada
FROM dados_confidenciais;

SELECT id, info, 
      cast(AES_DECRYPT(info_criptografada, 
           '1234') as char(500)) AS info_descriptografada
FROM dados_confidenciais;
