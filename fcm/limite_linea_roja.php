<?php
// formulario para que un administrador cambie el limite del registro
// extraordinario de notas, linea roja (fc_red.php): año, periodo, semana y
// fecha limite hasta la que los docentes pueden registrar notas (tabla limite).
// GET: retorna el formulario en html, para cargarlo en el div avance de fc_admin.php
// POST: guarda el limite y responde en json con las llaves status y message
session_start();
require_once('datos.php');

$usuario = intval($_SESSION["id_personas"] ?? 0);
$d = new personas();
// solo los administradores pueden cambiar el limite
if ($usuario <= 0 || !$d->is_admin($usuario)) {
    http_response_code(403);
    if ($_SERVER['REQUEST_METHOD'] === 'POST') {
        header('Content-Type: application/json');
        echo json_encode(['status' => 0, 'message' => 'Solo un administrador puede cambiar el límite']);
    } else {
        echo '<div class="alert alert-danger">Solo un administrador puede cambiar el límite.</div>';
    }
    exit;
}

$limite = new limite();

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    header('Content-Type: application/json');
    $error = $limite->guardar($_POST['year'] ?? 0, $_POST['periodo'] ?? 0,
                              $_POST['semana'] ?? 0, $_POST['fecha'] ?? '');
    echo json_encode($error === '' ? ['status' => 1] : ['status' => 0, 'message' => $error]);
    exit;
}

$year    = $limite->year ?? intval(date('Y'));
$periodo = $limite->periodo ?? 1;
$semana  = $limite->semana ?? 0;
$fecha   = $limite->fecha ?? date('Y-m-d');
?>
<div class="col-lg-6 col-md-8 mx-auto my-3">
    <h4><i class="bi bi-calendar-x" style="color: #8b1a1a;"></i> Límite línea roja</h4>

    <div class="alert <?php echo $limite->vigente() ? 'alert-success' : 'alert-secondary'; ?>">
        <?php if ($limite->fecha) { ?>
            Actual: periodo <b><?php echo $limite->periodo; ?></b>, semana <b><?php echo $limite->semana; ?></b>
            de <?php echo $limite->year; ?>, hasta el <b><?php echo $limite->fecha_texto(); ?></b>
            (<?php echo $limite->vigente() ? 'abierto' : 'cerrado'; ?> para los docentes).
        <?php } else { ?>
            No hay un límite registrado: los docentes no pueden entrar al registro extra.
        <?php } ?>
    </div>

    <form id="form_limite_linea_roja" class="card card-body shadow-sm" data-semana="<?php echo $semana; ?>">
        <p class="text-muted small">
            Los docentes solo pueden registrar notas en el formulario <b>Extra</b> (línea roja) en el
            periodo y la semana indicados, hasta la fecha límite (inclusive). Los administradores y
            administrativos no tienen esta restricción.
        </p>
        <div class="row g-3">
            <div class="col-sm-4">
                <label for="limite_year" class="form-label">Año</label>
                <input type="number" id="limite_year" name="year" class="form-control" required
                    min="2000" max="2100" value="<?php echo $year; ?>">
            </div>
            <div class="col-sm-4">
                <label for="limite_periodo" class="form-label">Periodo</label>
                <select id="limite_periodo" name="periodo" class="form-select" required>
                    <?php for ($p = 1; $p <= 4; $p++) { ?>
                        <option value="<?php echo $p; ?>" <?php echo $p === $periodo ? 'selected' : ''; ?>><?php echo $p; ?></option>
                    <?php } ?>
                </select>
            </div>
            <div class="col-sm-4">
                <label for="limite_semana" class="form-label">Semana</label>
                <select id="limite_semana" name="semana" class="form-select" required></select>
            </div>
            <div class="col-12">
                <label for="limite_fecha" class="form-label">Fecha límite</label>
                <input type="date" id="limite_fecha" name="fecha" class="form-control" required
                    value="<?php echo htmlspecialchars($fecha); ?>">
                <div class="form-text">Último día en que los docentes pueden registrar notas.</div>
            </div>
        </div>
        <button type="submit" class="btn btn-danger mt-3"><i class="bi bi-save"></i> Guardar</button>
    </form>
</div>
