<?php
session_start();
require_once 'conexion.php';

// datos para header_main
$alias = $_SESSION['alias'];
$img_ruta = $_SESSION['img_ruta'];

// Obtener los datos de tareas para muestrar:
$select_tareas = 'SELECT t.id_tarea,t.nombre_tarea,p.nombre_proyecto,p.descripcion_proyecto,tp.nombre_tipo,t.id_estado,CONCAT(u.nombre_usuario," ",u.apellido_usuario)as assigned_to,t.fecha_ini,t.fecha_actua,e.nombre_estado
                    FROM tareas t
                    NATURAL JOIN proyectos p
                    NATURAL JOIN tipos tp
                    NATURAL JOIN usuarios u
                    NATURAL JOIN estados e';
$respond_tareas = $pdo->prepare($select_tareas);
$respond_tareas->execute();
$datos_tareas = $respond_tareas->fetchAll();

?>

<!DOCTYPE html>
<html lang="es">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>MainPage of WorkingBetter</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.13.1/font/bootstrap-icons.min.css">
    <link rel="stylesheet" href="css/style.css">
</head>

<body>
    <?php require_once "header_main.php" ?>
    <main>
        <div id="bienvenido">
            <h3>Bienvenido a WorkingBetter</h3>
            <div id="tarea_lista">
                <table>
                    <thead>
                        <tr>
                            <th>ID</th>
                            <th>Tareas</th>
                            <th>Proyecto</th>
                            <th>Descripcion</th>
                            <th>Tipo</th>
                            <th>Assigned_to</th>
                            <th>Fecha_inicial</th>
                            <th>Fecha_actual</th>
                            <th>Estado</th>
                        </tr>
                    </thead>
                    <tbody>
                        <?php foreach ($datos_tareas as $tarea) : ?>
                            <tr>
                                <td><?= $tarea['id_tarea'] ?></td>
                                <td><?= $tarea['nombre_tarea'] ?></td>
                                <td><?= $tarea['nombre_proyecto'] ?></td>
                                <td><?= $tarea['descripcion_proyecto'] ?></td>
                                <td><?= $tarea['nombre_tipo'] ?></td>
                                <td><?= $tarea['assigned_to'] ?></td>
                                <td><?= $tarea['fecha_ini'] ?></td>
                                <td><?= $tarea['fecha_actua'] ?></td>
                                <td class="estado">
                                    <form action="estado_cambiar.php" method="POST">
                                        <input type="hidden" name="id_tarea" value="<?= $tarea['id_tarea'] ?>">
                                        <input list="id_estado" name="id_estado" placeholder="<?= $tarea['nombre_estado'] ?>"/>  
                                        <datalist id="id_estado">
                                                <option value="<?= $tarea['id_estado'] ?>"><?= $tarea['nombre_estado'] ?></option>
                                           <?php
                                                $estado_selected = $tarea['nombre_estado'];
                                                $select_estados = 'SELECT id_estado,nombre_estado FROM estados WHERE nombre_estado != :estado';
                                                $res_esta = $pdo->prepare($select_estados);
                                                $res_esta->execute([
                                                    ':estado' => $estado_selected
                                                ]);
                                                $estados_options = $res_esta->fetchAll(); 
                                                foreach ($estados_options as $estado): ?>
                                                <option value="<?= $estado['id_estado'] ?>"><?= $estado['nombre_estado'] ?></option>
                                                <?php endforeach; ?>
                                            </datalist>
                                        <button type="submit">Cambiar</button>
                                    </form>
                                </td>
                            </tr>
                        <?php endforeach;  ?>
                    </tbody>
                </table>
            </div>
        </div>
    </main>
    <?php require_once "footer.php" ?>