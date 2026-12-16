CREATE TABLE cliente_sensible (
    id_cliente NUMBER PRIMARY KEY,
    dni_ruc VARCHAR2(20) NOT NULL,
    telefono VARCHAR2(20),
    tarjeta_token VARCHAR2(255),
    CONSTRAINT fk_cliente_sensible FOREIGN KEY (id_cliente) 
        REFERENCES cliente_publico(id_cliente) ON DELETE CASCADE
);
