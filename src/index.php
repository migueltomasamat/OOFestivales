<?php
include_once "./vendor/autoload.php";

use Phroute\Phroute\RouteCollector;

$router = new RouteCollector();

//Insertar aquí las rutas.

$router->get('/',function (){
    return "El proyecto funciona correctamente";
});

$dispatcher = new Phroute\Phroute\Dispatcher($router->getData());

$response = $dispatcher->dispatch(
    $_SERVER["REQUEST_METHOD"],
    parse_url($_SERVER["REQUEST_URI"], PHP_URL_PATH),
);

// Print out the value returned from the dispatched function
echo $response;
