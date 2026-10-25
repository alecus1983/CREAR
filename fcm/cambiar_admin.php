<?php
// archivo que hace o quita administrador a un docente
// (columna u_docentes.admin y rol administrador).
// Solo lo puede usar un administrador con la sesion iniciada.
// responde en formato json con las llaves status y message

session_start();
require_once("datos.php");

header('Content-Type: application/json');

// solo un administrador puede cambiar los permisos
$id_usuario = intval($_SESSION["id_personas"] ?? 0);
$usuario = new personas();
if ($id_usuario <= 0 || !$usuario->is_admin($id_usuario)) {
    http_response_code(403);
    echo json_encode(['status' => 0, 'message' => 'Solo un administrador puede cambiar los permisos']);
    exit;
}

$id_persona = intval($_POST['id_persona'] ?? 0);
$admin      = intval($_POST['admin'] ?? 0) === 1 ? 1 : 0;

$d = new u_docentes();

// la persona debe ser docente
if ($d->get_docentes_personas([$id_persona]) === []) {
    echo json_encode(['status' => 0, 'message' => 'La persona no es docente']);
    exit;
}

if ($admin === 0) {
    // un administrador no se puede quitar el permiso a si mismo
    if ($id_persona === $id_usuario) {
        echo json_encode(['status' => 0, 'message' => 'No puede quitarse el permiso de administrador a usted mismo']);
        exit;
    }
    // siempre debe quedar al menos un administrador
    if ($d->contar_admin() <= 1) {
        echo json_encode(['status' => 0, 'message' => 'Debe quedar al menos un administrador']);
        exit;
    }
}

if ($d->set_admin($id_persona, $admin)) {
    echo json_encode(['status' => 1, 'admin' => $admin]);
} else {
    echo json_encode(['status' => 0, 'message' => 'No se pudo actualizar el permiso']);
}
