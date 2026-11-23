<?php
session_start();
require_once 'conexion.php';

// datos para header_main
$alias = $_SESSION['alias'];
$img_ruta = $_SESSION['img_ruta'];
$error_add = $_SESSION['error_add'] ?? '';
$tarea_existe = $_SESSION['tarea_existe'] ?? '';
$error_editar = $_SESSION['error_editar'] ?? '';


unset($_SESSION['error_add']);
unset($_SESSION['tarea_existe']);
unset($_SESSION['error_editar']);

require_once "selectdatos.php";

// Obtener id de tarea que quiere editar
if ($_SERVER['REQUEST_METHOD'] === "POST") {

    $id_editar = $_POST['id_tarea'];

    } else {
    $id_editar = $_SESSION['id_tarea'];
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
                        <?php include "ul_editar.php" ?>
                        <?php endforeach; ?>
                    </div>
                </div>
                <div id="backend_list" class="tarea_div">
                   <div class="list_title"><h3>Backend</h3><p><?= $todo_backend ?></p></div>
                   <div class="list_content"> 
                        <?php foreach ($tareas_backend as $tarea) : ?>
                        <?php include "ul_editar.php" ?>
                        <?php endforeach; ?>
                    </div>
                </div>
                <div id="design_list" class="tarea_div">
                   <div class="list_title"><h3>Diseñado</h3><p><?= $todo_dise ?></p></div>
                   <div class="list_content">
                        <?php foreach ($tareas_dise as $tarea) : ?>
                        <?php include "ul_editar.php" ?>
                        <?php endforeach; ?>
                    </div>
                </div>
                <div id="foto_list" class="tarea_div">
                    <div class="list_title"><h3>Fotografia</h3><p><?= $todo_fotos ?></p></div>
                    <div class="list_content">
                        <?php foreach ($tareas_fotos as $tarea) : ?>
                        <?php include "ul_editar.php" ?>
                        <?php endforeach; ?>
                    </div>
                </div>
                <div id="database_list" class="tarea_div">
                    <div class="list_title"><h3>Base de datos</h3><p><?= $todo_database ?></p></div>
                    <div class="list_content">
                        <?php foreach ($tareas_database as $tarea) : ?>
                        <?php include "ul_editar.php" ?>
                        <?php endforeach; ?>
                    </div>
                </div>
            </div>
            <nav id="menu_side">               
                <ul>
                    <span id="burger" onclick="muestraMenu()">&#9776;</span>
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