<?php

// Configuracion para indicar que la salida de los datos será en formato JSON
header("Access-Control-Allow-Origin: *");
header('Content_Type: application/json; charset=UTF-8');
header('Access-Control-Allow-Methods: GET,POST,PUT,DELETE');
header('Access-Control-Allow-Headers: Content-Type, Access-Control-Allow-Headers, Authorization, X-Request-Width');

require_once '../../connection.php';

$metodo = $_SERVER['REQUEST_METHOD'];

// peticiones GET -> SELECT
$endpoint = $_GET['endpoint'] ?? '';

// Verificacion

// Bloque de las peticiones GET
if($metodo === 'GET') {
    $sql = 'SELECT * FROM alumnos';
    $select = $pdo->prepare($sql);
    $select->execute();

    $resultado = $select->fetchAll();
    echo json_encode($resultado,JSON_UNESCAPED_UNICODE | JSON_PRETTY_PRINT);
}