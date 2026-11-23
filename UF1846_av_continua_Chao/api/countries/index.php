<?php

// Configuración para indicar que la salida de los datos será en formato JSON
header("Access-Control-Allow-Origin: *");
header('Content-Type: application/json; charset=UTF-8');
header('Access-Control-Allow-Methods: GET, POST, PUT, DELETE');
header('Access-Control-Allow-Headers: Content-Type, Access-Control-Allow-Headers, Authorization, X-Request-Width');

require_once '../../connection.php';

$metodo = $_SERVER['REQUEST_METHOD'];

// peticiones GET -> SELECT
$country = $_GET['country'] ?? '';

if ($metodo === 'GET') {

    if ($country === 'nombre_país') {
                $sql = 'DELETE FROM country WHERE Name = "Yugoslavia"';
                $select = $pdo->prepare($sql);
                $select->execute();

                // $resultado = $select->fetchAll();
                echo "Ya elimina el país Yugoslavia";
                exit();
    }
            $select_cap ='SELECT id FROM city WHERE Name = "Podgorica"';
            $select_resulto = $pdo->prepare($select_cap);
            $select_resulto->execute();
            $resultado_id = $select_resulto->fetch();

            $id = $resultado_id['id'];

            $sql = 'INSERT INTO country (Code, Name, Continent, Region, SurfaceArea, IndepYear, Population, LifeExpectancy, GNP,Capital)
            VALUES ("MNE", "Montenegro", "Europe", "Southern Europe", 13800, 2002, 62000, 77, 20000, :id);';
            $select = $pdo->prepare($sql);
            $select->execute([
                'id' => $id
            ]);
            echo "ya añade este país";

            // http_response_code(400);
            // echo json_encode(
            //     ["message" =>  "endpoint no válido"],
            //     JSON_UNESCAPED_UNICODE | JSON_PRETTY_PRINT
            // );
}

