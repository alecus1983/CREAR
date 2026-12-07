<?php
require('../tfpdf/tfpdf.php');
require_once 'datos.php';
// se crean las siguientes variables
// con obtenida a travez del formulario formulario_boletines

///////////////////////////////////////////////////////////////
//                                                           //
//  ARCHIVO PARA GENRAR BOLETIN DE PRIMARIA Y BACHILLERATO   //
//                                                           //
//  Las variables de ingreso son:                            //
//                                                           //
//  -  year : corresponde al año lectivo                     //
//  -  id_perdiodo: codigo del periodo va del 1 al 4         //
//  -  id_grado: codigo del grado , que proviene de la tabla //
//               grados.                                     //
//  -  id_jornada : codigo de la jornada                     //
//  -  id_curso : codigo del curso                           //
//                                                           //
///////////////////////////////////////////////////////////////

$year = $_GET["year"];                // carga el valor  en la variable fecha
$id_periodo = $_GET["periodos"];
$id_grado = $_GET["grado"]; // guarda el codigo del grado  en la variable $gradox
$id_jornada = $_GET["jornada"]; // guarda el dato de la jornada
$id_curso = $_GET["curso"]; // codigo del curso

// array de los ponderados
$arr_ponderados = array(
    "A" => 2.5,
    "B" => 1.7,
    "C" => 1.7,
    "D" => 1.7,
    "E" => 1,
    "F" => 1,
    "G" => 1,
    "H" => 8,
    "I" => 9.5,
    "J" => 5.3
);

// se inserta este fichero para generar el documento en pdf

// define el tipo de codificación para la letra
header("Content-Type: text/html;charset=utf-8");
// CONEXION CON LA BASE DE DATOS
//$link = conectar();

//mysqli_query("SET NAMES 'utf8'");
// Se establece el tipo de cabecera  que tendra el documento
class PDF extends tFPDF
{
    //Cabecera de página
    function Header()
    {
        // se incerta el logo de la insticución
        $this->Image('../imagenes/logo_boletin.png', 17, 12.5, 60, 25);
        $this->Cell(90, 30, "", 1);
        $this->SetFont('Arial', '', 14);
        // Se crea una etiqueta con el logo de la institución
        $this->MultiCell(90, 15, "BOLETIN DE CALIFICACIONES \n PERIODO " . $_GET["periodos"], 1, 'C');
    }

    //Pie de página
    function Footer()
    {
        //Posición: a 1,5 cm del final
        $this->SetY(-15);
        //Arial italic 8
        $this->SetFont('Arial', '', 8);
        //Número de página
        $txt = enc("Otros servicios: Programas Técnicos , Cursos cortos y Programas tecnológicos");
        $this->Cell(0, 5, $txt, 0, 0, 'C');
        $this->Ln(3);
        $txt = enc("Info:  Cel.3166288374, WhatsApp. 3164469532, Email:administrativo@imcreativo.edu.co,  www.imcreativo.edu.co ");
        $this->Cell(0, 5, $txt, 0, 0, 'C');
        //$this->Ln(1);
        //$this->Cell(0,10,'Page '.$this->PageNo().'/{nb}',0,0,'C');
    }

    /**
     * Dibuja un grafico de linea con escala de 0 a 5.
     *
     * @param string $titulo    Titulo del grafico.
     * @param array  $etiquetas Etiquetas del eje X (una por punto).
     * @param array  $valores   Valores de cada punto; null o 0 = sin nota (no se dibuja).
     */
    function GraficoLinea($titulo, $etiquetas, $valores)
    {
        // dimensiones del grafico
        $ancho = 180;
        $alto = 20;
        $margen_izq = 8;   // espacio para las etiquetas del eje Y
        $alto_total = $alto + 16; // titulo + etiquetas del eje X

        // si no cabe en la pagina actual se pasa a la siguiente
        if ($this->GetY() + $alto_total > $this->PageBreakTrigger) {
            $this->AddPage();
        }

        // titulo
        $this->SetFont('Arial', 'B', 8);
        $this->Cell($ancho, 5, $titulo, 0, 1, 'L');

        // area de dibujo
        $x0 = $this->GetX() + $margen_izq;
        $y0 = $this->GetY() + 2;
        $w = $ancho - $margen_izq;
        $h = $alto;

        // lineas guia horizontales de 0 a 5
        $this->SetFont('Arial', '', 6);
        $this->SetLineWidth(0.1);
        for ($v = 0; $v <= 5; $v++) {
            $y = $y0 + $h - ($v / 5) * $h;
            $this->SetDrawColor(210, 210, 210);
            $this->Line($x0, $y, $x0 + $w, $y);
            $this->Text($x0 - 4, $y + 1, number_format($v, 1, '.', ''));
        }

        // linea de nota minima aprobatoria (3.0)
        $y3 = $y0 + $h - (3 / 5) * $h;
        $this->SetDrawColor(255, 0, 0);
        $this->Line($x0, $y3, $x0 + $w, $y3);

        // marco del grafico
        $this->SetDrawColor(0, 0, 0);
        $this->Rect($x0, $y0, $w, $h);

        // posicion en X de cada punto
        $n = count($valores);
        $paso = $w / max($n, 1);
        $puntos = array();
        $i = 0;
        foreach ($valores as $k => $val) {
            $px = $x0 + $paso * ($i + 0.5);
            // etiqueta del eje X
            $etq = $etiquetas[$k] ?? '';
            $this->Text($px - $this->GetStringWidth($etq) / 2, $y0 + $h + 4, $etq);
            // solo se grafican las semanas con nota
            if ($val !== null && $val !== '' && floatval($val) > 0) {
                $val = min(floatval($val), 5.0);
                $puntos[] = array($px, $y0 + $h - ($val / 5) * $h, $val);
            }
            $i++;
        }

        // linea que une los puntos
        $this->SetDrawColor(0, 102, 204);
        $this->SetLineWidth(0.5);
        for ($j = 1; $j < count($puntos); $j++) {
            $this->Line($puntos[$j - 1][0], $puntos[$j - 1][1], $puntos[$j][0], $puntos[$j][1]);
        }

        // marcadores y valor de cada punto
        $this->SetFillColor(0, 102, 204);
        $this->SetFont('Arial', 'B', 6);
        foreach ($puntos as $pt) {
            $this->Rect($pt[0] - 0.8, $pt[1] - 0.8, 1.6, 1.6, 'F');
            $txt = number_format($pt[2], 1, '.', '');
            $this->Text($pt[0] - $this->GetStringWidth($txt) / 2, $pt[1] - 1.5, $txt);
        }

        // se restablecen los valores de dibujo
        $this->SetLineWidth(0.2);
        $this->SetDrawColor(0, 0, 0);
        $this->SetFillColor(255, 255, 255);
        $this->SetY($y0 + $h + 6);
    }
}

