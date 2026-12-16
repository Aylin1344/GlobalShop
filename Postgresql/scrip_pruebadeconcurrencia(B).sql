

BEGIN;
SELECT * FROM producto_base WHERE id_producto = 1 FOR UPDATE;

COMMIT;

OTRO QUERY TOOL(B)
UPDATE producto_base SET stock_disponible = stock_disponible - 1 WHERE id_producto = 1;