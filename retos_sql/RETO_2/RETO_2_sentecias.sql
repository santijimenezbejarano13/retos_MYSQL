USE  videoteca_digital;

DROP FUNCTION IF EXISTS clasificar_pelicula;

DELIMITER //

CREATE FUNCTION clasificar_pelicula(p_edad INT)
RETURNS VARCHAR(20)
DETERMINISTIC
NO SQL
BEGIN
    -- Si la edad no esta informada, no se asigna una clasificacion.
    IF p_edad IS NULL THEN
        RETURN NULL;

    -- Menores de 13 anos.
    ELSEIF p_edad < 13 THEN
        RETURN 'Para niños';

    -- Desde los 13 anos hasta antes de cumplir 18.
    ELSEIF p_edad >= 13 AND p_edad < 18 THEN
        RETURN 'Para adolescentes';

    -- 18 anos o mas.
    ELSE
        RETURN 'Para adultos';
    END IF;
END //

DELIMITER ;

SELECT
    titulo,
    clasificar_pelicula(edad_recomendada) AS clasificacion
FROM peliculas
ORDER BY titulo ASC;

