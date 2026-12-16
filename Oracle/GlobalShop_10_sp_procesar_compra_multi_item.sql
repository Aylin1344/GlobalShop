CREATE OR REPLACE PROCEDURE sp_procesar_compra_multi_item(
    p_id_cliente IN NUMBER,
    p_region_id IN VARCHAR2,
    p_items IN CLOB,
    p_metodo_pago IN VARCHAR2,
    p_id_pedido_generado OUT NUMBER
) AS
    v_stock_actual NUMBER;
    v_precio_unitario NUMBER(10, 2);
    v_monto_total NUMBER(10, 2) := 0.00;
    v_cant_items NUMBER := 0;
    v_items_invalidos NUMBER;
BEGIN
    SAVEPOINT inicio_compra;
    p_id_pedido_generado := NULL;
    SELECT COUNT(*) INTO v_items_invalidos
    FROM JSON_TABLE(p_items, '$[*]' ERROR ON ERROR COLUMNS (id_producto NUMBER PATH '$.id_producto', cantidad NUMBER PATH '$.cantidad')) jt
    WHERE id_producto IS NULL OR id_producto <= 0 OR id_producto <> TRUNC(id_producto)
       OR cantidad IS NULL OR cantidad <= 0 OR cantidad <> TRUNC(cantidad);
    IF v_items_invalidos > 0 THEN
        RAISE_APPLICATION_ERROR(-20005, 'Existen productos o cantidades invalidas.');
    END IF;

    FOR r_item IN (
        SELECT jt.id_producto, SUM(jt.cantidad) AS cantidad
        FROM JSON_TABLE(p_items, '$[*]' ERROR ON ERROR
            COLUMNS (
                id_producto NUMBER PATH '$.id_producto',
                cantidad NUMBER PATH '$.cantidad'
            )
        ) jt
        GROUP BY jt.id_producto
        ORDER BY jt.id_producto
    ) LOOP
        SELECT stock_disponible, precio_base 
        INTO v_stock_actual, v_precio_unitario
        FROM producto_base
        WHERE id_producto = r_item.id_producto FOR UPDATE;

        IF v_stock_actual < r_item.cantidad THEN
            raise_application_error(-20002, 'Stock insuficiente para el producto ID ' || r_item.id_producto || '. Disponible: ' || v_stock_actual || ', Solicitado: ' || r_item.cantidad);
        END IF;

        v_monto_total := v_monto_total + (v_precio_unitario * r_item.cantidad);
        v_cant_items := v_cant_items + 1;
    END LOOP;

    IF v_cant_items = 0 THEN
        raise_application_error(-20003, 'El carrito esta vacio o es invalido.');
    END IF;

    INSERT INTO pedido (id_cliente, region_id, monto_total, estado)
    VALUES (p_id_cliente, p_region_id, v_monto_total, 'COMPLETADO')
    RETURNING id_pedido INTO p_id_pedido_generado;

 
    FOR r_item IN (
        SELECT jt.id_producto, SUM(jt.cantidad) AS cantidad
        FROM JSON_TABLE(p_items, '$[*]' ERROR ON ERROR
            COLUMNS (
                id_producto NUMBER PATH '$.id_producto',
                cantidad NUMBER PATH '$.cantidad'
            )
        ) jt
        GROUP BY jt.id_producto
        ORDER BY jt.id_producto
    ) LOOP
        SELECT precio_base INTO v_precio_unitario
        FROM producto_base
        WHERE id_producto = r_item.id_producto;

        INSERT INTO detalle_pedido (id_pedido, region_id, id_producto, cantidad, precio_unitario)
        VALUES (p_id_pedido_generado, p_region_id, r_item.id_producto, r_item.cantidad, v_precio_unitario);

        UPDATE producto_base
        SET stock_disponible = stock_disponible - r_item.cantidad
        WHERE id_producto = r_item.id_producto;
    END LOOP;


    INSERT INTO pago (id_pedido, region_id, metodo_pago, monto, estado_transaccion)
    VALUES (p_id_pedido_generado, p_region_id, p_metodo_pago, v_monto_total, 'APROBADO');

    DBMS_OUTPUT.PUT_LINE('Pedido #' || p_id_pedido_generado || ' creado exitosamente. Total: S/ ' || v_monto_total);
EXCEPTION
    WHEN OTHERS THEN
        ROLLBACK TO inicio_compra;
        p_id_pedido_generado := NULL;
        raise_application_error(-20004, 'Transaccion abortada: ' || SQLERRM);
END;
/
