explicate line by line please
<?php

// Configuracion para indicar que la salida de los datos será en formato JSON
header("Access-Control-Allow-Origin: *");
header('Content_Type: application/json; charset=UTF-8');
header('Access-Control-Allow-Methods: GET,POST,PUT,DELETE');
header('Access-Control-Allow-Headers: Content-Type, Access-Control-Allow-Headers, Authorization, X-Request-Width');

require_once '../connection.php';

$metodo = $_SERVER['REQUEST_METHOD'];

// peticiones GET -> SELECT
$endpoint = $_GET['endpoint'] ?? '';

// Verificacion
$nombre_alumno = null;
if (isset($_GET['nombre_alumno'])) {
    $regex = '/^ [a-zñç]+$/';
    if (preg_match($regex, $_GET['nombre_alumno'])) {
        $nombre_alumno = $_GET['nombre_alumno'];
    }
};

$id_alumno = null;
if (isset($_GET['id_alumno']) || $_GET['id_alumno'] < 1) {
    if (filter_var($_GET['id_alumno'], FILTER_VALIDATE_INT)) {
        $id_alumno = $_GET['id_alumno'];
    }
} else {
    echo json_encode(["message" => "id no valido"], JSON_UNESCAPED_UNICODE | JSON_PRETTY_PRINT);
    exit();
}

// Bloque de las peticiones GET
if ($metodo === 'GET') {

    switch ($endpoint) {
        case 'alumnos':

            if ($nombre_alumno) {
                $sql = 'SELECT * FROM alumnos WHERE nombre_alumno like CONCAT("%",:nombre_alumno,"%")';
                $select = $pdo->prepare($sql);
                $select->execute([
                    ':nombre_alumno' => $nombre_alumno
                ]);

                $resultado = $select->fetchAll();
                echo json_encode($resultado, JSON_UNESCAPED_UNICODE | JSON_PRETTY_PRINT);
                exit();
            }


            $sql = 'SELECT * FROM alumnos';
            $select = $pdo->prepare($sql);
            $select->execute();

            $resultado = $select->fetchAll();
            echo json_encode($resultado, JSON_UNESCAPED_UNICODE | JSON_PRETTY_PRINT);
            break;
        default:
            http_response_code(400);
            echo json_encode(["message" => "endpoint no valido"], JSON_UNESCAPED_UNICODE | JSON_PRETTY_PRINT);
    }
}


// Bloque de las peticiones POST
if ($metodo === 'POST') {
    $json_recibido = file_get_contents('php://input');
    $datos = json_decode($json_recibido, true);
    // $endpoint = $_GET['endpoint'] ?? '';

    switch ($endpoint) {
        case 'alumnos':
            // Verificar los datos antes de enviarlos
            if (empty($datos['nombre_alumno'] || empty($datos['email']))) {
                http_response_code(400);
                echo json_encode(["message" => "endpoint no valido"], JSON_UNESCAPED_UNICODE | JSON_PRETTY_PRINT);
                exit();
            }

            try {
                $insert = "INSERT INTO alumnos(nombre_alumno,email)VALUES (:nombre,:email)";
                $sql = $pdo->prepare($insert);
                $sql->execute([
                    'nombre' => $datos['nombre_alumno'],
                    'email' => $datos['email']
                ]);

                http_response_code(201);
                $mensaje = ["message" => "Alumno inscrito"];
                echo json_encode($mensaje, JSON_UNESCAPED_UNICODE | JSON_PRETTY_PRINT);
            } catch (PDOException $e) {
                http_response_code(500);
                echo json_encode(
                    ["message" => "Error en el servidor"],
                    JSON_UNESCAPED_UNICODE | JSON_PRETTY_PRINT
                );
            }
            break;
        default:
            http_response_code(400);
            echo json_encode(["message" => "endpoint no valido"], JSON_UNESCAPED_UNICODE | JSON_PRETTY_PRINT);
    }
}


// Bloque de las peticiones DELETE
// Ejemplo de ruta: http://localhost/api_php/api/api.php?endpoint=delete_alumno&id_alumno=3
if ($metodo === 'DELETE') {
    if (!$endpoint === 'delete_alumno' || !$id_alumno) {
        http_response_code(400);
        echo json_encode(["message" => "endpoint no valido"], JSON_UNESCAPED_UNICODE | JSON_PRETTY_PRINT);
        exit();
    }
    try {
        $delete = "DELETE FROM alumnos WHERE id_alumno = :id";
        $sql = $pdo->prepare($delete);
        $sql->execute([
            'id' => $id_alumno
        ]);

        echo json_encode(["message" => "Eliminado alumno con id = $id_alumno"], JSON_UNESCAPED_UNICODE | JSON_PRETTY_PRINT);
                
    } catch (PDOException $e) {
        echo json_encode(["message" => "Error del servido"], JSON_UNESCAPED_UNICODE | JSON_PRETTY_PRINT);
    }
}
