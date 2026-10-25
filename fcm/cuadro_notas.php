<?php
// archivo que genera el cuadro de notas en formato de tabla
// para todos los estudiantes de un grado, curso y jornada en una materia.
// Las notas se toman de la tabla c_{year} y se calculan igual que en el
// boletin (calificaciones::nota_periodo), tomando la mayor entre la nota
// del periodo y su recuperacion.

require_once("datos.php");

header('Content-Type: application/json');

$year       = intval($_POST['years'] ?? 0);
$periodo    = intval($_POST['periodo'] ?? 0);
$id_jornada = intval($_POST['jornada'] ?? 0);
$id_grado   = intval($_POST['id_g'] ?? 0);
$id_curso   = intval($_POST['id_curso'] ?? 0);
$id_materia = intval($_POST['id_materia'] ?? 0);

// el periodo 5 es recuperacion: se muestran los cuatro periodos
$ultimo_periodo = min(max($periodo, 1), 4);

if ($year < 2000 || $periodo < 1 || $id_jornada <= 0 || $id_grado <= 0 || $id_curso < 0 || $id_materia <= 0) {
    echo json_encode(['status' => 0, 'message' => 'Seleccione el año, periodo, jornada, grado, curso y materia']);
    exit;
}

// estudiantes matriculados en el grado, curso y jornada
$mt = new matricula();
$mt->year = $year;
$mt->id_jornada = $id_jornada;
$mt->id_grado = $id_grado;
$mt->id_curso = $id_curso;
$ids_alumno = array_column($mt->get_matriculas_grado_jornada(), "id_alumno");

// nombres de los estudiantes en una sola consulta
$alumnos = alumnos::get_alumnos_bulk($ids_alumno);

// filas de c_{year} de la materia para esos estudiantes, indexadas por alumno
$filas = [];
$notax = new calificaciones();
try {
    foreach ($notax->get_notas_bulk($ids_alumno, [$id_materia => 0], $year) ?? [] as $fila) {
        $filas[$fila["id_alumno"]] = $fila;
    }
} catch (mysqli_sql_exception $e) {
    echo json_encode(['status' => 0, 'message' => 'No existen calificaciones registradas para el año ' . $year]);
    exit;
}

// encabezado: grado-curso, jornada y materia
$gr = new grados();
$gr->get_grado_id($id_grado);
$cu = new curso();
$cu->get_curso_por_id($id_curso);
$jo = new jornada();
$jo->get_jornada_por_id($id_jornada);
$ma = new materia();
$ma->get_materia($id_materia);

// ordeno los estudiantes por apellidos y nombres
usort($ids_alumno, function ($a, $b) use ($alumnos) {
    $na = ($alumnos[$a]['apellidos'] ?? '') . ' ' . ($alumnos[$a]['nombres'] ?? '');
    $nb = ($alumnos[$b]['apellidos'] ?? '') . ' ' . ($alumnos[$b]['nombres'] ?? '');
    return strcasecmp($na, $nb);
});

$h = function ($s) {
    return htmlspecialchars((string) $s, ENT_QUOTES, 'UTF-8');
};

$html = "<p>Cuadro de notas de <b>" . $h($ma->materia) . "</b> en el grado <b>"
    . $h(implode("-", array_filter([$gr->grado, $cu->curso ?? ""], "strlen")))
    . "</b>, jornada <b>" . $h($jo->jornada) . "</b>, a&ntilde;o <b>" . $year
    . "</b>, hasta el periodo <b>" . $ultimo_periodo . "</b></p>";

$html .= "<div class='table-responsive'>";
$html .= "<table class='table table-sm table-bordered table-hover align-middle'>";
$html .= "<thead class='table-dark'><tr>";
$html .= "<th scope='col'>#</th><th scope='col'>C&oacute;digo</th><th scope='col'>Estudiante</th>";
for ($p = 1; $p <= 4; $p++) {
    $html .= "<th scope='col' class='text-center'>P" . $p . "</th>";
}
$html .= "<th scope='col' class='text-center'>Promedio</th>";
$html .= "</tr></thead><tbody>";

$i = 0;
foreach ($ids_alumno as $id_alumno) {
    $i++;
    $fila = $filas[$id_alumno] ?? null;
    $nombre = trim(($alumnos[$id_alumno]['apellidos'] ?? '') . ' ' . ($alumnos[$id_alumno]['nombres'] ?? ''));

    $html .= "<tr><td>" . $i . "</td><td>" . intval($id_alumno) . "</td><td>" . $h($nombre) . "</td>";

    $suma = 0;
    for ($p = 1; $p <= 4; $p++) {
        // los periodos posteriores al seleccionado no se muestran
        if ($p > $ultimo_periodo || $fila === null) {
            $html .= "<td></td>";
            continue;
        }

        // la nota definitiva es la mayor entre la del periodo y la recuperacion
        $nota = calificaciones::nota_periodo($fila, $p);
        $recuperacion = floatval($fila["R" . $p] ?? 0);
        $recupero = $recuperacion > $nota;
        $definitiva = $recupero ? $recuperacion : $nota;
        $suma += $definitiva;

        $clase = $definitiva < 3 ? " text-danger fw-bold" : "";
        $html .= "<td class='text-center" . $clase . "'>" . number_format($definitiva, 1, '.', '')
            . ($recupero ? " <small class='text-muted' title='Nota de recuperaci&oacute;n'>(R)</small>" : "")
            . "</td>";
    }

    if ($fila === null) {
        $html .= "<td class='text-center text-muted'><small>Sin notas</small></td>";
    } else {
        $promedio = $suma / $ultimo_periodo;
        $clase = $promedio < 3 ? " text-danger fw-bold" : " fw-bold";
        $html .= "<td class='text-center" . $clase . "'>" . number_format($promedio, 1, '.', '') . "</td>";
    }
    $html .= "</tr>";
}

if ($i === 0) {
    $html .= "<tr><td colspan='8' class='text-center text-muted'>No hay estudiantes matriculados en este grado, curso y jornada</td></tr>";
}

$html .= "</tbody></table></div>";
$html .= "<small class='text-muted'>(R): la nota corresponde a la recuperaci&oacute;n. En rojo, las notas menores a 3.0.</small>";

echo json_encode(['status' => 1, 'html' => $html]);
