-- 1. Creación y selección del Keyspace
CREATE KEYSPACE IF NOT EXISTS globalshop_cassandra
WITH replication = {
    'class': 'SimpleStrategy',
    'replication_factor': 1
};

USE globalshop_cassandra;

-- 2. Tabla columnar de eventos de navegación (alta concurrencia en escritura)
--    Partition Key: region_id | Clustering: fecha_evento DESC, id_evento ASC
CREATE TABLE IF NOT EXISTS eventos_navegacion (
    region_id text,
    fecha_evento timestamp,
    id_evento uuid,
    cliente_email text,
    codigo_sku text,
    tipo_evento text,
    dispositivo text,
    PRIMARY KEY ((region_id), fecha_evento, id_evento)
) WITH CLUSTERING ORDER BY (fecha_evento DESC, id_evento ASC);

-- 3. Tabla columnar de trazabilidad logística de envíos (Pedidos #1 al #18)
--    Partition Key: region_id | Clustering: id_pedido ASC, fecha_actualizacion DESC
CREATE TABLE IF NOT EXISTS seguimiento_envios (
    region_id text,
    id_pedido int,
    fecha_actualizacion timestamp,
    estado_envio text,
    ubicacion_actual text,
    PRIMARY KEY ((region_id), id_pedido, fecha_actualizacion)
) WITH CLUSTERING ORDER BY (id_pedido ASC, fecha_actualizacion DESC);

-- 4. Verificación de tablas creadas
DESCRIBE TABLES;
DESCRIBE TABLE eventos_navegacion;
DESCRIBE TABLE seguimiento_envios;