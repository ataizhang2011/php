/* ======================================================================================
1 - Crea una base de datos llamada biblioteca_2026_tu_nombre.
*/
DROP DATABASE IF EXISTS biblioteca_2026_Chao;
CREATE DATABASE IF NOT EXISTS biblioteca_2026_Chao;
USE biblioteca_2026_Chao;

/* ======================================================================================
2 – Añade la tabla all_books y realiza el insert de los datos.
*/


CREATE TABLE all_books (
    id_libro INT AUTO_INCREMENT PRIMARY KEY,
    nombre_libro VARCHAR(255) NOT NULL,
    nombre_autor VARCHAR(100) NOT NULL,
    apellido_autor VARCHAR(100) NOT NULL,
    coste_libro DECIMAL(5,2) NOT NULL,
    genero_libro ENUM('literatura', 'arte', 'historia') NOT NULL,
    anyo_libro YEAR NOT NULL,
    nombre_editorial VARCHAR(100) NOT NULL,
    ciudad_editorial VARCHAR(100) NOT NULL,
    pais_editorial VARCHAR(100) NOT NULL
);

# insertar los registros

INSERT INTO all_books
    (nombre_libro, nombre_autor, apellido_autor, coste_libro, genero_libro, anyo_libro, nombre_editorial, ciudad_editorial, pais_editorial)
