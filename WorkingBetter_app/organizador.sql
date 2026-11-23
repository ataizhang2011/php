SELECT * from usuarios;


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

INSERT INTO tareas(nombre_tarea,id_proyecto,id_tipo,id_usuario,id_estado)VALUES
('WorkingBetter_frontend',1,1,2),
('WorkingBetter_backend',1,2,2),
('WorkingBetter_deseñado',1,3,2),
('color_frontend',2,1,2),
('color_backend',2,2,2),
('color_deseñado',2,3,2);
