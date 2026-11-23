<?php
session_start();
require_once 'conexion.php';

// datos para header_main
$alias = $_SESSION['alias'];
$img_ruta = $_SESSION['img_ruta'];
$error_add = $_SESSION['error_add'] ?? '';
$tarea_existe = $_SESSION['tarea_existe'] ?? '';

unset($_SESSION['error_add']);
unset($_SESSION['tarea_existe']);

if ($_SERVER['REQUEST_METHOD'] == "POST") {
$id_usuario = $_POST['id_usuario'];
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
                    WHERE tp.nombre_tipo = "frontend" AND u.id_usuario = :id';
$respond_frontend = $pdo->prepare($select_frontend);
$respond_frontend->execute([
    ':id' => $id_usuario
]);
$tareas_frontend = $respond_frontend->fetchAll();

$select_nfrontend = 'SELECT COUNT(*) FROM tareas t
                    NATURAL JOIN tipos tp 
                    NATURAL JOIN usuarios u  
                    WHERE tp.nombre_tipo = "frontend" AND u.id_usuario = :id';
$respond_nfrontend = $pdo->prepare($select_nfrontend);
$respond_nfrontend->execute([
    ':id' => $id_usuario
]);
$todo_front = $respond_nfrontend->fetch();
$todo_frontend = implode("",$todo_front);

// select tarea de backend
$select_backend = 'SELECT t.id_tarea,t.nombre_tarea,p.nombre_proyecto,t.descripcion_tarea,tp.nombre_tipo,t.id_estado,CONCAT(u.nombre_usuario," ",u.apellido_usuario)as assigned_to,u.alias_usuario,u.img_ruta,t.fecha_ini,t.fecha_actua,e.nombre_estado
                    FROM tareas t
                    NATURAL JOIN proyectos p
                    NATURAL JOIN usuarios u 
                    NATURAL JOIN estados e
                    NATURAL JOIN tipos tp
                    WHERE tp.nombre_tipo = "backend" AND u.id_usuario = :id';
$respond_backend = $pdo->prepare($select_backend);
$respond_backend->execute([
    ':id' => $id_usuario
]);
$tareas_backend = $respond_backend->fetchAll();

$select_nbackend = 'SELECT COUNT(*) FROM tareas t
                    NATURAL JOIN tipos tp 
                    NATURAL JOIN usuarios u  
                    WHERE tp.nombre_tipo = "backend" AND u.id_usuario = :id';
$respond_nbackend = $pdo->prepare($select_nbackend);
$respond_nbackend->execute([
    ':id' => $id_usuario
]);
$todo_back = $respond_nbackend->fetch();
$todo_backend = implode("",$todo_back);


// select tarea de deseñado
$select_dise = 'SELECT t.id_tarea,t.nombre_tarea,p.nombre_proyecto,t.descripcion_tarea,tp.nombre_tipo,t.id_estado,CONCAT(u.nombre_usuario," ",u.apellido_usuario)as assigned_to,u.alias_usuario,u.img_ruta,t.fecha_ini,t.fecha_actua,e.nombre_estado
                    FROM tareas t
                    NATURAL JOIN proyectos p
                    NATURAL JOIN usuarios u
                    NATURAL JOIN estados e
                    NATURAL JOIN tipos tp
                    WHERE tp.nombre_tipo = "diseñado" AND u.id_usuario = :id ';
$respond_dise = $pdo->prepare($select_dise);
$respond_dise->execute([
    ':id' => $id_usuario
]);
$tareas_dise = $respond_dise->fetchAll();

$select_ndise = 'SELECT COUNT(*) FROM tareas t
                    NATURAL JOIN tipos tp 
                    NATURAL JOIN usuarios u  
                    WHERE tp.nombre_tipo = "diseñado" AND u.id_usuario = :id';
$respond_ndise = $pdo->prepare($select_ndise);
$respond_ndise->execute([
    ':id' => $id_usuario
]);
$todo_disen = $respond_ndise->fetch();
$todo_dise = implode("",$todo_disen);

// select tarea de fotos
$select_fotos = 'SELECT t.id_tarea,t.nombre_tarea,p.nombre_proyecto,t.descripcion_tarea,tp.nombre_tipo,t.id_estado,CONCAT(u.nombre_usuario," ",u.apellido_usuario)as assigned_to,u.alias_usuario,u.img_ruta,t.fecha_ini,t.fecha_actua,e.nombre_estado
                    FROM tareas t
                    NATURAL JOIN proyectos p
                    NATURAL JOIN usuarios u
                    NATURAL JOIN estados e
                    NATURAL JOIN tipos tp
                    WHERE tp.nombre_tipo = "fotografia" AND u.id_usuario = :id';
$respond_fotos = $pdo->prepare($select_fotos);
$respond_fotos->execute([
    ':id' => $id_usuario
]);
$tareas_fotos = $respond_fotos->fetchAll();

$select_nfoto = 'SELECT COUNT(*) FROM tareas t
                    NATURAL JOIN tipos tp 
                    NATURAL JOIN usuarios u  
                    WHERE tp.nombre_tipo = "fotografia" AND u.id_usuario = :id';
$respond_nfoto = $pdo->prepare($select_nfoto);
$respond_nfoto->execute([
    ':id' => $id_usuario
]);
$todo_foto = $respond_nfoto->fetch();
$todo_fotos = implode("",$todo_foto);

$select_database = 'SELECT t.id_tarea,t.nombre_tarea,p.nombre_proyecto,t.descripcion_tarea,tp.nombre_tipo,t.id_estado,CONCAT(u.nombre_usuario," ",u.apellido_usuario)as assigned_to,u.alias_usuario,u.img_ruta,t.fecha_ini,t.fecha_actua,e.nombre_estado
                    FROM tareas t
                    NATURAL JOIN proyectos p
                    NATURAL JOIN usuarios u
                    NATURAL JOIN estados e
                    NATURAL JOIN tipos tp
                    WHERE tp.nombre_tipo = "database" AND u.id_usuario = :id';
$respond_database = $pdo->prepare($select_database);
$respond_database->execute([
    ':id' => $id_usuario
]);
$tareas_database = $respond_database->fetchAll();

$select_ndatabase  = 'SELECT COUNT(*) FROM tareas t
                    NATURAL JOIN tipos tp
                    NATURAL JOIN usuarios u  
                    WHERE tp.nombre_tipo = "database" AND u.id_usuario = :id';
$respond_ndatabase = $pdo->prepare($select_ndatabase);
$respond_ndatabase->execute([
    ':id' => $id_usuario
]);
$todo_ndata = $respond_ndatabase->fetch();
$todo_database = implode("",$todo_ndata);

// Obtener todos nombres de usuarios:
$select_usuarios = 'SELECT id_usuario,CONCAT(nombre_usuario," ",apellido_usuario) as usuario,img_ruta
                    FROM usuarios ';
$respond_usuarios = $pdo->prepare($select_usuarios);
$respond_usuarios->execute();
$usuarios = $respond_usuarios->fetchAll();

}
?>

