----------------------------------------
-------- PARTE 01: JOIN ----------------
----------------------------------------

-------- Crear tabla soltera otra vez:
DROP TABLE IF EXISTS reparto_soltera_otra_vez;
CREATE TABLE reparto_soltera_otra_vez
(
    nombre character varying(255) NOT NULL,
    temporadas integer,
    protagonico boolean,
    sueldo integer,
    PRIMARY KEY (nombre)
);


-------- Cargar datos soltera otra vez:
insert into reparto_soltera_otra_vez (nombre, temporadas, protagonico, sueldo) values ('Paz Bascu��n', 3, true, 100);
insert into reparto_soltera_otra_vez (nombre, temporadas, protagonico, sueldo) values ('Pablo Macaya', 3, true, 100);
insert into reparto_soltera_otra_vez (nombre, temporadas, protagonico, sueldo) values ('Cristi�n Arriagada', 3, true, 95);
insert into reparto_soltera_otra_vez (nombre, temporadas, protagonico, sueldo) values ('Josefina Montan�', 2, true, 90);
insert into reparto_soltera_otra_vez (nombre, temporadas, protagonico, sueldo) values ('Loreto Aravena', 3, true, 95);
insert into reparto_soltera_otra_vez (nombre, temporadas, protagonico, sueldo) values ('Lorena Bosch', 2, true, 90);
insert into reparto_soltera_otra_vez (nombre, temporadas, protagonico, sueldo) values ('Nicol�s Poblete', 2, true, 85);
insert into reparto_soltera_otra_vez (nombre, temporadas, protagonico, sueldo) values ('H�ctor Morales', 3, true, 80);
insert into reparto_soltera_otra_vez (nombre, temporadas, protagonico, sueldo) values ('Aranzaz� Yankovic', 2, true, 80);
insert into reparto_soltera_otra_vez (nombre, temporadas, protagonico, sueldo) values ('Luis Gnecco', 3, true, 95);
insert into reparto_soltera_otra_vez (nombre, temporadas, protagonico, sueldo) values ('Catalina Guerra', 3, true, 90);
insert into reparto_soltera_otra_vez (nombre, temporadas, protagonico, sueldo) values ('Solange Lackington', 2, true, 70);
insert into reparto_soltera_otra_vez (nombre, temporadas, protagonico, sueldo) values ('Ignacio Garmendia', 2, true, 70);
insert into reparto_soltera_otra_vez (nombre, temporadas, protagonico, sueldo) values ('Julio Gonz�lez', 3, true, 75);
insert into reparto_soltera_otra_vez (nombre, temporadas, protagonico, sueldo) values ('Antonella Orsini', 3, true, 70);
insert into reparto_soltera_otra_vez (nombre, temporadas, protagonico, sueldo) values ('Tamara Acosta', 1, false, 60);
insert into reparto_soltera_otra_vez (nombre, temporadas, protagonico, sueldo) values ('Silvia Santelices', 1, false, 55);
insert into reparto_soltera_otra_vez (nombre, temporadas, protagonico, sueldo) values ('Alejandro Trejo', 1, false, 55);
insert into reparto_soltera_otra_vez (nombre, temporadas, protagonico, sueldo) values ('Grimanesa Jim�nez', 1, false, 60);


-------- Crear tabla papi ricky:
DROP TABLE IF EXISTS reparto_papi_ricky;
CREATE TABLE reparto_papi_ricky
(
    nombre character varying(255) NOT NULL,
    capitulos integer,
    protagonico boolean,
    sueldo integer,
    PRIMARY KEY (nombre)
);


