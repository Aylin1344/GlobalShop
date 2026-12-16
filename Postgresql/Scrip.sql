SELECT * FROM pedido_latam; 
SELECT * FROM pedido;	
SELECT region_id, COUNT(*) AS pedidos, SUM(monto_total) AS total FROM pedido GROUP BY region_id; 


EXPLAIN SELECT * FROM pedido WHERE region_id = 'USA';

--Consultas que cruza fragmentos verticales y horizontales(Distribucion logica)
SELECT c.nombre, c.apellido, s.dni_ruc, p.region_id, p.monto_total, pg.metodo_pago FROM cliente_publico c
JOIN cliente_sensible s ON s.id_cliente = c.id_cliente JOIN pedido p ON p.id_cliente = c.id_cliente
JOIN pago pg ON pg.id_pedido = p.id_pedido AND pg.region_id = p.region_id ORDER BY p.region_id;



SELECT id_producto, nombre_producto, stock_disponible FROM producto_base;

--fallo de conversion total(atomisidad)pide mas stock
CALL sp_procesar_compra_multi_item(1,'LATAM',

'[{"id_producto":1,"cantidad":1},{"id_producto":3,"cantidad":99}]','TARJETA',NULL);

SELECT * FROM producto_base;
SELECT * FROM pedido;


--Control Manual de Rollback y Commit (stock_disponible)
BEGIN;
UPDATE producto_base SET stock_disponible = stock_disponible - 1 WHERE id_producto = 1;
SELECT stock_disponible FROM producto_base WHERE id_producto = 1; 

ROLLBACK;

SELECT stock_disponible FROM producto_base WHERE id_producto = 1; -- vuelve al valor original


---SavePoint(Reversion parcial)
BEGIN;
UPDATE producto_base SET stock_disponible = stock_disponible - 1 WHERE id_producto = 1; SAVEPOINT sp1;
UPDATE producto_base SET stock_disponible = stock_disponible - 1 WHERE id_producto = 2; ROLLBACK TO sp1; -- deshace solo el segundo UPDATE
COMMIT;


UPDATE producto_base SET stock_disponible = stock_disponible - 1 WHERE id_producto = 1;

BEGIN;
SELECT * FROM producto_base WHERE id_producto = 1 FOR UPDATE;