<!DOCTYPE HTML>
<html>

<head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <script src="../JS/a076d05399.js"></script>
    <script src="../JS/jquery-3.5.1.min.js"></script>
    <script src="../JS/typed.min.js"></script>
    <script src="../JS/jquery.waypoints.min.js"></script>
    <script src="../JS/owl.carousel.min.js"></script>
    <script src="../JS/ajax.js"></script>
   
    <link href="css/styles.css" rel="stylesheet" />
    <script src="js/all.js"></script>
    <link href="../imagenes/escudo.gif" rel="shortcut icon" />
   
    <link href="../imagenes/escudo.gif" rel="shortcut icon" />
    </meta>
    <title>Validacion</title>
   
    <link rel="stylesheet" href="../assets/css/login.css">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.13.1/font/bootstrap-icons.min.css">
</head>


<body>

    <!-- <div id="contenedor">
        <div class="sidenav">
            <div class="login-main-text">

                <div class="content_logo" style="margin-bottom: 3vw;">
                    <span id="imagen_logo" style="width: 60px; 
                       height: 60px;
                       background-size: contain;">
                    </span>
                </div>
                <h2 class="titulo-login">Formulario<br>
                    <font style="color:#57e666;">Docentes</font>
                </h2>
                <p>
                    <font style="color:#a8a8a8;">Inicie secci&oacute;n para empezar</font>
                </p>
            </div>
        </div>
        <div class="main">
            <div id="login1" class="col-md-6 col-sm-6">
                <div class="login-form">
                    <form action="validacion_docentes.php" method="post">
                        <div class="form-group">
                            <label class="label-login">Usuario</label>
                            <input id="cedula" type="text" class="form-control" name="cedula" placeholder="usuario">
                        </div>
                        <div class="form-group">
                            <label class="label-login">Contrase&ntilde;a</label>
                            <input name="login" id="login" type="password" name="login" class="form-control" placeholder="clave">
                        </div>
                        <button type="submit" class="btn btn-dark" style="margin-top: 20px;">Login</button>
                    </form>
                </div>
            </div>
        </div>
    </div>
 -->




        <!----------------------- Main Container -------------------------->

        <div class="container d-flex justify-content-center align-items-center min-vh-100">

            <!----------------------- Login Container -------------------------->

            <div class="row border rounded-5 p-3 bg-white shadow box-area">

                <!--------------------------- Left Box ----------------------------->

                <div class="col-md-6 rounded-4 d-flex justify-content-center align-items-center flex-column left-box" style="background: #103cbe;">
                    <div class="featured-image mb-3">
                        <img src="../assets/img/login/1.png" class="img-fluid" style="width: 250px;">
                    </div>
                    <br>
                    <p class="text-white fs-2" style="font-family: 'Courier New', Courier, monospace; font-weight: 600;">Verificación</p>
                   
                </div>

                <!-------------------- ------ Right Box ---------------------------->

                <div class="col-md-6 right-box">
                    <div class="row align-items-center">
                        <div class="header-text mb-4">
                            <h2>Docente <strong>#CREAR</strong></h2>
                            <p>Inicia Seccion para acceder a la <br> plataforma de calificaciones.</p>
                        </div>

                        <form  action="auth_handler.php" method="post">

                            <div class="input-group mb-3">
                                <input  id="identificacion" type="text" " name="identificacion" placeholder="usuario" class="form-control form-control-lg bg-light fs-6" required>
                            </div>
                            <div class="input-group mb-1">
                                <input name="password" id="password" type="password" name="password"  placeholder="clave"  class="form-control form-control-lg bg-light fs-6" required>
                            </div>
                            <?php
                            // mensajes de error del inicio de sesion (auth_handler.php y google-oauth.php)
                            $errores_login = [
                                1 => 'La contraseña o el usuario son incorrectos.',
                                2 => 'El correo de Google no está registrado como correo institucional en la plataforma.',
                                3 => 'Su cuenta no tiene permiso para ingresar a la plataforma.',
                                4 => 'No se pudo validar la cuenta de Google. Intente de nuevo.',
                                5 => 'El correo institucional está asignado a varias personas. Comuníquese con la secretaría.'
                            ];
                            $error_login = intval($_GET['error'] ?? 0);
                            if (isset($errores_login[$error_login])): ?>
                            <div style="color: red; font-size: 14px; margin-top: 5px;">
                                <?= htmlspecialchars($errores_login[$error_login]) ?>
                            </div>
                            <?php endif; ?>
                            <!-- recuperar y cambiar contraseña -->
                            <div class="input-group mb-4 mt-2 d-flex justify-content-between small">
                                <!-- restablece la contraseña de la plataforma (tabla login); Google solo valida el correo -->
                                <a href="google-oauth.php?accion=recuperar"
                                    title="Restablece la contraseña de la plataforma. Su correo institucional se usa solo para validar su identidad; la contraseña de Google no cambia.">
                                    <i class="bi bi-shield-lock-fill"></i> ¿Olvidó su contraseña?
                                </a>
                                <a href="cambiar_contrasena.php" title="Cambiar la contraseña de la plataforma">
                                    <i class="bi bi-key-fill"></i> Cambiar contraseña
                                </a>
                            </div>
                            <small class="text-muted d-block mb-3" style="margin-top: -1rem;">
                                Para restablecer la contraseña de la plataforma se valida su correo institucional con Google.
                                Su contraseña de Google no cambia.
                            </small>
                            <div style="margin-top: 5px;" class="input-group mb-3">
                                <button class="btn btn-lg btn-primary w-100 fs-6">Iniciar Seccion</button>
                            </div>

		    </div >

		    <div class="row mx-auto" style="width:100%">
			<span style="width:100%" class="mx-auto"> &oacute;</span>
		    </div>
                            
			    <div class="row mx-auto">
			    <a href="google-oauth.php" class="google-login-btn">
                <span class="icon">
                    <svg xmlns="http://www.w3.org/2000/svg" height="1em" viewBox="0 0 488 512"><!--! Font Awesome Free 6.4.2 by @fontawesome - https://fontawesome.com License - https://fontawesome.com/license (Commercial License) Copyright 2023 Fonticons, Inc. --><path d="M488 261.8C488 403.3 391.1 504 248 504 110.8 504 0 393.2 0 256S110.8 8 248 8c66.8 0 123 24.5 166.3 64.9l-67.5 64.9C258.5 52.6 94.3 116.6 94.3 256c0 86.5 69.1 156.6 153.7 156.6 98.2 0 135-70.4 140.8-106.9H248v-85.3h236.1c2.3 12.7 3.9 24.9 3.9 41.4z"/></svg>
                </span>
                Iniciar con el correo institucional
			    </a>
			    <small class="text-muted text-center d-block mt-1">Use su cuenta @imcreativo.edu.co</small>
			    </div>
                        </form>

                    </div>
                </div>

            </div>
        </div>



</body>

</html>