-------- Cargar datos papi ricky:
insert into reparto_papi_ricky (nombre, capitulos, protagonico, sueldo) values ('Jorge Zabaleta', 135, true, 100);
insert into reparto_papi_ricky (nombre, capitulos, protagonico, sueldo) values ('Bel�n Soto', 135, true, 100);
insert into reparto_papi_ricky (nombre, capitulos, protagonico, sueldo) values ('Tamara Acosta', 135, true, 100);
insert into reparto_papi_ricky (nombre, capitulos, protagonico, sueldo) values ('Mar�a Elena Swett', 135, true, 100);
insert into reparto_papi_ricky (nombre, capitulos, protagonico, sueldo) values ('Juan Falc�n', 135, true, 95);
insert into reparto_papi_ricky (nombre, capitulos, protagonico, sueldo) values ('Silvia Santelices', 135, true, 85);
insert into reparto_papi_ricky (nombre, capitulos, protagonico, sueldo) values ('Leonardo Perucci', 135, true, 85);
insert into reparto_papi_ricky (nombre, capitulos, protagonico, sueldo) values ('Teresita Reyes', 135, true, 80);
insert into reparto_papi_ricky (nombre, capitulos, protagonico, sueldo) values ('Luis Gnecco', 135, true, 75);
insert into reparto_papi_ricky (nombre, capitulos, protagonico, sueldo) values ('Alejandro Trejo', 135, true, 65);
insert into reparto_papi_ricky (nombre, capitulos, protagonico, sueldo) values ('Grimanesa Jim�nez', 135, true, 60);
insert into reparto_papi_ricky (nombre, capitulos, protagonico, sueldo) values ('Remigio Remedy', 135, true, 60);
insert into reparto_papi_ricky (nombre, capitulos, protagonico, sueldo) values ('Mar�a Paz Grandjean', 135, true, 55);
insert into reparto_papi_ricky (nombre, capitulos, protagonico, sueldo) values ('H�ctor Morales', 135, true, 50);
insert into reparto_papi_ricky (nombre, capitulos, protagonico, sueldo) values ('C�sar Caillet', 135, true, 40);
insert into reparto_papi_ricky (nombre, capitulos, protagonico, sueldo) values ('Jos� Tom�s Guzm�n', 135, true, 25);
insert into reparto_papi_ricky (nombre, capitulos, protagonico, sueldo) values ('Manuel Aguirre', 135, true, 30);



---------- Confirmar que las tablas esten cargadas:
SELECT * FROM reparto_soltera_otra_vez;
SELECT * FROM reparto_papi_ricky;





---------- Consultas ----------

------ 01. Crear una consulta para obtener todos los actores que participaron en ambas teleseries, el sueldo que obtuvieron en cada una y la suma de ambos sueldos, todo esto ordenado por el nombre del actor.


------ 01. Actores en ambas teleseries:
SELECT s.nombre,
       s.sueldo AS sueldo_soltera,
       p.sueldo AS sueldo_papi,
       (s.sueldo + p.sueldo) AS sueldo_sumado
FROM reparto_soltera_otra_vez s
INNER JOIN reparto_papi_ricky p
ON s.nombre = p.nombre
ORDER BY s.nombre;




----- 02. Crear una consulta para obtener todos los actores que participaron exclusivamente en soltera otra vez, con un sueldo mayor a 90.

----- 02. Actores solo en Soltera Otra Vez con sueldo > 90:
SELECT s.nombre, s.sueldo
FROM reparto_soltera_otra_vez s
LEFT JOIN reparto_papi_ricky p
ON s.nombre = p.nombre
WHERE p.nombre IS NULL AND s.sueldo > 90;




----- 03. Crear una consulta para obtener solo los actores con sueldo inferior a 85 que actuaron en cualquiera de las dos teleseries, pero no en las dos.

----- 03. Actores con sueldo < 85 en una sola teleserie:
SELECT nombre, sueldo
FROM (
    SELECT s.nombre, s.sueldo
    FROM reparto_soltera_otra_vez s
    LEFT JOIN reparto_papi_ricky p ON s.nombre = p.nombre
    WHERE p.nombre IS NULL AND s.sueldo < 85
    UNION
    SELECT p.nombre, p.sueldo
    FROM reparto_papi_ricky p
    LEFT JOIN reparto_soltera_otra_vez s ON p.nombre = s.nombre
    WHERE s.nombre IS NULL AND p.sueldo < 85
) AS actores_unicos;







-----------------------------------------------------
-------- PARTE 02: MODELO ENTIDAD RELACIÓN ----------
-----------------------------------------------------

---- 00. Borramos las tablas anteriores para insertar las nuevas:
DROP TABLE IF EXISTS reparto_soltera_otra_vez;
DROP TABLE IF EXISTS reparto_papi_ricky;

---- Y/Ó:
TRUNCATE TABLE reparto_actores RESTART IDENTITY; 
TRUNCATE TABLE actores RESTART IDENTITY;
TRUNCATE TABLE teleseries RESTART IDENTITY;



---- 01. Completar el diagrama. (DIAGRAMA EN LA CARPETA IMG*) 



---- 02. Crear los scripts de creación de tablas, campos y llaves necesarias. Para poblar las tablas, incluya inserts de los mismos datos del ejercicio anterior adaptados a este nuevo sistema mejorado.

---- 02. Scripts nuevos para crear tablas y registrar nuevos datos:

--- Insert teleseries:
INSERT INTO teleseries (nombre, temporadas, capitulos)
VALUES ('Soltera Otra Vez', 3, NULL),
       ('Papi Ricky', NULL, 135);
	   