/**
 * Convierte un string UTF-8 a ISO-8859-1 para que FPDF muestre
 * correctamente tildes, ñ y demás caracteres especiales.
 * Los caracteres sin equivalente en Latin-1 se transliteran (//TRANSLIT).
 */
function enc(string $s): string
{
    return iconv('UTF-8', 'ISO-8859-1//TRANSLIT', $s) ?: $s;
}

function floor_decimals($numero, $precision = 1)
{
    $factor = pow(10, $precision);
    return floor($numero * $factor) / $factor;
}

function formatearFecha($fechaInput)
{
    // 1. Crear el objeto DateTime con la fecha recibida
    $date = new DateTime($fechaInput);

    // 2. Arrays de traducción al español
    $dias = ['Domingo', 'Lunes', 'Martes', 'Miércoles', 'Jueves', 'Viernes', 'Sábado'];
    $meses = [
        1 => 'Enero',
        'Febrero',
        'Marzo',
        'Abril',
        'Mayo',
        'Junio',
        'Julio',
        'Agosto',
        'Septiembre',
        'Octubre',
        'Noviembre',
        'Diciembre'
    ];

    // 3. Extraer las partes de la fecha
    $numeroDiaSemana = $date->format('w'); // 0 (domingo) a 6 (sábado)
    $diaMes = $date->format('j');          // 1 a 31
    $numeroMes = $date->format('n');       // 1 a 12
    $año = $date->format('Y');             // Año completo (Ej: 2026)

    // 4. Construir la cadena de texto
    return $diaMes . " de " . $meses[$numeroMes];
}


$pdf = new PDF();
// Add a Unicode font (uses UTF-8)
//$pdf->AddFont('DejaVu','','DejaVuSansCondensed.ttf',true);
//$pdf->SetFont('helvetica','',10);
//$pdf->SetFont('DejaVu','',8);
//creo un nuevo elemento grado
$gr = new grados();
//obtengo las caracteristicas del grado
$gr->get_grado_id($id_grado);
// asignamos el año
$mt = new matricula();

// creo un objeto semana
$g_semana = new semana();

$mt->year = $year;
$mt->grado = $id_grado;
$mt->id_jornada = $id_jornada;
$mt->id_curso = $id_curso;
$mt->id_grado = $id_grado;



// creamos un nuevo listado de estudiantes 
$list = $mt->get_matriculas_grado_jornada();

// extraigo la columna de nombres
$list = array_column($list, "id_alumno");

// objeto de la clase curso para obtener el nombre del curso
$cu = new curso();
$cu->get_curso_por_id(intval($id_curso));

// VARIABLES PARA GUARDAR LOS NOMBRES DE LOS ESTUDIANTES
// grado y curso unidos por un guion (ej. 11-A)
$nivel = implode("-", array_filter([$gr->grado, $cu->curso ?? ""], "strlen"));
// se almacena el grado al que es promovido
// para el   grado actual los estudiantes
// de este grado
$promovido = $gr->promovido; //$datog['promovido'];

// objeto de la clase jornada
$jo = new jornada();
$jo->get_jornada_por_id($id_jornada);

// objeto tipo matricula docente
$md = new matricula_docente();
// creo un objeto tipo calificaciones (necesario para el segundo bucle)
$notax = new calificaciones();
// creo un objeto tipo logro
$lo = new logro();

// ================================================================
// PRE-CARGA OPTIMIZADA — reemplaza miles de queries individuales
// con un conjunto de bulk queries ejecutadas UNA sola vez.
// ================================================================



// -------------------------------------------------------------------
// 1. Cargar áreas y materias del grado UNA SOLA VEZ (fuera del bucle)
// -------------------------------------------------------------------
$area_obj = new area();
$lista_a = $area_obj->get_areas_grado($id_grado);  // [ id_area => [nombre, cantidad] ]

// Construir mapa materia → area y lista plana de ids de materias
// $materias_con_area[$id_materia] = $id_area
$materias_con_area = [];   // id_materia => id_area
$materias_por_area = [];   // id_area => [id_materia => nombre_materia]

$m_obj = new materia();
foreach ($lista_a as $id_area => $area_data) {
    $lista_m = $m_obj->get_materias_por_grado_area($id_grado, $id_area);
    $materias_por_area[$id_area] = $lista_m;
    foreach ($lista_m as $id_materia => $nombre_materia) {
        $materias_con_area[$id_materia] = $id_area;
    }
}

// -------------------------------------------------------------------
// 2. Cargar datos de alumnos en una sola query
// -------------------------------------------------------------------
$alumnos_cache = alumnos::get_alumnos_bulk($list);


// -------------------------------------------------------------------
// 3. Cargar docentes del grado en una sola query
// -------------------------------------------------------------------
$docentes_cache = $md->get_docentes_grado(
    intval($id_grado),
    intval($id_jornada),
    intval($id_curso),
    intval($year)
);

// -------------------------------------------------------------------
// 4. Cargar TODAS las notas y recuperaciones en 2 queries
// -------------------------------------------------------------------
$tab_calificaciones = $notax->get_notas_bulk($list, $materias_con_area, intval($year));
// matriz de tres dimensiones que almacena la calificacion de un 
// alumno  en una materia en durante el periodo academico
$spot = [[]];

