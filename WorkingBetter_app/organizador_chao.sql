# Crea una base de datos llamada 'organizador_tu_nombre':
DROP DATABASE IF EXISTS organizador_chao;
CREATE DATABASE IF NOT EXISTS organizador_chao;
USE organizador_chao;

# Crea un usuario llamado 'organizador_admin'@'localhost',
# que tenga con todos los privilegios,
# pero sólo para la base de datos indicada. Su contraseña será 'admin12345'.

CREATE USER IF NOT EXISTS 'organizador_admin'@'localhost'
IDENTIFIED BY 'admin12345';

GRANT ALL PRIVILEGES ON organizador_chao.* TO 'organizador_admin'@'localhost';

# Crea una conexión en Workbench para ese usuario y
# utlízala a partir de ahora.

/* 
Crea una tabla llamada usuarios, que incluirá inicialmente
los siguientes campos, todos ellos obligatorios :
id_usuario
nombre_usuario VARCHAR(50)
apellido_usuario VARCHAR(100)
email_usuario VARCHAR(100) UNIQUE
alias_usuario VARCHAR(10) UNIQUE
password VARCHAR(255) NOT NULL
creado_en TIMESTAMP DEFAULT CURRENT_TIMESTAMP
estado INT
*/
DROP TABLE IF EXISTS usuarios;
CREATE TABLE IF NOT EXISTS usuarios(
	id_usuario INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
	nombre_usuario VARCHAR(50) NOT NULL,
	apellido_usuario VARCHAR(100),
	email_usuario VARCHAR(100) UNIQUE,
	alias_usuario VARCHAR(10) UNIQUE,
	password_user VARCHAR(255) NOT NULL,
	creado_en TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
	estado INT,
    img_ruta VARCHAR(255)
);
/*
SELECT nombre_autor, apellido_autor FROM all_books
WHERE nombre_libro = '' or 1 = 1 -- ';
*/

# crear otros tables:proyectos,tipos,estados,tareas y insert algo datos

DROP TABLE IF EXISTS proyectos;
CREATE TABLE IF NOT EXISTS proyectos(
	id_proyecto INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
    nombre_proyecto VARCHAR(100) NOT NULL,
    descripcion_proyecto VARCHAR(300)
);

INSERT INTO proyectos(nombre_proyecto,descripcion_proyecto)VALUES
('workingbetter','un app para trabajarmos juntos mejor'),
('color','un app para practicar php');

DROP TABLE IF EXISTS tipos;
CREATE TABLE IF NOT EXISTS tipos(
	id_tipo INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
    nombre_tipo VARCHAR(100) NOT NULL
);
INSERT INTO tipos(nombre_tipo)VALUES
('frontend'),('backend'),('deseñado');

DROP TABLE IF EXISTS estados;
CREATE TABLE IF NOT EXISTS estados(
	id_estado INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
    nombre_estado VARCHAR(100) NOT NULL
);
INSERT INTO estados(nombre_estado)VALUES
('pendiente'),('en curso'),('finalizado');

DROP TABLE IF EXISTS tareas;
CREATE TABLE IF NOT EXISTS tareas(
	id_tarea INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
    nombre_tarea VARCHAR(100) NOT NULL,
    id_proyecto INT NOT NULL,
    id_tipo INT NOT NULL,
    id_usuario INT NOT NULL,
    fecha_ini TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    fecha_actua  TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    id_estado INT NOT NULL,
    CONSTRAINT fk_tareas_usuarios 
    FOREIGN KEY (id_usuario) REFERENCES usuarios(id_usuario),
    CONSTRAINT fk_tareas_proyectos 
    FOREIGN KEY (id_proyecto) REFERENCES proyectos(id_proyecto),
    CONSTRAINT fk_tareas_tipos 
    FOREIGN KEY (id_tipo) REFERENCES tipos(id_tipo),
	CONSTRAINT fk_tareas_estados 
    FOREIGN KEY (id_estado) REFERENCES estados(id_estado)
);

SELECT * FROM tareas;
SELECT * FROM proyectos;
SELECT * FROM tipos;
SELECT * FROM estados;
SELECT * FROM usuarios;

/*
SELECT t.nombre_tarea,p.nombre_proyecto,p.descripcion_proyecto,tp.nombre_tipo,CONCAT(u.nombre_usuario,' ',u.apellido_usuario)as Assigned_to,t.fecha_ini,t.fecha_actua,e.nombre_estado
FROM tareas t
NATURAL JOIN proyectos p
NATURAL JOIN tipos tp
NATURAL JOIN usuarios u
NATURAL JOIN estados e

SELECT nombre_estado FROM estados
WHERE nombre_estado != 'finalizado';
*/

