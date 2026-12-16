CREATE OR REPLACE PROCEDURE sp_registrar_cliente_completo(
    p_nombre IN VARCHAR2,
    p_apellido IN VARCHAR2,
    p_email IN VARCHAR2,
    p_dni_ruc IN VARCHAR2,
    p_telefono IN VARCHAR2,
    p_tarjeta_token IN VARCHAR2,
    p_id_cliente_creado OUT NUMBER
) AS
BEGIN

    INSERT INTO cliente_publico (nombre, apellido, email)
    VALUES (p_nombre, p_apellido, p_email)
    RETURNING id_cliente INTO p_id_cliente_creado;

    INSERT INTO cliente_sensible (id_cliente, dni_ruc, telefono, tarjeta_token)
    VALUES (p_id_cliente_creado, p_dni_ruc, p_telefono, p_tarjeta_token);

    DBMS_OUTPUT.PUT_LINE('Cliente registrado exitosamente con ID ' || p_id_cliente_creado);
EXCEPTION
    WHEN OTHERS THEN
        ROLLBACK;
        raise_application_error(-20001, 'Error al registrar cliente completo: ' || SQLERRM);
END;
/
