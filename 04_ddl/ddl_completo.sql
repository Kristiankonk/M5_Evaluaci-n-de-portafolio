DROP DATABASE IF EXISTS tienda_vfdgds;

CREATE DATABASE tienda_vfdgds;
USE tienda_vfdgds;

CREATE TABLE CATEGORIA (
    id_categoria INT PRIMARY KEY AUTO_INCREMENT,
    nombre VARCHAR(100) NOT NULL
);

CREATE TABLE CLIENTE (
    id_cliente INT PRIMARY KEY AUTO_INCREMENT,
    nombre VARCHAR(100),
    email VARCHAR(120) UNIQUE,
    telefono VARCHAR(20),
    direccion VARCHAR(150)
);

CREATE TABLE PRODUCTO (
    id_producto INT PRIMARY KEY AUTO_INCREMENT,
    nombre VARCHAR(120),
    descripcion VARCHAR(250),
    precio DECIMAL(10,2),
    stock INT,
    id_categoria INT,
    FOREIGN KEY(id_categoria) REFERENCES CATEGORIA(id_categoria)
);

CREATE TABLE PEDIDO (
    id_pedido INT PRIMARY KEY AUTO_INCREMENT,
    fecha_pedido DATE,
    estado VARCHAR(20),
    id_cliente INT,
    FOREIGN KEY(id_cliente) REFERENCES CLIENTE(id_cliente)
);

CREATE TABLE DETALLE_PEDIDO (
    id_detalle INT PRIMARY KEY AUTO_INCREMENT,
    id_pedido INT,
    id_producto INT,
    cantidad INT,
    subtotal DECIMAL(10,2),  -- columna normal, no generada
    FOREIGN KEY(id_pedido) REFERENCES PEDIDO(id_pedido),
    FOREIGN KEY(id_producto) REFERENCES PRODUCTO(id_producto)
    );

INSERT INTO CATEGORIA(nombre) VALUES 
('Anime'),('Comics'),('Videojuegos'),('Retro'),('TCG');

INSERT INTO PRODUCTO(nombre,descripcion,precio,stock,id_categoria) VALUES
('Figura Naruto Edición Limitada','Escala 1/8',59990,10,1),
('Funko Pop Spiderman','Edición especial',19990,15,2),
('Amiibo Zelda BOTW','Colección Nintendo',24990,5,3),
('GameBoy Color','Con caja original',89990,2,4),
('Booster Pack Pokémon 151','Edición 2023',12990,30,5);

INSERT INTO CLIENTE(nombre,email,telefono,direccion) VALUES
('Carlos Soto','carlos@example.com','+56 9 1234 5678','Providencia 123'),
('María López','maria@example.com','+56 9 5678 4321','Las Condes 456');

INSERT INTO PEDIDO(fecha_pedido,estado,id_cliente) VALUES
('2025-01-05','pendiente',1),
('2025-01-06','pagado',2);

INSERT INTO DETALLE_PEDIDO(id_pedido,id_producto,cantidad) VALUES
(1,1,1),
(1,5,2),
(2,3,1);

CREATE INDEX idx_producto_categoria ON PRODUCTO(id_categoria);
CREATE INDEX idx_pedido_cliente ON PEDIDO(id_cliente);
