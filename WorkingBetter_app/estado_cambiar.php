<?php
session_start();
require_once 'conexion.php';
$alias = $_SESSION['alias'];
$img_ruta = $_SESSION['img_ruta'];

if ($_SERVER['REQUEST_METHOD'] === "POST") {

    $id_estado = $_POST['id_estado'];
    $id_tarea = $_POST['id_tarea'];

    try {
        // 1. Definir la query
        $update_estado = 'UPDATE tareas SET id_estado = :id_estado WHERE id_tarea = :id_tarea';
        // 2. Preparar la respuesta
        $res_update = $pdo->prepare($update_estado);
        // 3. Realizar la petición
        $res_update->execute([
            ':id_estado' => $id_estado,
            ':id_tarea' => $id_tarea
        ]);
        // 4. Recuperar los datos de la consulta
        // $resultado_update = $respuesta_update->fetch();
   
    } catch (PDOException $err) {
        echo "Error -> " . $err->getMessage();
    }
    $pdo = null;
    $_SESSION['alias'] = $alias;
    $_SESSION['img_ruta'] = $img_ruta;
    header('Location: main.php');
}





