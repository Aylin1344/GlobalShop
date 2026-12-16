
Carga de 90 registros (45 eventos de navegación + 45 hitos de seguimiento de envíos) repartidos equitativamente entre LATAM,
USA y EU, sincronizados con los 8 SKU, 9 clientes y 18 pedidos del núcleo PostgreSQL.

USE globalshop_cassandra;

-- ============================================================================
-- PARTE A: 45 EVENTOS DE NAVEGACIÓN (15 LATAM, 15 USA, 15 EU)
-- ============================================================================

-- 1. Eventos en LATAM (Alexander, Lucía y Mateo)
INSERT INTO eventos_navegacion (region_id, fecha_evento, id_evento, cliente_email, codigo_sku, tipo_evento, dispositivo)
VALUES ('LATAM', '2026-11-15 10:10:00+0000', uuid(), 'alex.chavez@email.com', 'LAP-DELL-XPS13', 'VIEW_PRODUCT', 'Web Desktop');
INSERT INTO eventos_navegacion (region_id, fecha_evento, id_evento, cliente_email, codigo_sku, tipo_evento, dispositivo)
VALUES ('LATAM', '2026-11-15 10:15:00+0000', uuid(), 'alex.chavez@email.com', 'LAP-DELL-XPS13', 'ADD_TO_CART', 'Web Desktop');
INSERT INTO eventos_navegacion (region_id, fecha_evento, id_evento, cliente_email, codigo_sku, tipo_evento, dispositivo)
VALUES ('LATAM', '2026-11-15 10:20:00+0000', uuid(), 'alex.chavez@email.com', 'MON-LG-27', 'ADD_TO_CART', 'Web Desktop');
INSERT INTO eventos_navegacion (region_id, fecha_evento, id_evento, cliente_email, codigo_sku, tipo_evento, dispositivo)
VALUES ('LATAM', '2026-11-15 10:25:00+0000', uuid(), 'alex.chavez@email.com', 'TECL-LOGI-MX', 'PURCHASE', 'Web Desktop');
INSERT INTO eventos_navegacion (region_id, fecha_evento, id_evento, cliente_email, codigo_sku, tipo_evento, dispositivo)
VALUES ('LATAM', '2026-11-18 11:00:00+0000', uuid(), 'lucia.paredes@email.pe', 'AUD-SONY-XM5', 'VIEW_PRODUCT', 'Mobile App');
INSERT INTO eventos_navegacion (region_id, fecha_evento, id_evento, cliente_email, codigo_sku, tipo_evento, dispositivo)
VALUES ('LATAM', '2026-11-18 11:05:00+0000', uuid(), 'lucia.paredes@email.pe', 'MOU-LOGI-MX3', 'ADD_TO_CART', 'Mobile App');
INSERT INTO eventos_navegacion (region_id, fecha_evento, id_evento, cliente_email, codigo_sku, tipo_evento, dispositivo)
VALUES ('LATAM', '2026-11-18 11:12:00+0000', uuid(), 'lucia.paredes@email.pe', 'HUB-ANKER-10', 'PURCHASE', 'Mobile App');
INSERT INTO eventos_navegacion (region_id, fecha_evento, id_evento, cliente_email, codigo_sku, tipo_evento, dispositivo)
VALUES ('LATAM', '2026-11-21 09:30:00+0000', uuid(), 'alex.chavez@email.com', 'LAP-DELL-XPS13', 'CHECKOUT_START', 'Web Desktop');
INSERT INTO eventos_navegacion (region_id, fecha_evento, id_evento, cliente_email, codigo_sku, tipo_evento, dispositivo)
VALUES ('LATAM', '2026-11-21 09:40:00+0000', uuid(), 'alex.chavez@email.com', 'LAP-DELL-XPS13', 'CHECKOUT_CANCELLED', 'Web Desktop');
INSERT INTO eventos_navegacion (region_id, fecha_evento, id_evento, cliente_email, codigo_sku, tipo_evento, dispositivo)
VALUES ('LATAM', '2026-11-24 16:10:00+0000', uuid(), 'mateo.rojas@email.cl', 'SSD-SAM-990', 'VIEW_PRODUCT', 'Web Desktop');
INSERT INTO eventos_navegacion (region_id, fecha_evento, id_evento, cliente_email, codigo_sku, tipo_evento, dispositivo)
VALUES ('LATAM', '2026-11-24 16:20:00+0000', uuid(), 'mateo.rojas@email.cl', 'CAM-LOGI-4K', 'PURCHASE', 'Web Desktop');
INSERT INTO eventos_navegacion (region_id, fecha_evento, id_evento, cliente_email, codigo_sku, tipo_evento, dispositivo)
VALUES ('LATAM', '2026-11-26 14:40:00+0000', uuid(), 'lucia.paredes@email.pe', 'LAP-DELL-XPS13', 'ADD_TO_CART', 'Mobile App');
INSERT INTO eventos_navegacion (region_id, fecha_evento, id_evento, cliente_email, codigo_sku, tipo_evento, dispositivo)
VALUES ('LATAM', '2026-11-26 14:50:00+0000', uuid(), 'lucia.paredes@email.pe', 'AUD-SONY-XM5', 'PURCHASE', 'Mobile App');
INSERT INTO eventos_navegacion (region_id, fecha_evento, id_evento, cliente_email, codigo_sku, tipo_evento, dispositivo)
VALUES ('LATAM', '2026-11-29 10:15:00+0000', uuid(), 'mateo.rojas@email.cl', 'MON-LG-27', 'VIEW_PRODUCT', 'Web Desktop');
INSERT INTO eventos_navegacion (region_id, fecha_evento, id_evento, cliente_email, codigo_sku, tipo_evento, dispositivo)
VALUES ('LATAM', '2026-11-29 10:25:00+0000', uuid(), 'mateo.rojas@email.cl', 'HUB-ANKER-10', 'PURCHASE', 'Web Desktop');