VALUES
    -- == SECCIÓN: LITERATURA (Registros 1 - 40 / Ediciones modernas) ==
    ('Cien años de soledad', 'Gabriel', 'García Márquez', 24.95, 'literatura', 2015, 'Editorial Sudamericana', 'Buenos Aires', 'Argentina'),
    ('Don Quijote de la Mancha', 'Miguel', 'de Cervantes', 18.50, 'literatura', 2004, 'Alfaguara', 'Madrid', 'España'),
    ('La casa de los espíritus', 'Isabel', 'Allende', 22.90, 'literatura', 1982, 'Plaza & Janés', 'Barcelona', 'España'),
    ('Ficciones', 'Jorge Luis', 'Borges', 15.40, 'literatura', 1995, 'Alianza Editorial', 'Madrid', 'España'),
    ('Rayuela', 'Julio', 'Cortázar', 21.00, 'literatura', 2013, 'Editorial Sudamericana', 'Buenos Aires', 'Argentina'),
    ('Pedro Páramo', 'Juan', 'Rulfo', 12.80, 'literatura', 2005, 'Fondo de Cultura Económica', 'Ciudad de México', 'México'),
    ('La ciudad y los perros', 'Mario', 'Vargas Llosa', 19.99, 'literatura', 1997, 'Seix Barral', 'Barcelona', 'España'),
    ('Bodas de sangre', 'Federico', 'García Lorca', 11.50, 'literatura', 2008, 'Cátedra', 'Madrid', 'España'),
    ('La sombra del viento', 'Carlos', 'Ruiz Zafón', 23.50, 'literatura', 2001, 'Planeta', 'Barcelona', 'España'),
    ('El amor en los tiempos del cólera', 'Gabriel', 'García Márquez', 25.00, 'literatura', 1985, 'Penguin Random House', 'Bogotá', 'Colombia'),
    ('La tregua', 'Mario', 'Benedetti', 14.25, 'literatura', 2001, 'Seix Barral', 'Barcelona', 'España'),
    ('El túnel', 'Ernesto', 'Sábato', 13.90, 'literatura', 1996, 'Cátedra', 'Madrid', 'España'),
    ('Veinte poemas de amor y una canción desesperada', 'Pablo', 'Neruda', 10.50, 'literatura', 2010, 'Pehuén Editores', 'Santiago', 'Chile'),
    ('Crónica de una muerte anunciada', 'Gabriel', 'García Márquez', 16.80, 'literatura', 1981, 'Plaza & Janés', 'Barcelona', 'España'),
    ('La fiesta del Chivo', 'Mario', 'Vargas Llosa', 24.00, 'literatura', 2000, 'Alfaguara', 'Madrid', 'España'),
    ('La catedral del mar', 'Ildefonso', 'Falcones', 26.95, 'literatura', 2006, 'Grijalbo', 'Barcelona', 'España'),
    ('Los pasos perdidos', 'Alejo', 'Carpentier', 17.30, 'literatura', 2002, 'Alianza Editorial', 'Madrid', 'España'),
    ('Ensayo sobre la ceguera', 'José', 'Saramago', 21.90, 'literatura', 1995, 'Alfaguara', 'Madrid', 'España'),
    ('El laberinto de la soledad', 'Octavio', 'Paz', 15.60, 'literatura', 1993, 'Fondo de Cultura Económica', 'Ciudad de México', 'México'),
    ('Los detectives salvajes', 'Roberto', 'Bolaño', 29.99, 'literatura', 1998, 'Anagrama', 'Barcelona', 'España'),
    ('2666', 'Roberto', 'Bolaño', 35.50, 'literatura', 2004, 'Anagrama', 'Barcelona', 'España'),
    ('Como agua para chocolate', 'Laura', 'Esquivel', 16.50, 'literatura', 1989, 'Debolsillo', 'Barcelona', 'España'),
    ('El Aleph', 'Jorge Luis', 'Borges', 14.80, 'literatura', 1998, 'Alianza Editorial', 'Madrid', 'España'),
    ('La muerte de Artemio Cruz', 'Carlos', 'Fuentes', 18.20, 'literatura', 2008, 'Fondo de Cultura Económica', 'Ciudad de México', 'México'),
    ('Doña Bárbara', 'Rómulo', 'Gallegos', 13.40, 'literatura', 1991, 'Cátedra', 'Madrid', 'España'),
    ('Los ríos profundos', 'José María', 'Arguedas', 17.90, 'literatura', 2004, 'Alianza Editorial', 'Madrid', 'España'),
    ('El siglo de las luces', 'Alejo', 'Carpentier', 19.50, 'literatura', 1983, 'Seix Barral', 'Barcelona', 'España'),
    ('Sobre héroes y tumbas', 'Ernesto', 'Sábato', 22.00, 'literatura', 2009, 'Seix Barral', 'Barcelona', 'España'),
    ('Las lanzas coloradas', 'Arturo', 'Uslar Pietri', 15.00, 'literatura', 1984, 'Alianza Editorial', 'Madrid', 'España'),
    ('Abaddón el exterminador', 'Ernesto', 'Sábato', 20.40, 'literatura', 1991, 'Seix Barral', 'Barcelona', 'España'),
    ('La colmena', 'Camilo José', 'Cela', 16.90, 'literatura', 2006, 'Castalia', 'Madrid', 'España'),
    ('La familia de Pascual Duarte', 'Camilo José', 'Cela', 14.50, 'literatura', 1999, 'Destino', 'Barcelona', 'España'),
    ('Platero y yo', 'Juan Ramón', 'Jiménez', 11.20, 'literatura', 2005, 'Alianza Editorial', 'Madrid', 'España'),
    ('San Manuel Bueno, mártir', 'Miguel', 'de Unamuno', 12.30, 'literatura', 2001, 'Cátedra', 'Madrid', 'España'),
    ('Niebla', 'Miguel', 'de Unamuno', 13.95, 'literatura', 2002, 'Espasa-Calpe', 'Madrid', 'España'),
    ('Rimas y Leyendas', 'Gustavo Adolfo', 'Bécquer', 10.90, 'literatura', 2004, 'Cátedra', 'Madrid', 'España'),
    ('Fortunata y Jacinta', 'Benito', 'Pérez Galdós', 25.80, 'literatura', 2006, 'Cátedra', 'Madrid', 'España'),
    ('Misericordia', 'Benito', 'Pérez Galdós', 15.20, 'literatura', 2011, 'Austral', 'Barcelona', 'España'),
    ('La Regenta', 'Leopoldo', 'Alas', 27.50, 'literatura', 2012, 'Debolsillo', 'Barcelona', 'España'),
    ('Los pazos de Ulloa', 'Emilia', 'Pardo Bazán', 18.10, 'literatura', 2009, 'Castalia', 'Madrid', 'España'),

    -- == SECCIÓN: ARTE (Registros 41 - 80 / Ediciones modernas) ==
    ('Vidas de los más excelentes pintores', 'Giorgio', 'Vasari', 85.00, 'arte', 1996, 'Cátedra', 'Madrid', 'España'),
    ('Tratado de la pintura', 'Leonardo', 'da Vinci', 45.60, 'arte', 2013, 'Akal', 'Madrid', 'España'),
    ('Historia de la belleza', 'Umberto', 'Eco', 54.90, 'arte', 2004, 'Lumen', 'Barcelona', 'España'),
    ('Historia de la fealdad', 'Umberto', 'Eco', 54.90, 'arte', 2007, 'Lumen', 'Barcelona', 'España'),
    ('Modos de ver', 'John', 'Berger', 19.95, 'arte', 2016, 'Gustavo Gili', 'Barcelona', 'España'),
    ('El camino del artista', 'Julia', 'Cameron', 22.00, 'arte', 1992, 'Aguilar', 'Madrid', 'España'),
    ('Punto y línea sobre el plano', 'Wassily', 'Kandinsky', 28.50, 'arte', 2003, 'Barral Editores', 'Barcelona', 'España'),
    ('De lo espiritual en el arte', 'Wassily', 'Kandinsky', 18.90, 'arte', 1989, 'Paidós', 'Barcelona', 'España'),
    ('Cartas a Theo', 'Vincent', 'van Gogh', 21.50, 'arte', 1992, 'Idea Books', 'Barcelona', 'España'),
    ('El arte como experiencia', 'John', 'Dewey', 38.00, 'arte', 2008, 'El Acantilado', 'Barcelona', 'España'),
    ('La idea de lo bello', 'Immanuel', 'Kant', 32.40, 'arte', 2012, 'Alianza Editorial', 'Madrid', 'España'),
    ('El cubismo y el arte abstracto', 'Alfred', 'Barr', 65.00, 'arte', 1986, 'MoMA', 'Nueva York', 'Estados Unidos'),
    ('Los elementos del diseño', 'Gyorgy', 'Kepes', 42.10, 'arte', 1994, 'Gustavo Gili', 'Barcelona', 'España'),
    ('Arte y percepción visual', 'Rudolf', 'Arnheim', 48.00, 'arte', 2002, 'Alianza Editorial', 'Madrid', 'España'),
    ('La transfiguración del lugar común', 'Arthur', 'Danto', 35.00, 'arte', 1981, 'Harvard University Press', 'Cambridge', 'Estados Unidos'),
    ('Después del fin del arte', 'Arthur', 'Danto', 39.50, 'arte', 1997, 'Paidós', 'Barcelona', 'España'),
    ('El sentido del orden', 'Ernst', 'Gombrich', 59.90, 'arte', 1999, 'Debate Madrid', 'Madrid', 'España'),
    ('La herencia de la pintura española', 'Diego', 'Angulo Íñiguez', 74.00, 'arte', 1985, 'Espasa-Calpe', 'Madrid', 'España'),
    ('Velázquez', 'José', 'Ortega y Gasset', 29.90, 'arte', 2000, 'Alianza Editorial', 'Madrid', 'España'),
    ('Goya y su mundo', 'Nigel', 'Glendinning', 46.50, 'arte', 1992, 'Alianza Editorial', 'Madrid', 'España'),
    ('El Prado y su historia', 'Alfonso', 'Pérez Sánchez', 88.00, 'arte', 1984, 'Museo del Prado', 'Madrid', 'España'),
    ('Diccionario de términos de arte', 'Guillermo', 'Fatás', 24.50, 'arte', 1993, 'Alianza Editorial', 'Madrid', 'España'),
    ('La arquitectura de la ciudad', 'Aldo', 'Rossi', 41.20, 'arte', 1995, 'Gustavo Gili', 'Barcelona', 'España'),
    ('Complejidad y contradicción en la arquitectura', 'Robert', 'Venturi', 36.80, 'arte', 1992, 'Gustavo Gili', 'Barcelona', 'España'),
    ('Saber ver la arquitectura', 'Bruno', 'Zevi', 29.95, 'arte', 1981, 'Apóstrofe', 'Barcelona', 'España'),
    ('Los siete libros de la arquitectura', 'Sebastiano', 'Serlio', 95.00, 'arte', 2000, 'Akal', 'Madrid', 'España'),
    ('Las vidas de los pintores flamencos', 'Carel', 'van Mander', 79.90, 'arte', 1995, 'Cátedra', 'Madrid', 'España'),
    ('El diseño industrial de la A a la Z', 'Charlotte', 'Fiell', 49.95, 'arte', 2000, 'Taschen', 'Colonia', 'Alemania'),
    ('Historia de la fotografía', 'Beaumont', 'Newhall', 58.00, 'arte', 2006, 'Gustavo Gili', 'Barcelona', 'España'),
    ('La cámara lúcida', 'Roland', 'Barthes', 19.50, 'arte', 1980, 'Paidós', 'Barcelona', 'España'),
    ('Sobre la fotografía', 'Susan', 'Sontag', 21.00, 'arte', 2006, 'AlfaguaraBCN', 'Barcelona', 'España'),
    ('El beso de Judas: Fotografía y verdad', 'Joan', 'Fontcuberta', 23.00, 'arte', 1997, 'Gustavo Gili', 'Barcelona', 'España'),
    ('El ojo fotográfico', 'Michael', 'Freeman', 28.00, 'arte', 2007, 'Blume', 'Barcelona', 'España'),
    ('La Bauhaus: Weimar, Dessau, Berlín', 'Hans', 'Wingler', 115.00, 'arte', 2005, 'Gustavo Gili', 'Barcelona', 'España'),
    ('Arte contemporáneo en España', 'Valeriano', 'Bozal', 68.50, 'arte', 1995, 'Siruela', 'Madrid', 'España'),
    ('La pintura moderna', 'Herbert', 'Read', 47.90, 'arte', 1994, 'Destino', 'Barcelona', 'España'),
    ('Pintura y realidad', 'Étienne', 'Gilson', 52.00, 'arte', 2000, 'Ediciones Encuentro', 'Madrid', 'España'),
    ('El espacio escultórico', 'Eduardo', 'Chillida', 105.00, 'arte', 1990, 'Museo Chillida Leku', 'Hernani', 'España'),
    ('La escultura del siglo XX', 'Carola', 'Giedion-Welcker', 89.90, 'arte', 1989, 'Alianza Editorial', 'Madrid', 'España'),
    ('Estética y teoría del arte', 'Theodor', 'Adorno', 44.50, 'arte', 1984, 'Taurus Madrid', 'Madrid', 'España'),

    -- == SECCIÓN: HISTORIA (Registros 81 - 120 / Ediciones modernas) ==
    ('Los nueve libros de la historia', 'Heródoto', 'de Halicarnaso', 35.00, 'historia', 2005, 'Gredos', 'Madrid', 'España'),
    ('Historia de la Guerra del Peloponeso', 'Tucídides', 'de Atenas', 38.50, 'historia', 2006, 'Gredos', 'Madrid', 'España'),
    ('Sapiens: De animales a dioses', 'Yuval Noah', 'Harari', 24.90, 'historia', 2011, 'Debate', 'Barcelona', 'España'),
    ('Homo Deus: Breve historia del mañana', 'Yuval Noah', 'Harari', 24.90, 'historia', 2015, 'Debate', 'Barcelona', 'España'),
    ('Armas, gérmenes y acero', 'Jared', 'Diamond', 29.00, 'historia', 1997, 'Debate', 'Barcelona', 'España'),
    ('Colapso: Cómo las sociedades eligen fracasar', 'Jared', 'Diamond', 29.50, 'historia', 2005, 'Debate', 'Barcelona', 'España'),
    ('Historia del siglo XX', 'Eric', 'Hobsbawm', 32.00, 'historia', 1994, 'Crítica', 'Barcelona', 'España'),
    ('La era de la revolución: 1789-1848', 'Eric', 'Hobsbawm', 28.00, 'historia', 1997, 'Crítica', 'Barcelona', 'España'),
    ('La era del capital: 1848-1875', 'Eric', 'Hobsbawm', 28.00, 'historia', 1998, 'Crítica', 'Barcelona', 'España'),
    ('La era del imperio: 1875-1914', 'Eric', 'Hobsbawm', 28.00, 'historia', 1987, 'Crítica', 'Barcelona', 'España'),
    ('Historia del Imperio Romano', 'Edward', 'Gibbon', 98.00, 'historia', 2012, 'Turner', 'Madrid', 'España'),
    ('La caída del Imperio Romano', 'Peter', 'Heather', 34.50, 'historia', 2005, 'Crítica', 'Barcelona', 'España'),
    ('Historia de España', 'Ramón', 'Menéndez Pidal', 120.00, 'historia', 1988, 'Espasa-Calpe', 'Madrid', 'España'),
    ('España: Un hecho histórico', 'Jaime', 'Vicens Vives', 26.00, 'historia', 1982, 'Ariel', 'Barcelona', 'España'),
    ('El Mediterráneo en el mundo de Felipe II', 'Fernand', 'Braudel', 85.50, 'historia', 2001, 'Fondo de Cultura Económica Madrid', 'Madrid', 'España'),
    ('La herencia de la Europa medieval', 'Jacques', 'Le Goff', 33.00, 'historia', 1989, 'Crítica', 'Barcelona', 'España'),
    ('El otoño de la Edad Media', 'Johan', 'Huizinga', 23.90, 'historia', 1996, 'Alianza Editorial', 'Madrid', 'España'),
    ('La Revolución Francesa', 'Albert', 'Soboul', 21.00, 'historia', 1984, 'Tecnos', 'Madrid', 'España'),
    ('La gran guerra patria', 'Antony', 'Beevor', 39.90, 'historia', 2012, 'Pasado & Presente', 'Barcelona', 'España'),
    ('Stalingrado', 'Antony', 'Beevor', 28.00, 'historia', 1998, 'Crítica', 'Barcelona', 'España'),
    ('La batalla de Creta', 'Antony', 'Beevor', 26.50, 'historia', 1991, 'Crítica', 'Barcelona', 'España'),
    ('La guerra civil española', 'Hugh', 'Thomas', 45.00, 'historia', 1995, 'Grijalbo', 'Barcelona', 'España'),
    ('Imperio: Cómo España se convirtió en potencia', 'Henry', 'Kamen', 31.90, 'historia', 2003, 'Planeta', 'Barcelona', 'España'),
    ('La inquisición española', 'Henry', 'Kamen', 27.50, 'historia', 2005, 'Crítica', 'Barcelona', 'España'),
    ('El siglo de oro español', 'John', 'Elliott', 36.00, 'historia', 1989, 'Crítica', 'Barcelona', 'España'),
    ('La España imperial: 1469-1716', 'John', 'Elliott', 29.90, 'historia', 1990, 'Vicens Vives', 'Barcelona', 'España'),
    ('Los reyes católicos', 'Joseph', 'Pérez', 25.00, 'historia', 1997, 'Nerea', 'San Sebastián', 'España'),
    ('Breve historia de la mentira neofascista', 'Federico', 'Finchelstein', 19.90, 'historia', 2020, 'Taurus', 'Buenos Aires', 'Argentina'),
    ('La crisis del siglo XVII', 'Trevor', 'Roper', 32.10, 'historia', 1983, 'Alianza Editorial', 'Madrid', 'España'),
    ('Historia social de la Inglaterra victoriana', 'Asa', 'Briggs', 38.00, 'historia', 1987, 'Alianza Editorial', 'Madrid', 'España'),
    ('El ascenso de Occidente', 'William', 'McNeill', 55.00, 'historia', 1991, 'Siglo XXI', 'Madrid', 'España'),
    ('Un mundo restaurado', 'Henry', 'Kissinger', 42.00, 'historia', 1993, 'Debate Madrid', 'Madrid', 'España'),
    ('Orden mundial', 'Henry', 'Kissinger', 28.90, 'historia', 2014, 'Debate', 'Barcelona', 'España'),
    ('Diplomacia', 'Henry', 'Kissinger', 49.90, 'historia', 1994, 'Tusquets', 'Barcelona', 'España'),
    ('Historia constitucional de España', 'Miguel', 'Artola', 45.00, 'historia', 1985, 'Alianza Editorial', 'Madrid', 'España'),
    ('La burguesía revolucionaria', 'Miguel', 'Artola', 31.50, 'historia', 1989, 'Alianza Editorial', 'Madrid', 'España'),
    ('El Antiguo Régimen y la Revolución', 'Alexis', 'de Tocqueville', 22.80, 'historia', 2005, 'Alianza Editorial', 'Madrid', 'España'),
    ('La democracia en América', 'Alexis', 'de Tocqueville', 35.00, 'historia', 2010, 'Akal', 'Madrid', 'España'),
    ('Historia de la Revolución Rusa', 'Leon', 'Trotsky', 44.00, 'historia', 2007, 'Veintisiete Letras', 'Madrid', 'España'),
    ('Postguerra: Una historia de Europa desde 1945', 'Tony', 'Judt', 59.00, 'historia', 2005, 'Taurus Madrid', 'Madrid', 'España');
  
