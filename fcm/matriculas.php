<?php
// pagina para agregar y editar matriculas, para usuarios con rol
// administrativo o administrador. A diferencia de fc_admin.php, solo
// contiene la gestion de matriculas.
// parametro GET accion: nueva (agregar matricula) o editar (listado para editar)
session_start();
require_once('datos.php');

if (!isset($_SESSION["id_personas"])) {
    header("Location:login_boletines_x.php");
    exit;
}

$usuario = intval($_SESSION["id_personas"]);
$d = new personas();
$d->get_persona_por_id($usuario);

// solo pueden matricular los roles administrativo y administrador
$ro = new rol();
if (!$d->is_admin($usuario) && !$ro->tiene_rol($usuario, ['administrativo', 'administrador'])) {
    header("Location:board.php");
    exit;
}

// codigo de docente del usuario (si lo es), usado por algunos selectores
$c = new docentes();
$c->get_docente_cc($d->identificacion);
$id_docente = $c->id;

$accion = ($_GET['accion'] ?? '') === 'editar' ? 'editar' : 'nueva';
?>
<!DOCTYPE html>
<html lang="es">

<head>
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1, shrink-to-fit=no" />
    <title>Matrículas</title>
    <link href="../imagenes/escudo.gif" rel="shortcut icon" />
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" rel="stylesheet"
        integrity="sha384-sRIl4kxILFvY47J16cr9ZwB07vP4J8+LH7qKQnuqkuIAvNWLzeN8tE5YBujZqJLB" crossorigin="anonymous">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.13.1/font/bootstrap-icons.min.css">
    <link href="estilos.css" rel="stylesheet" />

    <script src="./js/sweetalert.min.js"></script>
    <script src="./js/jquery-3.5.1.min.js"></script>
    <script src="./js/fc_admin.js?v=<?= filemtime(__DIR__ . "/js/fc_admin.js") ?>"></script>
    <script src="./js/personas.js?v=<?= filemtime(__DIR__ . "/js/personas.js") ?>"></script>
    <script src="./js/grados.js?v=<?= filemtime(__DIR__ . "/js/grados.js") ?>"></script>
    <script src="./js/escolaridad.js"></script>
    <script src="./js/jornada.js"></script>
    <script src="./js/matricula.js?v=<?= filemtime(__DIR__ . "/js/matricula.js") ?>"></script>

    <style>
        .loader {
            position: fixed;
            left: 50%;
            top: 50%;
            z-index: 1001;
            border: 30px solid #f3f3f3;
            border-radius: 50%;
            border-top: 16px solid blue;
            border-right: 16px solid green;
            border-bottom: 16px solid red;
            border-left: 16px solid orange;
            width: 10rem;
            height: 10rem;
            animation: spin 2s linear infinite;
        }

        @keyframes spin {
            0% { transform: rotate(0deg); }
            100% { transform: rotate(360deg); }
        }
    </style>

    <script>
        // igual que en fc_admin.php: se limpia la tabla de resultados antes de cada peticion
        jQuery.ajaxSetup({
            beforeSend: function () {
                $('#tabla').html("");
            }
        });

        // abre la accion solicitada al cargar la pagina
        $(function () {
            if ("<?= $accion ?>" === "editar") {
                listado_estudiantes_matriculados();
            } else {
                aviso_year_matricula($('#years').val());
                gestion_matriculas(1);
            }
        });
    </script>
</head>

<body>
    <div id="loader-overlay"></div>
    <div class="loader" style="display:none" id="loader"></div>

    <nav class="navbar navbar-dark bg-dark px-3">
        <a class="navbar-brand" href="board.php"><i class="bi bi-arrow-left-circle"></i> Panel</a>
        <div class="d-flex align-items-center gap-2 flex-wrap">
            <button type="button" class="btn btn-outline-light btn-sm"
                onclick="aviso_year_matricula($('#years').val()); gestion_matriculas(1);">
                <i class="bi bi-bookmark-plus-fill"></i> Agregar matrícula
            </button>
            <button type="button" class="btn btn-outline-light btn-sm" onclick="listado_estudiantes_matriculados();">
                <i class="bi bi-bookmark-plus"></i> Editar matrícula
            </button>
            <label for="years" class="text-white small mb-0 ms-2">Año</label>
            <input type="number" id="years" value="<?= date('Y') ?>" min="2015" max="2100" step="1"
                class="form-control form-control-sm" style="width: 6rem;"
                onchange="if ($('#tabla_matriculados').length) { listado_estudiantes_matriculados(); }">
        </div>
    </nav>

    <input type="hidden" id="id_docente" value="<?= htmlspecialchars((string) $id_docente) ?>">
    <input type="hidden" id="id_persona" value="<?= $usuario ?>">

    <main class="container-fluid px-4 py-3">
        <h1 class="h3">Matrículas</h1>
        <!-- contenedores dinamicos -->
        <div id="avance" class="row"></div>
        <div id="tabla" class="row"></div>
    </main>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/js/bootstrap.bundle.min.js"
        integrity="sha384-FKyoEForCGlyvwx9Hj09JcYn3nv7wiPVlz7YYwJrWVcXK/BmnVDxM+D2scQbITxI"
        crossorigin="anonymous"></script>
</body>

</html>
