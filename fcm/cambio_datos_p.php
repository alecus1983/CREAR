<?php
// archivo que obtiene los docentes matriculados
// en una materia para un grado/curso/jornada

require_once("datos.php");

//variables de validacion
$valido = true;
$err = "";
//array de respuestals

//obtengo los datos por _POST
$respuesta = array();
//obtengo los nombres
$nombres = $_POST["nombres"];
// obtengo los apellidos
$apellidos = $_POST["apellidos"];
// identificacion
$identificacion = $_POST["identificacion"];

// html de respuesta
$html = "";

// si los datos son validos
// creo un nuevo objeto matricula para el año actual
$personas = new personas();
// asigno el atributo nombre
$personas->nombres = $nombres;
// asigno el atributo de apellido
$personas->apellidos = $apellidos;
// asigno la identificacion
$personas->identificacion =  $identificacion;
// obtengo la lista de personas que coinciden con el criterio
$lista = $personas->buscar_persona();

// a cada persona se le agrega su codigo de docente (0 si no es docente) y si es
// administrador: [nombres, apellidos, identificacion, id_personas, i_correo, id_docente, admin, es_docente, u_alumnos]
$docentes = (new u_docentes())->get_docentes_personas(array_map(fn($fila) => $fila[3], $lista));
foreach ($lista as $i => $fila) {
    $d = $docentes[intval($fila[3])] ?? null;
    // codigo de alumno (personas.u_alumnos); se guarda en la posicion 8 porque la 5 se reutiliza
    $lista[$i][8] = $fila[5];
    $lista[$i][5] = $d ? intval($d['id_docente']) : 0;
    $lista[$i][6] = ($d && intval($d['admin']) === 1) ? 1 : 0;
    $lista[$i][7] = $d ? 1 : 0;
}
    
// parte de la respuesta HTML
$respuesta['html']=$html;
// retorna el estado
$respuesta['status']=1;
// retorno una lista de estudianes
$respuesta['json']=$lista;

// encapsulo  la respuesta en modo json
$respuesta_json = json_encode($respuesta);
// emito la respuesta
echo $respuesta_json;

?>
