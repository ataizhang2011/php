-- EVALUACION PRACTICA FINAL UF1845 - MySQL

-- Cambia el nombre de este fichero por UF_1845_AP_TuNombre_TuAPellido.sql
-- ALUMNO : Pon aquí tu nombre y apellidos : Chao Zhang
-- FECHA : Pon aquí la fecha de hoy : 06-07-2026

/*
Los ejercicios se organizan en dos bloques, segun su dificultad.
Hay por tanto dos niveles de puntuacion: 0.40 y 0.60 puntos.
La resolucion de cada ejercicio se valora siguiendo este criterio:

* Ejercicio perfectamente resuelto o con algun error no relevante: 100%.
* Ejercicio bien planteado pero no resuelto, con algun error importante 
o varios errores leves, pero que no afecten a la comprension global del tema: 50%.
* Ejercicio no resuelto o con errores graves, que muestren falta grave de comprension
del tema : 0%.

NOTA IMPORTANTE #1: No debes 'hardcodear' los ids, es decir, introducirlos a mano después de mirar las tablas. 
Si los necesitas, han de ser el resultado de alguna consulta.

NOTA IMPORTANTE #2 : Debe entregarse solo este fichero sin comprimir,
de este modo :  UF_1845_AP_TuNombre_TuAPellido.sql

*/

/* EJERCICIO #1 : 0.40 puntos
Crea una base de datos llamada 'cine_tu_nombre'.
*/

DROP DATABASE IF EXISTS cine_chao;
CREATE DATABASE IF NOT EXISTS cine_chao;
USE cine_chao;

/* Añade las tablas siguientes a la base de datos 'cine_tu_nombre'.
*/
DROP TABLE IF EXISTS profesion;
CREATE TABLE IF NOT EXISTS profesion (
  id_profesion INT NOT NULL PRIMARY KEY AUTO_INCREMENT,
  profesion VARCHAR(25) NOT NULL
);

INSERT INTO profesion (id_profesion, profesion) VALUES
(1, 'dirigir'),
(2, 'actuar'),
(3, 'componer');

DROP TABLE IF EXISTS personas;
CREATE TABLE IF NOT EXISTS personas (
  id_persona INT NOT NULL PRIMARY KEY AUTO_INCREMENT,
  nombre VARCHAR(50) NOT NULL,
  apellido VARCHAR(50) NOT NULL,
  oscars INT NOT NULL,
  fecha_nacimiento VARCHAR(10) NOT NULL
) ;

INSERT INTO personas (id_persona, nombre, apellido, oscars, fecha_nacimiento) VALUES
(1, 'Katharine', 'Hepburn', 4, '1907'),
(2, 'James', 'Stewart', 2, '1908'),
(3, 'John', 'Ford', 4, '1894'),
(4, 'Cary', 'Grant', 1, '1908'),
(5, 'Henry', 'Fonda', 2, '1905'),
(6, 'Billy', 'Wilder', 6, '1906'),
(7, 'Marilyn', 'Monroe', 0, '1926'),
(8, 'Shirley', 'MacLaine', 1, '1934'),
(9, 'Alfred', 'Hitchcock', 0, '1899'),
(10, 'Nino', 'Rota', 1, '1911'),
(11, 'John', 'Barry', 4, '1923'),
(12, 'Sean', 'Connery', 2, '1920'),
(13, 'Ingrid', 'Bergman', 2, '1915'),
(14, 'Audrey', 'Hepburn', 1, '1929'),
(15, 'Grace', 'Kelly', 1, '1929'),
(16, 'Meryl', 'Streep', 3, '1949'),
(17, 'John', 'Williams', 6, '1992'),
(18, 'Arthur', 'Rubinstein', 1, '1787'),
(19, 'Clint', 'Eastwood', 4, '1990'),
(20, 'George', 'Clooney', 2, '1961');

DROP TABLE IF EXISTS profesion_personas;
CREATE TABLE IF NOT EXISTS profesion_personas (
id_profesion_personas INT NOT NULL PRIMARY KEY AUTO_INCREMENT,
id_perssona INT NOT NULL,
id_profesion INT NOT NULL
);

INSERT INTO profesion_personas(id_profesion_personas, id_perssona, id_profesion) VALUES
(1, 1, 2),
(2, 2, 2),
(3, 3, 1),
(4, 4, 2),
(5, 5, 2),
(6, 6, 1),
(7, 7, 2),
(8, 8, 2),
(9, 9, 1),
(10, 10, 3),
(11, 11, 3),
(12, 12, 2),
(13, 13, 2),
(14, 14, 2),
(15, 15, 2),
(16, 16, 2),
(17, 17, 3),
(18, 18, 3),
(19, 19, 1),
(20, 19, 2),
(21, 20, 2),
(22, 20, 2);

