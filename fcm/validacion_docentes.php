<?php
// Inicio de sesion antiguo: comparaba la clave digitada con la columna
// u_docentes.login en texto plano. Esa columna se elimino y las claves estan
// ahora en la tabla login (con hash), validadas por auth_handler.php.
// Los formularios antiguos que aun apuntan aqui se redirigen al inicio actual.
header("Location: login_boletines_x.php");
exit;
