<?php
// archivo que da de alta a una persona existente como docente:
// la registra en u_docentes y le asigna el rol docente (persona_rol)
// responde en formato json con las llaves status, id_docente y ya_existia

require_once("datos.php");

header('Content-Type: application/json');

$id_persona = intval($_POST['id_persona'] ?? 0);

// la persona debe existir
$p = new personas();
$p->get_persona_por_id($id_persona);
if ($id_persona <= 0 || empty($p->id_persona)) {
    echo json_encode(['status' => 0, 'message' => 'La persona no existe']);
    exit;
}

$d = new u_docentes();
$ya_existia = $d->get_id_docente_persona($id_persona) > 0;
$id_docente = $d->add_docente($id_persona);

if ($id_docente === false) {
    echo json_encode(['status' => 0, 'message' => 'No se pudo dar de alta al docente']);
} else {
    echo json_encode([
        'status'     => 1,
        'id_docente' => $id_docente,
        'ya_existia' => $ya_existia,
        'nombre'     => trim($p->nombres . ' ' . $p->apellidos)
    ]);
}