/* EJERCICIO #2 : 0.40 puntos
Modifica la columna 'id_perssona' de la tabla profesion_personas
para que se llame 'id_persona' y sea de tipo INT NOT NULL.
*/

ALTER TABLE profesion_personas
RENAME COLUMN id_perssona TO id_persona;


/* EJERCICIO #3 : 0.40 puntos
Crea una tabla llamada 'nacionalidad' con las siguientes columnas:
- id_nacionalidad : INT NOT NULL PRIMARY KEY AUTO_INCREMENT
- nacionalidad : VARCHAR(25) NOT NULL
*/
DROP TABLE IF EXISTS nacionalidad;
CREATE TABLE IF NOT EXISTS nacionalidad (
	id_nacionalidad INT NOT NULL PRIMARY KEY AUTO_INCREMENT,
	nacionalidad VARCHAR(25) NOT NULL
);
# añada algunos datos a tabla nacionalida 
INSERT INTO nacionalidad(id_nacionalidad,nacionalidad)VALUES
(1,'Italia'),
(2,'Reino Unido'),
(3,'USA'),
(4,'Alemania'),
(5,'Paise Bajo'),
(6,'Francia'),
(7,'Suecia'),
(8,'Sueco'),
(9,'Crotia'),
(10,'España'),
(11,'Portugal')
;



/* EJERCICIO #4 : 0.40 puntos
Crea las constraints necesarias entre todas las tablas.
*/
/*
ALTER TABLE profesion_personas
ADD CONSTRAINT fk_profesion_personas
FOREIGN KEY (id_persona)
REFERENCES personas(id_persona);

ALTER TABLE profesion_personas
ADD CONSTRAINT fk_profesion_personas_profesion
FOREIGN KEY (id_profesion)
REFERENCES profesion(id_profesion);

ALTER TABLE personas
ADD COLUMN id_nacionalidad INT;

ALTER TABLE personas
ADD CONSTRAINT fk_personas_nacionalidad
FOREIGN KEY (id_nacionalidad)REFERENCES nacionalidad(id_nacionalidad);

*/

ALTER TABLE personas
ADD COLUMN id_nacionalidad INT;

-- INSERT ALGUNOS datos de nacionalidad porque no hay datos en tabla personas
UPDATE personas
set id_nacionalidad = FLOOR((RAND() *10)) +1;


/* EJERCICIO #5 : 0.40 puntos
Modifica la nacionalidad de 'Nino' a 'Italia', 
de 'Alfred Hitchcock' a 'Reino Unido' 
y de 'Cary Grant' a 'Reino Unido'.
*/

UPDATE personas
SET id_nacionalidad = (SELECT id_nacionalidad FROM nacionalidad WHERE nacionalidad = 'Italia')
WHERE nombre = "Nino" AND apellido="Rota";

UPDATE personas
SET id_nacionalidad = (SELECT id_nacionalidad FROM nacionalidad WHERE nacionalidad = 'Reino Unido')
WHERE nombre = "Alfred" AND apellido="Hitchcock";

UPDATE personas
SET id_nacionalidad = (SELECT id_nacionalidad FROM nacionalidad WHERE nacionalidad = 'Reino Unido')
WHERE nombre = "Cary" AND apellido="Grant";

/* EJERCICIO #6 : 0.40 puntos
nombre y apellidos de la persona más joven que no ha ganado ningún premio.
*/

SELECT CONCAT(nombre, ' ', apellido) AS jovenesnopremio 
FROM personas 
WHERE fecha_nacimiento = (SELECT MAX(fecha_nacimiento) FROM personas WHERE oscars = 0);

/* EJERCICIO #7 : 0.40 puntos
Muestra nombre, apellido y nacionalidad, de las personas que tiene más de una profesión.
*/

SELECT p.nombre, p.apellido, n.nacionalidad 
FROM personas p
JOIN nacionalidad n ON p.id_nacionalidad = n.id_nacionalidad
JOIN profesion_personas pp ON p.id_persona = pp.id_persona
GROUP BY p.id_persona
HAVING COUNT(pp.id_profesion) > 1;

/*
EJERCICIO #8 : 0.40 puntos
La fecha de nacimiento de "John Williams" está mal, ya que debe ser 1932. Cámbiala.
*/

