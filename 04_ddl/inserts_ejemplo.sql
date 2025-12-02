INSERT INTO CATEGORIA (nombre)
VALUES ('Anime'), ('Comics'), ('Videojuegos'), ('Retro'), ('TCG');

INSERT INTO PRODUCTO (nombre, descripcion, precio, stock, id_categoria)
VALUES 
('Figura Naruto Edición Limitada', 'Escala 1/8', 59990, 10, 1),
('Funko Pop Spiderman', 'Edición especial', 19990, 15, 2),
('Amiibo Zelda BOTW', 'Colección Nintendo', 24990, 5, 3),
('GameBoy Color', 'Con caja original', 89990, 2, 4),
('Booster Pack Pokémon 151', 'Edición 2023', 12990, 30, 5);

INSERT INTO CLIENTE (nombre, email, telefono, direccion)
VALUES
('Carlos Soto', 'carlos@example.com', '+56 9 1234 5678', 'Providencia 123'),
('María López', 'maria@example.com', '+56 9 5678 4321', 'Las Condes 456');

INSERT INTO PEDIDO (fecha_pedido, estado, id_cliente)
VALUES
('2025-01-05', 'pendiente', 1),
('2025-01-06', 'pagado', 2);

INSERT INTO DETALLE_PEDIDO (id_pedido, id_producto, cantidad)
VALUES
(1, 1, 1),
(1, 5, 2),
(2, 3, 1);
