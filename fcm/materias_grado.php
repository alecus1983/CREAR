<?php
// inicio de seccion
//session_start();
// requiere definicion de clases
require_once('datos.php');
// codigo del docente

// se  recupera el nombre por el método POST
$grado = $_POST["grados"];
// se recibe el id
$id = $_POST['id'];
// el año
$year = $_POST['year'];
// creo un nuevo docente
$doc = new docentes();
// recupero sus datos  si existe (un administrativo puede no tener codigo de docente;
// en ese caso no se busca, porque get_docente_id imprime un error que dañaria el json)
if (is_numeric($id) && intval($id) > 0) {
    $doc->get_docente_id($id);
}
//echo $doc->nombres." admin  =  ".$doc->admin;
// todos = 1 (fc_red.php para administrativos): todas las materias del grado,
// igual que para un administrador, aunque la persona no sea docente
if (($_POST['todos'] ?? '') === '1') {
    $doc->admin = 1;
}
// obtego las materias desarrolladas en un grado
$doc->get_materias_por_grado($grado,$year);
// lo codifico  en formato json
echo json_encode($doc->materias);
?>
