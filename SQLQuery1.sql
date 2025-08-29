CREATE DATABASE LojaExemplo;
USE LojaExemplo;

CREATE TABLE Clientes(
cliente_id INT IDENTITY(1,1) PRIMARY KEY,
Nome NVARCHAR(255) NOT NULL,
email NVARCHAR(100)
);

INSERT INTO Clientes (nome,email) 
VALUES ('joão','joao@email.com'),
('Maria Souza', 'maria@email.com'),
('Carlos Lima', 'carlos@email.com')


CREATE TABLE Produtos(
produto_id INT IDENTITY(1,1) PRIMARY KEY,
nome NVARCHAR(100) NOT NULL,
email NVARCHAR(100),
preco DECIMAL(10, 2) NOT NULL
);

INSERT INTO Produtos (nome, preco) 
VALUES ('Notebook', 3500.00),
('Teclado', 150.00),
('Mouse', 80.00),
('Monitor', 900.00);


CREATE TABLE Pedidos(
pedido_id INT IDENTITY(1,1) PRIMARY KEY,
cliente_id INT NOT NULL,
produto_id INT NOT NULL,
data_pedido DATE DEFAULT GETDATE(),
FOREIGN KEY (cliente_id) REFERENCES Clientes(cliente_id),
FOREIGN KEY (produto_id) REFERENCES Produtos(produto_id)
);

INSERT INTO Pedidos (cliente_id, produto_id) 
VALUES (1, 1),  
(1, 3),  
(2, 2),  
(3, 4);  

SELECT * FROM Pedidos
SELECT * FROM Clientes
SELECT * FROM Produtos

SELECT
    c.nome AS Cliente,
    p.nome AS Produto,
	c.email AS Cliente_email,
    p.preco,
    pe.data_pedido
FROM 
    Pedidos pe
INNER JOIN Clientes c ON pe.cliente_id = c.cliente_id
INNER JOIN Produtos p ON pe.produto_id = p.produto_id

WHERE
   c.email = 'joao@email.com'