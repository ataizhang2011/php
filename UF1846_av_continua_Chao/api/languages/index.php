<?php

// Configuración para indicar que la salida de los datos será en formato JSON
header("Access-Control-Allow-Origin: *");
header('Content-Type: application/json; charset=UTF-8');
header('Access-Control-Allow-Methods: GET, POST, PUT, DELETE');
header('Access-Control-Allow-Headers: Content-Type, Access-Control-Allow-Headers, Authorization, X-Request-Width');

require_once '../../connection.php';

$metodo = $_SERVER['REQUEST_METHOD'];

// peticiones GET -> SELECT
$total = $_GET['total'] ?? '';
$lang = $_GET['lang'] ?? '';

if ($metodo === 'GET') {
    //3. En la ruta /api/languages?lang=nombre_idioma deben aparecer los países en los que se habla el idioma indicado,
    // y el total de hablantes en ese país.
    if ($lang) {
                $sql = 'SELECT c.Name AS pais, 
	                    ROUND((c.Population * cl.Percentage / 100)) AS hablantes
                        FROM countrylanguage cl
                        JOIN country c ON cl.CountryCode = c.Code
                        WHERE cl.Language = :lang
                        ORDER BY hablantes DESC;';
                $select = $pdo->prepare($sql);
                $select->execute([
                    'lang'  => $lang
                ]);

                $resultado = $select->fetchAll();
                echo json_encode(
                    $resultado,
                    JSON_UNESCAPED_UNICODE | JSON_PRETTY_PRINT
                );
                exit();
    }
    switch ($total) {
         // En la ruta /api/languages?total=true debe aparece la lista de idiomas con el total de hablantes estimado,
         //en orden descendente según ese total. Es esta información:
        case 'true':
                $sql = 'SELECT cl.Language AS idioma, 
                       FLOOR(SUM((cl.Percentage / 100) * c.Population)) AS hablantes
                FROM countrylanguage cl
                JOIN country c ON cl.CountryCode = c.Code
                GROUP BY cl.Language
                ORDER BY hablantes DESC';
                $select = $pdo->prepare($sql);
                $select->execute();

                $resultado = $select->fetchAll();
                echo json_encode(
                    $resultado,
                    JSON_UNESCAPED_UNICODE | JSON_PRETTY_PRINT
                );
                exit();
        break;
// 2) En la ruta /api/languages deben aparecer la lista de idiomas del mundo en orden alfabético y sin repeticiones

        default:
            $sql = 'SELECT DISTINCT Language FROM countrylanguage ORDER BY Language ASC';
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
}