UPDATE personas
SET fecha_nacimiento = 1932
WHERE nombre = 'John' AND apellido = 'Williams';

/* EJERCICIO #9 : 0.40 puntos
Muestra el nombre, apellido y profesión de las personas que no son de nacionalidad 'Reino Unido' ni de 'USA'
*/
SELECT p.nombre, p.apellido, pr.profesion
FROM personas p
JOIN profesion_personas pp ON p.id_persona = pp.id_persona
JOIN profesion pr ON pr.id_profesion = pp.id_profesion
JOIN nacionalidad n ON p.id_nacionalidad = n.id_nacionalidad
WHERE nacionalidad != 'USA' AND nacionalidad != 'Reino Unido';

/*
EJERCICIO #10 : 0.40 puntos
Muestra solo los personajes nacidos en el siglo XIX (piensa entre qué años).
Debe aparecer : nombre y apellido juntos como 'personajes nacidos en el siglo XIX', la fecha de nacimiento y la nacionalidad
ordenados por profesión y nombre ascendente.
*/

SELECT CONCAT(p.nombre, ' ', p.apellido) AS personajes_nacidos_en_el_siglo_xix, 
    p.fecha_nacimiento, 
    n.nacionalidad
FROM personas p 
JOIN nacionalidad n ON p.id_nacionalidad = n.id_nacionalidad 
JOIN profesion_personas pp ON p.id_persona = pp.id_persona 
JOIN profesion pr ON pr.id_profesion = pp.id_profesion 
WHERE p.fecha_nacimiento BETWEEN 1800 AND 1899
ORDER BY pr.profesion ASC, p.nombre ASC;

/*
EJERCICIO #11 : 0.40 puntos
Personas dedicadas a la interpretación que únicamente han ganado un Óscar.
Ha de aparecer el nombre y el apellido combinados como 'actores que solo han ganado un oscar' y la nacionalidad
Ordenados por fecha de nacimiento de forma descendente.
*/

SELECT CONCAT(p.nombre, ' ' ,p.apellido) AS actores_que_solo_han_ganado_un_oscar, n.nacionalidad
FROM personas p
JOIN nacionalidad n ON p.id_nacionalidad = n.id_nacionalidad
WHERE p.oscars = 1
ORDER BY p.fecha_nacimiento DESC;


/*
EJERCICIO #12 : 0.40 puntos
¿Qué personas han ganado más óscars y cuántos han ganado?
Ha de aparecer el nombre y el apellido combinados como 'personajes con más oscars'
y el número de óscars como 'nº de oscar ganados'. Sólo estos, no las demás personas.
Ordenados por fecha de nacimiento de forma descendente.
*/

SELECT CONCAT(nombre, ' ' ,apellido) AS personajes_con_más_oscars, oscars as nº_de_oscar_ganados
FROM personas
WHERE oscars = (SELECT MAX(oscars) FROM personas)
ORDER BY fecha_nacimiento DESC;


/*
EJERCICIO #13 : 0.40 puntos
¿Cuántos compositores hay de cada nacionalidad?
La respuesta debe ser : 'Hay X compositores de nacionalidad Y' como 'Compositores por nacionalidad'
*/

SELECT 
    CONCAT('Hay ', COUNT(p.id_persona), ' compositores de nacionalidad ', n.nacionalidad) AS Compositores_por_nacionalidad
FROM personas p
JOIN nacionalidad n ON n.id_nacionalidad = p.id_nacionalidad
JOIN profesion_personas pp ON p.id_persona = pp.id_persona
JOIN profesion pr ON pp.id_profesion = pr.id_profesion
WHERE pr.profesion = 'componer'
GROUP BY n.id_nacionalidad, n.nacionalidad;

/*
EJERCICIO #14 : 0.40 puntos
Muestra que director que no ha ganado ningún Óscar es el que tiene la fecha de nacimiento más antigua.
Debe aparecer el nombre completo del director y su nacionalidad
*/

SELECT p.nombre,p.apellido,n.nacionalidad
FROM personas p
JOIN nacionalidad n ON p.id_nacionalidad = n.id_nacionalidad
JOIN profesion_personas pp ON p.id_persona = pp.id_persona
JOIN profesion pr ON pp.id_profesion = pr.id_profesion
WHERE pr.profesion = 'dirigir' AND p.oscars = 0
ORDER BY fecha_nacimiento ASC LIMIT 1;


/* EJERCICIO #15 : 0.40 puntos
Muestra todos los datos de las personas que han nacido entre 1920 y 1940 y que han ganado al menos un Óscar.
*/

