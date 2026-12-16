CREATE OR REPLACE VIEW vista_cliente_completo AS
SELECT 
    p.id_cliente,
    p.nombre,
    p.apellido,
    p.email,
    p.fecha_registro,
    s.dni_ruc,
    s.telefono,
    s.tarjeta_token
FROM cliente_publico p
INNER JOIN cliente_sensible s ON p.id_cliente = s.id_cliente;
