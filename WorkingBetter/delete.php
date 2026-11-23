<?php

session_start();
require_once 'conexion.php';

$sql_delete = 'DELETE FROM tareas WHERE id_tarea = :id';
$respuesta = $pdo->prepare($sql_delete);
$respuesta->execute([
    ':id' => $_POST['id_tarea']
]);

header('Location: main.php');
