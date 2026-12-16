USE globalshop_cassandra;

-- Consulta 1: Listado de eventos recientes en LATAM (orden descendente)
SELECT region_id, fecha_evento, cliente_email, codigo_sku, tipo_evento, dispositivo
FROM eventos_navegacion
WHERE region_id = 'LATAM';

-- Consulta 2: Búsqueda de eventos en USA por rango de fechas (Clustering Column)
SELECT fecha_evento, cliente_email, codigo_sku, tipo_evento
FROM eventos_navegacion
WHERE region_id = 'USA'
  AND fecha_evento >= '2026-11-16 00:00:00+0000'
  AND fecha_evento <= '2026-11-25 23:59:59+0000';

-- Consulta 3: Historial logístico completo del Pedido #1 (LATAM) y Pedido #6 (EU)
SELECT id_pedido, fecha_actualizacion, estado_envio, ubicacion_actual
FROM seguimiento_envios
WHERE region_id = 'LATAM' AND id_pedido = 1;

SELECT id_pedido, fecha_actualizacion, estado_envio, ubicacion_actual
FROM seguimiento_envios
WHERE region_id = 'EU' AND id_pedido = 6;

-- Consulta 4: Último estado vigente del Pedido #18 (LATAM) y #16 (Cancelado en USA)
SELECT id_pedido, fecha_actualizacion, estado_envio, ubicacion_actual
FROM seguimiento_envios
WHERE region_id = 'LATAM' AND id_pedido = 18
LIMIT 1;

SELECT id_pedido, fecha_actualizacion, estado_envio, ubicacion_actual
FROM seguimiento_envios
WHERE region_id = 'USA' AND id_pedido = 16
LIMIT 1;

-- Consulta 5: Conteo de registros por región (15 en cada partición de ambas tablas)
SELECT COUNT(*) AS eventos_latam FROM eventos_navegacion WHERE region_id = 'LATAM';
SELECT COUNT(*) AS eventos_usa   FROM eventos_navegacion WHERE region_id = 'USA';
SELECT COUNT(*) AS eventos_eu    FROM eventos_navegacion WHERE region_id = 'EU';

SELECT COUNT(*) AS envios_latam  FROM seguimiento_envios WHERE region_id = 'LATAM';
SELECT COUNT(*) AS envios_usa    FROM seguimiento_envios WHERE region_id = 'USA';
SELECT COUNT(*) AS envios_eu     FROM seguimiento_envios WHERE region_id = 'EU';

-- Consulta 6: Últimos 5 eventos registrados en LATAM
SELECT region_id, fecha_evento, cliente_email, codigo_sku, tipo_evento, dispositivo
FROM eventos_navegacion
WHERE region_id = 'LATAM'
LIMIT 5;

-- Consulta 7 PRUEBA DE ERROR : Demuestra que Cassandra rechaza búsquedas sin Partition Key (region_id).
-- SELECT * FROM eventos_navegacion WHERE cliente_email = 'alex.chavez@email.com';

-- Validación técnica de lectura en partición única mediante TRACING
TRACING ON;
SELECT region_id, fecha_evento, codigo_sku, tipo_evento
FROM eventos_navegacion
WHERE region_id = 'LATAM';
TRACING OFF;