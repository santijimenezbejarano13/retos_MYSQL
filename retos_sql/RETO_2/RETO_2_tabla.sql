USE  videoteca_digital;

-- Crear la tabla de películas
CREATE TABLE IF NOT EXISTS peliculas (
    id INT AUTO_INCREMENT PRIMARY KEY,
    titulo VARCHAR(100) NOT NULL,
    edad_recomendada INT NOT NULL
);

-- Insertar datos de ejemplo
INSERT INTO peliculas (id,titulo, edad_recomendada) VALUES
(1,'Toy Story', 7),
(2,'Buscando a Nemo', 5),
(3,'Shrek', 10),
(4,'Harry Potter', 13),
(5,'Spider-Man', 14),
(6,'Los Juegos del Hambre', 16),
(7,'Avatar', 13),
(8,'Titanic', 18),
(9,'John Wick', 18),
(10,'El Padrino', 21);
