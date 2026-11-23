<?php
// Obtener los datos de tareas para muestrar:
$select_tareas = 'SELECT t.id_tarea,t.nombre_tarea,p.nombre_proyecto,t.descripcion_tarea,tp.nombre_tipo,t.id_estado,CONCAT(u.nombre_usuario," ",u.apellido_usuario)as assigned_to,u.alias_usuario,u.img_ruta,t.fecha_ini,t.fecha_actua,e.nombre_estado
                    FROM tareas t
                    NATURAL JOIN proyectos p
                    NATURAL JOIN tipos tp
                    NATURAL JOIN usuarios u
                    NATURAL JOIN estados e';
$respond_tareas = $pdo->prepare($select_tareas);
$respond_tareas->execute();
$datos_tareas = $respond_tareas->fetchAll();

// select tarea de frontend
$select_frontend = 'SELECT t.id_tarea,t.nombre_tarea,p.nombre_proyecto,t.descripcion_tarea,tp.nombre_tipo,t.id_estado,CONCAT(u.nombre_usuario," ",u.apellido_usuario)as assigned_to,u.alias_usuario,u.img_ruta,t.fecha_ini,t.fecha_actua,e.nombre_estado
                    FROM tareas t
                    NATURAL JOIN proyectos p
                    NATURAL JOIN usuarios u
                    NATURAL JOIN estados e
                    NATURAL JOIN tipos tp
                    WHERE tp.nombre_tipo = "frontend" ';
$respond_frontend = $pdo->prepare($select_frontend);
$respond_frontend->execute();
$tareas_frontend = $respond_frontend->fetchAll();

$select_nfrontend = 'SELECT COUNT(*) FROM tareas t
                    JOIN tipos tp ON tp.id_tipo = t.id_tipo
                    WHERE tp.nombre_tipo = "frontend" ';
$respond_nfrontend = $pdo->prepare($select_nfrontend);
$respond_nfrontend->execute();
$todo_front = $respond_nfrontend->fetch();
$todo_frontend = implode("",$todo_front);

// select tarea de backend
$select_backend = 'SELECT t.id_tarea,t.nombre_tarea,p.nombre_proyecto,t.descripcion_tarea,tp.nombre_tipo,t.id_estado,CONCAT(u.nombre_usuario," ",u.apellido_usuario)as assigned_to,u.alias_usuario,u.img_ruta,t.fecha_ini,t.fecha_actua,e.nombre_estado
                    FROM tareas t
                    NATURAL JOIN proyectos p
                    NATURAL JOIN usuarios u
                    NATURAL JOIN estados e
                    NATURAL JOIN tipos tp
                    WHERE tp.nombre_tipo = "backend" ';
$respond_backend = $pdo->prepare($select_backend);
$respond_backend->execute();
$tareas_backend = $respond_backend->fetchAll();

$select_nbackend = 'SELECT COUNT(*) FROM tareas t
                    NATURAL JOIN tipos tp
                    WHERE tp.nombre_tipo = "backend" ';
$respond_nbackend = $pdo->prepare($select_nbackend);
$respond_nbackend->execute();
$todo_back = $respond_nbackend->fetch();
$todo_backend = implode("",$todo_back);


// select tarea de deseñado
$select_dise = 'SELECT t.id_tarea,t.nombre_tarea,p.nombre_proyecto,t.descripcion_tarea,tp.nombre_tipo,t.id_estado,CONCAT(u.nombre_usuario," ",u.apellido_usuario)as assigned_to,u.alias_usuario,u.img_ruta,t.fecha_ini,t.fecha_actua,e.nombre_estado
                    FROM tareas t
                    NATURAL JOIN proyectos p
                    NATURAL JOIN usuarios u
                    NATURAL JOIN estados e
                    NATURAL JOIN tipos tp
                    WHERE tp.nombre_tipo = "diseñado" ';
$respond_dise = $pdo->prepare($select_dise);
$respond_dise->execute();
$tareas_dise = $respond_dise->fetchAll();

$select_ndise = 'SELECT COUNT(*) FROM tareas t
                    NATURAL JOIN tipos tp
                    WHERE tp.nombre_tipo = "diseñado" ';
$respond_ndise = $pdo->prepare($select_ndise);
$respond_ndise->execute();
$todo_disen = $respond_ndise->fetch();
$todo_dise = implode("",$todo_disen);

// select tarea de fotos
$select_fotos = 'SELECT t.id_tarea,t.nombre_tarea,p.nombre_proyecto,t.descripcion_tarea,tp.nombre_tipo,t.id_estado,CONCAT(u.nombre_usuario," ",u.apellido_usuario)as assigned_to,u.alias_usuario,u.img_ruta,t.fecha_ini,t.fecha_actua,e.nombre_estado
                    FROM tareas t
                    NATURAL JOIN proyectos p
                    NATURAL JOIN usuarios u
                    NATURAL JOIN estados e
                    NATURAL JOIN tipos tp
                    WHERE tp.nombre_tipo = "fotografia" ';
$respond_fotos = $pdo->prepare($select_fotos);
$respond_fotos->execute();
$tareas_fotos = $respond_fotos->fetchAll();

$select_nfoto = 'SELECT COUNT(*) FROM tareas t
                    NATURAL JOIN tipos tp
                    WHERE tp.nombre_tipo = "fotografia" ';
$respond_nfoto = $pdo->prepare($select_nfoto);
$respond_nfoto->execute();
$todo_foto = $respond_nfoto->fetch();
$todo_fotos = implode("",$todo_foto);

$select_database = 'SELECT t.id_tarea,t.nombre_tarea,p.nombre_proyecto,t.descripcion_tarea,tp.nombre_tipo,t.id_estado,CONCAT(u.nombre_usuario," ",u.apellido_usuario)as assigned_to,u.alias_usuario,u.img_ruta,t.fecha_ini,t.fecha_actua,e.nombre_estado
                    FROM tareas t
                    NATURAL JOIN proyectos p
                    NATURAL JOIN usuarios u
                    NATURAL JOIN estados e
                    NATURAL JOIN tipos tp
                    WHERE tp.nombre_tipo = "database" ';
$respond_database = $pdo->prepare($select_database);
$respond_database->execute();
$tareas_database = $respond_database->fetchAll();

$select_ndatabase  = 'SELECT COUNT(*) FROM tareas t
                    NATURAL JOIN tipos tp
                    WHERE tp.nombre_tipo = "database" ';
$respond_ndatabase = $pdo->prepare($select_ndatabase);
$respond_ndatabase->execute();
$todo_ndata = $respond_ndatabase->fetch();
$todo_database = implode("",$todo_ndata);

// Obtener todos nombres de usuarios:
$select_usuarios = 'SELECT id_usuario,CONCAT(nombre_usuario," ",apellido_usuario) as usuario,img_ruta
                    FROM usuarios ';
$respond_usuarios = $pdo->prepare($select_usuarios);
$respond_usuarios->execute();
$usuarios = $respond_usuarios->fetchAll();

// print_r($usuarios);
// exit();