-- 2. Eventos en USA (Diego, Emily y Liam)
INSERT INTO eventos_navegacion (region_id, fecha_evento, id_evento, cliente_email, codigo_sku, tipo_evento, dispositivo)
VALUES ('USA', '2026-11-16 13:55:00+0000', uuid(), 'diego.avila@email.com', 'LAP-DELL-XPS13', 'VIEW_PRODUCT', 'Mobile App');
INSERT INTO eventos_navegacion (region_id, fecha_evento, id_evento, cliente_email, codigo_sku, tipo_evento, dispositivo)
VALUES ('USA', '2026-11-16 14:00:00+0000', uuid(), 'diego.avila@email.com', 'MOU-LOGI-MX3', 'ADD_TO_CART', 'Mobile App');
INSERT INTO eventos_navegacion (region_id, fecha_evento, id_evento, cliente_email, codigo_sku, tipo_evento, dispositivo)
VALUES ('USA', '2026-11-16 14:05:00+0000', uuid(), 'diego.avila@email.com', 'LAP-DELL-XPS13', 'PURCHASE', 'Mobile App');
INSERT INTO eventos_navegacion (region_id, fecha_evento, id_evento, cliente_email, codigo_sku, tipo_evento, dispositivo)
VALUES ('USA', '2026-11-19 16:25:00+0000', uuid(), 'emily.carter@email.us', 'MON-LG-27', 'VIEW_PRODUCT', 'Web Desktop');
INSERT INTO eventos_navegacion (region_id, fecha_evento, id_evento, cliente_email, codigo_sku, tipo_evento, dispositivo)
VALUES ('USA', '2026-11-19 16:32:00+0000', uuid(), 'emily.carter@email.us', 'CAM-LOGI-4K', 'ADD_TO_CART', 'Web Desktop');
INSERT INTO eventos_navegacion (region_id, fecha_evento, id_evento, cliente_email, codigo_sku, tipo_evento, dispositivo)
VALUES ('USA', '2026-11-19 16:40:00+0000', uuid(), 'emily.carter@email.us', 'MON-LG-27', 'PURCHASE', 'Web Desktop');
INSERT INTO eventos_navegacion (region_id, fecha_evento, id_evento, cliente_email, codigo_sku, tipo_evento, dispositivo)
VALUES ('USA', '2026-11-22 19:05:00+0000', uuid(), 'liam.brooks@email.us', 'AUD-SONY-XM5', 'VIEW_PRODUCT', 'Web Desktop');
INSERT INTO eventos_navegacion (region_id, fecha_evento, id_evento, cliente_email, codigo_sku, tipo_evento, dispositivo)
VALUES ('USA', '2026-11-22 19:15:00+0000', uuid(), 'liam.brooks@email.us', 'SSD-SAM-990', 'PURCHASE', 'Web Desktop');
INSERT INTO eventos_navegacion (region_id, fecha_evento, id_evento, cliente_email, codigo_sku, tipo_evento, dispositivo)
VALUES ('USA', '2026-11-25 13:00:00+0000', uuid(), 'diego.avila@email.com', 'TECL-LOGI-MX', 'ADD_TO_CART', 'Mobile App');
INSERT INTO eventos_navegacion (region_id, fecha_evento, id_evento, cliente_email, codigo_sku, tipo_evento, dispositivo)
VALUES ('USA', '2026-11-25 13:10:00+0000', uuid(), 'diego.avila@email.com', 'HUB-ANKER-10', 'PURCHASE', 'Mobile App');
INSERT INTO eventos_navegacion (region_id, fecha_evento, id_evento, cliente_email, codigo_sku, tipo_evento, dispositivo)
VALUES ('USA', '2026-11-27 17:30:00+0000', uuid(), 'emily.carter@email.us', 'LAP-DELL-XPS13', 'CHECKOUT_START', 'Web Desktop');
INSERT INTO eventos_navegacion (region_id, fecha_evento, id_evento, cliente_email, codigo_sku, tipo_evento, dispositivo)
VALUES ('USA', '2026-11-27 17:45:00+0000', uuid(), 'emily.carter@email.us', 'SSD-SAM-990', 'PURCHASE', 'Web Desktop');
INSERT INTO eventos_navegacion (region_id, fecha_evento, id_evento, cliente_email, codigo_sku, tipo_evento, dispositivo)
VALUES ('USA', '2026-11-29 11:50:00+0000', uuid(), 'liam.brooks@email.us', 'MON-LG-27', 'CHECKOUT_START', 'Mobile App');
INSERT INTO eventos_navegacion (region_id, fecha_evento, id_evento, cliente_email, codigo_sku, tipo_evento, dispositivo)
VALUES ('USA', '2026-11-29 12:00:00+0000', uuid(), 'liam.brooks@email.us', 'CAM-LOGI-4K', 'CHECKOUT_CANCELLED', 'Mobile App');
INSERT INTO eventos_navegacion (region_id, fecha_evento, id_evento, cliente_email, codigo_sku, tipo_evento, dispositivo)
VALUES ('USA', '2026-12-02 10:15:00+0000', uuid(), 'diego.avila@email.com', 'AUD-SONY-XM5', 'VIEW_PRODUCT', 'Web Desktop');

