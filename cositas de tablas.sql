/* BASE DE DATOS DE UNA FERRETERIA */

-- Borramos la base de datos si ya existe
DROP DATABASE IF EXISTS bdFerreteria;

-- Creamos la base de datos
-- Nos hemos asegurado de borrarla en el paso anterior, así que la creación no puede dar ningún problema
CREATE DATABASE bdFerreteria;

-- Antes de comenzar a crear las tablas, debemos seleccionar la base de datos que acabamos de crear
USE bdFerreteria;

-- Ahora ya podemos crear la tabla de productos
-- Debemos asegurarnos de que los nombres de los campos, su tipo y sus restricciones
-- se corresponden con lo definido en el diseño conceptual y lógico
CREATE TABLE productos (
	fabrica VARCHAR(3), -- No hace falta añadir la restricción NOT NULL porque tiene la restricción PRIMARY KEY
    id_producto VARCHAR(5), -- No hace falta añadir la restricción NOT NULL porque tiene la restricción PRIMARY KEY
    descripcion VARCHAR(25),
    precio DECIMAL (6,2) not null,
    existencias INTEGER UNSIGNED DEFAULT 0 not null,
    PRIMARY KEY (fabrica, id_producto) -- En este caso tenemos una clave primaria compuesta de dos atributos
);

/* BASE DE DATOS DE UNA FERRETERIA */

-- Insertamos los datos en la tabla de productos
INSERT INTO productos VALUES ('aci', '41001', 'Arandela', 58, 277);
INSERT INTO productos VALUES ('aci', '41002', 'Bisagra', 80, 167);
INSERT INTO productos VALUES ('aci', '41003', 'Tornillo', 112.56, 207);
INSERT INTO productos VALUES ('aci', '41004', 'Cubo', 123, 139);
INSERT INTO productos VALUES ('aci', '4100x', 'Junta', 26, 37);
INSERT INTO productos VALUES ('aci', '4100y', 'Extractor', 2888.45, 25);
INSERT INTO productos VALUES ('bic', '41001', 'Manivela', 652, 3);
INSERT INTO productos VALUES ('bic', '41002', 'Rodamiento', 225, 78);
INSERT INTO productos VALUES ('bic', '4100x', 'Arandela', 180, 0);
INSERT INTO productos VALUES ('fea', '4100y', 'Cubo', 148, 115);
INSERT INTO productos VALUES ('fea', '41003', 'Junta', 243, 15);

select * from productos;

update productos 
set precio= precio*1.10
where fabrica = "bic";
select * from productos;

update productos
set precio = precio-1,existencias=10
where fabrica in ("aci") 
and id_producto in ("4100x");

select * from productos;

update productos
set descripcion = "balde"
where descripcion in ("cubo");
select * FROM productos;

update productos 
set fabrica="uwu"
 where fabrica like "b%";

update productos
set fabrica="bic"
where fabrica in ("fea");
select * from productos;

SELECT COUNT(DESCRIPCION) as "arancelas y cubos" FROM PRODUCTOS 
WHERE DESCRIPCION IN ("ARANDELA","cubo");
-- 2
select fabrica,count(id_producto) 
from productos
group by fabrica 
having count(id_producto)
order by count(id_producto) desc;

-- 3
select fabrica
from productos 
group by fabrica
having count(id_producto)>=3;

-- 4
select descripcion,
count(id_producto) as cantidad_productos,
sum(existencias) as total_existencias
from productos
group by descripcion
having count(id_producto) > 1;

-- 5 
select fabrica, sum(existencias)
from productos
group by fabrica
having sum(existencias)<100;

-- 6
select fabrica, min(precio)
from productos
group by fabrica 
having min(precio)
order by min(precio) asc;

-- 7
select fabrica, avg(precio)
from productos
where fabrica not in ("aci")
group by fabrica 
having avg(precio);

-- 8
select fabrica, round (avg(precio),2)
from productos
group by fabrica
having avg(precio) between 200 and 1000;


-- 9
select fabrica, 
min(precio) as "precio minimo", 
max(precio) as "precio maximo", 
(max(precio)-min(precio)) as "diferencia"
from productos
group by fabrica
having diferencia;


-- 10

select fabrica, 
min(precio) as "precio minimo", 
max(precio) as "precio maximo", 
(max(precio)-min(precio)) as "diferencia"
from productos
group by fabrica
having diferencia>100;



