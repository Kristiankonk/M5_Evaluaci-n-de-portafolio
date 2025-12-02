-- Pedidos de un cliente
SELECT c.nombre, c.email, p.id_pedido, p.fecha_pedido, p.estado
FROM CLIENTE c
JOIN PEDIDO p ON c.id_cliente = p.id_cliente
WHERE c.email = 'carlos@example.com';

-- Productos más vendidos
SELECT pr.nombre, SUM(dp.cantidad) AS unidades_vendidas
FROM DETALLE_PEDIDO dp
JOIN PRODUCTO pr ON dp.id_producto = pr.id_producto
GROUP BY pr.nombre
ORDER BY unidades_vendidas DESC;

-- Inventario bajo
SELECT nombre, stock FROM PRODUCTO WHERE stock < 5;

-- Pedidos pagados o enviados
SELECT * FROM PEDIDO WHERE estado IN ('pagado', 'enviado');

-- Total por pedido
SELECT 
    p.id_pedido,
    c.nombre AS cliente,
    SUM(dp.cantidad * pr.precio) AS total_pagar
FROM PEDIDO p
JOIN CLIENTE c ON p.id_cliente = c.id_cliente
JOIN DETALLE_PEDIDO dp ON dp.id_pedido = p.id_pedido
JOIN PRODUCTO pr ON pr.id_producto = dp.id_producto
GROUP BY p.id_pedido, c.nombre;
