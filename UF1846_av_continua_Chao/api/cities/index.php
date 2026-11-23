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
    if($city === 'nombre_ciudad'){
            $sql = 'UPDATE city ci
            JOIN country co ON ci.CountryCode = co.Code
			SET ci.Population = 1775000
			WHERE ci.Name = "Barcelona" AND co.Name = "Spain"';
            $select = $pdo->prepare($sql);
            $select->execute();

            $resultado = $select->fetchAll();
            echo json_encode(
                $resultado,
                JSON_UNESCAPED_UNICODE | JSON_PRETTY_PRINT
            );
            exit();
    }

    if ($city) {
            $sql = 'SELECT ci.Name AS nombre, ci.Population AS poblacion, co.Name AS pais, co.Continent AS continente 
                FROM city ci
                JOIN country co ON ci.CountryCode = co.Code
                WHERE ci.Name = :city';
                $select = $pdo->prepare($sql);
                $select->execute([
                    'city' => $city
                ]);

                $resultado = $select->fetchAll();
                echo json_encode(
                    $resultado,
                    JSON_UNESCAPED_UNICODE | JSON_PRETTY_PRINT
                );
                exit();
    }
            $sql = 'SELECT ci.Name AS ciudad, ci.Population AS poblacion, co.Name AS pais, co.Continent AS continente
            FROM city ci
            JOIN country co ON ci.CountryCode = co.Code
            ORDER BY ci.Name ASC;';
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

