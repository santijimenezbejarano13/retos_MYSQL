-- ============================================================
-- 4. PROCEDIMIENTO: CONSULTAR PRODUCTOS CON BAJO STOCK
-- ============================================================
-- Proposito: Mostrar productos cuyo stock sea inferior
-- al minimo indicado.
--
-- Parametros:
-- p_stock_minimo: INT - Cantidad minima de stock.
-- ============================================================

USE gestion_de_productos;

DELIMITER $$

CREATE PROCEDURE consultarBajoStock(
    IN p_stock_minimo INT
)
BEGIN

    -- Validar el stock minimo
    IF p_stock_minimo IS NULL OR p_stock_minimo < 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Error: El stock minimo no puede ser nulo ni negativo.';
    END IF;

    SELECT
        id,
        nombre,
        precio,
        stock
    FROM productos
    WHERE stock < p_stock_minimo;

END $$

DELIMITER ;

-- Ejemplo de ejecucion
CALL consultarBajoStock(5);
