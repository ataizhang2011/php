<?php
session_start();
require_once 'conexion.php';

if ($_SERVER['REQUEST_METHOD'] === "POST") {

//Obtener los datos nuevos de tarea que va a editar

    $id_tarea = $_POST['id_tarea'];
    $proyecto = $_POST['proyecto'];
    $descripcion = $_POST['descripcion'];
    // $tipo = $_POST['tipo'];
    $estado = $_POST['estado'];
    $usuario = explode(" ",$_POST['usuario']);
    $nombre_usuario =  $usuario[0];
    $apellido_usuario =  $usuario[1];

// identify si los datos valido
if (empty($proyecto) || empty($descripcion) || empty($estado) || empty($usuario) ) {
    $_SESSION['error_editar'] = "el dato no valido";
    $_SESSION['id_tarea'] = $id_tarea;
    header('location: main_editar.php');
    exit();
}

// Obtener id_proyecto si el proyecto ya existe y update descripcion_proyecto; si no existe lo inert y obtene id nuevo
    $select_idpro = 'SELECT id_proyecto FROM proyectos WHERE nombre_proyecto = :proyecto ';
    $respuesta = $pdo->prepare($select_idpro);
    $respuesta->execute([
        ':proyecto' => $proyecto
    ]);
    $id_pro = $respuesta->fetch();

    if($id_proyecto){
        $id_proyecto = implode("",$id_pro);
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
        $select_idpronu = 'SELECT id_proyecto FROM proyectos WHERE nombre_proyecto = :proyecto';
        $respuesta = $pdo->prepare($select_idpronu);
        $respuesta->execute([
        ':proyecto' => $proyecto
        ]);
        $id_pronu = $respuesta->fetch();
        $id_proyecto = implode("",$id_pronu);
    }

 // select id_tipo
    // $select_idtipo = 'SELECT id_tipo FROM tipos WHERE nombre_tipo = :tipo';
    // $respuest = $pdo->prepare($select_idtipo);
    // $respuest->execute([
    //     ':tipo' => $tipo
    // ]);
    // $id_ti = $respuest->fetch();
    // $id_tipo = implode("",$id_ti);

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

// update los datos de tarea
    try {
        $update_tarea = 'UPDATE tareas 
                        SET descripcion_tarea = :descripcion, id_proyecto = :id_p, id_estado = :id_e ,id_usuario = :id_u 
                        WHERE id_tarea = :id';
        $respuesta_update = $pdo->prepare($update_tarea);
        $respuesta_update->execute([
            ':id' => $id_tarea,
            ':descripcion' => $descripcion,
            ':id_p' => $id_proyecto,
            ':id_e' => $id_estado,
            ':id_u' => $id_usuario
        ]);
    } catch (PDOException $error) {
        echo "Error -> " . $error->getMessage();
    }
    $pdo = null;
    header('Location: main.php');
}