// calculo la nota de cada estudiante por materia en un periodo dado
foreach ($tab_calificaciones as $em) {

    // ciclo de repeticion for
    // por cada fila de materias - estudiantes 
    for ($p = 1; $p < 5; $p++) {

        // la materia disciplina (id_materia = 20) tiene una sola nota
        // por periodo almacenada en las columnas D_p1 ... D_p4
        if (intval($em["id_materia"]) === 20) {
            $spot[$em["id_alumno"]][$materias_con_area[$em["id_materia"]]][$em["id_materia"]][$p] = floatval($em["D_p" . $p] ?? 0);
            continue;
        }

        // se calcula  la cantidad base a sumar
        // a la semana del periodo  1 para desplazarla 
        // a los otros perdiodos restantes
        $base = 8 * ($p - 1);
        //  acumulado  de calificaciones
        $spot[$em["id_alumno"]][$materias_con_area[$em["id_materia"]]][$em["id_materia"]][$p] = ($em[strval($base + 1) . "A"] * $arr_ponderados["A"] +
            $em[strval($base + 1) . "B"] * $arr_ponderados["B"] +
            $em[strval($base + 1) . "C"] * $arr_ponderados["C"] +
            $em[strval($base + 1) . "D"] * $arr_ponderados["D"] +
            $em[strval($base + 1) . "E"] * $arr_ponderados["E"] +
            $em[strval($base + 1) . "F"] * $arr_ponderados["F"] +
            $em[strval($base + 1) . "G"] * $arr_ponderados["G"] +

            $em[strval($base + 2) . "A"] * $arr_ponderados["A"] +
            $em[strval($base + 2) . "B"] * $arr_ponderados["B"] +
            $em[strval($base + 2) . "C"] * $arr_ponderados["C"] +
            $em[strval($base + 2) . "D"] * $arr_ponderados["D"] +
            $em[strval($base + 2) . "E"] * $arr_ponderados["E"] +
            $em[strval($base + 2) . "F"] * $arr_ponderados["F"] +
            $em[strval($base + 2) . "G"] * $arr_ponderados["G"] +

            $em[strval($base + 3) . "A"] * $arr_ponderados["A"] +
            $em[strval($base + 3) . "B"] * $arr_ponderados["B"] +
            $em[strval($base + 3) . "C"] * $arr_ponderados["C"] +
            $em[strval($base + 3) . "D"] * $arr_ponderados["D"] +
            $em[strval($base + 3) . "E"] * $arr_ponderados["E"] +
            $em[strval($base + 3) . "F"] * $arr_ponderados["F"] +
            $em[strval($base + 3) . "G"] * $arr_ponderados["G"] +

            $em[strval($base + 4) . "A"] * $arr_ponderados["A"] +
            $em[strval($base + 4) . "B"] * $arr_ponderados["B"] +
            $em[strval($base + 4) . "C"] * $arr_ponderados["C"] +
            $em[strval($base + 4) . "D"] * $arr_ponderados["D"] +
            $em[strval($base + 4) . "E"] * $arr_ponderados["E"] +
            $em[strval($base + 4) . "F"] * $arr_ponderados["F"] +
            $em[strval($base + 4) . "G"] * $arr_ponderados["G"] +
            $em[strval($base + 4) . "H"] * $arr_ponderados["H"] +

            $em[strval($base + 5) . "B"] * $arr_ponderados["B"] +
            $em[strval($base + 5) . "C"] * $arr_ponderados["C"] +
            $em[strval($base + 5) . "D"] * $arr_ponderados["D"] +
            $em[strval($base + 5) . "E"] * $arr_ponderados["E"] +
            $em[strval($base + 5) . "F"] * $arr_ponderados["F"] +
            $em[strval($base + 5) . "G"] * $arr_ponderados["G"] +

            $em[strval($base + 6) . "A"] * $arr_ponderados["A"] +
            $em[strval($base + 6) . "B"] * $arr_ponderados["B"] +
            $em[strval($base + 6) . "C"] * $arr_ponderados["C"] +
            $em[strval($base + 6) . "D"] * $arr_ponderados["D"] +
            $em[strval($base + 6) . "E"] * $arr_ponderados["E"] +
            $em[strval($base + 6) . "F"] * $arr_ponderados["F"] +
            $em[strval($base + 6) . "G"] * $arr_ponderados["G"] +

            $em[strval($base + 7) . "A"] * $arr_ponderados["A"] +
            $em[strval($base + 7) . "B"] * $arr_ponderados["B"] +
            $em[strval($base + 7) . "C"] * $arr_ponderados["C"] +
            $em[strval($base + 7) . "D"] * $arr_ponderados["D"] +
            $em[strval($base + 7) . "E"] * $arr_ponderados["E"] +
            $em[strval($base + 7) . "F"] * $arr_ponderados["F"] +
            $em[strval($base + 7) . "G"] * $arr_ponderados["G"] +

            $em[strval($base + 8) . "E"] * $arr_ponderados["E"] +
            $em[strval($base + 8) . "F"] * $arr_ponderados["F"] +
            $em[strval($base + 8) . "G"] * $arr_ponderados["G"] +
            $em[strval($base + 8) . "I"] * $arr_ponderados["I"] +
            $em[strval($base + 8) . "J"] * $arr_ponderados["J"]) / 100;
    }
}


// notas semanales de disciplina (id_materia = 20) del periodo actual.
// cada periodo tiene 8 semanas; se grafican las semanas base+1 a base+7
// (ej. periodo 3: D17 - D23) ya que la semana 8 se consigna en D_p{periodo}
$base_disc = 8 * ($id_periodo - 1);
$semanas_disc = [];
for ($s = $base_disc + 1; $s <= $base_disc + 7; $s++) {
    $semanas_disc["D" . $s] = "Sem " . $s;
}
$disciplina_semanas = [];
foreach ($tab_calificaciones as $ed) {
    if (intval($ed["id_materia"]) === 20) {
        foreach ($semanas_disc as $col => $etq) {
            $disciplina_semanas[$ed["id_alumno"]][$col] = $ed[$col] ?? null;
        }
    }
}


// Establezco el array de  recuperaciones
foreach ($tab_calificaciones as $er) {
    // ciclo para recorrer los periodos
    for ($p = 1; $p < 5; $p++) {
        // asigno la nota de recuperacion
        $recuperacion[$er["id_alumno"]][$materias_con_area[$er["id_materia"]]][$er["id_materia"]][$p] = $er["R" . strval($p)];
    }
}


//------------------------------------------------------------------------
// 6. Comparo la nota acumulada vs la recuperacion y obtengo la mayor de las dos
//------------------------------------------------------------------------

// construto el array de notas tomando la mayor  de las notas 
// entre el spot y recuperacion
$notas = [];

// por cada estudiante
foreach ($spot as $ks => $s) {
    // por cada area
    foreach ($s as $ka => $a) {
        // por cada materia
        foreach ($a as $km => $m) {
            // por cada periodo
            foreach ($m as $p => $k) {

                // si la recuperacion es mayor que el spot
                if ($recuperacion[$ks][$ka][$km][$p] > $spot[$ks][$ka][$km][$p]) {
                    // guardo en la nota definitiva la de recuperacion
                    $notas[$ks][$ka][$km][$p] = $recuperacion[$ks][$ka][$km][$p];
                } else {
                    // la nota es la del spot
                    $notas[$ks][$ka][$km][$p] = $k;
                }
            }
        }
    }
}


// -------------------------------------------------------------------
// 7. Cargar todos los logros del periodo en 1 query
// -------------------------------------------------------------------
$logros_cache = $notax->get_logros_bulk(
    $list,
    array_keys($materias_con_area),
    intval($year),
    intval($id_periodo)
);

// -------------------------------------------------------------------
// 8. Calcular promedios y posiciones con los arrays ya llenos
// -------------------------------------------------------------------

$promedio = [];

// por cada estudiante

foreach ($notas as $ke => $notas_areas) {

    // coloco en cero el acumulado para un estudiante
    $acc = 0;
    // contador de materias
    $c_materias = 0;
    // recorre las mateias
    foreach ($notas_areas as $nota_materia) {
        // acumulo el acumulado de notas
        foreach ($nota_materia as $nota_periodo) {
            $acc = $nota_periodo[$id_periodo] + $acc;
            //se incrementa el numero de materias
            $c_materias++;
        }
    }

    // asigno el promedio
    $promedio[$ke] = $acc / $c_materias;
}