SELECT * FROM personas
WHERE fecha_nacimiento BETWEEN 1920 AND 1940
AND oscars > 0;

/*
EJERCICIO #16 : 0.40 puntos
¿Cuántos óscars hay de cada profesión?

*/

SELECT COUNT(p.oscars),pr.profesion 
FROM personas p
JOIN profesion_personas pp ON p.id_persona = pp.id_persona
JOIN profesion pr ON pp.id_profesion = pr.id_profesion
GROUP BY pr.id_profesion,pr.profesion;

/*
EJERCICIO #17 : 0.60 puntos
Crea un procedimiento almacenado para añadir personajes a la base de datos.
Se llamará st_poblar_bd 
Los parámetros serán : nombre, apellido, profesion, nacionalidad, oscars y fecha de nacimiento

Pruébalo con estos ejemplos:
st_poblar_bd('Groucho', 'Marx', 'actuar', 'Estados Unidos', 1, 1980);
st_poblar_bd('Howard', 'Shore', 'componer', 'Estados Unidos', 1, 1946);

*/
DROP PROCEDURE IF EXISTS st_poblar_bd;
DELIMITER //
CREATE PROCEDURE st_poblar_bd(
    IN p_nombre VARCHAR(50), 
    IN p_apellido VARCHAR(50),
    IN p_profesion VARCHAR(50), 
    IN p_nacionalidad VARCHAR(50), 
    IN p_oscars INT,
    IN p_fecha_nacimiento YEAR
)
proc:BEGIN
    DECLARE v_id_nacionalidad INT;
    DECLARE v_id_profesion INT;
    DECLARE v_id_persona INT;

    SET v_id_nacionalidad = (
        SELECT id_nacionalidad 
        FROM nacionalidad
        WHERE nacionalidad = p_nacionalidad
        LIMIT 1
    );
    -- Si no existe, se inserta y se obtiene el nuevo ID
    IF v_id_nacionalidad IS NULL THEN
        INSERT INTO nacionalidad(nacionalidad) VALUES(p_nacionalidad);
        SET v_id_nacionalidad = LAST_INSERT_ID();
    END IF;
    
    -- 2. CONTROL DE PROFESIÓN
    SET v_id_profesion = (
        SELECT id_profesion 
        FROM profesion
        WHERE profesion = p_profesion
        LIMIT 1
    );
    IF v_id_profesion IS NULL THEN
        INSERT INTO profesion(profesion) VALUES(p_profesion);
        SET v_id_profesion = LAST_INSERT_ID();
    END IF;
    
    -- 3. CONTROL DE PERSONA
    SET v_id_persona = (
        SELECT id_persona 
        FROM personas
        WHERE nombre = p_nombre AND apellido = p_apellido
        LIMIT 1
    );
    IF v_id_persona IS NOT NULL THEN
        SELECT "Error: La persona ya se encuentra registrada" AS error;
        LEAVE proc;
    ELSE
        -- Insertamos incluyendo la relación de la nacionalidad encontrada o creada
        INSERT INTO personas(nombre, apellido, id_nacionalidad, oscars, fecha_nacimiento)
        VALUES (p_nombre, p_apellido, v_id_nacionalidad, p_oscars, p_fecha_nacimiento);
        
        SET v_id_persona = LAST_INSERT_ID();
    END IF;

    -- 4. INSERTAR RELACIÓN INTERMEDIA
    -- Vincula la persona con su profesión en la tabla pivote
    INSERT INTO profesion_personas(id_persona, id_profesion)
    VALUES (v_id_persona, v_id_profesion);

    SELECT "Registro completado con éxito" AS resultado;
END //
DELIMITER ;

call st_poblar_bd('Groucho', 'Marx', 'actuar', 'Estados Unidos', 1, 1980);
call st_poblar_bd('Howard', 'Shore', 'componer', 'Estados Unidos', 1, 1946);

/* EJERCICIO #18 : 0.60 puntos
Crea una función llamada personas_pais que reciba como parámetro un país 
y devuelva el número de personas de ese país.

Pruébala con estos ejemplos:
SELECT personas_pais('Italia');
SELECT personas_pais('España');
*/

DROP FUNCTION IF EXISTS personas_pais;
DELIMITER $$

CREATE FUNCTION personas_pais(p_nacionalidad VARCHAR(50))
	RETURNS VARCHAR(100)
	DETERMINISTIC
BEGIN
    DECLARE v_resultado INT;
    
    SELECT COUNT(p.id_persona) INTO v_resultado
    FROM personas p
    JOIN nacionalidad n ON p.id_nacionalidad = n.id_nacionalidad 
    WHERE n.nacionalidad = p_nacionalidad;

    RETURN CONCAT('hay ', v_resultado, ' personas en este pais');
