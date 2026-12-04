-- ============================================================
-- 2. PROCEDIMIENTO: INSERTAR PRODUCTO
-- ============================================================
-- Proposito: Registrar un nuevo producto.
--
-- Parametros:
-- p_nombre: VARCHAR(100) - Nombre del producto.
-- p_precio: DECIMAL(10,2) - Precio del producto.
-- p_stock: INT - Cantidad disponible.
-- ============================================================

USE gestion_de_productos;

DELIMITER //

CREATE PROCEDURE insertarProducto(
    IN p_nombre VARCHAR(100),
    IN p_precio DECIMAL(10,2),
    IN p_stock INT
)
BEGIN
    IF p_nombre IS NULL OR TRIM(p_nombre) = '' THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'El nombre es obligatorio';
    END IF;

    IF p_precio IS NULL OR p_precio < 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'El precio no puede ser negativo';
    END IF;

    IF p_stock IS NULL OR p_stock < 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'El stock no puede ser negativo';
    END IF;

    INSERT INTO productos(nombre, precio, stock)
    VALUES (p_nombre, p_precio, p_stock);
END //

DELIMITER ;