-- 3. Eventos en EU (Sofía, Lucas y Elena)
INSERT INTO eventos_navegacion (region_id, fecha_evento, id_evento, cliente_email, codigo_sku, tipo_evento, dispositivo)
VALUES ('EU', '2026-11-17 09:00:00+0000', uuid(), 'sofia.martinez@email.eu', 'AUD-SONY-XM5', 'VIEW_PRODUCT', 'Mobile App');
INSERT INTO eventos_navegacion (region_id, fecha_evento, id_evento, cliente_email, codigo_sku, tipo_evento, dispositivo)
VALUES ('EU', '2026-11-17 09:05:00+0000', uuid(), 'sofia.martinez@email.eu', 'TECL-LOGI-MX', 'ADD_TO_CART', 'Mobile App');
INSERT INTO eventos_navegacion (region_id, fecha_evento, id_evento, cliente_email, codigo_sku, tipo_evento, dispositivo)
VALUES ('EU', '2026-11-17 09:10:00+0000', uuid(), 'sofia.martinez@email.eu', 'AUD-SONY-XM5', 'PURCHASE', 'Mobile App');
INSERT INTO eventos_navegacion (region_id, fecha_evento, id_evento, cliente_email, codigo_sku, tipo_evento, dispositivo)
VALUES ('EU', '2026-11-20 11:20:00+0000', uuid(), 'lucas.moreau@email.fr', 'LAP-DELL-XPS13', 'VIEW_PRODUCT', 'Web Desktop');
INSERT INTO eventos_navegacion (region_id, fecha_evento, id_evento, cliente_email, codigo_sku, tipo_evento, dispositivo)
VALUES ('EU', '2026-11-20 11:25:00+0000', uuid(), 'lucas.moreau@email.fr', 'MON-LG-27', 'ADD_TO_CART', 'Web Desktop');
INSERT INTO eventos_navegacion (region_id, fecha_evento, id_evento, cliente_email, codigo_sku, tipo_evento, dispositivo)
VALUES ('EU', '2026-11-20 11:30:00+0000', uuid(), 'lucas.moreau@email.fr', 'SSD-SAM-990', 'PURCHASE', 'Web Desktop');
INSERT INTO eventos_navegacion (region_id, fecha_evento, id_evento, cliente_email, codigo_sku, tipo_evento, dispositivo)
VALUES ('EU', '2026-11-23 14:50:00+0000', uuid(), 'elena.weber@email.de', 'MOU-LOGI-MX3', 'VIEW_PRODUCT', 'Web Desktop');
INSERT INTO eventos_navegacion (region_id, fecha_evento, id_evento, cliente_email, codigo_sku, tipo_evento, dispositivo)
VALUES ('EU', '2026-11-23 15:00:00+0000', uuid(), 'elena.weber@email.de', 'HUB-ANKER-10', 'PURCHASE', 'Web Desktop');
INSERT INTO eventos_navegacion (region_id, fecha_evento, id_evento, cliente_email, codigo_sku, tipo_evento, dispositivo)
VALUES ('EU', '2026-11-26 10:30:00+0000', uuid(), 'sofia.martinez@email.eu', 'CAM-LOGI-4K', 'ADD_TO_CART', 'Mobile App');
INSERT INTO eventos_navegacion (region_id, fecha_evento, id_evento, cliente_email, codigo_sku, tipo_evento, dispositivo)
VALUES ('EU', '2026-11-26 10:40:00+0000', uuid(), 'sofia.martinez@email.eu', 'CAM-LOGI-4K', 'PURCHASE', 'Mobile App');
INSERT INTO eventos_navegacion (region_id, fecha_evento, id_evento, cliente_email, codigo_sku, tipo_evento, dispositivo)
VALUES ('EU', '2026-11-28 14:05:00+0000', uuid(), 'lucas.moreau@email.fr', 'MON-LG-27', 'CHECKOUT_START', 'Web Desktop');
INSERT INTO eventos_navegacion (region_id, fecha_evento, id_evento, cliente_email, codigo_sku, tipo_evento, dispositivo)
VALUES ('EU', '2026-11-28 14:15:00+0000', uuid(), 'lucas.moreau@email.fr', 'TECL-LOGI-MX', 'PURCHASE', 'Web Desktop');
INSERT INTO eventos_navegacion (region_id, fecha_evento, id_evento, cliente_email, codigo_sku, tipo_evento, dispositivo)
VALUES ('EU', '2026-11-30 18:20:00+0000', uuid(), 'elena.weber@email.de', 'LAP-DELL-XPS13', 'CHECKOUT_START', 'Web Desktop');
INSERT INTO eventos_navegacion (region_id, fecha_evento, id_evento, cliente_email, codigo_sku, tipo_evento, dispositivo)
VALUES ('EU', '2026-11-30 18:30:00+0000', uuid(), 'elena.weber@email.de', 'LAP-DELL-XPS13', 'CHECKOUT_CANCELLED', 'Web Desktop');
INSERT INTO eventos_navegacion (region_id, fecha_evento, id_evento, cliente_email, codigo_sku, tipo_evento, dispositivo)
VALUES ('EU', '2026-12-03 11:00:00+0000', uuid(), 'sofia.martinez@email.eu', 'SSD-SAM-990', 'VIEW_PRODUCT', 'Mobile App');

