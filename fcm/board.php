<?php
session_start();
// si obtengo una seccion
if (isset($_SESSION["id_personas"])){
    // lo almacen en la variable local
    $usuario =  $_SESSION["id_personas"];
} else {
    // de lo contrario lo redirecciono a la pagina de loggin
    header("location:login_boletines_x.php");
    exit;
}

require_once('datos.php');
// creo un nuevo docente
$d = new personas();
$d->get_persona_por_id($usuario);
$id = $d->id_persona;
$admin = $d->is_admin($usuario);
$ano = date('Y');
// agregar y editar matriculas: solo para los roles administrativo y administrador.
// Si la clase rol o sus tablas aun no existen (despliegue incompleto), el panel
// carga igual y los iconos de matricula solo se muestran a los administradores
$puede_matricular = (bool) $admin;
if (!$puede_matricular && class_exists('rol')) {
    try {
        $puede_matricular = (new rol())->tiene_rol($usuario, ['administrativo', 'administrador']);
    } catch (Throwable $e) {
        error_log("board.php: no se pudieron consultar los roles: " . $e->getMessage());
    }
}
// registro extraordinario de notas (fc_red.php): los administradores y administrativos
// siempre pueden entrar; los docentes solo hasta la fecha de la tabla limite
$extra_habilitado = $puede_matricular;
$extra_fecha = '';
if (!$extra_habilitado && class_exists('limite')) {
    try {
        $lim = new limite();
        $extra_habilitado = $lim->vigente();
        $extra_fecha = $lim->fecha_texto();
    } catch (Throwable $e) {
        error_log("board.php: no se pudo consultar la tabla limite: " . $e->getMessage());
    }
}
//echo var_dump($d);