//echo var_dump($promeedio);
// ORDENO EL PROMEDIO
arsort($promedio);
// contador de posicion
$con_p = 1;

// array que guarda las posiciones
$posicion = array();

foreach ($promedio as $pr => $prom) {
    //echo $pr. " -->".$prom."<br>----<br>";
    $posicion[$pr] = $con_p;
    $con_p++;
}

// ESTRUCTURA DE REPETICION PARA CADA ESTUDIANTE
// Esta estructura se repite por cada estudiante
// con el fin de mostrar el boletin impreso


foreach ($list as $e) {


    // uso el cache de alumnos pre-cargado
    $estudiante = $alumnos_cache[$e] ?? ['nombres' => '', 'apellidos' => ''];

    //ENCABEZADO DE CELDAS	//////////////////////////////
    //usando la libreria FPDF
    $pdf->AddPage();
    $pdf->Ln(5);
    $pdf->SetFillColor(172, 172, 172);
    $pdf->SetFont('Arial', 'B', 10);
    $pdf->Cell(20, 5, 'No', 1, 0, 'C', true);
    $pdf->Cell(75, 5, enc('Nombre del estudiante'), 1, 0, 'C', true);
    $pdf->Cell(20, 5, enc('Grado'), 1, 0, 'C', true);
    $pdf->Cell(20, 5, enc('Jornada'), 1, 0, 'C', true);
    $pdf->Cell(25, 5, enc('Año lectivo'), 1, 0, 'C', true);
    $pdf->Cell(20, 5, enc('Puesto'), 1, 0, 'C', true);
    $pdf->Ln();
    $pdf->Cell(20, 5, $e, 1, 0, 'C');
    $pdf->Cell(75, 5, enc(mb_strtoupper($estudiante['nombres'] . " " . $estudiante['apellidos'], 'UTF-8')), 1, 0, 'C');
    $pdf->Cell(20, 5, enc($nivel), 1, 0, 'C');
    $pdf->Cell(20, 5, enc($jo->jornada), 1, 0, 'C');
    $pdf->Cell(25, 5, $year, 1, 0, 'C');
    $pdf->SetFillColor(0, 0, 0);
    $pdf->SetTextColor(255, 255, 255);
    // si esta en el grupo de posiciones
    if (array_key_exists($e, $posicion)) {
        $pdf->Cell(20, 5, $posicion[$e], 1, 0, 'C', true);
    }
    $pdf->SetTextColor(0);

    $pdf->Ln(3);

    // xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx

    // encabezado para la tabla resumen
    //

    $pdf->Ln(3);
    $pdf->SetFillColor(200, 200, 200);
    $pdf->SetFont('Arial', 'B', 7);
    $pdf->Cell(50, 3, 'Area', 1, 0, 'C', true);
    $pdf->Cell(50, 3, 'Materia', 1, 0, 'C', true);
    $pdf->Cell(15, 3, 'Periodo 1', 1, 0, 'C', true);
    $pdf->Cell(15, 3, 'Periodo 2', 1, 0, 'C', true);
    $pdf->Cell(15, 3, 'Periodo 3', 1, 0, 'C', true);
    $pdf->Cell(15, 3, 'Periodo 4', 1, 0, 'C', true);
    $pdf->Cell(20, 3, 'Acumulado', 1, 0, 'C', true);
    $pdf->Ln(3);

    // numero materias
    $num_m = 0;
    // areas perdidas
    $a_perdidas = 0;
    // materias perdidas
    $materia_perdidas = 0;
    // $lista_a ya está cargada antes del bucle (cache global)


    /////////////////////////////////////////////////////
    //                                                 //
    //    TABLA DE NOTAS                               //
    //                                                 //
    /////////////////////////////////////////////////////



    //por cada area que debe evaluar el grado muestro ..
    foreach ($lista_a as $id_area => $a) {

        // variables de repeticion de area
        $avg = 0;
        $avg_a = 0;
        // obtengo el area
        $area = $a[0];
        // obtengo la cantidad de materias del area
        $cantidad = $a[1];
        //variables de cada area
        $nota_a = array(); // array que contiene las notas de cada area
        $nota_r = array(); // array que contiene las notas del area con recuperacion
        $materia_a = 0; //contador de materias del area inicia en 1
        $recupero = false;

        // uso el cache de materias pre-cargado
        $lista_m_a = $materias_por_area[$id_area] ?? [];
        // defino el tipo de fuente
        $pdf->SetFont('Arial', 'B', 7);
        // 
        $pdf->Cell(50, 3 * $cantidad, enc($area), 1, 0, 'L');
        // obtengo la coordenada en X en la cual termino de imprimirse la caja
        // del area, par a partir de ahí comenzar a escribir las materias
        $x = $pdf->GetX();


        // array multidimencional de dos niveles
        // para cada estudiante, que define el
        // area y la materia con la recuperacion corregida

        $spot_x = array(array());

        //por cada materia imprimo una fila
        foreach ($lista_m_a as $id_materia => $materia) {
            // Coloca la coordenada en x donde se escribira
            // la siguiente linea
            $pdf->SetX($x);
            // Se crea los campos para mostrar cada materia
            $pdf->Cell(50, 3, enc($materia), 1, 0, 'L');

            // en las variables $p1 ... $p2
            // inicializamos los acumuladores
            $p1 = 0; // periodo 1
            $p2 = 0; // periodo 2
            $p3 = 0; // periodo 3
            $p4 = 0; // periodo 4


            // Variables que almacenan la recuperacion  del periodo 
            $r1 = 0; // recuperacion periodo 1
            $r2 = 0; // recuperacion periodo 2
            $r3 = 0; // recuperacion periodo 3
            $r4 = 0; // recuperacion periodo 4



            // OBTENGO LA NOTA DE LOS PERIODOS ALMACENADA EN EL ARRAY
            // spot para las notas y recuperacion para la recuperacion

            // PRIMER PERIODO

            // obtengo la nota del periodo
            $p1 = number_format($spot[$e][$id_area][$id_materia][1] ?? 0, 1, '.', '');

            // si hay cargada una recuperacion para el primer periodo
            if (isset($recuperacion[$e][$id_area][$id_materia][1])) {
                $r1 = number_format($recuperacion[$e][$id_area][$id_materia][1] ?? 0, 1, '.', '');
            }

            // validación de los valores máximos coloco cinco 
            if ($p1 > 5.0) {
                $p1 = number_format(5.0, 1, '.', '');
            }

            // SEGNDO PERIODO

            // obtengo la nota para el segundo periodo
            $p2 = number_format($spot[$e][$id_area][$id_materia][2] ?? 0, 1, '.', '');

            // si hay cargada una recuperacion para el segundo periodo
            if (isset($recuperacion[$e][$id_area][$id_materia][2])) {
                $r2 = number_format($recuperacion[$e][$id_area][$id_materia][2] ?? 0, 1, '.', '');
            }

            // validación de valores máximos
            if ($p2 > 5.0) {
                $p2 = number_format(5.0, 1, '.', '');
            }

            // TERCER PERIODO

            // obtengo la nota del tercer periodo
            $p3 = number_format($spot[$e][$id_area][$id_materia][3] ?? 0, 1, '.', '');
            // si hay una recuperacion cargada para el periodo 3
            if (isset($recuperacion[$e][$id_area][$id_materia][3])) {
                $r3 = number_format($recuperacion[$e][$id_area][$id_materia][3] ?? 0, 1, '.', '');
            }
            // validación de valores máximos
            if ($p3 > 5.0) {
                $p3 = number_format(5.0, 1, '.', '');
            }

            // CUARTO PERIODO

            // obtengo la nota del cuarto periodo
            $p4 = number_format($spot[$e][$id_area][$id_materia][4] ?? 0, 1, '.', '');
            // si hay cargada  una recuperacion para el periodo 4
            if (isset($recuperacion[$e][$id_area][$id_materia][4])) {
                $r4 = number_format($recuperacion[$e][$id_area][$id_materia][4] ?? 0, 1, '.', '');
            }
            // validación de valores máximos
            if ($p4 > 5.0) {
                $p4 = number_format(5.0, 1, '.', '');
            }


            ////////////////////////////////////////////////////////////////////////////
            // RETORNO UN VALOR VACIO EN CASO DE QUE LA NOTA ES CERO                  //
            ////////////////////////////////////////////////////////////////////////////

            if ($p1 == 0.0) {
                $p1 = "";
            }
            if ($p2 == 0.0 || $id_periodo < 2) {
                $p2 = "";
            }
            if ($p3 == 0.0 || $id_periodo < 3) {
                $p3 = "";
            }
            if ($p4 == 0.0 || $id_periodo < 4) {
                $p4 = "";
            }


            if ($r1 == 0.0) {
                $r1 = "";
            }
            if ($r2 == 0.0 || $id_periodo < 2) {
                $r2 = "";
            }
            if ($r3 == 0.0 || $id_periodo < 3) {
                $r3 = "";
            }
            if ($r4 == 0.0 || $id_periodo < 4) {
                $r4 = "";
            }

            ////////////////////////////////////////////////////////////////////////////
            // DECIDE SI IMPRIMIR EL ROJO O EL BLANCO                                 //
            ////////////////////////////////////////////////////////////////////////////

            // PRIMER PERIODO 

            // si hay recuperacion del primer periodo
            if ($r1) {
                // si la recuperacion es menor que 3 y mayorque cero
                if ($r1 < 3 and $r1 > 0.1) {
                    // imprimo en rojo
                    $pdf->SetFillColor(255, 0, 0);
                } // pintar de rojo
                else {
                    // imprimo en blanco
                    $pdf->SetFillColor(255, 255, 255);
                }
                // imprimo la recuperacion junto a la nota
                $pdf->Cell(15, 3, $p1 . " [$r1]", 1, 0, 'C', true); // imprime el primer periodo
            } else {
                // si  no hay recuperacion del primer periodo reviso
                // si la nota es menor que 3 y mayor que uno
                if ($p1 < 3 and $p1 > 0.1) {
                    // imprimo en rojo
                    $pdf->SetFillColor(255, 0, 0);
                } // pintar de rojo
                else {
                    // imprimo en blanco
                    $pdf->SetFillColor(255, 255, 255);
                }
                // imprimo solamente la nota
                $pdf->Cell(15, 3, $p1, 1, 0, 'C', true); // imprime el primer periodo
            }

            ////////////////////////////////////////////////////////////////
            // SEGUNDO PERIODO


            // si hay recuperacion del segundo periodo
            if ($r2) {
                // si la recuperacion es menor que tres y mayor que cero
                if ($r2 < 3 and $r2 > 0.1 and $id_periodo > 1) {
                    // pinto la celda de rojo
                    $pdf->SetFillColor(255, 0, 0);
                } // pintar de rojo
                else {
                    // pinto la celda de blanco
                    $pdf->SetFillColor(255, 255, 255);
                }

                // coloca la nota del segundo periodo  a partir del mismo
                if ($id_periodo > 1) {
                    // imprimo la nota y la recupracion del segundo periodo
                    $pdf->Cell(15, 3, $p2 . " [$r2]", 1, 0, 'C', true);
                } else {
                    // si es el primer periodo dejo la celda en blanco
                    $pdf->Cell(15, 3, '', 1, 0, 'C', true);
                }
            }
            // si no hay recuperacion del segundo periodo
            else {
                // si la nota es menor que tres y mayor que cero
                if ($p2 < 3 and $p2 > 0.1 and $id_periodo > 1) {
                    // imprimo de rojo
                    $pdf->SetFillColor(255, 0, 0);
                } // pintar de rojo
                else {
                    // imprimo de blanco
                    $pdf->SetFillColor(255, 255, 255);
                }

                // coloca la nota del segundo periodo  a partir del mismo
                if ($id_periodo > 1) {
                    $pdf->Cell(15, 3, $p2, 1, 0, 'C', true);
                } else {
                    $pdf->Cell(15, 3, '', 1, 0, 'C', true);
                }
            }

            ////////////////////////////////////////////////////////////////
            // TERCER PERIODO 

            // si hay recuperacion del tercer periodo            
            if ($r3) {
                // si la recuperacion es menor que 3 y mayor que cero 
                if ($r3 < 3 and $r3 > 0.1 and $id_periodo > 2) {
                    $pdf->SetFillColor(255, 0, 0);
                } // pintar de rojo
                else {
                    $pdf->SetFillColor(255, 255, 255);
                }

                // coloca la nota del tercer periodo  a partir del mismo
                if ($id_periodo > 2) {
                    $pdf->Cell(15, 3, $p3 . " [$r3]", 1, 0, 'C', true);
                } else {
                    $pdf->Cell(15, 3, '', 1, 0, 'C', true);
                }
            } else {
                // pinta de rojo  la celda del tercer periodo si la nota es baja
                if ($p3 < 3 and $p3 > 0.1 and $id_periodo > 2) {
                    $pdf->SetFillColor(255, 0, 0);
                } // pintar de rojo
                else {
                    $pdf->SetFillColor(255, 255, 255);
                }

                // coloca la nota del tercer periodo  a partir del mismo
                if ($id_periodo > 2) {
                    $pdf->Cell(15, 3, $p3, 1, 0, 'C', true);
                } else {
                    $pdf->Cell(15, 3, '', 1, 0, 'C', true);
                }
            }

            ///////////////////////////////////////////////////////////////
            // CUARTO PERIODO

            // si tiene recuperacion del cuarto periodo
            if ($r4) {
                // si la recuperacion es menor que 3 y mayor que cero
                if ($r4 < 3 and $r4 > 0.1 and $id_periodo > 3) {
                    $pdf->SetFillColor(255, 0, 0);
                } // pintar de rojo
                else {
                    $pdf->SetFillColor(255, 255, 255);
                }

                // coloca la nota del cuarto  periodo  a partir del mismo
                if ($id_periodo > 3) {
                    $pdf->Cell(15, 3, $p4 . " [$r4]", 1, 0, 'C', true);
                } else {
                    $pdf->Cell(15, 3, '', 1, 0, 'C', true);
                }
            } else {
                // pinta de rojo  la celda del tercer periodo si la nota es baja
                if ($p4 < 3 and $p3 > 0.1 and $id_periodo > 3) {
                    $pdf->SetFillColor(255, 0, 0);
                } // pintar de rojo
                else {
                    $pdf->SetFillColor(255, 255, 255);
                }

                // coloca la nota del cuarto  periodo  a partir del mismo
                if ($id_periodo > 3) {
                    $pdf->Cell(15, 3, $p4, 1, 0, 'C', true);
                } else {
                    $pdf->Cell(15, 3, '', 1, 0, 'C', true);
                }
            }

            ///////////////////////////////////////////////////////////
            // Area de definicion del acumulado de cada materia      //
            ///////////////////////////////////////////////////////////


            // Si el periodo es el primero el acumulado se define de la siguiente manera
            if ($id_periodo == 1) {

                // asigno las notas de los periodos a las variables $p ..
                $p1 = $spot[$e][$id_area][$id_materia][1] ?? 0.0;

                // si tiene una nota de recuperacion cargada del periodo 1
                if (isset($recuperacion[$e][$id_area][$id_materia][1])) {
                    // si la recuperacion es mayor que 0
                    if ($recuperacion[$e][$id_area][$id_materia][1] > 0) {
                        // se remplaza la nota
                        $p1 = $recuperacion[$e][$id_area][$id_materia][1];
                    }
                }

                // calculo el acumulado como la cuarta parte del año
                $ac = ($p1) / 4;
                // lo guardo en el array el acumulado del periodo 
                $spot_x[$id_area][$id_materia] = $ac;
            }

            // si el periodo es el segundo el acumulado se define de la siguiente manera
            elseif ($id_periodo == 2) {

                // asigno las notas de los periodos a las variables $p ..
                $p1 = $spot[$e][$id_area][$id_materia][1] ?? 0.0;
                $p2 = $spot[$e][$id_area][$id_materia][2] ?? 0.0;

                // si tiene una nota cargada del periodo 1
                if (isset($recuperacion[$e][$id_area][$id_materia][1])) {
                    // si la recuperacion es mayor que 0
                    if ($recuperacion[$e][$id_area][$id_materia][1] > 0) {
                        // se remplaza la nota
                        $p1 = $recuperacion[$e][$id_area][$id_materia][1];
                    }
                }

                // si tiene una nota cargada del periodo 2
                if (isset($recuperacion[$e][$id_area][$id_materia][2])) {
                    // si la recuperacion es mayor que 0
                    if ($recuperacion[$e][$id_area][$id_materia][2] > 0) {
                        // se remplaza la nota
                        $p2 = $recuperacion[$e][$id_area][$id_materia][2];
                    }
                }

                // calculo el acumulado para el segundo periodo 
                $ac = ($p1 + $p2) / 4;
                // lo guardo en el array el acumulado del periodo 
                $spot_x[$id_area][$id_materia] = $ac;
            }

            // si el periodo es el tercero el acumulado se define de la siguiente manera
            elseif ($id_periodo == 3) {

                // asigno las notas de los periodos a las variables $p ..
                $p1 = $spot[$e][$id_area][$id_materia][1] ?? 0.0;
                $p2 = $spot[$e][$id_area][$id_materia][2] ?? 0.0;
                $p3 = $spot[$e][$id_area][$id_materia][3] ?? 0.0;


                // si tiene una nota cargada del periodo 1
                if (isset($recuperacion[$e][$id_area][$id_materia][1])) {
                    // si la recuperacion es mayor que 0
                    if ($recuperacion[$e][$id_area][$id_materia][1] > 0) {
                        // se remplaza la nota
                        $p1 = $recuperacion[$e][$id_area][$id_materia][1];
                    }
                }

                // si tiene una nota cargada del periodo 2
                if (isset($recuperacion[$e][$id_area][$id_materia][2])) {
                    // si la recuperacion es mayor que 0
                    if ($recuperacion[$e][$id_area][$id_materia][2] > 0) {
                        // se remplaza la nota
                        $p2 = $recuperacion[$e][$id_area][$id_materia][2];
                    }
                }

                // si tiene una nota cargada del periodo 3
                if (isset($recuperacion[$e][$id_area][$id_materia][3])) {
                    // si la recuperacion es mayor que 0
                    if ($recuperacion[$e][$id_area][$id_materia][3] > 0) {
                        // se remplaza la nota
                        $p3 = $recuperacion[$e][$id_area][$id_materia][3];
                    }
                }


                // calculo el acumulado para el cuarto periodo 
                $ac = ($p1 + $p2 + $p3) / 4;
                // lo guardo en el array el acumulado del periodo 
                $spot_x[$id_area][$id_materia] = $ac;
            }

            // si es el cuarto periodo el acumulado se define de la siguiente manera
            elseif ($id_periodo == 4) {

                // asigno las notas de los periodos a las variables $p ..
                $p1 = $spot[$e][$id_area][$id_materia][1] ?? 0.0;
                $p2 = $spot[$e][$id_area][$id_materia][2] ?? 0.0;
                $p3 = $spot[$e][$id_area][$id_materia][3] ?? 0.0;
                $p4 = $spot[$e][$id_area][$id_materia][4] ?? 0.0;

                // si tiene una nota cargada del periodo 1
                if (isset($recuperacion[$e][$id_area][$id_materia][1])) {
                    // si la recuperacion es mayor que 0
                    if ($recuperacion[$e][$id_area][$id_materia][1] > 0) {
                        // se remplaza la nota
                        $p1 = $recuperacion[$e][$id_area][$id_materia][1];
                    }
                }

                // si tiene una nota cargada del periodo 2
                if (isset($recuperacion[$e][$id_area][$id_materia][2])) {
                    // si la recuperacion es mayor que 0
                    if ($recuperacion[$e][$id_area][$id_materia][2] > 0) {
                        // se remplaza la nota
                        $p2 = $recuperacion[$e][$id_area][$id_materia][2];
                    }
                }

                // si tiene una nota cargada del periodo 3
                if (isset($recuperacion[$e][$id_area][$id_materia][3])) {
                    // si la recuperacion es mayor que 0
                    if ($recuperacion[$e][$id_area][$id_materia][3] > 0) {
                        // se remplaza la nota
                        $p3 = $recuperacion[$e][$id_area][$id_materia][3];
                    }
                }

                // si tiene una nota cargada del periodo 4
                if (isset($recuperacion[$e][$id_area][$id_materia][4])) {
                    // si la recuperacion es mayor que 0
                    if ($recuperacion[$e][$id_area][$id_materia][4] > 0) {
                        // se remplaza la nota
                        $p4 = $recuperacion[$e][$id_area][$id_materia][4];
                    }
                }

                // calculo el acumulado para el cuarto periodo
                $ac = ($p1 + $p2 + $p3 + $p4) / 4;
                // lo guardo en el array el acumulado del periodo 
                $spot_x[$id_area][$id_materia] = $ac;
                //echo "<br> datos para area $id_area y materia $id_materia =".$spot_x[$id_area][$id_materia]. "";
            }

            $abajo = floor_decimals($ac, 1);
            $pdf->Cell(20, 3, number_format($abajo ?? 0, 1, '.'), 1, 0, 'C', false); // coloca la nota acumulada
            // numero de materia      
            $num_m = $num_m + 1;
            $pdf->Ln(3);
        } // fin de materias

        // Si se trata del cuarto periodo cacúlo la nota del area en base
        // al acumulado
        if ($id_periodo == 4) {

            $nota_a[$materia_a] = $ac; // gurado la nota acumulada en el vector del area

        } else {
            $nota_a[$materia_a] = $spot[$e][$id_area][$id_materia][$id_periodo] ?? 0.0; // nota  de la materia
        }

        // ciclo de repeticion para cada area
        // se ejecuta como tantas materias tenga el area
        // echo var_dump($spot_x[$id_area]);

        foreach ($spot_x[$id_area] as $id_m => $mat) {
            // calculo una sumatoria
            $avg_a = $mat + $avg_a;
            // incremento las materias perdidas
            // si es menor que tres y diferente
            // de disciplina.
            if ($mat < 3 and $id_m !== 20) {
                //echo "<br>materia perdida  con $mat, en la materia $id_m  para el estudiante $e";
                $materia_perdidas++;
            }
        }

        // echo "<br> Cantidad ".count($spot[$e][$id_area]);
        // promedio del area
        // (se divide por la cantidad de materias del area, igual que en certificado.php)
        if (!empty($spot_x[$id_area])) {
            $avg_a = $avg_a / count($spot_x[$id_area]);
        } else {
            $avg_a = 0;
        }

        // echo "<br><b>promedio </b> $avg_a";
        // si el promedio del área es menor que tres se incrementa el número de areas perdidas
        // (convivencia, area 12, no se cuenta)
        if ($avg_a < 3 and $id_area !== 12) {
            $a_perdidas++;
        }


        // se da formato al numero de areas perdidas
        //$avg_a = number_format($avg_a ?? 0, 1, '.', ''); // se calcula el promedio del area

        //$avg_at = number_format($avg_at, 1, '.', '');

        $pdf->SetFillColor(200, 200, 200); // se define el color de fondo

        // valor redondeado por debajo
        $pdf->Cell(160, 3, enc("Total " . $area), 1, 0, 'L', true);
        // redondeado por debajo
        $abajo = floor_decimals($avg_a, 1);
        $pdf->Cell(20, 3, number_format($abajo ?? 0, 1, '.'), 1, 0, 'C', true);
        $pdf->SetFillColor(255, 255, 255); // se restablece el color blanco
        $pdf->Ln(3);
    }

    //fin de areas

    $pdf->Cell(50, 3, "Promedio: " . number_format($promedio[$e] ?? 0, 1, '.'), 1, 0, 'L');
    // si hay notas perdidas
    if (($materia_perdidas or $a_perdidas) and $id_periodo == 4) {
        $pdf->Cell(50, 3, "Materias: " . $num_m . ", perdidas : " . $materia_perdidas, 1, 0, 'L');
        $pdf->Cell(80, 3, "Areas Perdidas: " . $a_perdidas, 1, 0, 'L');
    } else {
        $pdf->Cell(50, 3, "Materias: " . $num_m, 1, 0, 'L');
        $pdf->Cell(80, 3, "", 1, 0, 'L');
    }

    $pdf->Ln(5);
    // titulo del grafico
    $g_titulo = enc("Evolución de la disciplina");

    // son las etiquetas en x
    $etiquetas_x = [];

    // ciclo de repeticion for
    // para explorar las siete calificaciones parciales de
    // disciplina
    for ($ss = 1; $ss < 9; $ss++) {
        // obtengo los atributos de la semana
        $num_semana = 8 * ($id_periodo - 1) + $ss;
        $g_semana->get_semana_ano($num_semana, $year);

        // agrego una fila al array, si la semana no tiene fecha
        // registrada se usa el numero de la semana como etiqueta
        if (!empty($g_semana->fin)) {
            array_push($etiquetas_x, formatearFecha($g_semana->fin));
        } else {
            array_push($etiquetas_x, "Semana " . $num_semana);
        }
    }

    // inicializo el array para guardar las notas de disciplina
    $nota_disciplina = [];


    // Establezco el array de  recuperaciones
    foreach ($tab_calificaciones as $er) {
        // ciclo para recorrer los periodos

        // asigno la nota de recuperacion
        if ($er["id_alumno"] == $e and $er["id_materia"] == 20) {

            // alimento el array de disciplina
            $nota_disciplina[1] = $er["D" . strval(8 * ($id_periodo - 1) + 1)];
            $nota_disciplina[2] = $er["D" . strval(8 * ($id_periodo - 1) + 2)];
            $nota_disciplina[3] = $er["D" . strval(8 * ($id_periodo - 1) + 3)];
            $nota_disciplina[4] = $er["D" . strval(8 * ($id_periodo - 1) + 4)];
            $nota_disciplina[5] = $er["D" . strval(8 * ($id_periodo - 1) + 5)];
            $nota_disciplina[6] = $er["D" . strval(8 * ($id_periodo - 1) + 6)];
            $nota_disciplina[7] = $er["D" . strval(8 * ($id_periodo - 1) + 7)];
            $nota_disciplina[8] = $er["D" . strval(8 * ($id_periodo - 1) + 8)];
            break;
        }
    }

    // si se tienen las notas de disciplina
    if (isset($nota_disciplina[1])) {
        $g_notas = [
            $nota_disciplina[1],
            $nota_disciplina[2],
            $nota_disciplina[3],
            $nota_disciplina[4],
            $nota_disciplina[5],
            $nota_disciplina[6],
            $nota_disciplina[7],
            $nota_disciplina[8]
        ];
        // crea un grafico de linea
        $pdf->GraficoLinea($g_titulo, $etiquetas_x, $g_notas);
        //detalle de cada materia
    }

    $pdf->Ln(3);

    $pdf->Cell(180, 5, enc('Escala de valoración'), 0, 0, 'L');
    $pdf->Ln(6);
    $pdf->SetFillColor(0, 200, 0);
    $pdf->Cell(5, 5, "", 1, 0, 'L', true);
    $pdf->Cell(40, 5, enc("Nivel superior: 4.8 a 5.0"), 0, 0, 'L');
    $pdf->SetFillColor(0, 204, 255);
    $pdf->Cell(5, 5, "", 1, 0, 'L', true);
    $pdf->Cell(40, 5, enc("Nivel alto: 4.1 a 4.7"), 0, 0, 'L');


    $pdf->SetFillColor(255, 230, 0);
    $pdf->Cell(5, 5, "", 1, 0, 'L', true);
    $pdf->Cell(40, 5, enc("NIVEL BÁSICO: 3.0 a 4.0"), 0, 0, 'L');

    $pdf->SetFillColor(255, 0, 0);
    $pdf->Cell(5, 5, "", 1, 0, 'L', true);
    $pdf->Cell(40, 5, enc(" NIVEL BAJO: 1.0 a 2.9"), 0, 0, 'L');
    $pdf->Ln(5);

    $pdf->Ln(2);
    $pdf->SetFillColor(180, 180, 180);
    $pdf->SetFont('Arial', 'B', 12);

    // Si estamos en el cuarto periodo 
    if ($id_periodo == 4) {
        // si pierde tres o mas areas es reprobado,
        // si pierde una o dos es aplazado (mismo criterio que certificado.php)
        if ($a_perdidas >= 3) {
            $pdf->Cell(180, 8, "REPROBADO", 0, 0, 'C', true);
        } elseif ($a_perdidas > 0) {

            $pdf->Cell(180, 8, "APLAZADO", 0, 0, 'C', true);
        } else {
            $pdf->SetFillColor(0, 143, 57);
            $pdf->SetTextColor(255);
            $pdf->Cell(180, 8, "APROBADO", 0, 0, 'C', true);
        }
    }

    $pdf->Ln(12);
    $pdf->SetFont('Arial', 'B', 7);
    $pdf->SetTextColor(0);

    // xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx
    //    	FICHA DE DESCRIPCION DE LOGROS

    // por cada area que debe evaluar el grado muestro ..
    foreach ($lista_a as $id_area => $a) {

        // obtengo el area
        $area = $a[0];
        $logros = "logros";

        $pdf->SetFillColor(230, 230, 230);
        $pdf->SetFont('Arial', 'B', 8);
        $pdf->Cell(180, 5, enc('Aréa : ' . $area), 1, 0, 'L', true);
        $pdf->Ln(5);
        $lista_m_a = $materias_por_area[$id_area] ?? [];
        // recorro las materias del area
        foreach ($lista_m_a as $id_materia => $materia) {
            //obtengo la nota del periodo actual
            $nota = number_format($spot[$e][$id_area][$id_materia][$id_periodo] ?? 0, 1, '.', '');
            if ($nota > 5.0) {
                $nota = number_format(5.0, 1, '.', '');
            }
            $faltas = 0;

            $nota = number_format($nota ?? 0, 1, '.', '');
            //$pdf->Ln(4);
            $pdf->SetFont('Arial', 'B', 9);
            $pdf->Cell(50, 4, enc($materia), 'L', 0, 'L');
            $pdf->SetFont('Arial', '', 7);


            // uso el cache de docentes pre-cargado
            $doc = $docentes_cache[$id_materia] ?? null;
            if ($doc) {
                $pdf->Cell(40, 4, enc("Prof:" . ucwords(strtolower($doc['nombres'])) . " "
                    . ucwords(strtolower($doc['apellidos']))), 0, 0, 'L');
            } else {
                $pdf->Cell(40, 4, "", 0, 0, 'L');
            }

            //$pdf->Cell(20,4,mb_convert_encoding("Faltas: ".$faltas),0,0,'L');
            $pdf->Cell(20, 4, "", 0, 0, 'L');

            // calculo el criterio de desempeño
            if ($nota >= 4.8) {
                $valor = "Superior";
                $pdf->SetFillColor(0, 200, 0);
            } else {
                if ($nota >= 4.1) {
                    $valor = "Alto";
                    $pdf->SetFillColor(0, 204, 255);
                } else {
                    if ($nota >= 3) {
                        $valor = "Básico";
                        $pdf->SetFillColor(255, 230, 0);
                    } else {
                        $valor = "Bajo";
                        $pdf->SetFillColor(255, 0, 0);
                    }
                }
            }

            $pdf->Cell(50, 4, enc("Nivel de desempeño : " . $valor), 0, 0, 'L');
            $pdf->SetFont('Arial', 'B', 9);
            $pdf->Cell(20, 4, "Nota : " . $nota, 1, 0, 'L', true);
            $pdf->Ln(4);
            $pdf->SetFont('Arial', 'I', 8);
            $pdf->SetTextColor(30, 30, 30);

            // uso el cache de logros pre-cargado
            $texto_logro = $logros_cache[$e][$id_materia] ?? null;
            if ($texto_logro !== null) {
                $pdf->MultiCell(180, 4, enc($texto_logro), 'BLR', 'L', false);
            } else {
                $pdf->MultiCell(180, 4, "", 'BLR', 'L', false);
            }
        }
    }

    $pdf->Ln(10);
    $pdf->Cell(180, 5, "Observaciones : ", 0, 0, 'L');

    $pdf->Ln(5);
    $pdf->Cell(180, 5, "__________________________________________________________________________________________________", 0, 0, 'L');
    $pdf->Ln(5);
    $pdf->Cell(180, 5, "__________________________________________________________________________________________________", 0, 0, 'L');
    $pdf->Ln(5);
    $pdf->Cell(180, 5, "__________________________________________________________________________________________________", 0, 0, 'L');
    $pdf->Ln(5);
    $pdf->Cell(180, 5, "__________________________________________________________________________________________________", 0, 0, 'L');
    $pdf->Ln(5);
    $pdf->Cell(180, 5, "__________________________________________________________________________________________________", 0, 0, 'L');



    $pdf->Cell(180, 20, '', 0, 0, 'L');
    $pdf->Ln(15);
    $pdf->Cell(180, 5, "    ________________________          _________________________", 0, 0, 'C');
    $pdf->Ln(3);
    $pdf->Cell(180, 5, "           Rectora                                       Directora de Grupo", 0, 0, 'C');
}




// OBSERVACIONES DEL ESTUDIANTE





// el nombre del archivo lleva el grado y el curso (ej. boletin_11-A_mañana_...)
$pdf->Output("boletin_" . $nivel . "_" . enc($jo->jornada) . "_" . date('d-m-Y__H_i_s') . ".pdf", "D");
//$pdf->Output("boletin_.pdf");