<!DOCTYPE html>
<html lang="es">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>MainPage of WorkingBetter</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.13.1/font/bootstrap-icons.min.css">
    <link rel="stylesheet" href="css/style.css">
    <script src="js/menu.js" defer></script>
</head>

<body>
    <?php require_once "header_main.php" ?>
    <main>
        <div id="bienvenido">
    <?php require_once "div_add.php" ?>
            <div id="container_tareas">
                <div id="frontend_list" class="tarea_div">
                    <div class="list_title"><h3>Frontend</h3><p><?= $todo_frontend ?></p></div>
                    <div class="list_content">
                        <?php foreach ($tareas_frontend as $tarea) : ?>
                        <?php include "ul_main.php" ?>  
                        <?php endforeach; ?>
                    </div>
                </div>
                <div id="backend_list" class="tarea_div">
                   <div class="list_title"><h3>Backend</h3><p><?= $todo_backend ?></p></div>
                   <div class="list_content"> 
                        <?php foreach ($tareas_backend as $tarea) : ?>
                        <?php include "ul_main.php" ?> 
                        <?php endforeach; ?>
                    </div>
                </div>
                <div id="design_list" class="tarea_div">
                   <div class="list_title"><h3>Diseñado</h3><p><?= $todo_dise ?></p></div>
                   <div class="list_content">
                        <?php foreach ($tareas_dise as $tarea) : ?>
                        <?php include "ul_main.php" ?> 
                        <?php endforeach; ?>
                    </div>
                </div>
                <div id="foto_list" class="tarea_div">
                    <div class="list_title"><h3>Fotografia</h3><p><?= $todo_fotos ?></p></div>
                    <div class="list_content">
                        <?php foreach ($tareas_fotos as $tarea) : ?>
                        <?php include "ul_main.php" ?> 
                        <?php endforeach; ?>
                    </div>
                </div>
                <div id="database_list" class="tarea_div">
                    <div class="list_title"><h3>Base de datos</h3><p><?= $todo_database ?></p></div>
                    <div class="list_content">
                        <?php foreach ($tareas_database as $tarea) : ?>
                        <?php include "ul_main.php" ?> 
                        <?php endforeach; ?>
                    </div>
                </div>
            </div>
            <nav id="menu_side">               
                <ul>
                    <span id="burger" onclick="muestraMenu()">&#9776;</span>
                    <li class="img_li"><a href="main.php">&#8629;</a></li>
                    <?php foreach ($usuarios as $usuario) : ?>
                    <li class="img_li">
                        <form action="main_usuario.php" method="POST">
                            <input type="hidden" name="id_usuario" value="<?= $usuario['id_usuario'] ?>">
                            <button type="submit" class="btn"><img src="<?= $usuario['img_ruta'] ?>" alt="<?= $usuario['usuario'] ?>"></button>
                        </form>
                    </li>
                    <?php endforeach; ?>
                </ul>
            </nav>
        </div>
    </main>
    <?php require_once "footer.php" ?>