//echo $d->nombres." admin : ".$admin ;
?>
<!DOCTYPE html>
<html lang="es">
    <head>
	<meta charset="utf-8" />
	<meta http-equiv="X-UA-Compatible" content="IE=edge" />
	<meta name="viewport" content="width=device-width, initial-scale=1, shrink-to-fit=no" />
	<meta name="description" content="" />
	<meta name="author" content="" />
	<title>panel</title>
	<link href="css/style.min.css" rel="stylesheet" />
	<link href="css/styles.css" rel="stylesheet" />
	<script src="js/all.js" ></script>
	<link href="../imagenes/escudo.gif" rel="shortcut icon"/>
	<script src="./js/sweetalert.min.js"></script>
	<script src="./js/jquery-3.5.1.min.js"></script>
	<script src="./js/ajax.js"></script>
	<link rel="stylesheet" href="estilos.css" type="text/css">
	<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.13.1/font/bootstrap-icons.min.css">

	<style>
	 input[type=number]::-webkit-inner-spin-button,
	 input[type=number]::-webkit-outer-spin-button {
             -webkit-appearance: none;
	     margin: 0;
	 }

	 input[type=number] { -moz-appearance:textfield; }

	</style>

	<style>
	 .loader {
	     position: absolute;
	     left: 50%;
	     top: 50%;
	     z-index: 1;
	     border: 30px solid #f3f3f3;
             border-radius: 50%;
	     border-top: 16px solid blue;
	     border-right: 16px solid green;
	     border-bottom: 16px solid red;
	     border-left: 16px solid orange;
	     width: 10rem;
	     height: 10rem;
	     -webkit-animation: spin 2s linear infinite;
	     animation: spin 2s linear infinite;
	 }

	 a{
	     color: black;
	 }
	 @-webkit-keyframes spin {
	     0% { -webkit-transform: rotate(0deg); }
	     100% { -webkit-transform: rotate(360deg); }
	 }

	 @keyframes spin {
	     0% { transform: rotate(0deg); }
	     100% { transform: rotate(360deg); }
	 }
	</style>

	<style>
	 /* Estilos para centrar el contenedor principal */
	 #content {
             max-width: 1200px; /* Define un ancho máximo para el contenido */
             margin: 0 auto; /* Centra el div horizontalmente */
             padding: 15px; /* Agrega un poco de relleno para que el contenido no toque los bordes */
	     margin-top: 5% ;
	 }

	 /* Mejora la responsividad de los elementos dentro del div */
	 .row.align-items-center {
             display: flex;
             flex-wrap: wrap;
             justify-content: center;
             gap: 20px; /* Espaciado entre los elementos */
	 }

	 .col {
             flex: 1 1 250px; /* Permite que las columnas se expandan y se reduzcan */
             max-width: 100%;
	 }

	 footer {
	     position: fixed;
	     bottom: 0;
	     left: 0;
	     width: 100%;
	     background-color: #f0f0f0;
	     text-align: center;
	     padding: 10px 0;
	 }
	</style>

    </head>

    <body class="sb-nav-fixed">


	<div class="loader" style="display:none" id="loader"></div>


	<div id="content" class="container">
	    <?php $hoy = Date("Y-m-d hh:mm"); ?>



	    <div class="align-items-center">
		<h2 class="text-center fs-2">PANEL <b>DOCENTE</b></h2>

		<a class="text-center nav-link dropdown-toggle"
		   id="navbarDropdown" href="#"
		   role="button" data-bs-toggle="dropdown"
		   aria-expanded="false">
                    <i class="fas fa-user fa-fw"></i>
		    <i class="nombres" > <?php echo ucwords(strtolower($d->nombres)) . " " . ucwords(strtolower($d->apellidos)); ?></i>            </a>
	    </div>

	    <?php if (($_GET['limite'] ?? '') === 'vencido') { ?>
	    <script>
		swal('Registro extraordinario cerrado',
		     'La fecha límite para registrar notas en el formulario extra ya pasó.', 'info');
	    </script>
	    <?php } ?>

	    <!-- primera fila -->
	    <div class="row align-items-center  row-board" >
		<div class="col-md-1 col-lg-2"></div>
		<div class="col-md-1 col-lg-2 align-items-center">
		    <a href="fc.php" class="d-flex justify-content-center">
			<svg xmlns="http://www.w3.org/2000/svg" width="5em" height="5em" fill="currentColor" class="bi bi-file-bar-graph" viewBox="0 0 16 16">
			    <path d="M4.5 12a.5.5 0 0 1-.5-.5v-2a.5.5 0 0 1 .5-.5h1a.5.5 0 0 1 .5.5v2a.5.5 0 0 1-.5.5h-1zm3 0a.5.5 0 0 1-.5-.5v-4a.5.5 0 0 1 .5-.5h1a.5.5 0 0 1 .5.5v4a.5.5 0 0 1-.5.5h-1zm3 0a.5.5 0 0 1-.5-.5v-6a.5.5 0 0 1 .5-.5h1a.5.5 0 0 1 .5.5v6a.5.5 0 0 1-.5.5h-1z"/>
			    <path d="M4 0a2 2 0 0 0-2 2v12a2 2 0 0 0 2 2h8a2 2 0 0 0 2-2V2a2 2 0 0 0-2-2H4zm0 1h8a1 1 0 0 1 1 1v12a1 1 0 0 1-1 1H4a1 1 0 0 1-1-1V2a1 1 0 0 1 1-1z"/>
			</svg>
		    </a>
		    <a href="fc.php" class="d-flex justify-content-center">Calificaciones</a>
		</div>

		<div class="col-md-1 col-lg-2">
		    <a href="fc_admin.php" class="d-flex justify-content-center">
			<svg xmlns="http://www.w3.org/2000/svg" width="5em" height="5em" fill="currentColor" class="bi bi-bar-chart-fill" viewBox="0 0 16 16">
			    <path d="M1 11a1 1 0 0 1 1-1h2a1 1 0 0 1 1 1v3a1 1 0 0 1-1 1H2a1 1 0 0 1-1-1v-3zm5-4a1 1 0 0 1 1-1h2a1 1 0 0 1 1 1v7a1 1 0 0 1-1 1H7a1 1 0 0 1-1-1V7zm5-5a1 1 0 0 1 1-1h2a1 1 0 0 1 1 1v12a1 1 0 0 1-1 1h-2a1 1 0 0 1-1-1V2z"/>
			</svg>
		    </a>
		    <a href="fc_admin.php" class="d-flex justify-content-center">Administración</a>
		</div>
		<div class="col-md-1 col-lg-2"></div>
	    </div>


	    <!-- segunda fila -->
	    <div class="row align-items-center  row-board" >
		<div class="col-md-1 col-lg-2"></div>
		<div class="col-md-1 col-lg-2 align-items-center">
		    <?php if ($extra_habilitado) { ?>
		    <a href="fc_red.php" class="d-flex justify-content-center">
		    <?php } else { ?>
		    <!-- la fecha limite ya paso: icono inhabilitado -->
		    <span class="d-flex justify-content-center" style="opacity: 0.35; cursor: not-allowed;"
			title="El registro extraordinario de notas cerró<?php echo $extra_fecha ? ' el ' . $extra_fecha : ''; ?>">
		    <?php } ?>
			<svg xmlns="http://www.w3.org/2000/svg" width="5em" height="5em" fill="currentColor" class="bi bi-file-bar-graph-fill" viewBox="0 0 16 16">
			    <path d="M12 0H4a2 2 0 0 0-2 2v12a2 2 0 0 0 2 2h8a2 2 0 0 0 2-2V2a2 2 0 0 0-2-2zm-2 11.5v-6a.5.5 0 0 1 .5-.5h1a.5.5 0 0 1 .5.5v6a.5.5 0 0 1-.5.5h-1a.5.5 0 0 1-.5-.5zm-2.5.5a.5.5 0 0 1-.5-.5v-4a.5.5 0 0 1 .5-.5h1a.5.5 0 0 1 .5.5v4a.5.5 0 0 1-.5.5h-1zm-3 0a.5.5 0 0 1-.5-.5v-2a.5.5 0 0 1 .5-.5h1a.5.5 0 0 1 .5.5v2a.5.5 0 0 1-.5.5h-1z"/>
			</svg>
		    <?php if ($extra_habilitado) { ?>
		    </a>
		    <a href="fc_red.php" class="d-flex justify-content-center">Extra</a>
		    <?php } else { ?>
		    </span>
		    <span class="d-flex justify-content-center text-muted">Extra (cerrado)</span>
		    <?php } ?>
		</div>

		<div class="col-md-1 col-lg-2">
		    <a class="d-flex justify-content-center" href="./recuperacion.php">
			<svg xmlns="http://www.w3.org/2000/svg" width="5em" height="5em" fill="currentColor" class="bi bi-recycle" viewBox="0 0 16 16" style="color:darkblue;">
			    <path fill-rule="evenodd" d="M1 11.5a.5.5 0 0 0 .5.5h11.793l-3.147 3.146a.5.5 0 0 0 .708.708l4-4a.5.5 0 0 0 0-.708l-4-4a.5.5 0 0 0-.708.708L13.293 11H1.5a.5.5 0 0 0-.5.5zm14-7a.5.5 0 0 1-.5.5H2.707l3.147 3.146a.5.5 0 1 1-.708.708l-4-4a.5.5 0 0 1 0-.708l4-4a.5.5 0 1 1 .708.708L2.707 4H14.5a.5.5 0 0 1 .5.5z"/>
			</svg>
		    </a>
		    <a href="./recuperacion.php" class="d-flex justify-content-center">Recuperación</A>
		</div>
		<div class="col-md-1 col-lg-2"></div>
	    </div>

	    <?php if ($puede_matricular) { ?>
	    <!-- fila de matriculas: solo roles administrativo y administrador -->
	    <div class="row align-items-center  row-board" >
		<div class="col-md-1 col-lg-2"></div>
		<div class="col-md-1 col-lg-2 align-items-center">
		    <a href="matriculas.php?accion=nueva" class="d-flex justify-content-center">
			<i class="bi bi-bookmark-plus-fill" style="font-size: 5em; line-height: 1;"></i>
		    </a>
		    <a href="matriculas.php?accion=nueva" class="d-flex justify-content-center">Agregar matrícula</a>
		</div>

		<div class="col-md-1 col-lg-2">
		    <a href="matriculas.php?accion=editar" class="d-flex justify-content-center">
			<i class="bi bi-bookmark-plus" style="font-size: 5em; line-height: 1;"></i>
		    </a>
		    <a href="matriculas.php?accion=editar" class="d-flex justify-content-center">Editar matrícula</a>
		</div>
		<div class="col-md-1 col-lg-2"></div>
	    </div>
	    <?php } ?>

	    <!-- tercera fila -->
	    <div class="row align-items-center">
		<div class="col-md-1 col-lg-2"></div>
		<div class="col-md-1 col-lg-2 align-items-center">
		    <a href="login_boletines_x.php" class="d-flex justify-content-center">
			<img src="../imagenes/escudo.gif" height="70em" >
		    </a>
		</div>
		<div class="col-md-1 col-lg-2">
		</div>
	    </div>
	</div>

	<footer class="py-4 bg-light mt-auto">
	    <div class="container-fluid px-4">
		<div class="d-flex align-items-center justify-content-between small">
		    <div class="text-muted">Copyright &copy; Mundo Creativo 2025</div>
		    <div>
			<a href="#">Politica de privacidad</a>
			&middot;
			<a href="#">Terminos &amp; Condiciones</a>
		    </div>
		</div>
	    </div>
	</footer>
	<script src="./js/bootstrap.bundle.min.js" ></script>
	<script src="./js/scripts.js"></script>
	<script src="./js/Chart.min.js" ></script>
	<script src="./assets/demo/chart-area-demo.js"></script>
	<script src="./assets/demo/chart-bar-demo.js"></script>
	<script src="./js/simple-datatables.min.js" crossorigin="anonymous"></script>
	<script src="./js/datatables-simple-demo.js"></script>
    </body>
</html>