--- Insert actores con su sueldo:
INSERT INTO actores (nombre, sueldo)
VALUES 
('Paz Bascuñán', 100),
('Pablo Macaya', 100),
('Cristián Arriagada', 95),
('Josefina Montané', 90),
('Loreto Aravena', 95),
('Lorena Bosch', 90),
('Nicolás Poblete', 85),
('Héctor Morales', 80),
('Aranzazú Yankovic', 80),
('Luis Gnecco', 95),
('Catalina Guerra', 90),
('Solange Lackington', 70),
('Ignacio Garmendia', 70),
('Julio González', 75),
('Antonella Orsini', 70),
('Tamara Acosta', 60),
('Silvia Santelices', 55),
('Alejandro Trejo', 55),
('Grimanesa Jiménez', 60),
('Jorge Zabaleta', 100),
('Belén Soto', 100),
('María Elena Swett', 100),
('Juan Falcón', 95),
('Leonardo Perucci', 85),
('Teresita Reyes', 80),
('Remigio Remedy', 60),
('María Paz Grandjean', 55),
('César Caillet', 40),
('José Tomás Guzmán', 25),
('Manuel Aguirre', 30);

--- Insert vinculacion actores y teleseries y si fue protagonista o no.

-- Soltera Otra Vez
INSERT INTO reparto_actores (id_actor, id_teleserie, protagonico)
VALUES 
(1, 1, TRUE),  -- Paz Bascuñán
(2, 1, TRUE),  -- Pablo Macaya
(3, 1, TRUE),  -- Cristián Arriagada
(4, 1, TRUE),  -- Josefina Montané
(5, 1, TRUE),  -- Loreto Aravena
(6, 1, TRUE),  -- Lorena Bosch
(7, 1, TRUE),  -- Nicolás Poblete
(8, 1, TRUE),  -- Héctor Morales
(9, 1, TRUE),  -- Aranzazú Yankovic
(10, 1, TRUE), -- Luis Gnecco
(11, 1, TRUE), -- Catalina Guerra
(12, 1, TRUE), -- Solange Lackington
(13, 1, TRUE), -- Ignacio Garmendia
(14, 1, TRUE), -- Julio González
(15, 1, TRUE), -- Antonella Orsini
(16, 1, FALSE),-- Tamara Acosta
(17, 1, FALSE),-- Silvia Santelices
(18, 1, FALSE),-- Alejandro Trejo
(19, 1, FALSE);-- Grimanesa Jiménez

-- Papi Ricky
INSERT INTO reparto_actores (id_actor, id_teleserie, protagonico)
VALUES 
(20, 2, TRUE), -- Jorge Zabaleta
(21, 2, TRUE), -- Belén Soto
(16, 2, TRUE), -- Tamara Acosta
(22, 2, TRUE), -- María Elena Swett
(23, 2, TRUE), -- Juan Falcón
(17, 2, TRUE), -- Silvia Santelices
(24, 2, TRUE), -- Leonardo Perucci
(25, 2, TRUE), -- Teresita Reyes
(10, 2, TRUE), -- Luis Gnecco
(18, 2, TRUE), -- Alejandro Trejo
(19, 2, TRUE), -- Grimanesa Jiménez
(26, 2, TRUE), -- Remigio Remedy
(27, 2, TRUE), -- María Paz Grandjean
(8, 2, TRUE),  -- Héctor Morales
(28, 2, TRUE), -- César Caillet
(29, 2, TRUE), -- José Tomás Guzmán
(30, 2, TRUE); -- Manuel Aguirre





---- 03. Crear una consulta que muestre todas las teleseries y todos los actores de reparto asociados. No incluya los actores de rol secundario.

---- 03. Mostrar todas las teleseries y sus actores de reparto (solo protagonistas):
SELECT t.nombre AS teleserie,
       a.nombre AS actor,
       a.sueldo
FROM reparto_actores r
INNER JOIN actores a ON r.id_actor = a.id_actor
INNER JOIN teleseries t ON r.id_teleserie = t.id_teleserie
WHERE r.protagonico = TRUE
ORDER BY t.nombre, a.nombre;






------Tuve un problema, se me duplicaron los actores, asi que voy a ver cuantas veces se repiten los actores:
SELECT a.nombre, COUNT(*) AS repeticiones
FROM reparto_actores r
INNER JOIN actores a ON r.id_actor = a.id_actor
GROUP BY a.nombre
HAVING COUNT(*) > 1;

------ Luego de esto borre los datos del completos de las tablas con TURNCATE ya que habia dejado la tabla anterior sin borrar y posteriormente volvi a cargar los INSERTS de las tablas nuevas hice la ultima consulta numero 03 del encargo y me pudieron dar los resultados esperados.