/* ======================================================================================    
3 - Ahora debes desglosar la tabla all_books para obtener este resultado (pero no elimines all_books).
Hay que empezar por las tablas que no dependen de otras
*/
DROP TABLE IF EXISTS paises;
CREATE TABLE IF NOT EXISTS paises (
    id_pais INT AUTO_INCREMENT NOT NULL,
    nombre_pais VARCHAR(100) NOT NULL,
    PRIMARY KEY (id_pais)
);
INSERT INTO paises (nombre_pais)
SELECT DISTINCT pais_editorial 
FROM all_books;

DROP TABLE IF EXISTS ciudades;
CREATE TABLE IF NOT EXISTS ciudades (
    id_ciudad INT AUTO_INCREMENT NOT NULL,
    nombre_ciudad VARCHAR(100) NOT NULL,
    id_pais INT NOT NULL,
    PRIMARY KEY (id_ciudad),
    CONSTRAINT fk_ciudades_paises FOREIGN KEY (id_pais) REFERENCES paises (id_pais)
);

INSERT INTO ciudades (nombre_ciudad, id_pais)
SELECT DISTINCT ab.ciudad_editorial, p.id_pais
FROM all_books ab
JOIN paises p ON ab.pais_editorial = p.nombre_pais;

DROP TABLE IF EXISTS editoriales;
CREATE TABLE IF NOT EXISTS editoriales (
    id_editorial INT AUTO_INCREMENT NOT NULL,
    nombre_editorial VARCHAR(100) NOT NULL,
    id_ciudad INT NOT NULL, -- Mantiene la unión con la tabla ciudades
    PRIMARY KEY (id_editorial),
    CONSTRAINT fk_editoriales_ciudades FOREIGN KEY (id_ciudad) REFERENCES ciudades (id_ciudad)
);

INSERT INTO editoriales (nombre_editorial, id_ciudad)
SELECT DISTINCT ab.nombre_editorial, c.id_ciudad
FROM all_books ab
JOIN ciudades c ON ab.ciudad_editorial = c.nombre_ciudad;


DROP TABLE IF EXISTS autores;
CREATE TABLE IF NOT EXISTS autores (
    id_autor INT AUTO_INCREMENT NOT NULL,
    nombre_autor VARCHAR(100) NOT NULL,
    apellido_autor VARCHAR(100) NOT NULL,
    PRIMARY KEY (id_autor)
);

INSERT INTO autores (nombre_autor, apellido_autor)
SELECT DISTINCT nombre_autor, apellido_autor
FROM all_books;

DROP TABLE IF EXISTS libros;
CREATE TABLE IF NOT EXISTS libros (
    id_libro INT AUTO_INCREMENT NOT NULL,
    nombre_libro VARCHAR(255) NOT NULL,
    id_autor INT NOT NULL,
    coste_libro DECIMAL(5,2) NOT NULL,
    genero_libro ENUM('literatura', 'arte', 'historia') NOT NULL,
    anyo_libro YEAR NOT NULL,
    id_editorial INT NOT NULL,
    PRIMARY KEY (id_libro),
    CONSTRAINT fk_libros_autores FOREIGN KEY (id_autor) REFERENCES autores (id_autor),
    CONSTRAINT fk_libros_editoriales FOREIGN KEY (id_editorial) REFERENCES editoriales (id_editorial)
);

