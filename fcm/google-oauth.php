<?php
// Inicio de sesion con Google usando el correo institucional (personas.i_correo).
// accion = login     (por defecto): inicia sesion y lleva al panel (board.php)
// accion = recuperar: valida la identidad con el correo institucional y lleva
//                     a cambiar_contrasena.php para elegir una contraseña nueva
session_start();
require_once("datos.php");
require_once("login.php");

$google_oauth_client_id = '';
$google_oauth_client_secret = '';
$google_oauth_redirect_uri = '';
$google_oauth_version = 'v3';

// roles que pueden entrar al panel con su cuenta de Google
$roles_con_acceso = ['docente', 'administrativo', 'administrador'];

// vuelve a la pagina de inicio de sesion con un codigo de error
function volver_login(int $error)
{
    header('Location: login_boletines_x.php?error=' . $error);
    exit;
}

// realiza una peticion a Google y retorna la respuesta decodificada
function google_request(string $url, ?array $post = null, ?string $token = null)
{
    $ch = curl_init();
    curl_setopt($ch, CURLOPT_URL, $url);
    curl_setopt($ch, CURLOPT_RETURNTRANSFER, true);
    if ($post !== null) {
        curl_setopt($ch, CURLOPT_POST, true);
        curl_setopt($ch, CURLOPT_POSTFIELDS, http_build_query($post));
    }
    if ($token !== null) {
        curl_setopt($ch, CURLOPT_HTTPHEADER, ['Authorization: Bearer ' . $token]);
    }
    $respuesta = curl_exec($ch);
    curl_close($ch);
    return json_decode((string) $respuesta, true);
}

if (isset($_GET['code']) && !empty($_GET['code'])) {

    // el state debe coincidir con el generado al iniciar (proteccion contra peticiones falsas)
    [$accion, $token_state] = array_pad(explode(':', $_GET['state'] ?? '', 2), 2, '');
    if (empty($_SESSION['google_state']) || !hash_equals($_SESSION['google_state'], $token_state)) {
        volver_login(4);
    }
    unset($_SESSION['google_state']);

    $token = google_request('https://accounts.google.com/o/oauth2/token', [
        'code' => $_GET['code'],
        'client_id' => $google_oauth_client_id,
        'client_secret' => $google_oauth_client_secret,
        'redirect_uri' => $google_oauth_redirect_uri,
        'grant_type' => 'authorization_code'
    ]);
    if (empty($token['access_token'])) {
        volver_login(4);
    }

    $profile = google_request('https://www.googleapis.com/oauth2/' . $google_oauth_version . '/userinfo', null, $token['access_token']);
    // el correo debe existir y estar verificado por Google
    if (empty($profile['email']) || (isset($profile['email_verified']) && !$profile['email_verified'])) {
        volver_login(4);
    }

    // persona con ese correo institucional
    $ids = (new personas())->get_ids_por_i_correo($profile['email']);
    if (count($ids) === 0) {
        volver_login(2);   // el correo no esta registrado como correo institucional
    }
    if (count($ids) > 1) {
        volver_login(5);   // el correo esta asignado a varias personas
    }
    $id_personas = $ids[0];

    // solo docentes, administrativos y administradores
    $p = new personas();
    if (!$p->is_admin($id_personas) && !(new rol())->tiene_rol($id_personas, $roles_con_acceso)) {
        volver_login(3);
    }

    session_regenerate_id(true);

    if ($accion === 'recuperar') {
        // identidad validada: se permite elegir una contraseña nueva durante 10 minutos
        $_SESSION['recuperar_id_personas'] = $id_personas;
        $_SESSION['recuperar_hasta'] = time() + 600;
        header('Location: cambiar_contrasena.php');
        exit;
    }

    // inicio de sesion: las mismas variables que auth_handler.php
    $p->get_persona_por_id($id_personas);
    $_SESSION['id_personas'] = $id_personas;
    $_SESSION['identificacion'] = $p->identificacion;
    $_SESSION['autenticado'] = true;
    $_SESSION['google_loggedin'] = true;
    $_SESSION['google_email'] = $profile['email'];
    header('Location: board.php');
    exit;
} else {
    // se redirige a Google; el state indica la accion y lleva un token aleatorio
    $accion = ($_GET['accion'] ?? '') === 'recuperar' ? 'recuperar' : 'login';
    $_SESSION['google_state'] = bin2hex(random_bytes(16));

    $params = [
        'response_type' => 'code',
        'client_id' => $google_oauth_client_id,
        'redirect_uri' => $google_oauth_redirect_uri,
        'scope' => 'https://www.googleapis.com/auth/userinfo.email https://www.googleapis.com/auth/userinfo.profile',
        'state' => $accion . ':' . $_SESSION['google_state'],
        // solo cuentas del dominio institucional
        'hd' => 'imcreativo.edu.co',
        'prompt' => 'select_account'
    ];
    header('Location: https://accounts.google.com/o/oauth2/auth?' . http_build_query($params));
    exit;
}
