<?php
// archivo que obtiene la lista de roles que puede tener una persona
// para cargarlos en el formulario de agregar personas
// cada elemento es [id_rol, rol, correo_institucional]

require_once("datos.php");

// creo un nuevo objeto rol
$r = new rol();

// encapsulo  la respuesta en modo json
echo json_encode($r->lista());
