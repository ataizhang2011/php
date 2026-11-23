DROP DATABASE IF EXISTS  api_escuela;
CREATE DATABASE api_escuela;
USE api_escuela;

DROP USER IF EXISTS 'api_escuela'@'localhost';
CREATE USER 'api_escuela'@'localhost' IDENTIFIED BY '1234';
GRANT SELECT,INSERT,UPDATE,DELETE ON api_escuela.* TO 'api_escuela'@'localhost';

CREATE TABLE alumnos(
	id_alumno INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
    nombre_alumno VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL,
    creado_en TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE cursos(
	id_curso INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
    nombre_curso VARCHAR(50) NOT NULL,
    descripcion VARCHAR(100),
    creditos INT NOT NULL DEFAULT 6
);
CREATE TABLE matriculas(
	id_matricula INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
    id_alumno INT NOT NULL,
    id_curso INT NOT NULL,
    FOREIGN KEY(id_alumno) REFERENCES alumnos(id_alumno) ON DELETE CASCADE,
    FOREIGN KEY(id_curso) REFERENCES cursos(id_curso) ON DELETE CASCADE
);

INSERT INTO alumnos(nombre_alumno,email)VALUES
('Cristina Ruiz','cristina@gmail.com'),('Raul Smith','raul@gmail.com');
INSERT INTO cursos(nombre_curso,descripcion)VALUES('html','Maravilloso'),('Php','Genial');
INSERT INTO matriculas(id_alumno,id_curso)VALUES(1,1),(1,2),(2,1);

