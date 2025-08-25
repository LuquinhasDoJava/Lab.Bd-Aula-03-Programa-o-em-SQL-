CREATE DATABASE	aulaLabBd
GO
USE aulaLabBd
GO

--Exercico-01 
--a)Dado um número inteiro. Calcule e mostre o seu fatorial. (Não usar entrada superior a 12).
DECLARE @numFatorial		INT,
		@resultadoFatorial	INT
SET @numFatorial = 6
SET @resultadoFatorial = 1

WHILE (@numFatorial>0)
BEGIN
	SET @resultadoFatorial = @resultadoFatorial * @numFatorial
	SET @numFatorial = @numFatorial - 1
END
PRINT(@resultadoFatorial)


--b) Dados A, B, e C de uma equação do 2o grau da fórmula AX2+BX+C=0. cc
DECLARE @numA	INT,
		@numB	INT,
		@numC	INT,
		@delta	FLOAT
SET @numA = 1
SET @numB = -2
SET @numC = 1

SET @delta = POWER(@numB,2) - (4 * @numA * @numC)

IF (@delta < 0)
BEGIN
	PRINT('Não há raizes reais')
END
IF(@delta = 0)
BEGIN
	PRINT('Há uma raize real = ' + CAST(@delta AS VARCHAR(3)))
END
IF(@delta > 0)
BEGIN
	PRINT('Há duas raizes reais')
END


--c) Calcule e mostre quantos anos serão necessários para que Ana seja maior que Maria sabendo que Ana tem 1,10 m e cresce 3 cm ao ano
--e Maria tem 1,5 m e cresce 2 cm ao ano.
DECLARE @alturaAna		FLOAT,
		@alturaMaria	FLOAT,
		@anos			INT
SET @alturaAna = 1.1
SET @alturaMaria = 1.5
SET @anos = 0
WHILE(@alturaAna < @alturaMaria)
BEGIN
	SET @alturaAna = @alturaAna + 0.03
	SET @alturaMaria = @alturaMaria + 0.02
	SET @anos = @anos + 1
	PRINT('Ano:' + CAST(@anos AS VARCHAR(3)) + '- Maria tinha ' + CAST(@alturaMaria AS VARCHAR(4)) + 'm e Ana tinha ' + 
	CAST(@alturaAna AS VARCHAR(4))+'m')
END
PRINT('No ano:' + CAST(@anos AS VARCHAR(3)) + ' Ana finalmente passou Maria em altura|Altura Ana:' + CAST(@alturaAna AS VARCHAR(4))+
'm|Altura Maria:'+ CAST(@alturaMaria AS VARCHAR(4)))



--d) Seja a seguinte série: 1, 4, 4, 2, 5, 5, 3, 6, 6, 4, 7, 7, ... Escreva uma aplicação que a escreva N termos
DECLARE @num1	INT,
		@num2	INT
SET @num1 = 1
SET @num2 = 4

WHILE(@num1 < 10)
BEGIN 
	PRINT(CAST(@num1 AS VARCHAR(4)))
	PRINT(CAST(@num2 AS VARCHAR(4)))
	PRINT(CAST(@num2 AS VARCHAR(4)))
	SET @num2 = @num2 + 1
	SET @num1 = @num1 + 1
END

--e) Considerando a tabela abaixo, gere uma database, a tabela e crie um algoritmo para inserir
--uma massa de dados, com 50 registros, para fins de teste, com as regras estabelecidas (Não
--usar constraints na criação da tabela)
--Produto
--Codigo Nome Valor Vencimento
--codigao INT (PK) | nome VARCHAR(30) | valor DECIMAL(7,2) | vencimento DATE |

--• Código inicia em 50001 e incrementa de 1 em 1
--• Nome segue padrão simples: Produto 1, Produto 2, Produto 3, etc.
--• Valor, gerar um número aleatório* entre 10.00 e 100.00
--• Vencimento, gerar um número aleatório* entre 3 e 7 e, usando a função específica para
--soma de datas no SQL Server, somar o valor gerado à data de hoje.

CREATE TABLE produto(
codigo		INT				NOT NULL,
nome		VARCHAR(30)		NOT NULL,
valor		DECIMAL(7,2)	NOT NULL,
vencimento	DATE			NOT NULL
PRIMARY KEY(codigo)
)

DECLARE @codigo		INT,
		@nome		VARCHAR(30),
		@valor		DECIMAL(7,2),
		@dias		INT,
		@numero		INT

SET @numero = 0
SET @codigo = 50001

WHILE(@numero<50)
BEGIN
	SET @nome = 'Produto ' + CAST(@numero as VARCHAR(3))
	SET @valor = CAST((RAND() * 90) + 10 AS DECIMAL(7,2))
	SET @dias = (RAND() * 5) + 3
	INSERT INTO produto VALUES(@codigo, @nome, @valor,DATEADD(day,@dias,GETDATE()))
	SET @numero = @numero + 1
	SET @codigo = @codigo + 1
END

SELECT *
FROM produto

--f) Considerando a tabela abaixo, gere uma database, a tabela e crie um algoritmo para inserir
--uma massa de dados, com 50 registros, para fins de teste, com as regras estabelecidas (Não
--usar constraints na criação da tabela)
--Livro
--|  ID	  |  Título	   |Qtd_Páginas| Qtd_Estoque|
--|INT(PK)| VARCHAR(30)|    INT	   |	INT     |

--• Código inicia em 981101 e incrementa de 1 em 1
--• Título segue padrão simples: Livro 981101, Livro 981102, Livro 981103, etc.
--• Qtd_paginas deve ser um número aleatório entre 100 e 400
--• Qtd_Estoque deve ser um número aleatório entre 2 e 20

CREATE TABLE livro(
id			INT			NOT NULL,
titulo		VARCHAR(30)	NOT NULL,
qtd_paginas	INT			NOT NULL,
qtd_estoque	INT			NOT NULL
PRIMARY KEY(id)
)


DECLARE @numero1 INT,
		@id	 INT,
		@titulo	 VARCHAR(30),
		@qtd_pag INT,
		@qtd_sto	INT
SET @numero1 = 0
SET @id = 981101

WHILE(@numero1 < 50)
BEGIN
	SET @titulo = 'Livro ' + CAST(@id AS VARCHAR(6))
	SET @qtd_pag = (RAND() * 301) + 100
	SET @qtd_sto = (RAND() * 19) + 2
	INSERT INTO livro VALUES(@id,@titulo, @qtd_pag,@qtd_sto)
	SET @id = @id + 1
	SET @numero1 = @numero1 + 1
END

SELECT *
FROM livro