<?php

// Configuración para indicar que la salida de los datos será en formato JSON
header("Access-Control-Allow-Origin: *");
header('Content-Type: application/json; charset=UTF-8');
header('Access-Control-Allow-Methods: GET, POST, PUT, DELETE');
header('Access-Control-Allow-Headers: Content-Type, Access-Control-Allow-Headers, Authorization, X-Request-Width');

require_once '../../connection.php';

$metodo = $_SERVER['REQUEST_METHOD'];

// peticiones GET -> SELECT
$city = $_GET['city'] ?? '';

if ($metodo === 'GET') {

            $sql = 'SELECT Continent AS continente, 
                   SUM(SurfaceArea) AS total_superficie, 
                   SUM(Population) AS total_poblacion,
                   IFNULL(SUM(Population) / SUM(SurfaceArea), 0) AS densidad_poblacion
            FROM country
            GROUP BY Continent
            ORDER BY Continent ASC;';
            $select = $pdo->prepare($sql);
            $select->execute();

            $resultado = $select->fetchAll();
            echo json_encode(
                $resultado,
                JSON_UNESCAPED_UNICODE | JSON_PRETTY_PRINT
            );
            // http_response_code(400);
            // echo json_encode(
            //     ["message" =>  "endpoint no válido"],
            //     JSON_UNESCAPED_UNICODE | JSON_PRETTY_PRINT
            // );
}