INSERT INTO libros (id_libro,nombre_libro,id_autor,coste_libro,genero_libro,anyo_libro,id_editorial)
SELECT DISTINCT ab.id_libro,ab.nombre_libro, au.id_autor,ab.coste_libro,ab.genero_libro,ab.anyo_libro,e.id_editorial
FROM all_books ab
JOIN autores au ON ab.nombre_autor = au.nombre_autor AND ab.apellido_autor = au.apellido_autor
JOIN editoriales e ON ab.nombre_editorial = e.nombre_editorial;

/* ======================================================================================    
4 - Modifica la tabla libros para añadir el campo stock_libros (de tipo entero y no nulo).
*/
ALTER TABLE libros
ADD COLUMN stock_libros INT NOT NULL;

/* ======================================================================================    
5 – Modifica el nombre del campo nombre_libro por titulo_libro.
*/
ALTER TABLE libros
RENAME COLUMN nombre_libro TO titulo_libro;

/* ======================================================================================    
6 - Actualiza el campo stock_libros con valores aleatorios entre 0 y 3.
*/    
UPDATE libros
SET stock_libros = FLOOR(RAND() * 4) ;

/* ======================================================================================    
7 -NUEVO: Incorpora la tabla libros2
*/ 
 
    
DROP TABLE IF EXISTS libros2;
CREATE TABLE libros2 (
  id_libro int NOT NULL AUTO_INCREMENT,
  titulo_libro varchar(255) NOT NULL,
  id_autor int DEFAULT NULL,
  coste_libro decimal(5,2) NOT NULL,
  genero_libro enum('literatura','arte','historia') NOT NULL,
  anyo_libro year NOT NULL,
  id_editorial int DEFAULT NULL,
  stock_libro int NOT NULL,
  PRIMARY KEY (id_libro)
);

INSERT INTO libros2 VALUES 
(1,'Cien años de soledad',1,24.95,'literatura',2015,1,3),
(2,'Don Quijote de la Mancha',2,18.50,'literatura',2004,2,3),
(3,'La casa de los espíritus',3,22.90,'literatura',1982,3,2),
(4,'Ficciones',4,15.40,'literatura',1995,4,3),
(5,'Rayuela',5,21.00,'literatura',2013,1,1),
(6,'Pedro Páramo',6,12.80,'literatura',2005,5,1),
(7,'La ciudad y los perros',7,19.99,'literatura',1997,6,3),
(8,'Bodas de sangre',8,11.50,'literatura',2008,7,1),
(9,'La sombra del viento',9,23.50,'literatura',2001,8,2),
(10,'El amor en los tiempos del cólera',1,25.00,'literatura',1985,9,2),
(11,'La tregua',10,14.25,'literatura',2001,6,1),
(12,'El túnel',11,13.90,'literatura',1996,7,2),
(13,'Veinte poemas de amor y una canción desesperada',12,10.50,'literatura',2010,10,1),
(14,'Crónica de una muerte anunciada',1,16.80,'literatura',1981,3,3),
(15,'La fiesta del Chivo',7,24.00,'literatura',2000,2,1),
(16,'La catedral del mar',13,26.95,'literatura',2006,11,0),
(17,'Los pasos perdidos',14,17.30,'literatura',2002,4,1),
(18,'Ensayo sobre la ceguera',15,21.90,'literatura',1995,2,3),
(19,'El laberinto de la soledad',16,15.60,'literatura',1993,5,2),
(20,'Los detectives salvajes',17,29.99,'literatura',1998,12,3),
(21,'2666',17,35.50,'literatura',2004,12,2),
(22,'Como agua para chocolate',18,16.50,'literatura',1989,13,0),
(23,'El Aleph',4,14.80,'literatura',1998,4,3),
(24,'La muerte de Artemio Cruz',19,18.20,'literatura',2008,5,2),
(25,'Doña Bárbara',20,13.40,'literatura',1991,7,0),
(26,'Los ríos profundos',21,17.90,'literatura',2004,4,1),
(27,'El siglo de las luces',14,19.50,'literatura',1983,6,3),
(28,'Sobre héroes y tumbas',11,22.00,'literatura',2009,6,0),
(29,'Las lanzas coloradas',22,15.00,'literatura',1984,4,3),
(30,'Abaddón el exterminador',11,20.40,'literatura',1991,6,1),
(31,'La colmena',23,16.90,'literatura',2006,14,1),
(32,'La familia de Pascual Duarte',23,14.50,'literatura',1999,15,3),
(33,'Platero y yo',24,11.20,'literatura',2005,4,1),
(34,'San Manuel Bueno, mártir',25,12.30,'literatura',2001,7,1),
(35,'Niebla',25,13.95,'literatura',2002,16,0),
(36,'Rimas y Leyendas',26,10.90,'literatura',2004,7,1),
(37,'Fortunata y Jacinta',27,25.80,'literatura',2006,7,2),
(38,'Misericordia',27,15.20,'literatura',2011,17,1),
(39,'La Regenta',28,27.50,'literatura',2012,13,1),
(40,'Los pazos de Ulloa',29,18.10,'literatura',2009,14,2),
(41,'Vidas de los más excelentes pintores',30,85.00,'arte',1996,7,2),
(42,'Tratado de la pintura',31,45.60,'arte',2013,18,3),
(43,'Historia de la belleza',32,54.90,'arte',2004,19,2),
(44,'Historia de la fealdad',32,54.90,'arte',2007,19,1),
(45,'Modos de ver',33,19.95,'arte',2016,20,0),
(46,'El camino del artista',34,22.00,'arte',1992,21,3),
(47,'Punto y línea sobre el plano',35,28.50,'arte',2003,22,3),
(48,'De lo espiritual en el arte',35,18.90,'arte',1989,23,3),
(49,'Cartas a Theo',36,21.50,'arte',1992,24,3),
(50,'El arte como experiencia',37,38.00,'arte',2008,25,3),
(51,'La idea de lo bello',38,32.40,'arte',2012,4,1),
(52,'El cubismo y el arte abstracto',39,65.00,'arte',1986,26,0),
(53,'Los elementos del diseño',40,42.10,'arte',1994,20,3),
(54,'Arte y percepción visual',41,48.00,'arte',2002,4,1),
(55,'La transfiguración del lugar común',42,35.00,'arte',1981,27,0),
(56,'Después del fin del arte',42,39.50,'arte',1997,23,0),
(57,'El sentido del orden',43,59.90,'arte',1999,28,0),
(58,'La herencia de la pintura española',44,74.00,'arte',1985,16,3),
(59,'Velázquez',45,29.90,'arte',2000,4,2),
(60,'Goya y su mundo',46,46.50,'arte',1992,4,0),
(61,'El Prado y su historia',47,88.00,'arte',1984,29,1),
(62,'Diccionario de términos de arte',48,24.50,'arte',1993,4,3),
(63,'La arquitectura de la ciudad',49,41.20,'arte',1995,20,1),
(64,'Complejidad y contradicción en la arquitectura',50,36.80,'arte',1992,20,0),
(65,'Saber ver la arquitectura',51,29.95,'arte',1981,30,0),
(66,'Los siete libros de la arquitectura',52,95.00,'arte',2000,18,3),
(67,'Las vidas de los pintores flamencos',53,79.90,'arte',1995,7,3),
(68,'El diseño industrial de la A a la Z',54,49.95,'arte',2000,31,2),
(69,'Historia de la fotografía',55,58.00,'arte',2006,20,0),
(70,'La cámara lúcida',56,19.50,'arte',1980,23,3),
(71,'Sobre la fotografía',57,21.00,'arte',2006,32,3),
(72,'El beso de Judas: Fotografía y verdad',58,23.00,'arte',1997,20,1),
(73,'El ojo fotográfico',59,28.00,'arte',2007,33,3),
(74,'La Bauhaus: Weimar, Dessau, Berlín',60,115.00,'arte',2005,20,0),
(75,'Arte contemporáneo en España',61,68.50,'arte',1995,34,0),
(76,'La pintura moderna',62,47.90,'arte',1994,15,1),
(77,'Pintura y realidad',63,52.00,'arte',2000,35,2),
(78,'El espacio escultórico',64,105.00,'arte',1990,36,1),
(79,'La escultura del siglo XX',65,89.90,'arte',1989,4,3),
(80,'Estética y teoría del arte',66,44.50,'arte',1984,37,3),
(81,'Los nueve libros de la historia',67,35.00,'historia',2005,38,2),
(82,'Historia de la Guerra del Peloponeso',68,38.50,'historia',2006,38,0),
(83,'Sapiens: De animales a dioses',69,24.90,'historia',2011,39,2),
(84,'Homo Deus: Breve historia del mañana',69,24.90,'historia',2015,39,1),
(85,'Armas, gérmenes y acero',70,29.00,'historia',1997,39,1),
(86,'Colapso: Cómo las sociedades eligen fracasar',70,29.50,'historia',2005,39,2),
(87,'Historia del siglo XX',71,32.00,'historia',1994,40,0),
(88,'La era de la revolución: 1789-1848',71,28.00,'historia',1997,40,3),
(89,'La era del capital: 1848-1875',71,28.00,'historia',1998,40,1),
(90,'La era del imperio: 1875-1914',71,28.00,'historia',1987,40,1),
(91,'Historia del Imperio Romano',72,98.00,'historia',2012,41,1),
(92,'La caída del Imperio Romano',73,34.50,'historia',2005,40,1),
(93,'Historia de España',74,120.00,'historia',1988,16,0),
(94,'España: Un hecho histórico',75,26.00,'historia',1982,42,1),
(95,'El Mediterráneo en el mundo de Felipe II',76,85.50,'historia',2001,43,0),
(96,'La herencia de la Europa medieval',77,33.00,'historia',1989,40,3),
(97,'El otoño de la Edad Media',78,23.90,'historia',1996,4,2),
(98,'La Revolución Francesa',79,21.00,'historia',1984,44,3),
(99,'La gran guerra patria',80,39.90,'historia',2012,45,0),
(100,'Stalingrado',80,28.00,'historia',1998,40,2),
(101,'La batalla de Creta',80,26.50,'historia',1991,40,3),
(102,'La guerra civil española',81,45.00,'historia',1995,11,3),
(103,'Imperio: Cómo España se convirtió en potencia',82,31.90,'historia',2003,8,3),
(104,'La inquisición española',82,27.50,'historia',2005,40,3),
(105,'El siglo de oro español',83,36.00,'historia',1989,40,3),
(106,'La España imperial: 1469-1716',83,29.90,'historia',1990,46,1),
(107,'Los reyes católicos',84,25.00,'historia',1997,47,0),
(108,'Breve historia de la mentira neofascista',85,19.90,'historia',2020,48,2),
(109,'La crisis del siglo XVII',86,32.10,'historia',1983,4,3),
(110,'Historia social de la Inglaterra victoriana',87,38.00,'historia',1987,4,0),
(111,'El ascenso de Occidente',88,55.00,'historia',1991,49,0),
(112,'Un mundo restaurado',89,42.00,'historia',1993,28,2),
(113,'Orden mundial',89,28.90,'historia',2014,39,1),
(114,'Diplomacia',89,49.90,'historia',1994,50,2),
(115,'Historia constitucional de España',90,45.00,'historia',1985,4,0),
(116,'La burguesía revolucionaria',90,31.50,'historia',1989,4,1),
(117,'El Antiguo Régimen y la Revolución',91,22.80,'historia',2005,4,3),
(118,'La democracia en América',91,35.00,'historia',2010,18,1),
(119,'Historia de la Revolución Rusa',92,44.00,'historia',2007,51,3),
(120,'Postguerra: Una historia de Europa desde 1945',93,59.00,'historia',2005,37,1);