-- ============================================================================
-- PARTE B: 45 HITOS DE SEGUIMIENTO DE ENVÍOS (15 LATAM, 15 USA, 15 EU)
-- ============================================================================

-- 1. Seguimiento en LATAM (Pedidos #1, #4, #7, #10, #13 y #18)
INSERT INTO seguimiento_envios (region_id, id_pedido, fecha_actualizacion, estado_envio, ubicacion_actual)
VALUES ('LATAM', 1, '2026-11-15 12:00:00+0000', 'PREPARANDO', 'Almacén Central Lima');
INSERT INTO seguimiento_envios (region_id, id_pedido, fecha_actualizacion, estado_envio, ubicacion_actual)
VALUES ('LATAM', 1, '2026-11-16 08:30:00+0000', 'EN_TRANSITO', 'Hub Logístico Lima Norte');
INSERT INTO seguimiento_envios (region_id, id_pedido, fecha_actualizacion, estado_envio, ubicacion_actual)
VALUES ('LATAM', 1, '2026-11-16 18:45:00+0000', 'ENTREGADO', 'Av. Universitaria 1801, Lima');
INSERT INTO seguimiento_envios (region_id, id_pedido, fecha_actualizacion, estado_envio, ubicacion_actual)
VALUES ('LATAM', 4, '2026-11-18 13:00:00+0000', 'PREPARANDO', 'Almacén Central Lima');
INSERT INTO seguimiento_envios (region_id, id_pedido, fecha_actualizacion, estado_envio, ubicacion_actual)
VALUES ('LATAM', 4, '2026-11-18 20:15:00+0000', 'EN_TRANSITO', 'En reparto hacia Miraflores');
INSERT INTO seguimiento_envios (region_id, id_pedido, fecha_actualizacion, estado_envio, ubicacion_actual)
VALUES ('LATAM', 4, '2026-11-19 16:00:00+0000', 'ENTREGADO', 'Calle Los Pinos 420, Miraflores');
INSERT INTO seguimiento_envios (region_id, id_pedido, fecha_actualizacion, estado_envio, ubicacion_actual)
VALUES ('LATAM', 7, '2026-11-21 09:45:00+0000', 'PENDIENTE_VALIDACION', 'Orden recibida en cola LATAM');
INSERT INTO seguimiento_envios (region_id, id_pedido, fecha_actualizacion, estado_envio, ubicacion_actual)
VALUES ('LATAM', 7, '2026-11-21 10:15:00+0000', 'CANCELADO', 'Orden anulada antes de despacho');
INSERT INTO seguimiento_envios (region_id, id_pedido, fecha_actualizacion, estado_envio, ubicacion_actual)
VALUES ('LATAM', 10, '2026-11-24 17:00:00+0000', 'PREPARANDO', 'Centro Logístico Regional');
INSERT INTO seguimiento_envios (region_id, id_pedido, fecha_actualizacion, estado_envio, ubicacion_actual)
VALUES ('LATAM', 10, '2026-11-24 22:30:00+0000', 'EN_TRANSITO', 'Aduana Internacional Santiago');
INSERT INTO seguimiento_envios (region_id, id_pedido, fecha_actualizacion, estado_envio, ubicacion_actual)
VALUES ('LATAM', 10, '2026-11-25 14:20:00+0000', 'ENTREGADO', 'Av. Providencia 1240, Santiago');
INSERT INTO seguimiento_envios (region_id, id_pedido, fecha_actualizacion, estado_envio, ubicacion_actual)
VALUES ('LATAM', 13, '2026-11-26 15:00:00+0000', 'EN_TRANSITO', 'Centro de Distribución Lima Sur');
INSERT INTO seguimiento_envios (region_id, id_pedido, fecha_actualizacion, estado_envio, ubicacion_actual)
VALUES ('LATAM', 13, '2026-11-27 11:00:00+0000', 'ENTREGADO', 'Calle Los Pinos 420, Miraflores');
INSERT INTO seguimiento_envios (region_id, id_pedido, fecha_actualizacion, estado_envio, ubicacion_actual)
VALUES ('LATAM', 18, '2026-11-29 10:30:00+0000', 'PREPARANDO', 'Almacén Regional Santiago');
INSERT INTO seguimiento_envios (region_id, id_pedido, fecha_actualizacion, estado_envio, ubicacion_actual)
VALUES ('LATAM', 18, '2026-12-01 09:15:00+0000', 'EN_TRANSITO', 'En ruta hacia Av. Providencia 1240');

-- 2. Seguimiento en USA (Pedidos #2, #5, #8, #11, #14 y #16)
INSERT INTO seguimiento_envios (region_id, id_pedido, fecha_actualizacion, estado_envio, ubicacion_actual)
VALUES ('USA', 2, '2026-11-16 14:30:00+0000', 'PREPARANDO', 'Warehouse Central Dallas, TX');
INSERT INTO seguimiento_envios (region_id, id_pedido, fecha_actualizacion, estado_envio, ubicacion_actual)
VALUES ('USA', 2, '2026-11-16 19:00:00+0000', 'EN_TRANSITO', 'Hub Logístico Kansas City');
INSERT INTO seguimiento_envios (region_id, id_pedido, fecha_actualizacion, estado_envio, ubicacion_actual)
VALUES ('USA', 2, '2026-11-17 11:20:00+0000', 'ENTREGADO', '742 Evergreen Terrace, Springfield');
INSERT INTO seguimiento_envios (region_id, id_pedido, fecha_actualizacion, estado_envio, ubicacion_actual)
VALUES ('USA', 5, '2026-11-19 17:00:00+0000', 'PREPARANDO', 'Warehouse Miami, FL');
INSERT INTO seguimiento_envios (region_id, id_pedido, fecha_actualizacion, estado_envio, ubicacion_actual)
VALUES ('USA', 5, '2026-11-20 09:10:00+0000', 'EN_TRANSITO', 'En reparto local Miami');
INSERT INTO seguimiento_envios (region_id, id_pedido, fecha_actualizacion, estado_envio, ubicacion_actual)
VALUES ('USA', 5, '2026-11-20 18:00:00+0000', 'ENTREGADO', '1200 Brickell Ave, Miami');
INSERT INTO seguimiento_envios (region_id, id_pedido, fecha_actualizacion, estado_envio, ubicacion_actual)
VALUES ('USA', 8, '2026-11-22 20:00:00+0000', 'PREPARANDO', 'Warehouse Austin, TX');
INSERT INTO seguimiento_envios (region_id, id_pedido, fecha_actualizacion, estado_envio, ubicacion_actual)
VALUES ('USA', 8, '2026-11-23 07:45:00+0000', 'EN_TRANSITO', 'Hub Logístico Dallas North');
INSERT INTO seguimiento_envios (region_id, id_pedido, fecha_actualizacion, estado_envio, ubicacion_actual)
VALUES ('USA', 8, '2026-11-23 15:40:00+0000', 'ENTREGADO', '500 Elm Street, Dallas');
INSERT INTO seguimiento_envios (region_id, id_pedido, fecha_actualizacion, estado_envio, ubicacion_actual)
VALUES ('USA', 11, '2026-11-25 13:30:00+0000', 'EN_TRANSITO', 'Hub Regional Illinois');
INSERT INTO seguimiento_envios (region_id, id_pedido, fecha_actualizacion, estado_envio, ubicacion_actual)
VALUES ('USA', 11, '2026-11-25 18:00:00+0000', 'ENTREGADO', '890 Oak Avenue, Springfield');
INSERT INTO seguimiento_envios (region_id, id_pedido, fecha_actualizacion, estado_envio, ubicacion_actual)
VALUES ('USA', 14, '2026-11-27 18:00:00+0000', 'PREPARANDO', 'Warehouse Atlanta, GA');
INSERT INTO seguimiento_envios (region_id, id_pedido, fecha_actualizacion, estado_envio, ubicacion_actual)
VALUES ('USA', 14, '2026-11-28 10:20:00+0000', 'EN_TRANSITO', 'En ruta hacia Miami, FL');
INSERT INTO seguimiento_envios (region_id, id_pedido, fecha_actualizacion, estado_envio, ubicacion_actual)
VALUES ('USA', 16, '2026-11-29 12:10:00+0000', 'PENDIENTE_VALIDACION', 'Orden recibida en cola USA');
INSERT INTO seguimiento_envios (region_id, id_pedido, fecha_actualizacion, estado_envio, ubicacion_actual)
VALUES ('USA', 16, '2026-11-29 12:45:00+0000', 'CANCELADO', 'Orden cancelada por el cliente');

-- 3. Seguimiento en EU (Pedidos #3, #6, #9, #12, #15 y #17)
INSERT INTO seguimiento_envios (region_id, id_pedido, fecha_actualizacion, estado_envio, ubicacion_actual)
VALUES ('EU', 3, '2026-11-17 10:00:00+0000', 'PREPARANDO', 'Centro Logístico Madrid');
INSERT INTO seguimiento_envios (region_id, id_pedido, fecha_actualizacion, estado_envio, ubicacion_actual)
VALUES ('EU', 3, '2026-11-17 16:30:00+0000', 'EN_TRANSITO', 'Reparto Urbano Madrid Centro');
INSERT INTO seguimiento_envios (region_id, id_pedido, fecha_actualizacion, estado_envio, ubicacion_actual)
VALUES ('EU', 3, '2026-11-18 14:20:00+0000', 'ENTREGADO', 'Calle Gran Vía 45, Madrid');
INSERT INTO seguimiento_envios (region_id, id_pedido, fecha_actualizacion, estado_envio, ubicacion_actual)
VALUES ('EU', 6, '2026-11-20 13:00:00+0000', 'PREPARANDO', 'Centro Logístico Lyon');
INSERT INTO seguimiento_envios (region_id, id_pedido, fecha_actualizacion, estado_envio, ubicacion_actual)
VALUES ('EU', 6, '2026-11-20 21:00:00+0000', 'EN_TRANSITO', 'Hub Logístico París Sur');
INSERT INTO seguimiento_envios (region_id, id_pedido, fecha_actualizacion, estado_envio, ubicacion_actual)
VALUES ('EU', 6, '2026-11-21 10:10:00+0000', 'ENTREGADO', 'Rue de Rivoli 88, París');
INSERT INTO seguimiento_envios (region_id, id_pedido, fecha_actualizacion, estado_envio, ubicacion_actual)
VALUES ('EU', 9, '2026-11-23 15:30:00+0000', 'PREPARANDO', 'Almacén Frankfurt');
INSERT INTO seguimiento_envios (region_id, id_pedido, fecha_actualizacion, estado_envio, ubicacion_actual)
VALUES ('EU', 9, '2026-11-24 08:00:00+0000', 'EN_TRANSITO', 'Centro de Distribución Berlín');
INSERT INTO seguimiento_envios (region_id, id_pedido, fecha_actualizacion, estado_envio, ubicacion_actual)
VALUES ('EU', 9, '2026-11-24 18:00:00+0000', 'ENTREGADO', 'Friedrichstraße 110, Berlín');
INSERT INTO seguimiento_envios (region_id, id_pedido, fecha_actualizacion, estado_envio, ubicacion_actual)
VALUES ('EU', 12, '2026-11-26 11:00:00+0000', 'EN_TRANSITO', 'En reparto hacia Madrid');
INSERT INTO seguimiento_envios (region_id, id_pedido, fecha_actualizacion, estado_envio, ubicacion_actual)
VALUES ('EU', 12, '2026-11-26 17:30:00+0000', 'ENTREGADO', 'Calle Gran Vía 45, Madrid');
INSERT INTO seguimiento_envios (region_id, id_pedido, fecha_actualizacion, estado_envio, ubicacion_actual)
VALUES ('EU', 15, '2026-11-28 14:40:00+0000', 'PREPARANDO', 'Almacén París Norte');
INSERT INTO seguimiento_envios (region_id, id_pedido, fecha_actualizacion, estado_envio, ubicacion_actual)
VALUES ('EU', 15, '2026-11-29 09:50:00+0000', 'EN_TRANSITO', 'En ruta hacia Rue de Rivoli 88');
INSERT INTO seguimiento_envios (region_id, id_pedido, fecha_actualizacion, estado_envio, ubicacion_actual)
VALUES ('EU', 17, '2026-11-30 18:40:00+0000', 'PENDIENTE_VALIDACION', 'Orden recibida en cola EU');
INSERT INTO seguimiento_envios (region_id, id_pedido, fecha_actualizacion, estado_envio, ubicacion_actual)
VALUES ('EU', 17, '2026-11-30 19:15:00+0000', 'CANCELADO', 'Orden cancelada antes de envío');