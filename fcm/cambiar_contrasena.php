<?php
// cambio de contraseña de la plataforma, con dos modos:
//  - recuperar: la persona ya valido su identidad con su correo institucional
//    en Google (google-oauth.php?accion=recuperar) y solo elige la contraseña nueva
//  - cambiar: la persona digita su usuario y su contraseña actual
session_start();
require_once("datos.php");
require_once("login.php");

const MIN_LARGO = 8;        // largo minimo de la contraseña
const MAX_INTENTOS = 5;     // intentos fallidos permitidos en modo cambiar
const ESPERA = 300;         // segundos de espera al superar los intentos

// modo recuperar si la validacion con Google sigue vigente
$recuperar = !empty($_SESSION['recuperar_id_personas']) && ($_SESSION['recuperar_hasta'] ?? 0) >= time();
if (!$recuperar) {
    unset($_SESSION['recuperar_id_personas'], $_SESSION['recuperar_hasta']);
}

// token contra envios desde otras paginas
if (empty($_SESSION['token_contrasena'])) {
    $_SESSION['token_contrasena'] = bin2hex(random_bytes(16));
}

$error = '';
$exito = false;
$persona = new personas();
if ($recuperar) {
    $persona->get_persona_por_id($_SESSION['recuperar_id_personas']);
}

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    $nueva = $_POST['nueva'] ?? '';
    $confirmar = $_POST['confirmar'] ?? '';

    if (!hash_equals($_SESSION['token_contrasena'], $_POST['token'] ?? '')) {
        $error = 'La solicitud no es válida. Recargue la página e intente de nuevo.';
    } elseif (!$recuperar && ($_SESSION['contrasena_bloqueo'] ?? 0) > time()) {
        $error = 'Demasiados intentos fallidos. Espere unos minutos e intente de nuevo.';
    } elseif (strlen($nueva) < MIN_LARGO) {
        $error = 'La contraseña nueva debe tener al menos ' . MIN_LARGO . ' caracteres.';
    } elseif ($nueva !== $confirmar) {
        $error = 'La confirmación no coincide con la contraseña nueva.';
    } else {
        $lg = new login();

        if ($recuperar) {
            $id_personas = intval($_SESSION['recuperar_id_personas']);
            $identificacion = preg_replace('/\D/', '', (string) $persona->identificacion);
            if ($nueva === $identificacion) {
                $error = 'La contraseña no puede ser igual al número de identificación.';
            } elseif ($lg->existe_login($id_personas)) {
                $exito = $lg->cambiar_pass($id_personas, $nueva);
            } elseif ($identificacion !== '') {
                // la persona aun no tenia usuario: se crea con su identificacion
                $exito = $lg->crear_login($id_personas, $identificacion, $nueva);
            } else {
                $error = 'Su registro no tiene número de identificación. Comuníquese con la secretaría.';
            }
        } else {
            $usuario = preg_replace('/\D/', '', $_POST['usuario'] ?? '');
            $datos = $usuario !== '' ? $lg->verificar_login($usuario, $_POST['actual'] ?? '') : false;
            if (!$datos) {
                $_SESSION['contrasena_intentos'] = ($_SESSION['contrasena_intentos'] ?? 0) + 1;
                if ($_SESSION['contrasena_intentos'] >= MAX_INTENTOS) {
                    $_SESSION['contrasena_bloqueo'] = time() + ESPERA;
                    $_SESSION['contrasena_intentos'] = 0;
                }
                $error = 'El usuario o la contraseña actual son incorrectos.';
            } elseif ($nueva === $usuario) {
                $error = 'La contraseña no puede ser igual al número de identificación.';
            } else {
                unset($_SESSION['contrasena_intentos'], $_SESSION['contrasena_bloqueo']);
                $exito = $lg->cambiar_pass($datos['id_personas'], $nueva);
            }
        }

        if (!$error && !$exito) {
            $error = 'No se pudo guardar la contraseña. Intente de nuevo.';
        }
        if ($exito) {
            // la validacion con Google y el token solo sirven una vez
            unset($_SESSION['recuperar_id_personas'], $_SESSION['recuperar_hasta'], $_SESSION['token_contrasena']);
        }
    }
}