/* ======================================================================================    
8 -NUEVO: Modifica los datos de la columna stock_libros de la tabla libros con los valores de stock_libros de la tabla libros2.
*/
UPDATE libros, libros2
SET libros.stock_libros = libros2.stock_libro
WHERE libros.titulo_libro = libros2.titulo_libro;
    
/* ======================================================================================    
9 - Crea la tabla usuarios con estos campos:
 id_usuario como clave primaria,
 nombre_usuario con tamaño máximo de 100 caracteres,
 apellido_usuario con tamaño máximo de 100 caracteres,
 carnet_usuario con tamaño máximo de 10 caracteres y único (no se puede repetir),
 idioma_materno (solo podrá ser catalán, castellano, otro), 
 fecha_inc que se creará automáticamente al añadir el usuario a la tabla 
 (este campo se refiere a la incorporación como usuario de la biblioteca)
*/   
CREATE TABLE IF NOT EXISTS usuarios (
	id_usuario INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
	nombre_usuario VARCHAR(100) NOT NULL,
    apellido_usuario VARCHAR(100) NOT NULL,
    carnet_usuario VARCHAR(10) UNIQUE,
    idioma_materno ENUM('catalán','castellano','otro') NOT NULL, 
	fecha_inc TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
    
/* ======================================================================================    
10 - Realiza el insert de la tabla usuarios.
*/ 
    
INSERT INTO usuarios (nombre_usuario, apellido_usuario, carnet_usuario, idioma_materno)
VALUES
    -- ==================== SECCIÓN MUJERES (50 registros) ====================
    ('Maria', 'García', '100300179', 'catalán'),
    ('Carmen', 'Fernández', '100300358', "castellano"),
    ('Ana', 'Martínez', '100300537', "castellano"),
    ('Isabel', 'Sánchez', '100300716', 'catalán'),
    ('Laura', 'Pérez', '100300895', "otro"),
    ('Cristina', 'Gómez', '100301074', "castellano"),
    ('Marta', 'López', '100301253', 'catalán'),
    ('Lucia', 'González', '100301432', 'catalán'),
    ('Sofia', 'Rodríguez', '100301611', 'catalán'),
    ('Elena', 'Martín', '100301790', "castellano"),
    ('Sara', 'Jiménez', '100301969', 'catalán'),
    ('Paula', 'Ruiz', '100302148', "castellano"),
    ('Raquel', 'Hernández', '100302327', 'catalán'),
    ('Silvia', 'Diaz', '100302506', 'catalán'),
    ('Patricia', 'Moreno', '100302685', "castellano"),
    ('Beatriz', 'Muñoz', '100302864', 'catalán'),
    ('Andrea', 'Álvarez', '100303043', 'catalán'),
    ('Irene', 'Romero', '100303222', "otro"),
    ('Teresa', 'Alonso', '100303401', "castellano"),
    ('Julia', 'Gutiérrez', '100303580', 'catalán'),
    ('Rosa', 'Navarro', '100303759', 'catalán'),
    ('Angela', 'Torres', '100303938', 'catalán'),
    ('Alicia', 'Domínguez', '100304117', "otro"),
    ('Yolanda', 'Vázquez', '100304296', "castellano"),
    ('Monica', 'Ramos', '100304475', 'catalán'),
    ('Pilar', 'Gil', '100304654', 'catalán'),
    ('Juana', 'Ramírez', '100304833', "castellano"),
    ('Mercedes', 'Serrano', '100305012', 'catalán'),
    ('Gloria', 'Blanco', '100305191', "castellano"),
    ('Alba', 'Molina', '100305370', "castellano"),
    ('Claudia', 'Morales', '100305549', 'catalán'),
    ('Natalia', 'Suárez', '100305728', 'catalán'),
    ('Ines', 'Ortega', '100305907', "otro"),
    ('Eva', 'Delgado', '100306086', "castellano"),
    ('Clara', 'Castro', '100306265', "castellano"),
    ('Marina', 'Ortiz', '100306444', 'catalán'),
    ('Victoria', 'Marín', '100306623', 'catalán'),
    ('Daniela', 'Sanz', '100306802', "castellano"),
    ('Estela', 'Núñez', '100306981', "castellano"),
    ('Veronica', 'Iglesias', '100307160', "otro"),
    ('Noelia', 'Castillo', '100307339', 'catalán'),
    ('Lorena', 'Garrido', '100307518', 'catalán'),
    ('Rocío', 'Santos', '100307697', "castellano"),
    ('Miriam', 'Guerrero', '100307876', 'catalán'),
    ('Olga', 'Lozano', '100308055', 'catalán'),
    ('Celia', 'Cano', '100308234', "otro"),
    ('Blanca', 'Prieto', '100308413', "castellano"),
    ('Alejandra', 'Méndez', '100308592', 'catalán'),
    ('Sonia', 'Cruz', '100308771', 'catalán'),
    ('Isabel', 'Herrera', '100308950', 'catalán'),

    -- ==================== SECCIÓN HOMBRES (50 registros) ====================
    ('Antonio', 'García', '100309129', 'catalán'),
    ('Jose', 'Fernández', '100309308', 'catalán'),
    ('Manuel', 'Martínez', '100309487', 'catalán'),
    ('Francisco', 'Sánchez', '100309666', "castellano"),
    ('David', 'Pérez', '100309845', "castellano"),
    ('Juan', 'Gómez', '100310024', "castellano"),
    ('Javier', 'López', '100310203', "castellano"),
    ('Daniel', 'González', '100310382', "otro"),
    ('Jose Antonio', 'Rodríguez', '100310561', 'catalán'),
    ('Carlos', 'Martín', '100310740', 'catalán'),
    ('Alejandro', 'Jiménez', '100310919', 'catalán'),
    ('Jesus', 'Ruiz', '100311098', "castellano"),
    ('Miguel', 'Hernández', '100311277', 'catalán'),
    ('Rafael', 'Diaz', '100311456', "otro"),
    ('Miguel Angel', 'Moreno', '100311635', 'catalán'),
    ('Pedro', 'Muñoz', '100311814', "castellano"),
    ('Angel', 'Álvarez', '100311993', 'catalán'),
    ('Pablo', 'Romero', '100312172', 'catalán'),
    ('Jose Manuel', 'Alonso', '100312351', "otro"),
    ('Fernando', 'Gutiérrez', '100312530', 'catalán'),
    ('Luis', 'Navarro', '100312709', 'catalán'),
    ('Jorge', 'Torres', '100312888', "castellano"),
    ('Alberto', 'Domínguez', '100313067', 'catalán'),
    ('Juan Carlos', 'Vázquez', '100313246', 'catalán'),
    ('Alvaro', 'Ramos', '100313425', 'catalán'),
    ('Adrian', 'Gil', '100313604', "otro"),
    ('Diego', 'Ramírez', '100313783', 'catalán'),
    ('Raul', 'Serrano', '100313962', "castellano"),
    ('Juan Antonio', 'Blanco', '100314141', 'catalán'),
    ('Ivan', 'Molina', '100314320', "castellano"),
    ('Enrique', 'Morales', '100314499', "otro"),
    ('Ruben', 'Suárez', '100314678', 'catalán'),
    ('Ramon', 'Ortega', '100314857', "otro"),
    ('Oscar', 'Delgado', '100315036', 'catalán'),
    ('Vicente', 'Castro', '100315215', 'catalán'),
    ('Andres', 'Ortiz', '100315394', 'catalán'),
    ('Joaquin', 'Marín', '100315573', 'catalán'),
    ('Santiago', 'Sanz', '100315752', "castellano"),
    ('Mario', 'Núñez', '100315931', "castellano"),
    ('Victor', 'Iglesias', '100316110', 'catalán'),
    ('Marcos', 'Castillo', '100316289', 'catalán'),
    ('Alfonso', 'Garrido', '100316468', 'catalán'),
    ('Jordi', 'Santos', '100316647', "otro"),
    ('Ricardo', 'Guerrero', '100316826', "castellano"),
    ('Salvador', 'Lozano', '100317005', "castellano"),
    ('Hugo', 'Cano', '100317184', "castellano"),
    ('Guillermo', 'Prieto', '100317363', 'catalán'),
    ('Gabriel', 'Méndez', '100317542', 'catalán'),
    ('Ignacio', 'Cruz', '100317721', 'catalán'),
    ('Gonzalo', 'Herrera', '100317900', "otro");
    
    
/* ======================================================================================    
11 - Crea la tabla prestados con estos campos:
 id_prestamo como clave primaria,
 id_usuario tipo entero y no nulo,
 id_libro tipo entero y no nulo,
fecha_prestamo tipo timestamp, que se creará automáticamente al añadir un préstamo a la tabla
fecha_devolucion tipo timestamp, que se creará automáticamente al devolver el libro (es decir, al actualizar la tabla).
*/   

CREATE TABLE IF NOT EXISTS prestados(
	id_prestamo INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
	id_usuario INT NOT NULL,
	id_libro INT NOT NULL,
	fecha_prestamo TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
	fecha_devolucion TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

/* ======================================================================================    
12 - Cambia el nombre de la tabla prestados a prestamos.
*/ 
ALTER TABLE prestados
RENAME TO prestamos; 

    
 /* ======================================================================================    
13 – Vincula las tablas usuarios con prestamos y prestamos con libros.
*/     
ALTER TABLE `prestamos`
  ADD CONSTRAINT `fk_prestamos_usuarios` FOREIGN KEY (`id_usuario`) REFERENCES `usuarios` (`id_usuario`),
  ADD CONSTRAINT `fk_prestamos_libros` FOREIGN KEY (`id_libro`) REFERENCES `libros` (`id_libro`);

    
/* ======================================================================================
14 – ¿Qué libros (título, nombre_autor, apellido_autor) se han editado en Argentina?
*/

SELECT l.titulo_libro as titulo, au.nombre_autor, au.apellido_autor
FROM libros l
INNER JOIN autores au ON l.id_autor = au.id_autor
INNER JOIN editoriales e ON l.id_editorial = e.id_editorial
INNER JOIN ciudades c ON e.id_ciudad = c.id_ciudad
INNER JOIN paises p ON c.id_pais = p.id_pais
WHERE p.nombre_pais = "Argentina";
    
/* ======================================================================================
15 - ¿Cuántos usuarios de la biblioteca tienen la “G”, la “J” o la “F” como inicial de su nombre?
*/

SELECT COUNT(*) AS total_usuarios
FROM usuarios u
WHERE u.nombre_usuario LIKE 'G%' 
   OR u.nombre_usuario LIKE 'J%' 
   OR u.nombre_usuario LIKE 'F%';

/* ======================================================================================
16 - NUEVO: ¿Cuántos libros tenemos editados en España que valgan más de 20€?
*/
SELECT COUNT(*) as mas20
FROM libros l
INNER JOIN autores au ON l.id_autor = au.id_autor
INNER JOIN editoriales e ON l.id_editorial = e.id_editorial
INNER JOIN ciudades c ON e.id_ciudad = c.id_ciudad
INNER JOIN paises p ON c.id_pais = p.id_pais
WHERE p.nombre_pais = "España"
AND l.coste_libro > 20;


/* ======================================================================================
17 - NUEVO: ¿Cuáles son?
*/
SELECT *
FROM libros l
INNER JOIN autores au ON l.id_autor = au.id_autor
INNER JOIN editoriales e ON l.id_editorial = e.id_editorial
INNER JOIN ciudades c ON e.id_ciudad = c.id_ciudad
INNER JOIN paises p ON c.id_pais = p.id_pais
WHERE p.nombre_pais = "España"
AND l.coste_libro > 20;

    
/* ======================================================================================
18 - ¿Cuáles son los porcentajes cada idioma materno de la tabla usuarios?
*/

DROP FUNCTION IF EXISTS porcentaje_idioma;
DELIMITER $$
CREATE FUNCTION porcentaje_idioma(p_idioma_materno VARCHAR(50))
	RETURNS DECIMAL(4, 2)
	DETERMINISTIC
BEGIN
    DECLARE total INT;
	DECLARE total_idioma INT;
	DECLARE resultado_porcentaje DECIMAL(4,2);
    
	SELECT COUNT(*) INTO total FROM usuarios;
    
	SELECT COUNT(*) INTO total_idioma FROM usuarios
	WHERE idioma_materno = p_idioma_materno; 

	IF total > 0 THEN
        SET resultado_porcentaje = (total_idioma / total) * 100;
    ELSE
        SET resultado_porcentaje = 0.00;
    END IF;
	
    RETURN resultado_porcentaje;
END $$
DELIMITER ;

SELECT porcentaje_idioma('catalán');
SELECT porcentaje_idioma('castellano');
SELECT porcentaje_idioma('otro');
    
/* ======================================================================================
19 – NUEVO: Prepara un trigger para tabla prestamos que impida el préstamo si :
Un usuario ya tiene dos libros prestados.
El libro no tiene stock.
El usuario ya tiene ese libro en préstamo.

 # para resolver esta parte podemos añadir una columna que nos informe del estado del préstamo (prestado, devuelto, perdido)
*/

ALTER TABLE prestamos
ADD COLUMN estado_prestamo ENUM('prestado','devuelto', 'perdido');

DROP TRIGGER IF EXISTS verificar_estado_prestamo;
DELIMITER %%
CREATE TRIGGER verificar_estado_prestamo
BEFORE INSERT ON prestamos
FOR EACH ROW
BEGIN
	DECLARE prestamos_user INT;
    DECLARE stock_book INT;
    DECLARE ya_tiene INT DEFAULT 0;
    
    SELECT COUNT(*)
    INTO prestamos_user
    FROM prestamos
    WHERE estado_prestamo = 'prestado'
		AND id_usuario = NEW.id_usuario;

    IF prestamos_user >= 2 THEN
		SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = "El usuario ya tiene dos libros prestados";
    END IF;
    
	SELECT stock_libros
    INTO stock_book
    FROM libros
    WHERE id_libro = NEW.id_libro;

    IF stock_book = 0 THEN
		SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = "El libro no tiene stock.";
    END IF;
    
    SELECT COUNT(*)
    INTO ya_tiene
    FROM prestamos
    WHERE id_libro = NEW.id_libro
		AND id_usuario = NEW.id_usuario
        AND estado_prestamo = 'prestado';

    IF ya_tiene > 0 THEN
		SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = "El usuario ya tiene ese libro en préstamo.";
    END IF;
    
	UPDATE libros
	SET stock_libros = stock_libros - 1
	WHERE id_libro = NEW.id_libro;
END %%
DELIMITER ;

/* ======================================================================================
20 – NUEVO: Modifica el trigger anterior para que actualice el stock con los préstamos realizados.
    Resuelto en trigger anterior
*/
    
    
    
/* ======================================================================================
21 – Prepara un procedimiento almacenado para añadir libros nuevos. 
Se va a introducir el título del libro, nombre y apellido del autor, 
género, año, precio, nombre de la editorial, ciudad de la editorial y país de la editorial. 
Si alguno de los campos no existe ya, el mismo procedimiento lo añadirá 
en la tabla correspondiente. Si todos coinciden significa que el libro ya figura en la tabla; 
en ese caso incrementará el stock.
Por ejemplo:

CALL nuevo_libro('Mirall trencat', 'Mercè', 'Rodoreda', 'literatura', '1983', 10.2, 2, 'Edicions 62', 'Barcelona', 'España');
CALL nuevo_libro('Los tres mosqueteros', 'Alexandre', 'Dumas', 'literatura', '2022', 15.85, 1,'Alianza Editorial', 'Madrid', 'España');
CALL nuevo_libro('Los tres mosqueteros', 'Alexandre', 'Dumas', 'literatura', '2022', 15.85,1, 'Alianza Editorial', 'Madrid', 'España');
CALL nuevo_libro('El impresionismo', 'Ingo', 'Walther', 'arte', '2006', 12.00, 2, 'Taschen', 'París', 'Francia');
*/

SELECT * FROM libros;
SELECT * FROM editoriales;
SELECT * FROM paises;
SELECT * FROM ciudades;
SELECT * FROM autores;

DROP PROCEDURE IF EXISTS nuevo_libro;
DELIMITER //
CREATE PROCEDURE nuevo_libro(
	IN p_titulo_libro VARCHAR(50),
	IN p_nombre_autor VARCHAR(50),
	IN p_apellido_autor VARCHAR(10),
	IN p_genero_libro VARCHAR(50),
	IN p_anyo_libro YEAR,
	IN p_precio_libro DECIMAL(5,2),
	IN p_stock_libros INT,
	IN p_nombre_editorial VARCHAR(50),
	IN p_ciudad_editorial VARCHAR(50),
	IN p_pais_editorial VARCHAR(50)
)
proc:BEGIN
    DECLARE p_id_pais INT;
	DECLARE p_id_ciudad INT;
    DECLARE p_id_autor INT;
	DECLARE p_id_editorial INT;

    INSERT IGNORE INTO paises (nombre_pais) VALUES (p_pais_editorial);

	SELECT id_pais INTO p_id_pais FROM paises WHERE nombre_pais = p_pais_editorial;
	INSERT IGNORE INTO ciudades (nombre_ciudad, id_pais) 
    VALUES (p_ciudad_editorial, p_id_pais);

    SELECT id_ciudad INTO p_id_ciudad FROM ciudades WHERE nombre_ciudad = p_ciudad_editorial AND id_pais =  p_id_pais LIMIT 1;
    INSERT IGNORE INTO editoriales(nombre_editorial,id_ciudad) VALUES
    (p_nombre_editorial,p_id_ciudad);
	
    SELECT id_editorial INTO p_id_editorial FROM editoriales 
    WHERE nombre_editorial = p_nombre_editorial AND id_ciudad = p_id_ciudad LIMIT 1;
    
    INSERT IGNORE INTO autores (nombre_autor, apellido_autor) 
    VALUES (p_nombre_autor,p_apellido_autor);
    
    SELECT id_autor INTO p_id_autor FROM autores 
    WHERE nombre_autor = p_nombre_autor AND apellido_autor = p_apellido_autor LIMIT 1;
    
    INSERT INTO libros (titulo_libro, id_autor, coste_libro,stock_libros,genero_libro,anyo_libro,id_editorial)
    VALUES (p_titulo_libro, p_id_autor,p_precio_libro,p_stock_libros,p_genero_libro,p_anyo_libro,p_id_editorial)
    ON DUPLICATE KEY UPDATE stock_libros = stock_libros + p_stock_libros;    
END //
DELIMITER;


/* ======================================================================================   
22 – NUEVO: Añade al menos 10 préstamos a la tabla libros:
•	El usuario con carnet 100300179 toma prestados los libros “La sombra del viento” y “El túnel”.
•	El usuario con carnet 100300358 toma prestados los libros “La sombra del viento” y “El Aleph”.
•	El usuario con carnet 100310740 toma prestados los libros “El siglo de las luces” y “El Aleph”.
•	El usuario con carnet 100300179 toma prestados los libros “Velázquez” y “La arquitectura de la ciudad”.
•	El usuario con carnet 100311456 toma prestados el libro “Sobre la fotografía”.
•	El usuario con carnet 100311814 toma prestados los libros “Sobre la fotografía” y “La pintura moderna”.
•	El usuario con carnet 100312172 toma prestados el libro “Historia del siglo XX”.
*/

DROP PROCEDURE IF EXISTS prestado_libro;
DELIMITER //
CREATE PROCEDURE prestado_libro(
	IN p_carnet_usuario VARCHAR(9),
	IN p_titulo_libro VARCHAR(50)
)
proc:BEGIN
    DECLARE p_id_usuario INT;
    DECLARE p_id_libro INT;
    DECLARE p_fecha_prestamo DATETIME DEFAULT current_timestamp;
    DECLARE p_stock_libro INT;
    
    SELECT id_usuario INTO p_id_usuario FROM usuarios WHERE carnet_usuario = p_carnet_usuario;
    SELECT id_libro INTO p_id_libro FROM libros WHERE titulo_libro = p_titulo_libro;
    
    INSERT INTO prestamos(id_usuario,id_libro,fecha_prestamo,estado_prestamo)VALUES
    (p_id_usuario,p_id_libro,p_fecha_prestamo,"prestado")
END //
DELIMITER;


/*
# No hagas esto porque fallará:
INSERT INTO prestamos(id_usuario,id_libro, estado) VALUES
((SELECT id_usuario FROM usuarios WHERE carnet_usuario = '100300179'), (SELECT id_libro FROM libros WHERE titulo_libro = 'La sombra del viento'), 'prestado')

INSERT INTO prestamos (id_usuario, id_libro, estado)
SELECT u.id_usuario, l.id_libro, 'prestado'
FROM usuarios u
JOIN libros l ON l.titulo_libro = 'Tratado de la pintura'
WHERE u.carnet_usuario = '100300179';
*/


# pruebas
/*
truncate table prestamos;
CALL prestar_libros('100300179', 'Cien años de soledad'); -- funciona
CALL prestar_libros('100300179', 'Cien años de soledad'); -- falla porque se activa el trigger (libro ya prestado al usuario)
CALL prestar_libros('100300175', 'Cien años de soledad'); -- falla porque el carnet es incorrecto
CALL prestar_libros('100300179', 'Doscientos años de soledad'); -- falla porque el titulo es incorrecto
*/

/* ======================================================================================  
23- Prepara un procedimiento almacenado para devolver libros, indicando carnet de biblioteca y titulo del libro. 
Muestra un mensaje si se produce un error (como que el usuario no tenga ese libro en préstamo).
*/

DROP PROCEDURE IF EXISTS devolver_libros;
DELIMITER //
CREATE PROCEDURE devolver_libros(
	IN p_carnet_usuario VARCHAR(9),
	IN p_titulo_libro VARCHAR(50)
)
proc:BEGIN
    DECLARE p_id_usuario INT;
    DECLARE p_id_libro INT;
    DECLARE p_fecha_prestamo DATETIME DEFAULT current_timestamp;
    DECLARE p_stock_libro INT;
    
    SELECT id_usuario INTO p_id_usuario FROM usuarios WHERE carnet_usuario = p_carnet_usuario;
    SELECT id_libro INTO p_id_libro FROM libros WHERE titulo_libro = p_titulo_libro;
    
    IF  p_id_usuario IS NOT NULL AND p_id_libro IS NOT NULL THEN
        UPDATE prestamos
	    SET estado_prestamo = "devuelto"
        WHERE id_libro = p_id_libro AND id_usuario = p_id_usuario;
	ELSE
        SELECT "Hay un error en nombre de libro o carnet de usuario";
	END IF;	
END //
DELIMITER;


-- CALL prestar_libros('100300179', 'Cien años de soledad');
-- CALL devolver_libros('100300179', 'Cien años de soledad');

/* ======================================================================================  
24 – Crea una función que indique cuántos prestamos ha realizado un usuario (incluyendo los libros devueltos) 
*/

DROP FUNCTION IF EXISTS cuantos_prestamos;
DELIMITER $$
CREATE FUNCTION cuantos_prestamos(p_id_usuario INT)
	RETURNS INT
	DETERMINISTIC
BEGIN
    DECLARE resultado_prestamos INT;
    
	SELECT COALESCE(COUNT(*), 0) INTO resultado_prestamos FROM prestamos
    WHERE id_usuario = p_id_usuario;

    RETURN resultado_prestamos;
END $$
DELIMITER ;
 
/* ======================================================================================  
23 – ¿Cuál es el libro más caro de la biblioteca? (Atención: puede haber más de uno con ese precio).
*/

SELECT nombre_libro 
FROM libros
WHERE coste_libro = (SELECT MAX(coste_libro) FROM libros);


/* ======================================================================================
24 - ¿Cuántos libros de historia tenemos que se hayan editado en 2025?
*/

SELECT COUNT(*)
FROM libros
WHERE genero_libro = 'historia' AND anyo_libro = 2025;


/* ======================================================================================
25 – ¿Cuál es el libro más caro de la biblioteca? (Atención: puede haber más de uno con ese precio).
*/

/* ======================================================================================
26 - ¿Cuántos libros de historia tenemos que se hayan editado en 2025?
*/

/* ======================================================================================
27 ¿De qué editorial se han realizado más prestamos?
*/

SELECT e.nombre_editorial
FROM editoriales e
INNER JOIN libros l ON e.id_editorial = l.id_editorial
INNER JOIN prestamos p ON l.id_libro = p.id_libro
GROUP BY e.id_editorial, e.nombre_editorial
HAVING COUNT(p.id_prestamo) = (
    SELECT COUNT(p2.id_prestamo)
    FROM editoriales e2
    INNER JOIN libros l2 ON e2.id_editorial = l2.id_editorial
    INNER JOIN prestamos p2 ON l2.id_libro = p2.id_libro
    GROUP BY e2.id_editorial
    ORDER BY COUNT(p2.id_prestamo) DESC
    LIMIT 1
);



/* ======================================================================================
28 – Nuestra biblioteca permite tener prestados los libros durante 30 días. 
Crea una función que muestre, para un préstamo, cuántos días quedan,
 o bien aparezca la cantidad en negativo si el usuario ha excedido el plazo.
*/

DROP FUNCTION IF EXISTS cuantotiempo_quedan;
DELIMITER $$
CREATE FUNCTION cuantotiempo_quedan(p_nombre_libro VARCHAR(50))
    RETURNS VARCHAR(100)
    NOT DETERMINISTIC
BEGIN
    DECLARE resultado INT;
    DECLARE p_fecha_prestamo DATETIME;
    
    SELECT p.fecha_prestamo INTO p_fecha_prestamo 
    FROM prestamos p
    INNER JOIN libros l ON p.id_libro = l.id_libro
    WHERE l.titulo_libro = p_nombre_libro 
    LIMIT 1;
    
	SET resultado = DATEDIFF(p_fecha_prestamo,NOW());
    
    IF resultado >= 0 THEN
		RETURN CONCAT('ya quedan ', resultado, ' dias');
    ELSE
        RETURN CONCAT('YA EXCEDIDO ', ABS(resultado), ' dias');
    END IF;
END $$
DELIMITER ;
 
SELECT * from prestamos;

/* ======================================================================================
27 - Crea una vista que muestre la información de todos los libros en préstamo actualmente
(excluyendo los ya devueltos, obviamente):
nombre y apellido del usuario como usuario,
fecha del préstamo,
título del libro como título,
nombre y apellidos del autor como autor,
precio del libro
nombre de la editorial,
año de edición,
ciudad de la editorial,
país de la editorial

*/
DROP VIEW IF EXISTS libros_prestado;
CREATE OR REPLACE VIEW libros_prestado AS 
SELECT
	CONCAT(u.nombre_usuario, ' ' , u.apellido_usuario) AS usuario,
    p.fecha_prestamo,
    l.titulo_libro AS titulo,
	CONCAT(au.nombre_autor, ' ', au.apellido_autor) AS autor,
	l.coste_libro,
    e.nombre_editorial,
	l.anyo_libro,
    c.nombre_ciudad,
    pa.nombre_pais

FROM libros l
JOIN autores au USING(id_autor)
JOIN editoriales e USING(id_editorial)
JOIN ciudades c USING(id_ciudad)
JOIN paises pa USING(id_pais)
JOIN prestamos p USING(id_libro)
JOIN usuarios u USING(id_usuario)

WHERE p.estado_prestamo = 'prestado';

/* ======================================================================================
28 – Modifica el trigger del ejercicio 17 para que al hacer un préstamo 
aparezca quien ha sido el usuario que lo ha hecho.
Para eso añade una columna a la tabla prestamos: mysql_user

*/

ALTER TABLE prestamos
ADD COLUMN mysql_user VARCHAR(50);

DROP TRIGGER IF EXISTS add_mysql_user;
DELIMITER %%
CREATE TRIGGER add_mysql_user
BEFORE INSERT ON prestamos
FOR EACH ROW
BEGIN
	DECLARE prestamos_user INT;
    DECLARE stock_book INT;
    DECLARE ya_tiene INT DEFAULT 0;
    
    SELECT COUNT(*)
    INTO prestamos_user
    FROM prestamos
    WHERE estado_prestamo = 'prestado'
		AND id_usuario = NEW.id_usuario;

    IF prestamos_user >= 2 THEN
		SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = "El usuario ya tiene dos libros prestados";
    END IF;
    
	SELECT stock_libros
    INTO stock_book
    FROM libros
    WHERE id_libro = NEW.id_libro;

    IF stock_book = 0 THEN
		SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = "El libro no tiene stock.";
    END IF;
    
    SELECT COUNT(*)
    INTO ya_tiene
    FROM prestamos
    WHERE id_libro = NEW.id_libro
		AND id_usuario = NEW.id_usuario
        AND estado_prestamo = 'prestado';

    IF ya_tiene > 0 THEN
		SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = "El usuario ya tiene ese libro en préstamo.";
    END IF;
    
	UPDATE libros
	SET stock_libros = stock_libros - 1
	WHERE id_libro = NEW.id_libro;
    
	SET NEW.mysql_user = USER();
    
END %%
DELIMITER ;


/*
# pruebas

*/