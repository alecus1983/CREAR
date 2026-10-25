<?php
// archivo que sugiere un correo institucional libre a partir del nombre
// y los apellidos, segun el instructivo de correos (personas::sugerir_i_correo)
// responde en formato json con las llaves status, correo y regla

require_once("datos.php");

header('Content-Type: application/json');

$nombres   = trim($_POST['nombres'] ?? '');
$apellidos = trim($_POST['apellidos'] ?? '');

$p = new personas();
$sugerencia = $p->sugerir_i_correo($nombres, $apellidos);

if ($sugerencia === null) {
    echo json_encode(['status' => 0, 'message' => 'Digite el nombre y el apellido']);
} else {
    echo json_encode(['status' => 1, 'correo' => $sugerencia['correo'], 'regla' => $sugerencia['regla']]);
}
