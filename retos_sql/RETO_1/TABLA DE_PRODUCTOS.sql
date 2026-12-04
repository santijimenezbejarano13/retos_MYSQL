use gestion_de_productos;

-- ============================================================
-- 1. TABLA DE PRUEBA
-- ============================================================

CREATE TABLE IF NOT EXISTS 	productos(
	id int auto_increment primary key,
    nombre varchar(100) not null,
    precio dec(10.2) not null,
    stock int not null    
);

insert into productos (nombre, precio, 
stock)
value
	('Teclado mecanico', 150000.00,10),
	('mouse gamer', 85000.00,3),
    ('monitor led',750000.00,2);
    
-- ============================================================
-- CONSULTA GENERAL PARA VERIFICAR LOS RESULTADOS
-- ============================================================

SELECT * FROM productos;