END $$
DELIMITER ;

SELECT personas_pais('Italia');
SELECT personas_pais('España');

/* EJERCICIO #19 : 0.60 puntos
Crea un trigger que cada vez que se vaya a insertar un nuevo personaje 
con nacionalidad 'Estados Unidos' ponga 'USA' en su lugar.
*/




DROP TRIGGER IF EXISTS eeuu_usa;
DELIMITER %%

CREATE TRIGGER eeuu_usa
BEFORE INSERT ON personas
FOR EACH ROW
BEGIN
    DECLARE v_id_usa INT;
    
    -- 1. Se evalúa primero la condición para no hacer consultas innecesarias
	IF NEW.id_nacionalidad IS NOT NULL THEN
        -- 2. Buscamos el ID de 'USA' en la tabla de nacionalidades
        SELECT id_nacionalidad INTO v_id_usa
        FROM nacionalidad
        WHERE nacionalidad = 'USA'
        LIMIT 1;
    
	IF EXISTS (
            SELECT 1 
            FROM nacionalidad 
            WHERE id_nacionalidad = NEW.id_nacionalidad 
              AND nacionalidad = 'Estados Unidos'
        ) THEN
            -- 4. Si coincide, reasignamos el ID al de 'USA'
            SET NEW.id_nacionalidad = v_id_usa;
        END IF;
    END IF;
END %%
DELIMITER ;

call st_poblar_bd('Tom', 'Cruise', 'actuar', 'Estados Unidos', 1, 1980);

/* EJERCICIO #20 : 0.60 puntos
Crea un procedimiento almacenado que permita modificar la nacionalidad 
y la el año de nacimiento de una persona,
indicando el nombre, el apellido, el año y la nacionalidad nueva.
Se llamará st_modificar_nacionalidad.

Pruébalo con:
CALL st_modificar_nacionalidad('Sean', 'Connery', '1930', 'Reino Unido');
CALL st_modificar_nacionalidad('John', 'Barry', '1933', Reino Unido');
CALL st_modificar_nacionalidad('Arthur', 'Rubinstein', '1887', 'Polonia');
*/

DROP PROCEDURE IF EXISTS st_modificar_nacionalidad;
DELIMITER //
CREATE PROCEDURE st_modificar_nacionalidad(
    IN p_nombre VARCHAR(50), 
    IN p_apellido VARCHAR(50),
	IN p_fecha_nacimiento YEAR, 
    IN p_nacionalidad VARCHAR(50)
)
proc:BEGIN
    DECLARE v_id_nacionalidad INT;
    DECLARE v_id_persona INT;
    
    -- Obtener el ID de la nacionalidad o insertarla si no existe
    SELECT id_nacionalidad INTO v_id_nacionalidad
    FROM nacionalidad
    WHERE nacionalidad = p_nacionalidad
    LIMIT 1;
    
    IF v_id_nacionalidad IS NULL THEN
        INSERT INTO nacionalidad(nacionalidad) VALUES(p_nacionalidad);
        SET v_id_nacionalidad = LAST_INSERT_ID();
    END IF;
    
    -- Obtener el ID de la persona
    SELECT id_persona INTO v_id_persona
    FROM personas
    WHERE nombre = p_nombre AND apellido = p_apellido
    LIMIT 1;
    
    -- Validar que la persona exista
    IF v_id_persona IS NULL THEN
        SELECT 'Error: Persona no encontrada.' AS mensaje_error;
        LEAVE proc;
    ELSE
        -- CORRECCIÓN: Se agrega el WHERE para actualizar solo a esta persona específica
        UPDATE personas
        SET nombre = p_nombre,
            apellido = p_apellido,
            fecha_nacimiento = p_fecha_nacimiento,
            id_nacionalidad = v_id_nacionalidad
        WHERE id_persona = v_id_persona;
        
        SELECT 'Nacionalidad modificada exitosamente.' AS mensaje_exito;
    END IF;
END //
DELIMITER ;

/* EJERCICIO #21 : 0.00 puntos
Crea un usuario llamado 'cinefilo'@'localhost' que tenga acceso a la base de datos 'cine_tu_nombre',
pero solo para realizar consultas.
*/

CREATE USER IF NOT EXISTS 'cinefilo'@'localhost' 
IDENTIFIED BY 'admin12345';

GRANT EXECUTE ON cine_chao.* TO 'cinefilo'@'localhost';



















