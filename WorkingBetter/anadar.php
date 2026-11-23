<?php
session_start();
require_once 'conexion.php';

if ($_SERVER['REQUEST_METHOD'] === "POST") {
    // Si registro.php detecta que se le ha enviado algo por POST ,entra aquí
    $_SESSION['error_add'] = '';
    $_SESSION['tarea_existe'] = '';

    // SANEADO DE LOS DATOS RECIBIDOS
    $tarea = $_POST['tarea'];
    $proyecto = $_POST['proyecto'];
    $descripcion = $_POST['descripcion'];
    $tipo = $_POST['tipo'];
    $estado = $_POST['estado'];
    $usuario = explode(" ",$_POST['usuario']);
    $nombre_usuario =  $usuario[0];
    $apellido_usuario =  $usuario[1];

    if (empty($tarea) || empty($proyecto) || empty($descripcion) || empty($tipo) || empty($estado) || empty($usuario)) {
        $_SESSION['error_add'] = "no puede estar vacio";
    }
    // A ver si la tarea ya existe
    $select_tarea = 'SELECT nombre_tarea FROM tareas WHERE nombre_tarea = :tarea';
    $respuesta = $pdo->prepare($select_tarea);
    $respuesta->execute([
        ':tarea' => $tarea
    ]);
    $tarea_exist = $respuesta->fetch();

    // Si la tarea ya existe NO hacemos el insert
    if ($tarea_exist) {
        $_SESSION['tarea_existe'] = 'la tarea ya existe';
        header('Location: main.php');
        exit();
    } 
  

    // A ver si el proyecto ya existe
    $select_proyecto = 'SELECT nombre_proyecto FROM proyectos WHERE nombre_proyecto = :proyecto';
    $respuesta = $pdo->prepare($select_proyecto);
    $respuesta->execute([
        ':proyecto' => $proyecto
    ]);
    $proyecto_exist = $respuesta->fetch();

    // Si el proyecto no existe insert proyecto nuevo
    if ($proyecto_exist) {
    } else {
        try {
            $insert_pro = 'INSERT INTO proyectos(nombre_proyecto)VALUES
                (:proyecto)';
            $respuest = $pdo->prepare($insert_pro);
            $respuest->execute([
                ':proyecto' => $proyecto
            ]);
        } catch (PDOException $err) {
            echo "Error -> " . $err->getMessage();
        }
    } 

    //insert los datos de tarea nuevo
    // select id_proyecto
    $select_idpro = 'SELECT id_proyecto FROM proyectos WHERE nombre_proyecto = :proyecto';
    $resp = $pdo->prepare($select_idpro);
    $resp->execute([
        ':proyecto' => $proyecto
    ]);
    $id_pro = $resp->fetch();
    $id_proyecto = implode("",$id_pro);

    // select id_tipo
    $select_idtipo = 'SELECT id_tipo FROM tipos WHERE nombre_tipo = :tipo';
    $respuest = $pdo->prepare($select_idtipo);
    $respuest->execute([
        ':tipo' => $tipo
    ]);
    $id_ti = $respuest->fetch();
    $id_tipo = implode("",$id_ti);

    // select id_estado
    $select_idesta = 'SELECT id_estado FROM estados WHERE nombre_estado = :estado';
    $respuesta = $pdo->prepare($select_idesta);
    $respuesta->execute([
        ':estado' => $estado
    ]);
    $id_est = $respuesta->fetch();
    $id_estado = implode("",$id_est);

    // select id_usuario
    $select_idusua = 'SELECT id_usuario FROM usuarios WHERE nombre_usuario = :nombre AND apellido_usuario = :apellido ';
    $respues = $pdo->prepare($select_idusua);
    $respues->execute([
        ':nombre' => $nombre_usuario,
        ':apellido' => $apellido_usuario
    ]);
    $id_usua = $respues->fetch();
    $id_usuario = implode("",$id_usua);

    try {
        $insert_tarea = 'INSERT INTO tareas(nombre_tarea,descripcion_tarea,id_proyecto,id_tipo,id_usuario,id_estado)VALUES
             (:tarea, :descripcion, :id_p, :id_t, :id_u, :id_e)';
        $respue = $pdo->prepare($insert_tarea);
        $respue->execute([
            ':tarea' => $tarea,
            ':descripcion' => $descripcion,
            ':id_p' => $id_proyecto,
            ':id_t' => $id_tipo,
            ':id_e' => $id_estado,
            ':id_u' => $id_usuario
        ]);
    } catch (PDOException $error) {
        echo "Error -> " . $error->getMessage();
    }
    $pdo = null;
    header('Location: main.php');
}