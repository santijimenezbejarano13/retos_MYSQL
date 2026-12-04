-- ============================================================
-- 3. PROCEDIMIENTO: ACTUALIZAR PRECIO
-- ============================================================
-- Proposito: Actualizar el precio de un producto especifico.
--
-- Parametros:
-- p_id: INT - Identificador del producto.
-- p_precio: DECIMAL(10,2) - Nuevo precio.
-- ============================================================

DELIMITER $$

CREATE PROCEDURE actualizarPrecio(
    IN p_id INT,
    IN p_precio DECIMAL(10,2)
)
BEGIN

    -- Validar el identificador
    IF p_id IS NULL OR p_id <= 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Error: El ID del producto debe ser valido.';
    END IF;

    -- Validar el precio
    IF p_precio IS NULL OR p_precio < 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Error: El precio no puede ser nulo ni negativo.';
    END IF;

    -- Verificar que el producto exista
    IF NOT EXISTS (
        SELECT 1
        FROM productos
        WHERE id = p_id
    ) THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Error: El producto indicado no existe.';
    END IF;

    UPDATE productos
    SET precio = p_precio
    WHERE id = p_id;

END $$

DELIMITER ;
