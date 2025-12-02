INSERT INTO CLIENTE (nombre, email, telefono, direccion)
VALUES ('Juan Pérez', 'juan@example.com', '+56 9 7777 8888', 'Ñuñoa 321');

UPDATE PRODUCTO
SET stock = stock - 1
WHERE id_producto = 1;

DELETE FROM PEDIDO
WHERE estado = 'cancelado';