$h = fn($s) => htmlspecialchars((string) $s, ENT_QUOTES, 'UTF-8');
?>
<!DOCTYPE html>
<html lang="es">

<head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Contraseña</title>
    <link href="../imagenes/escudo.gif" rel="shortcut icon" />
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" rel="stylesheet"
        integrity="sha384-sRIl4kxILFvY47J16cr9ZwB07vP4J8+LH7qKQnuqkuIAvNWLzeN8tE5YBujZqJLB" crossorigin="anonymous">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.13.1/font/bootstrap-icons.min.css">
</head>

<body class="bg-light">
    <div class="container d-flex justify-content-center align-items-center min-vh-100">
        <div class="card shadow border-0 rounded-4" style="max-width: 420px; width: 100%;">
            <div class="card-body p-4">
                <h2 class="h4 mb-1">
                    <i class="bi <?= $recuperar ? 'bi-shield-lock' : 'bi-key' ?>"></i>
                    <?= $recuperar ? 'Restablecer contraseña' : 'Cambiar contraseña' ?>
                </h2>
                <p class="text-muted small mb-2">Contraseña de la plataforma CREAR (no cambia su contraseña de Google).</p>

                <?php if ($exito): ?>
                    <div class="alert alert-success mt-3">
                        <i class="bi bi-check-circle"></i> La contraseña se guardó correctamente.
                    </div>
                    <a href="login_boletines_x.php" class="btn btn-primary w-100">Iniciar sesión</a>
                <?php else: ?>

                    <?php if ($recuperar): ?>
                        <p class="text-muted small">
                            Su identidad fue validada con el correo institucional de
                            <b><?= $h(trim($persona->nombres . ' ' . $persona->apellidos)) ?></b>.
                            Elija la contraseña nueva con la que ingresará a la plataforma
                            usando su número de identificación.
                        </p>
                    <?php else: ?>
                        <p class="text-muted small">Digite su usuario y su contraseña actual.</p>
                    <?php endif; ?>

                    <?php if ($error): ?>
                        <div class="alert alert-danger py-2 small"><?= $h($error) ?></div>
                    <?php endif; ?>

                    <form method="post" autocomplete="off">
                        <input type="hidden" name="token" value="<?= $h($_SESSION['token_contrasena']) ?>">

                        <?php if (!$recuperar): ?>
                            <div class="mb-3">
                                <label for="usuario" class="form-label">Usuario (número de identificación)</label>
                                <input id="usuario" name="usuario" class="form-control" inputmode="numeric" required
                                    value="<?= $h($_POST['usuario'] ?? '') ?>">
                            </div>
                            <div class="mb-3">
                                <label for="actual" class="form-label">Contraseña actual</label>
                                <input id="actual" name="actual" type="password" class="form-control" required>
                            </div>
                        <?php endif; ?>

                        <div class="mb-3">
                            <label for="nueva" class="form-label">Contraseña nueva</label>
                            <input id="nueva" name="nueva" type="password" class="form-control" required
                                minlength="<?= MIN_LARGO ?>" autocomplete="new-password">
                            <div class="form-text">Mínimo <?= MIN_LARGO ?> caracteres.</div>
                        </div>
                        <div class="mb-3">
                            <label for="confirmar" class="form-label">Confirmar contraseña nueva</label>
                            <input id="confirmar" name="confirmar" type="password" class="form-control" required
                                minlength="<?= MIN_LARGO ?>" autocomplete="new-password">
                        </div>
                        <button class="btn btn-primary w-100">Guardar contraseña</button>
                    </form>

                    <div class="d-flex justify-content-between mt-3 small">
                        <a href="login_boletines_x.php"><i class="bi bi-arrow-left"></i> Volver</a>
                        <?php if (!$recuperar): ?>
                            <a href="google-oauth.php?accion=recuperar"><i class="bi bi-shield-lock-fill"></i> ¿Olvidó su contraseña?</a>
                        <?php endif; ?>
                    </div>
                <?php endif; ?>
            </div>
        </div>
    </div>
</body>

</html>
