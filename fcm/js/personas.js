/////////////////////////////////////////////////////////////////////////////////////////////
//
// Funciones relacionadas con la gestion de personas
//
// cambio_datos-> lista las personas a partir de un criterio de busqueda (select)
//                consulta el archivo cambio_datos.php
//                usa el método buscar_persona($nombres, $apellidos, $identificacion)
//                el cual retorna un array con un listado de 4 x n  donde n es esl número de personas
//
// datos_persona -> funcion que retorna los datos de una persona y los coloca en el div #tabla (select)
//                  consulta el archivo datos_persona.php
//                  usa en método get_persona_por_id($id),
//                  el cual retorna todos los elementos de una fila de la tabla perssonas
//                  como atributos del objeto
//
// get_persona -> funcion que solicita los datos de una persona y la coloca en el div #tabla (select)
//                consulta el archivo get_persona.php
//                  usa en método get_persona_por_id($id),
//                  el cual retorna todos los elementos de una fila de la tabla perssonas
//                  como atributos del objeto
//
// get_afiliaciones(id, form) -> get_afiliaciones (select)
//                               consulta el archivo afiliacion_persona.php
//                               usa el método get_afiliacion($id_persna)
//                               el cual retorna un array con los datos relativos  los datos de afiacion de la
//                               persona.
// 
// get_antecedentes(id, form) -> obtengo los datos del acudite (select)
//                               consulta el archivo antecedentes_persona.php
//
// seleccionar_persona(id, pesronax, fom) -> obtengo los datos de  una persona en el objeto personas
//                                          consulta el archivo 
//
// get_afiliacion(id,form) -> obtengo los datos de afiliacion de una perosona y los coloco en el formulario (select)
//                            consulta el archivo afiliacion_persona.php
//
// get_direccion(personax,form)-> obtengo los datos de la direccion de la persona y los coloco en  el formulario (select)
//                                consulta el archivo get_direccion.php
//
// agregar_persona-> se agrega una persona a  la base de datos (insert)
//                   consulta el archivo add_persona.php
//
// actualizar_persona-> funcion que actualiza los datos de una persona en la base de datos (update)
//                      consulta el archivo actualizar_persona.php
//
// actualizar_afiliaciones(personax) -> actualizo los datos de afilicion de personas en la base de datos (update)
//                                      consulta el archivo actualizar_afiliaciones.php
//
// actualizar_antecedentes_patologicos(personax) -> actualizo los datos de antedentes patologicos de los  estudiantes. (update)
//                                                  consulta el archivo actualizar_antecedentes.php
//
// cp_acudiente(personax) -> funcion que copia los datos del acudiente
//
// gestion_personas -> actualiza los datos de una persona (update)
//                     consulta el archivo gestion_personas.php
//
// update_grado_matricula -> actualizo el grado a los estudiantes en el objeto alumnos (update)
//                           consulta el archivo update_grado_matricula.php
//
// update_direccion(form,personas) -> actualizo los datos de direccion (update)
//                                    consulta el archivo actualizar_persona_direccion.php
//
// eliminar_persona -> funcion que elimina a una persona de la base de datos (delete)
//                     consulta el archivo del_persona.php
//                     
//
// formulario_agregar_persona -> crea un formaulario para agregar una persona
//
/////////////////////////////////////////////////////////////////////////////////////////////

// funcion que llama el formulario de gestionar las
// personas ,  usa el archivo gestion_peresonas.php
// no recive parametros y responde en html
// en el campo #avance

function gestion_personas() {

    // se invoca al metodo ajax para solicitar
    // el listado de las semanas
    $.ajax({
        type: "POST",
        url: "gestion_personas.php",
        dataType: "json",
        data: {
            years: $("#years").val(),
            periodo: $("#periodos").val(),
            semana: $("#semana").val(),
            id_g: $("#id_g").val(),
            id_ms: $("#id_ms").val(),
            id_jornada: $("#jornada").val(),
            id_curso: $("#id_c").val()
        },

        // si los datos son correctos entonces ...
        success: function (respuesta) {
            // si la respuesta es positiva
            if (respuesta['status'] == 1) {
                // coloco la respuesta en html
                // en el div avance
                $("#avance").html(respuesta['html']);
            } else {
                // si no se ha seleccionado el  grado
                if (respuesta['status'] == 21) {
                    swal('Grado', 'Porfavor seleccione un grado', 'error');
                }

                // si no se ha especificado el año
                if (respuesta['status'] == 22) {
                    swal('Año', 'Porfavor seleccione un año', 'error');
                }

                // si no se ha especificado la jornada
                if (respuesta['status'] == 23) {
                    swal('Jornada', 'Porfavor seleccione un jornada', 'error');
                }
                // si no se ha especificado la semana
                if (respuesta['status'] == 24) {
                    swal('Semana', 'Porfavor seleccione una semana', 'error');
                }

            }
        },
        // si huvo  un error
        error: function (xhr, status) {
            swal('Disculpe, existió un problema');
            console.log(xhr);
        }
    });

}


// funcion que muestra listado de personas que  coinciden con los datos
// los parametros de entrada:
// repo:  es el div en que se colocara la respuesta en formato html
// retorna un html con la tabla de personas

function cambio_datos_p(repo) {

    // se invoca al metodo ajax para solicitar
    // el listado de personas
    $.ajax({
        type: "POST",
        url: "cambio_datos_p.php",
        dataType: "json",
        data: {
            nombres: $("#nombres").val(),
            apellidos: $("#apellidos").val(),
            identificacion: $("#identificacion").val()
        },
        // si los datos son correctos entonces ...
        success: function (respuesta) {

            // si la respuesta es positiva
            if (respuesta['status'] == 1) {

                // Limpiamos el contenedor y añadimos el encabezado con una clase CSS personalizada
                $(repo).html(`
    <div class="responsive-table">
        <div class="table-header">
            <div class="header-cell">Nombres</div>
            <div class="header-cell">Apellidos</div>
            <div class="header-cell">D. de identidad</div>
            <div class="header-cell">Correo</div>
            <div class="header-cell">Codigo alumno</div>
            <div class="header-cell">Docente</div>
            <div class="header-cell">Actualizar</div>
            <div class="header-cell">Eliminar</div>
        </div>
        <div class="table-body"></div>
    </div>
`);

                // al eliminar se repite la busqueda para refrescar la tabla
                let refrescar = `() => cambio_datos_p('${repo}')`;

                respuesta['json'].forEach(id => {
                    // Usamos template literals para inyectar las variables directamente
                    $(".table-body").append(`
        <div class="table-row">
            <div class="table-cell" data-label="Nombres">${id[0]}</div>
            <div class="table-cell" data-label="Apellidos">${id[1]}</div>
            <div class="table-cell" data-label="D. Identidad">${id[2]}</div>
            <div class="table-cell" data-label="Correo">${id[4] || ""}</div>
            <div class="table-cell" data-label="Codigo alumno">${id[8] ?? ""}</div>
            <div class="table-cell" data-label="Docente">${celda_docente(id)}</div>
            <div class="table-cell" data-label="Actualizar">
            <button type="button" class="btn btn-info btn-sm" onclick="datos_persona('${id[3]}');">Actualizar</button>
            </div>
            <div class="table-cell" data-label="Eliminar">
                <button type="button" class="btn btn-warning btn-sm" onclick="eliminar_persona('${id[3]}', ${refrescar});">Eliminar</button>
            </div>
        </div>
    `);
                });
                // 1. Comprobamos si el elemento existe buscando su longitud (length)
                if ($('#agregar_persona').length > 0) {

                    // 2. Obtenemos el valor del atributo onclick
                    let atributoOnclick = $('#agregar_persona').attr('onclick');

                    // 3. Verificamos que el atributo exista y contenga el nombre de la función
                    if (atributoOnclick && atributoOnclick.includes('formulario_agregar_persona')) {

                        console.log("El botón existe y tiene el onclick correcto.");
                        // Aquí puedes poner el código que quieres que se ejecute si se cumple la condición

                    } else {
                        console.log("El botón existe, pero su onclick es diferente.");
                        $('#agregar_persona').attr('onclick', 'formulario_agregar_persona();');
                        $('#agregar_persona').html("Formulario agregar persona");
                        $('#agregar_persona').removeClass("btn btn-dark").addClass("btn btn-outline-dark");
                    }

                } else {
                    console.log("El botón #agregar_persona no está definido o no existe en el HTML.");
                }

            } else {

                if (respuesta['status'] == 22) {
                    swal('Año', 'Porfavor seleccione un año', 'error');
                }

            }
        },
        error: function (xhr, status) {
            swal('Disculpe, existió un problema');
            console.log(xhr);
        }
    });

}



/**
 * Contenido de la celda Docente en el listado de gestion de personas.
 * id = [nombres, apellidos, identificacion, id_personas, id_docente, admin, es_docente]
 */
function celda_docente(id) {
    if (id[7] == 1) {
        const id_persona = parseInt(id[3], 10);
        // boton para hacer o quitar administrador
        const boton_admin = (id[6] == 1)
            ? " <button type='button' class='btn btn-outline-danger btn-sm' onclick='cambiar_admin(" + id_persona + ", 0);'>Quitar administrador</button>"
            : " <button type='button' class='btn btn-outline-dark btn-sm' onclick='cambiar_admin(" + id_persona + ", 1);'>Hacer administrador</button>";
        return "<span class='badge bg-success'>docente " + id[5] + "</span>" +
            (id[6] == 1 ? " <span class='badge bg-dark'>administrador</span>" : "") + boton_admin;
    }
    return "<button type='button' class='btn btn-outline-success btn-sm' onclick='alta_docente(" +
        parseInt(id[3], 10) + ");'>Rol docente</button>";
}

/**
 * Hace o quita administrador a un docente (cambiar_admin.php).
 * El servidor no permite quitar el ultimo administrador ni quitarse
 * el permiso a uno mismo.
 *
 * @param {number} id_persona - Código de la persona (docente).
 * @param {number} admin      - 1 para hacer administrador, 0 para quitarlo.
 */
function cambiar_admin(id_persona, admin) {
    swal({
        title: admin == 1 ? 'Hacer administrador' : 'Quitar administrador',
        text: admin == 1
            ? 'El docente tendrá acceso a todas las funciones de administración del sistema. ¿Desea continuar?'
            : 'El docente perderá el acceso a las funciones de administración. ¿Desea continuar?',
        icon: 'warning',
        buttons: ['cancelar', admin == 1 ? 'hacer administrador' : 'quitar administrador'],
        dangerMode: admin == 1,
    }).then(function (confirmado) {
        if (!confirmado) {
            return;
        }
        $.ajax({
            type: "POST",
            url: "cambiar_admin.php",
            dataType: "json",
            data: { id_persona: id_persona, admin: admin },
            // se reemplaza el beforeSend global de fc_admin.php, que borra #tabla
            beforeSend: function () { },
            success: function (respuesta) {
                if (respuesta['status'] == 1) {
                    swal('Permisos', admin == 1 ? 'El docente ahora es administrador.' : 'Se quitó el permiso de administrador.', 'success');
                    // se actualiza el listado para mostrar el nuevo estado
                    cambio_datos_p("#tabla");
                } else {
                    swal('Permisos', respuesta['message'] || 'No se pudo actualizar el permiso', 'error');
                }
            },
            error: function (xhr) {
                const mensaje = (xhr.responseJSON && xhr.responseJSON['message']) || 'Disculpe, existió un problema al actualizar el permiso';
                swal('Permisos', mensaje, 'error');
                console.log(xhr);
            }
        });
    });
}

/**
 * Da de alta a una persona existente como docente (alta_docente.php):
 * la registra en u_docentes y le asigna el rol docente.
 *
 * @param {number} id_persona - Código de la persona.
 */
function alta_docente(id_persona) {
    swal({
        title: 'Dar de alta docente',
        text: '¿Desea registrar a esta persona como docente?',
        icon: 'warning',
        buttons: ['cancelar', 'dar de alta'],
    }).then(function (confirmado) {
        if (!confirmado) {
            return;
        }
        $.ajax({
            type: "POST",
            url: "alta_docente.php",
            dataType: "json",
            data: { id_persona: id_persona },
            // se reemplaza el beforeSend global de fc_admin.php, que borra #tabla
            beforeSend: function () { },
            success: function (respuesta) {
                if (respuesta['status'] == 1) {
                    swal('Docente',
                        respuesta['nombre'] + (respuesta['ya_existia'] ? ' ya era docente' : ' quedó registrado como docente')
                        + ' con el código ' + respuesta['id_docente'] + '.', 'success');
                    // se actualiza el listado para mostrar el nuevo estado
                    cambio_datos_p("#tabla");
                } else {
                    swal('Error', respuesta['message'] || 'No se pudo dar de alta al docente', 'error');
                }
            },
            error: function (xhr) {
                swal('Disculpe, existió un problema al dar de alta al docente');
                console.log(xhr);
            }
        });
    });
}

/**
 * Muestra un listado de personas que coinciden con los criterios de búsqueda introducidos en el formulario
 * (nombres, apellidos, identificación) mediante una petición AJAX a `cambio_datos.php`.
 * Los resultados devueltos reemplazan el contenido HTML del contenedor especificado, generando
 * una tabla con opciones para actualizar o seleccionar a la persona.
 * 
 * @param {string|object} repo - El selector del elemento HTML (p. ej. un id de un div) donde se dibujará la tabla de resultados.
 * @param {number|string} personax - El identificador/indicador de la persona relacionado al flujo actual del formulario.
 * @param {number} form - El código o paso del formulario desde donde se realiza la consulta. Si su valor es menor a 30, se utilizará la función `seleccionar_persona()`, caso contrario se usará `seleccionar_persona_editar()`.
 */

function cambio_datos(repo, personax, form) {

    // se invoca al metodo ajax para solicitar
    // el listado de personas
    $.ajax({
        type: "POST",
        url: "cambio_datos.php",
        dataType: "json",
        data: {
            nombres: $("#nombres").val(),
            apellidos: $("#apellidos").val(),
            identificacion: $("#identificacion").val(),
            personax: personax,
            form: form
        },
        // si los datos son correctos entonces ...
        success: function (respuesta) {

            // si la respuesta es positiva
            if (respuesta['status'] == 1) {

                // coloco la respuesta en el campo repo
                $(repo).html("<div class='table-responsive'><table class='table table-sm table-hover' id='lista_e'>" +
                    "<thead>" +
                    // emcabezado de la tabla
                    "<th scope='col'>Nombres</th>" +
                    "<th scope='col'>Apellidos</th>" +
                    "<th scope='col'>D. de identidad</th>" +
                    "<th scope='col'>Correo</th>" +
                    "<th scope='col'>Actualizar</th>" +
                    "<th scope='col'>Selecionar</th>" +
                    "<th scope='col'>Eliminar</th>" +
                    "</thead>" +
                    "<tbody>");


                respuesta['json'].forEach(id => {
                    // si el formulario es mayor a 30 es del formulario de editar matriculas
                    let funcion_seleccion = (form < 30) ? "seleccionar_persona" : "seleccionar_persona_editar";
                    // al eliminar se repite la busqueda para refrescar la tabla
                    let refrescar = "() => cambio_datos(" + JSON.stringify(repo) + ", " + JSON.stringify(personax) + ", " + JSON.stringify(form) + ")";
                    // se agrega fila a la tabla
                    $('#lista_e').append("<tr><td>" + id[0] + "</td><td>" + id[1] + "</td><td>" + id[2] + "</td><td>" + (id[4] || "") + "</td><td><button type='button' class='btn btn-info' onclick='datos_persona(\"" + id[3] + "\");'>actualizar</button></td><td><button type='button' class='btn btn-success' onclick='" + funcion_seleccion + "(" + id[3] + ",  " + respuesta['persona'] + ", " + form + ");'>seleccionar</button></td><td><button type='button' class='btn btn-warning' onclick='eliminar_persona(\"" + id[3] + "\", " + refrescar + ");'>eliminar</button></td></tr>");

                });

                // agrego el  final de la tabla
                $(repo).append("</tbody>" +
                    "</table>" +
                    "</div>");


            } else {

                if (respuesta['status'] == 22) {
                    swal('Año', 'Porfavor seleccione un año', 'error');
                }

            }
        },
        error: function (xhr, status) {
            swal('Disculpe, existió un problema');
            console.log(xhr);
        }
    });

}


//  se carga el formulario para agregar personas
// en el div #tabla
function formulario_agregar_persona() {

    // borro el div llamado #tabla
    $("#tabla").html("");
    //  cargo el formulario agregar personas en el div #tabla
    // al finalizar ejecuto la funcion
    $("#tabla").load("formulario_agregar_persona.html", function (response, status, xhr) {
        if (status == "error") {
            console.error("Error al cargar");
        } else {
            console.log("Cargado. Longitud del contenido: " + response.length);
            // Forzamos visibilidad
            $("#tabla").show();
            console.log("Contenido actual de #tabla: ", $("#tabla").html());

            // al salir del campo identificacion se valida si ya existe
            $("#ad_identificacion").on("change", function () {
                verificar_identificacion_persona($(this).val());
            });

            // roles de la persona: definen si se sugiere correo institucional.
            // Una persona puede tener varios roles (ej. docente y madre).
            // Solo se agrega aqui (gestion de personas); en la matricula el rol
            // ya se conoce por el paso del formulario
            // los roles se cargan desde la tabla rol (lista_roles.php)
            $("#formulario_agregar_persona > .row").first().after(
                "<div class='row'><div class='col' id='ad_roles_persona'>" +
                "<label class='form-label d-block'>roles de la persona</label>" +
                "<div id='ayuda_roles_persona' class='form-text'>" +
                "marque todos los que apliquen. Los roles con correo institucional reciben correo sugerido.</div>" +
                "</div></div>");
            $.ajax({
                type: "POST",
                url: "lista_roles.php",
                dataType: "json",
                // se reemplaza el beforeSend global de fc_admin.php, que borra #tabla
                beforeSend: function () { },
                success: function (roles) {
                    roles.forEach(function (rol) {
                        const id = "ad_rol_" + rol[0];
                        $("#ayuda_roles_persona").before(
                            $("<div class='form-check form-check-inline'>").append(
                                $("<input class='form-check-input ad_rol_persona' type='checkbox'>")
                                    .attr({ id: id, value: rol[0], "data-correo": rol[2] }),
                                $("<label class='form-check-label'>").attr("for", id).text(rol[1])
                            ));
                    });
                },
                error: function (xhr) {
                    console.log(xhr);
                }
            });

            // hasta que se marque un rol con correo no se sugiere correo
            sin_correo_sugerido();
        }
    });

    // cambio el atributo visual del boton
    $("#agregar_persona").removeClass("btn btn-outline-dark").addClass("btn btn-dark");
    $("#agregar_persona").html("Agregar persona");



    // asigno una funcion
    $("#agregar_persona").attr("onclick", "agregar_persona()");
    // se coloca el enfoque el div tabla    
    $("#tabla").focus();

}

/**
 * Verifica en la tabla personas si ya existe una persona con la identificación dada.
 * Si existe, muestra una ventana emergente de advertencia.
 *
 * @param {string} identificacion - Número de identificación a verificar.
 * @returns {Promise<boolean>} true si ya existe una persona con esa identificación.
 */
function verificar_identificacion_persona(identificacion) {

    identificacion = (identificacion || "").trim();

    if (identificacion === "") {
        return Promise.resolve(false);
    }

    return new Promise(function (resolve) {
        $.ajax({
            type: "POST",
            url: "verificar_identificacion_persona.php",
            dataType: "json",
            data: { identificacion: identificacion },
            // se reemplaza el beforeSend global de fc_admin.php, que borra #tabla:
            // en gestion de personas el formulario esta dentro de #tabla
            beforeSend: function () { },
            success: function (respuesta) {
                if (respuesta['status'] == 1) {
                    swal('Identificación duplicada', 'Ya existe una persona con la identificación ' + identificacion + '.', 'warning');
                    resolve(true);
                } else {
                    resolve(false);
                }
            },
            error: function (xhr) {
                // si falla la verificacion, add_persona.php vuelve a validar en el servidor
                console.log(xhr);
                resolve(false);
            }
        });
    });
}

// funcion para agregar personas
// los parametros de entrada son 

// formulario : indica el formulario de destino
// personax : inica la persona  a agregar como un objeto

/**
 * Agrega una nueva persona a la base de datos a través de una petición AJAX.
 * Valida que los campos obligatorios del formulario estén completos.
 * 
 * @param {number} formulario - El índice o ID del formulario/paso al que redirigir tras el registro exitoso.
 * @param {Object} personax - (Opcional) Referencia al objeto global (alumno, padre, madre, acudiente) que recibirá los datos creados.
 * @param {number} ea - El estado de acción (1 para flujo normal, 2 para flujo de edición).
 */
function agregar_persona(formulario, personax, ea) {

    // Si el formulario no es válido, detenemos la ejecución con 'return'.
    if (!validarFormularioPersona()) {
        // Opcional: Mostrar una alerta general
        swal('Formulario Incompleto', 'Por favor, corrija los campos marcados en rojo.', 'warning');
        return;
    }

    // almaceno los datos en el json
    // a partir de los campos del formulario
    let persona = {}; // Es buena práctica declarar el objeto

    // almaceno los datos en el json
    // a partir de los campos del formulario
    persona.nombres = ($("#ad_nombres").val() || "");
    persona.apellidos = ($("#ad_apellidos").val() || "");
    persona.tipo_identificacion = ($("#ad_tipo_identificacion").val() || "");
    persona.identificacion = ($("#ad_identificacion").val() || "");
    persona.correo = ($("#ad_correo").val() || "");
    persona.i_correo = ($("#ad_i_correo").val() || "");
    persona.celular = ($("#ad_celular").val() || "");
    persona.telefono = ($("#ad_telefono").val() || "");
    persona.nacimiento = ($("#ad_nacimiento").val() || "");
    persona.expedido_en = ($("#ad_expedido_en").val() || "").trim();
    persona.municipio_nacimiento = ($("#ad_municipio_nacimiento").val() || "").trim();
    persona.sexo = ($("#ad_sexo").val() || "");
    // roles marcados (solo existen en gestion de personas); se guardan en persona_rol
    persona.roles = $(".ad_rol_persona:checked").map(function () { return this.value; }).get();

    /**
     * Función interna que realiza el AJAX de inserción (add_persona.php).
     * Se llama tras confirmar (o cuando no hay similares).
     */
    function ejecutar_insercion() {
        $.ajax({
            type: "POST",
            url: "add_persona.php",
            dataType: "json",
            data: persona,
            success: function (respuesta) {
                if (respuesta['status'] == 1) {
                    swal('Actualización', 'Se agregó a la persona correctamente', 'success');
                    $("#agregar_persona").attr("onclick", "formulario_agregar_persona();");
                    $("#agregar_persona").removeClass("btn btn-dark").addClass("btn btn-outline-dark");
                    $("#agregar_persona").html("formulario agregar persona");

                    if (typeof personax === 'undefined') {
                        console.log("personax no está definido");
                    } else {
                        personax["nombres"] = respuesta["nombres"];
                        personax["apellidos"] = respuesta["apellidos"];
                        personax["identificacion"] = respuesta["identificacion"];
                        personax["id_persona"] = respuesta["id_persona"];

                        get_persona(respuesta["id_persona"], personax).then(function () {
                            swal("Selección", "Se seleccionó la persona " + personax["id_persona"], 'success');
                            if (ea == 1) {
                                gestion_matriculas(formulario);
                            } else if (ea == 2) {
                                flujo_editar_matricula(alumno["id_matricula"], formulario);
                            }
                        });
                    }

                } else {
                    if (respuesta['status'] == 20) {
                        swal('Error', 'No se pudo insertar el valor en la base de datos', 'error');
                    }
                    if (respuesta['status'] == 21) {
                        swal('Error', 'Falta el nombre de la persona', 'error');
                    }
                    if (respuesta['status'] == 22) {
                        swal('Error', 'Falta los apellidos', 'error');
                    }
                    if (respuesta['status'] == 23) {
                        swal('Error', 'Falta el tipo de identificación', 'error');
                    }
                    if (respuesta['status'] == 24) {
                        swal('Error', 'Falta el número de identificación', 'error');
                    }
                    if (respuesta['status'] == 25) {
                        swal('Error', 'Falta la fecha de nacimiento', 'error');
                    }
                    if (respuesta['status'] == 26) {
                        swal('Identificación duplicada', 'La identificación ingresada ya se encuentra registrada en el sistema.', 'warning');
                    }
                    if (respuesta['status'] == 27) {
                        swal('Error', 'Seleccione el sexo (femenino o masculino)', 'error');
                    }
                }
            },
            error: function (xhr, status) {
                swal('Disculpe, existió un problema');
                console.log(xhr);
            }
        });
    }

    // ── PASO 0: Verificar si ya existe una persona con la misma identificación ──
    verificar_identificacion_persona(persona.identificacion).then(function (existe) {
        // si ya existe no se agrega la persona (la ventana emergente ya se mostró)
        if (!existe) {
            verificar_nombre_e_insertar();
        }
    });

    // ── PASO 1: Verificar si ya existe una persona con nombre/apellido similar ──
    function verificar_nombre_e_insertar() {
        $.ajax({
            type: "POST",
            url: "verificar_nombre_persona.php",
            dataType: "json",
            data: {
                nombres: persona.nombres,
                apellidos: persona.apellidos
            },
            success: function (verificacion) {

                if (verificacion['status'] == 1 && verificacion['encontrados'].length > 0) {

                    // Construir lista HTML de similares para mostrar en el swal
                    let lista = verificacion['encontrados'].map(function (p) {
                        return '• ' + p.nombres + ' ' + p.apellidos + ' (ID: ' + p.identificacion + ')';
                    }).join('\n');

                    // Mostrar swal de confirmación con la lista de similares
                    swal({
                        title: '⚠️ Posible persona duplicada',
                        text: 'Ya existe(n) persona(s) con nombre o apellido similar:\n\n' + lista + '\n\n¿Desea continuar y registrar de todas formas?',
                        icon: 'warning',
                        buttons: {
                            cancelar: {
                                text: 'Cancelar',
                                value: false,
                                className: 'btn btn-secondary'
                            },
                            confirmar: {
                                text: 'Sí, continuar',
                                value: true,
                                className: 'btn btn-warning'
                            }
                        },
                        dangerMode: true
                    }).then(function (confirmado) {
                        if (confirmado) {
                            ejecutar_insercion();
                        }
                        // Si cancela, simplemente no hace nada
                    });

                } else {
                    // No hay similares → insertar directamente
                    ejecutar_insercion();
                }
            },
            error: function () {
                // Si falla la verificación, se continúa con la inserción por seguridad
                console.warn("No se pudo verificar similares. Se continúa con la inserción.");
                ejecutar_insercion();
            }
        });
    }

}


// funcion que toma los datos ingresados
// en el formaulario de actualizacion de
// personas y lo envia mendinte ajax
function actualizar_persona() {

    // si el formulario no es valido no se envia
    if (!valida_actualizar_persona()) {
        swal('Formulario Incompleto', 'Por favor, corrija los campos marcados en rojo.', 'warning');
        return;
    }

    // invoco el metodo ajax
    // para solicitar los datos del servidor

    $.ajax({
        type: "POST",
        url: "actualizar_persona.php",
        dataType: "json",
        data: {
            id_persona: $("#ac_id_persona").val(),
            nombres: $("#ac_nombres").val(),
            apellidos: $("#ac_apellidos").val(),
            tipo_identificacion: $("#ac_tipo_identificacion").val(),
            identificacion: $("#ac_identificacion").val(),
            correo: $("#ac_correo").val(),
            i_correo: $("#ac_i_correo").val(),
            celular: $("#ac_celular").val(),
            telefono: $("#ac_telefono").val(),
            nacimiento: $("#ac_nacimiento").val(),
            expedido_en: ($("#ac_expedido_en").val() || "").trim(),
            municipio_nacimiento: ($("#ac_municipio_nacimiento").val() || "").trim(),
            sexo: $("#ac_sexo").val()
        },
        // si los datos son correctos entonces ...
        success: function (respuesta) {
            // si la respuesta es positiva
            if (respuesta['status'] == 1) {
                //swal('Datos actualizados');
                //$("#calificador").html(respuesta);
                //$("#avance").html(respuesta['html']);
                //gestion_semanas();
                swal("Completado", respuesta["html"], "success");
                // borro el contenido del div tabla
                // $("#tabla").html("");
                // cambio el atributo del boton agregar persona
                $("#agregar_persona").attr("class", "btn btn-outline-dark");

            } else {
                if (respuesta['status'] == 20) {
                    swal('Error', 'no se pudo actualizar la semana', 'error');
                }
                if (respuesta['status'] == 22) {
                    swal('Año', 'Porfavor seleccione un año', 'error');
                }
                if (respuesta['status'] == 23) {
                    swal('Fecha', 'Porfavor seleccione una fecha de inicio', 'error');
                }
                if (respuesta['status'] == 24) {
                    swal('Fecha', 'Porfavor seleccione una fecha de fin', 'error');
                }
                if (respuesta['status'] == 25) {
                    swal('Año', 'Porfavor seleccione una fecha de inicio menor a la de fin', 'error');
                }
                if (respuesta['status'] == 26) {
                    swal('Semana', 'Porfavor seleccione una semana', 'error');
                }
                if (respuesta['status'] == 27) {
                    swal('Error', 'Seleccione el sexo (femenino o masculino)', 'error');
                }
            }
        },
        error: function (xhr, status) {
            swal('Disculpe, existió un problema');
            console.log(xhr);
        }
    });

}


/**
 * Función para validar el formulario de actualización de persona del lado del cliente.
 * Muestra errores visuales y devuelve true si es válido, o false si no lo es.
 */
function valida_actualizar_persona() {
    // 1. Limpiar errores previos para una nueva validación.
    $('.form-control').removeClass('is-invalid');
    $('.invalid-feedback').remove();

    let esValido = true;
    let errores = {};

    // 2. Recolectar y validar cada campo.
    const nombres = $('#ac_nombres').val().trim();
    if (nombres === '') {
        errores.nombres = 'El nombre es obligatorio.';
    }

    const apellidos = $('#ac_apellidos').val().trim();
    if (apellidos === '') {
        errores.apellidos = 'Los apellidos son obligatorios.';
    }

    const tipo_identificacion = $('#ac_tipo_identificacion').val();
    if (!tipo_identificacion || tipo_identificacion === '0') { // Suponiendo que el valor por defecto sea 0 o nulo
        errores.tipo_identificacion = 'Debe seleccionar un tipo de identificación.';
    }

    const identificacion = $('#ac_identificacion').val().trim();
    if (identificacion === '') {
        errores.identificacion = 'El número de identificación es obligatorio.';
    }

    const correo = $('#ac_correo').val().trim();
    // Expresión regular simple para validar el formato de un email.
    const emailRegex = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
    // El correo personal es opcional, pero si se escribe, debe ser válido.
    if (correo !== '' && !emailRegex.test(correo)) {
        errores.correo = 'El formato del correo electrónico no es válido.';
    }

    const i_correo = $('#ac_i_correo').val().trim();
    // El correo institucional es opcional, pero si se escribe, debe ser válido.
    if (i_correo !== '' && !emailRegex.test(i_correo)) {
        errores.i_correo = 'El formato del correo institucional no es válido.';
    }

    const celular = $('#ac_celular').val().trim();
    // El celular es opcional, pero si se escribe, debe contener solo números.
    const soloNumerosRegex = /^[0-9]+$/;
    if (celular !== '' && !soloNumerosRegex.test(celular)) {
        errores.celular = 'El número de celular solo debe contener dígitos.';
    }

    const nacimiento = $('#ac_nacimiento').val();
    if (nacimiento === '') {
        errores.nacimiento = 'La fecha de nacimiento es obligatoria.';
    } else if (new Date(nacimiento) > new Date()) {
        errores.nacimiento = 'La fecha de nacimiento no puede ser en el futuro.';
    }

    // sexo: 1 = femenino, 2 = masculino
    const sexo = $('#ac_sexo').val();
    if (sexo !== '1' && sexo !== '2') {
        errores.sexo = 'Seleccione el sexo.';
    }


    // 3. Comprobar si se encontraron errores.
    if (Object.keys(errores).length > 0) {
        esValido = false;
        // Si hay errores, mostrarlos debajo de los campos correspondientes.
        $.each(errores, function (campo, mensaje) {
            const input = $('#ac_' + campo);
            input.addClass('is-invalid'); // Añade un borde rojo (estilo de Bootstrap).
            // Añade el mensaje de error debajo del input.
            input.after('<div class="invalid-feedback">' + mensaje + '</div>');
        });
    }

    return esValido;
}


// Función para actualizar los datos de una persona
// con relación a sus afiliaciones a distintas entidades
// 
/**
 * Actualiza los datos de afiliación de una persona.
 * @param {Object} personax - El objeto persona con los datos a actualizar.
 * @param {number} ea - El estado de acción (1 para flujo normal, 2 para flujo de edición).
 */
function actualizar_afiliaciones(personax, ea) {
    // Se precargan los atributos del formulario
    personax.sisben = $("#ac_sisben").val();
    personax.vive_con = $("#ac_vive_con").val();
    personax.etnia = $("#ac_etnia")[0].checked ? 1 : 0;
    personax.tipo_etnia = $("#ac_tipo_etnia").val();
    personax.resguardo_consejo = $("#ac_resguardo_consejo").val();
    personax.familias_accion = $("#ac_familias_accion")[0].checked ? 1 : 0;
    personax.tipo_victima_conflicto = $("#ac_tipo_victima_conflicto")[0].checked ? 1 : 0;
    personax.municipio_expulsor = $("#ac_municipio_expulsor").val();
    // si esta chequeado la opcion de discapacitad
    personax.discapacitado = $("#ac_discapacitado")[0].checked ? 1 : 0;
    personax.tipo_discapacidad = $("#ac_tipo_discapacidad").val();
    personax.capacidad_excepcional = $("#ac_capacidad_excepcional").val();
    personax.regimen_salud = $("#ac_regimen_salud")[0].checked ? 1 : 0;
    personax.eps = $("#ac_eps").val();
    personax.ips = $("#ac_ips").val();
    personax.tipo_sangre = $("#ac_tipo_sangre").val();
    personax.rh = $("#ac_rh").val();

    // Validación de datos antes de enviar (puedes agregar más validaciones)
    if (!personax.sisben) {
        swal('Error', 'Por favor, seleccione un valor para SISBEN.', 'error');
        return;
    }

    // Solicitar datos al servidor mediante AJAX
    $.ajax({
        type: "POST",
        url: "actualizar_afiliaciones.php",
        dataType: "json",
        data: personax,
        success: function (respuesta) {
            // Mapa de errores
            const errorMap = {
                20: 'No se pudo actualizar la semana.',
                22: 'Por favor seleccione un año.',
                23: 'Por favor seleccione una fecha de inicio.',
                24: 'Por favor seleccione una fecha de fin.',
                25: 'La fecha de inicio debe ser menor que la de fin.',
                26: 'Por favor seleccione una semana.'
            };

            // Si la respuesta es positiva
            if (respuesta['status'] == 1) {
                swal("Completado", "Se completó el registro", "success");
                // Redirección condicionada por el parámetro ea
                if (ea == 1) {
                    gestion_matriculas(8);
                } else if (ea == 2) {
                    flujo_editar_matricula(personax['id_matricula'], 34);
                }
            } else if (errorMap[respuesta['status']]) {
                // Si el código de error existe en el mapa
                swal('Error', errorMap[respuesta['status']], 'error');


            } else {
                swal('Error', 'Se produjo un error inesperado', 'error');
            }
        },
        error: function (xhr, status, error) {
            swal('Disculpe, existió un problema');
            console.log("Error AJAX:", status, error);
        }
    });
}

// funcion  que borra el contenido del div #tabla
function borrar_tabla() {
    // borro el contenido del div tabla
    $("#tabla").html("");
}



// Función para actualizar los datos de una persona con relación a sus afiliaciones
function actualizar_antecedentes_patologicos(personax, ea) {
    // Se precargan los atributos del formulario

    personax.antecedentes_patologicos_medicos = $("#ac_medicos").val();
    personax.antecedentes_patologicos_quirurgicos = $("#ac_quirurgicos").val();
    personax.antecedentes_patologicos_toxicos = $("#ac_toxicos").val();
    personax.antecedentes_patologicos_psiquiatricos = $("#ac_psiquiatricos").val();
    personax.antecedentes_patologicos_psicologicos = $("#ac_psicologicos").val();
    personax.antecedentes_patologicos_morbilidad = $("#ac_morbilidad").val();



    // Solicitar datos al servidor mediante AJAX
    $.ajax({
        type: "POST",
        url: "actualizar_antecedentes.php",
        dataType: "json",
        data: personax,
        success: function (respuesta) {
            // Mapa de errores
            const errorMap = {
                20: 'No se pudo actualizar la semana.',
                22: 'Por favor seleccione un año.',
                23: 'Por favor seleccione una fecha de inicio.',
                24: 'Por favor seleccione una fecha de fin.',
                25: 'La fecha de inicio debe ser menor que la de fin.',
                26: 'Por favor seleccione una semana.'
            };

            // Si la respuesta es positiva
            if (respuesta['status'] == 1) {
                swal("Completado", "Se completó el registro", "success");
                // voy a la seccion 8 del formulario matricula
                if (ea == 1) {
                    gestion_matriculas(9);
                }
                else {
                    flujo_editar_matricula(personax["id_matricula"], 35);
                }
            } else if (errorMap[respuesta['status']]) {
                // Si el código de error existe en el mapa
                swal('Error', errorMap[respuesta['status']], 'error');


            } else {
                swal('Error', 'Se produjo un error inesperado', 'error');
            }
        },
        error: function (xhr, status, error) {
            swal('Disculpe, existió un problema');
            console.log("Error AJAX:", status, error);
        }
    });
}


// funcion que solicitar datos de la persona
// y los coloca en el el div #tabla
// requiere como entrada el codigo de la persona

function datos_persona(id) {
    //  realizo la consulta en de los datos
    $.ajax({
        type: "POST",
        url: "datos_persona.php",
        dataType: "json",
        data: {
            id: id
        },
        // si los datos son correctos entonces ...
        success: function (respuesta) {
            // si la respuesta es positiva
            if (respuesta['status'] == 1) {
                //coloco la respuesta en el div tabla
                $("#tabla").html(respuesta['html']);
            } else {
                if (respuesta['status'] == 20) {
                    console.log('no se obtuvieron datos de la persona ' + id);
                }

            }
        },
        error: function (xhr, status) {
            swal('Disculpe, existió un problema');
            console.log(xhr);
        }
    });
}


/**
 * Solicita los datos básicos de una persona al servidor y los asigna a un objeto.
 * 
 * @param {number|string} id - El ID de la persona a consultar.
 * @param {Object} personax - El objeto donde se almacenarán los nombres, apellidos e identificación.
 */

function get_persona(id, personax) {
    // Usamos $.ajax con callbacks tradicionales para evitar problemas de asincronía inesperada
    // en los llamadores que no utilizan await.
    $("#loader-overlay").show();

    // Promosificamos el $.ajax pero mantenemos la opción de ejecutar callbacks
    return $.ajax({
        type: "POST",
        url: "get_persona.php",
        dataType: "json",
        data: { id: id },
        success: function (respuesta) {
            if (respuesta['status'] == 1) {
                personax["nombres"] = respuesta["nombres"];
                personax["apellidos"] = respuesta["apellidos"];
                personax["identificacion"] = respuesta["identificacion"];
            } else {
                if (respuesta['status'] == 20) {
                    swal('Error', 'Hubo un error al obtener los datos de la persona', 'error');
                }
                if (respuesta['status'] == 21) {
                    swal('Error', 'No se encontraron los datos de la persona', 'error');
                }
            }
        },
        error: function (xhr, status, error) {
            swal('Disculpe, existió un problema');
            console.log(error);
        },
        complete: function () {
            $("#loader-overlay").hide();
        }
    });
}



/**
 * Solicita los datos básicos de una persona a partir de su ID de alumno y los asigna a un objeto.
 * 
 * @param {number|string} id_alumno - El ID del alumno a consultar.
 * @param {Object} personax - El objeto donde se almacenarán los nombres, apellidos e identificación.
 */
function get_persona_alumno(id_alumno, personax) {
    // realizo la consulta de los datos
    // se retorna la peticion para poder esperar a que lleguen los datos
    return $.ajax({
        type: "POST",
        url: "get_persona_alumno.php",
        dataType: "json",
        data: {
            id_alumno: id_alumno
        },
        // si los datos son correctos entonces ...
        success: function (respuesta) {
            // si la respuesta es positiva
            if (respuesta['status'] == 1) {
                personax["id_persona"] = respuesta["id_personas"];
                personax["nombres"] = respuesta["nombres"];
                personax["apellidos"] = respuesta["apellidos"];
                personax["identificacion"] = respuesta["identificacion"];
            } else {
                if (respuesta['status'] == 20) {
                    swal('Error', 'No se encontraron datos para el alumno especificado', 'error');
                }
            }
        },
        error: function (xhr, status) {
            swal('Disculpe, existió un problema al obtener los datos del alumno');
            console.log(xhr);
        }
    });
}

// permite eliminar una persona
// recibe como entrada el id_persona
// al_eliminar: funcion opcional que se ejecuta cuando la persona se elimina con exito
// (p. ej. para refrescar la tabla de resultados)
function eliminar_persona(id_personas, al_eliminar) {

    swal({
        title: "Esta seguro?",
        text: "Una vez eliminado no podra obtener los datos de la persona!",
        icon: "warning",
        buttons: true,
        dangerMode: true,
    })
        .then((willDelete) => {
            if (willDelete) {
                // se invoca al metodo ajax para solicitar
                // el listado de estudiantes
                $.ajax({
                    type: "POST",
                    url: "del_persona.php",
                    dataType: "json",
                    data: {
                        id_personas: id_personas,
                    },
                    // si los datos son correctos entonces ...
                    success: function (respuesta) {
                        // si la respuesta es positiva
                        if (respuesta['status'] == 1) {
                            swal('Persona', 'Se elimino la persona con  éxito', 'success');
                            // refresco la vista que invoco la eliminacion
                            if (typeof al_eliminar === 'function') {
                                al_eliminar();
                            }

                        } else {
                            if (respuesta['status'] == 20) {
                                swal('Consulta', 'Fallo al intentar eliminar la persona', 'error');
                            }
                            if (respuesta['status'] == 21) {
                                swal('Persona', 'Por favor seleccione una persona', 'error');
                            }
                            if (respuesta['status'] == 22) {
                                let mensaje = 'No se puede eliminar la persona porque está registrada como ' + respuesta['tipo_vinculo'];
                                swal('Restricción', mensaje, 'warning');
                            }

                        }
                    },
                    error: function (xhr, status) {
                        swal('Disculpe, existió un problema');
                        console.log(xhr);
                    }
                }); // fin de ajax
            }
            else {
                swal("Se conserva la persona");
            }
        });
}

// funcion que permite obtener los datos de una persona
// de acuerdo a su id y colocarlo el objeto personas
// y finalmente saltar al item form del formulaio de matricula
function seleccionar_persona(id, personax, form) {
    //  cargo el los datos de la persona
    personax["id_persona"] = id;
    // obtengo los datos de la persona en el json persona de manera "síncrona" sin bloquear
    get_persona(id, personax).then(function () {
        // los muestro
        //swal("seleccion", "Se selecciono la persona " + personax["id_persona"], 'success').then((value) => {
        // Ahora entrará a gestion_matriculas SOLO DESPUÉS de que el usuario cierre la alerta.
        if (form < 30) {
            // ahora entra al flujo de matricula
            gestion_matriculas(form);
            // oculto el overlay
            $("#loader-overlay").hide();
            $("#loader").hide();
        } else {
            flujo_editar_matricula(alumno["id_matricula"], form);
            // oculto el overlay
            $("#loader-overlay").hide();
            $("#loader").hide();
        }
        //});

    });
}

/**
 * Función que permite obtener los datos de una persona de acuerdo a su id
 * y saltar al item del formulario de edición.
 * El vínculo con el alumno (padre, madre o acudiente) se guarda al finalizar
 * la edición, en guardar_familia_alumno() (paso 48).
 *
 * @param {number|string} id - El ID de la persona seleccionada.
 * @param {Object} personax - El objeto donde se almacenarán los datos (padre/madre/acudiente).
 * @param {number} form - El ítem del formulario al que saltar después de seleccionar.
 */
function seleccionar_persona_editar(id, personax, form) {
    // Cargo el id de la persona
    personax["id_persona"] = id;
    // Obtengo los datos de la persona y salto al siguiente item
    get_persona(id, personax).then(function () {
        flujo_editar_matricula(alumno["id_matricula"], form);
    });
}



// solicito los datos para el formaulario de afiliacion

function get_afiliacion(id_persona, form) {
    // Solicito datos por AJAX
    $.ajax({
        type: "POST",
        url: "afiliacion_persona.php",
        dataType: "json",
        data: { id_persona: id_persona },
        success: function (respuesta) {
            if (respuesta['status'] == 1) {
                // Validamos según el formulario agregar persona
                if (form === 2) {

                    // Poblar el formulario de forma SÍNCRONA usando la función
                    // expuesta por formulario_actualizar_afiliaciones.html.
                    // Mapear claves de respuesta a las esperadas por poblarFormularioAfiliaciones.
                    if (typeof poblarFormularioAfiliaciones === 'function') {
                        poblarFormularioAfiliaciones({
                            ac_sisben: respuesta["sisben"] || "N",
                            ac_vive_con: respuesta["vive_con"] || "N",
                            ac_tipo_sangre: respuesta["tipo_sangre"] || "O",
                            ac_rh: respuesta["rh"] || "+",
                            ac_tipo_etnia: respuesta["tipo_etnia"] || "otro",
                            ac_eps: respuesta["eps"],
                            ac_ips: respuesta["ips"],
                            ac_resguardo_consejo: respuesta["resguardo_consejo"],
                            ac_municipio_expulsor: respuesta["municipio_expulsor"],
                            ac_tipo_discapacidad: respuesta["tipo_discapacidad"],
                            ac_capacidad_excepcional: respuesta["capacidad_excepcional"],
                            // Checkboxes (el formulario espera 1 o true)
                            familias_accion: respuesta["familias_accion"],
                            regimen_salud: respuesta["regimen_salud"],
                            etnia: respuesta["etnia"],
                            tipo_victima_conflicto: respuesta["tipo_victima_conflicto"],
                            discapacitado: respuesta["discapacitado"]
                        });
                    } else {
                        // Fallback seguro si el script del formulario aún no cargó
                        $("#ac_sisben").val(respuesta["sisben"] || "N");
                        $("#ac_vive_con").val(respuesta["vive_con"] || "N");
                        $("#ac_tipo_etnia").val(respuesta["tipo_etnia"] || "otro");
                        $("#ac_resguardo_consejo").val(respuesta["resguardo_consejo"]);
                        $("#ac_familias_accion").prop("checked", respuesta["familias_accion"] === 1);
                        $("#ac_tipo_victima_conflicto").prop("checked", respuesta["tipo_victima_conflicto"] == 1);
                        $("#ac_municipio_expulsor").val(respuesta["municipio_expulsor"]);
                        $("#ac_discapacitado").prop("checked", respuesta["discapacitado"] === 1);
                        $("#ac_tipo_discapacidad").val(respuesta["tipo_discapacidad"]);
                        $("#ac_capacidad_excepcional").val(respuesta["capacidad_excepcional"]);
                        $("#ac_regimen_salud").prop("checked", respuesta["regimen_salud"] === 1);
                        $("#ac_eps").val(respuesta["eps"]);
                        $("#ac_ips").val(respuesta["ips"]);
                        $("#ac_tipo_sangre").val(respuesta["tipo_sangre"] || "O");
                        $("#ac_rh").val(respuesta["rh"] || "+");
                    }

                } else {
                    // Manejo de errores según el código de estado
                    let mensaje = "Hubo un error desconocido.";
                    if (respuesta['status'] == 20) {
                        mensaje = respuesta["mensaje"];
                    } else if (respuesta['status'] == 21) {
                        mensaje = respuesta["mensaje"];
                    }
                    swal('Error', mensaje, 'error');
                }
            }
        },
        error: function (xhr, status) {
            swal('Disculpe, existió un problema');
            console.log(xhr);
        }
    });
}


// funcion que obtiene los datos de direccion
// el estrato y el barrio
// require el codigo de la persona
// y el codigo del formulario

function get_direccion(personax, form) {

    // solicito datos en ajax
    // se retorna la peticion para poder esperar a que lleguen los datos
    return $.ajax({
        type: "POST",
        url: "direccion_persona.php",
        dataType: "json",
        data: {
            id: personax["id_persona"]
        },
        // si los datos son correctos entonces ...
        success: function (respuesta) {
            // si la respuesta es positiva
            if (respuesta['status'] == 1) {

                // retorno la direccion de la persona
                personax["direccion_residencia"] = respuesta["direccion_residencia"];
                personax["estrato"] = respuesta["estrato"];
                personax["barrio"] = respuesta["barrio"];
                personax["zona"] = respuesta["zona"];
                personax["equipo_tecnologico"] = respuesta["equipo_tecnologico"];
                return 1;

            } else {
                if (respuesta['status'] == 20) {
                    swal('Error', respuesta['mensaje'], 'error');
                }

                //  retorno cero
                return 0;
            }
        },
        error: function (xhr, status) {
            swal('Disculpe, existió un problema');
            console.log(xhr);
        }
    });

}


// funcion actualizar grado
// actualiza el grado del estudiante


function update_grado_matricula() {

    // se actualiza el grado el la variable alumno
    alumno.id_escolaridad = $("#ac_escolaridad").val();
    // actualizo el codigo del grado
    alumno.id_grado = $("#ac_grado").val();
    // actualizo el codigo del curso
    alumno.id_curso = $("#ac_curso").val();
    // se actualiza la jornada
    alumno.id_jornada = $("#ac_jornada").val();
    // se actualiza la modalidad
    alumno.id_modalidad = $("#ac_modalidad").val();

    // datos de la institucion de procedencia: solo se guardan si se marco el check
    const proviene = $("#ac_proviene_otra_institucion").is(':checked');
    alumno.proviene_otra_institucion = proviene ? 1 : 0;
    alumno.institucion_anterior = proviene ? $("#ac_institucion_anterior").val().trim() : "";
    alumno.tipo_institucion = proviene ? $("#ac_tipo_institucion").val() : "";
    alumno.situacion_academica = proviene ? $("#ac_situacion_academica").val() : "";
    alumno.municipio_institucion = proviene ? $("#ac_municipio_institucion").val().trim() : "";
    alumno.fecha_retiro = proviene ? $("#ac_fecha_retiro").val() : "";
    alumno.motivo_retiro = proviene ? $("#ac_motivo_retiro").val().trim() : "";

    // salida por consola
    console.log("los datos del alumono son " + alumno.id_escolaridad + " codigo del grado " + alumno.id_grado + " codigo del curso" + alumno.id_curso);
}

/**
 * Muestra en el formulario los datos de la institucion de procedencia
 * guardados en el objeto alumno y habilita los campos segun el check.
 * Se usa en el paso 6 de matricula y en el paso 32 de edicion.
 */
function mostrar_institucion_anterior() {
    $("#ac_proviene_otra_institucion").prop('checked', alumno.proviene_otra_institucion == 1);
    $("#ac_institucion_anterior").val(alumno.institucion_anterior);
    $("#ac_tipo_institucion").val(alumno.tipo_institucion);
    $("#ac_situacion_academica").val(alumno.situacion_academica);
    $("#ac_municipio_institucion").val(alumno.municipio_institucion);
    $("#ac_fecha_retiro").val(alumno.fecha_retiro);
    $("#ac_motivo_retiro").val(alumno.motivo_retiro);
    habilitar_institucion_anterior(alumno.proviene_otra_institucion == 1);
}

/**
 * Habilita o deshabilita los campos de la institucion de procedencia.
 *
 * @param {boolean} habilitar - true si el alumno proviene de otra institucion.
 */
function habilitar_institucion_anterior(habilitar) {
    $("#ac_institucion_anterior_campos").prop('disabled', !habilitar)
        .find('input, select').prop('disabled', !habilitar);
}

// el check habilita o deshabilita los campos de la institucion de procedencia.
// Se delega en document porque el formulario se carga dinamicamente con .load()
$(document).on('change', '#ac_proviene_otra_institucion', function () {
    habilitar_institucion_anterior(this.checked);
});

// ultimo correo institucional sugerido en formulario_agregar_persona.html
let ultimo_i_correo_sugerido = "";

/**
 * Marca el formulario_agregar_persona.html recien cargado para que no se
 * sugiera correo institucional. Se usa al agregar padres, madres y acudientes,
 * que no reciben correo institucional.
 */
function sin_correo_sugerido() {
    $("#formulario_agregar_persona").attr("data-sin-correo-sugerido", "1");
}

/**
 * Al marcar o desmarcar los roles de la persona en gestion de personas se activa
 * o desactiva la sugerencia de correo institucional. Se sugiere correo si alguno
 * de los roles marcados recibe correo institucional (rol.correo_institucional).
 */
function cambiar_roles_persona() {
    const con_correo = $(".ad_rol_persona:checked").toArray()
        .some(c => c.getAttribute("data-correo") === "1");

    if (con_correo) {
        $("#formulario_agregar_persona").removeAttr("data-sin-correo-sugerido");
        sugerir_i_correo();
        return;
    }

    sin_correo_sugerido();
    // se quita el correo sugerido, pero no uno digitado a mano
    const campo = $("#ad_i_correo");
    if (ultimo_i_correo_sugerido !== "" && (campo.val() || "").trim() === ultimo_i_correo_sugerido) {
        campo.val("");
    }
    $("#ayuda_i_correo").text("digite el correo institucional por favor.");
}

// el formulario se carga dinamicamente, por eso el evento se delega en document
$(document).on('change', '.ad_rol_persona', cambiar_roles_persona);

/**
 * Sugiere el correo institucional cuando se completan el nombre y el apellido,
 * segun el instructivo de correos (sugerir_correo.php). El correo solo se coloca
 * en el campo si esta vacio o si aun tiene la sugerencia anterior, para no
 * reemplazar un correo digitado a mano.
 */
function sugerir_i_correo() {
    // padres, madres y acudientes no reciben correo institucional sugerido
    if ($("#formulario_agregar_persona").attr("data-sin-correo-sugerido") === "1") {
        return;
    }
    const nombres = ($("#ad_nombres").val() || "").trim();
    const apellidos = ($("#ad_apellidos").val() || "").trim();
    if (nombres === "" || apellidos === "") {
        return;
    }

    $.ajax({
        type: "POST",
        url: "sugerir_correo.php",
        dataType: "json",
        data: { nombres: nombres, apellidos: apellidos },
        // se reemplaza el beforeSend global de fc_admin.php, que borra #tabla:
        // en gestion de personas el formulario esta dentro de #tabla
        beforeSend: function () { },
        success: function (respuesta) {
            if (respuesta['status'] != 1) {
                return;
            }
            const campo = $("#ad_i_correo");
            const actual = (campo.val() || "").trim();
            if (actual === "" || actual === ultimo_i_correo_sugerido) {
                campo.val(respuesta['correo']);
            }
            ultimo_i_correo_sugerido = respuesta['correo'];

            $("#ayuda_i_correo").empty()
                .append("Correo sugerido: ")
                .append($("<b>").text(respuesta['correo']))
                .append(" (regla " + respuesta['regla'] + "). Verifique que no exista en Google Workspace.");
        },
        error: function (xhr) {
            console.log(xhr);
        }
    });
}

// el formulario se carga dinamicamente con .load(), por eso el evento se delega en document
$(document).on('change', '#ad_nombres, #ad_apellidos', sugerir_i_correo);

/**
 * Campos de la institucion de procedencia que se deben validar:
 * solo se exigen si el alumno proviene de otra institucion.
 *
 * @returns {Array} campos en el formato de validarFormulario().
 */
function campos_institucion_anterior() {
    if (!$("#ac_proviene_otra_institucion").is(':checked')) {
        return [];
    }
    return [
        { id: 'ac_institucion_anterior', name: 'Nombre de la institución', type: 'text' },
        { id: 'ac_tipo_institucion', name: 'Tipo', type: 'select' },
        { id: 'ac_situacion_academica', name: 'Situación académica', type: 'select' },
        { id: 'ac_municipio_institucion', name: 'Municipio de la institución', type: 'text' }
    ];
}

/**
 * Valida el formulario de dirección del lado del cliente.
 * 
 * @returns {boolean} true si todos los campos son válidos, false de lo contrario.
 */
function validarFormularioDireccion() {
    // 1. Limpiar errores previos
    $('.form-control').removeClass('is-invalid');
    $('.invalid-feedback').remove();

    let esValido = true;
    let errores = {};

    // 2. Validar Dirección
    const direccion = ($('#ac_direccion').val() || "").trim();
    if (direccion === '') {
        errores.direccion = 'La dirección de residencia es obligatoria.';
    }

    // 3. Validar Barrio
    const barrio = ($('#ac_barrio').val() || "").trim();
    if (barrio === '') {
        errores.barrio = 'El nombre del barrio es obligatorio.';
    }

    // 4. Validar Estrato
    const estrato = $('#ac_estrato').val();
    if (!estrato || estrato === '0' || estrato === '') {
        errores.estrato = 'Debe seleccionar un estrato válido.';
    }

    // Validar Zona (1 = urbana, 2 = rural)
    const zona = $('#ac_zona').val();
    if (zona !== '1' && zona !== '2') {
        errores.zona = 'Seleccione la zona (urbana o rural).';
    }

    // Validar Equipo tecnológico (1 = celular, 2 = tablet, 3 = computador)
    const equipo = $('#ac_equipo_tecnologico').val();
    if (equipo !== '1' && equipo !== '2' && equipo !== '3') {
        errores.equipo_tecnologico = 'Seleccione el equipo tecnológico.';
    }

    // 5. Mostrar errores si existen
    if (Object.keys(errores).length > 0) {
        esValido = false;
        $.each(errores, function (campo, mensaje) {
            const input = $('#ac_' + campo);
            input.addClass('is-invalid');
            input.after('<div class="invalid-feedback">' + mensaje + '</div>');
        });

        // Opcional: Alerta general
        swal('Formulario Incompleto', 'Por favor, complete los campos obligatorios resaltados en rojo.', 'warning');
    }

    return esValido;
}

// actualizar direccion
// presronax  : es el id_persona
// form : es el codigo del formulario donde se actuliza la direccion
function update_direccion(form, personax, ea) {

    // Validar antes de procesar
    if (!validarFormularioDireccion()) {
        return;
    }

    // tomo el dato
    personax["estrato"] = $("#ac_estrato").val();
    // tomo el dato dle barrio
    personax["barrio"] = $("#ac_barrio").val();
    // tomo el id
    personax["direccion_residencia"] = $("#ac_direccion").val();
    // zona: 1 = urbana, 2 = rural
    personax["zona"] = $("#ac_zona").val();
    // equipo tecnologico: 1 = celular, 2 = tablet, 3 = computador
    personax["equipo_tecnologico"] = $("#ac_equipo_tecnologico").val();

    // solicito datos en ajax
    $.ajax({
        type: "POST",
        url: "actualizar_persona_direccion.php",
        dataType: "json",
        data: personax,
        // si los datos son correctos entonces ...
        success: function (respuesta) {
            // si la respuesta es positiva
            if (respuesta['status'] == 1) {

                // salta de acuerdo al formulario
                switch (form) {

                    case 2:
                        // se carga  el formulario
                        $("#ac_direccion").val(respuesta['direccion_residencia']);
                        $("#ac_barrio").val(respuesta['barrio']);

                        switch (respuesta["estrato"]) {
                            case "1":
                                $("#ac_estrato").val("1");
                                break;

                            case "2":
                                $("#ac_estrato").val("2");
                                break;

                            case "3":
                                $("#ac_estrato").val("3");
                                break;

                            case "4":
                                $("#ac_estrato").val("4");
                                break;

                            case "5":
                                $("#ac_estrato").val("5");
                                break;
                        }

                        // muestro confirmacion
                        swal("actualizacion dirección", "se actualizo con exito la dirección", "success");

                        // voy a la seccion 6 del formulario matricula
                        if (ea == 1) {
                            gestion_matriculas(6);
                        }
                        else {

                        }

                        break;
                }
            }

            else {
                if (respuesta['status'] == 20) {
                    swal('Error', 'Hubo un error al obtener los datos de direccion', 'error');
                }
            }
        }
        ,
        error: function (xhr, status) {
            swal('Disculpe, existió un problema');
            console.log(xhr);
        }
    });


}


// funcion que obtiene los datos de afiliacions
// sisben : ""
//	familias_accion : false
//	regimen_salud : false
//  eps: ""
//	vive_con : ""
//	tipo_victima_conflicto : ""
//	municipio_expulsor : ""
//	discapacitado: false
//	tipo_discapacidad : ""
//	capacidad_excepcional : ""
//	etnia : false 
//	tipo_etnia : ""
//	resguardo_consejo : ""
// require el codigo de la persona
// y el codigo del formulario

function get_afiliaciones(id, form) {

    // solicito datos en ajax
    $.ajax({
        type: "POST",
        url: "afiliacion_persona.php",
        dataType: "json",
        data: {
            id: id
        },
        // si los datos son correctos entonces ...
        success: function (respuesta) {
            // si la respuesta es positiva
            if (respuesta['status'] == 1) {

                // salta de acuerdo al formulario
                switch (form) {

                    case 2:
                        // se carga  el formulario
                        $("#paginas").load("formulario_actualizar_afiliaciones.html", function () {
                            // obtengo el valor de los antecedentes medicos
                            $("#ac_medicos").val(respuesta["antecedents_patologicos_medicos"]);
                            // obtengo el valor del barrio
                            $("#ac_barrio").val(respuesta["barrio"]);
                            switch (respuesta["estrato"]) {
                                case "1":
                                    $("#ac_estrato").val("1");
                                    break;

                                case "2":
                                    $("#ac_estrato").val("2");
                                    break;

                                case "3":
                                    $("#ac_estrato").val("3");
                                    break;

                                case "4":
                                    $("#ac_estrato").val("4");
                                    break;

                                case "5":
                                    $("#ac_estrato").val("5");
                                    break;
                            }
                        });
                        break;
                }
            } else {
                if (respuesta['status'] == 20) {
                    swal('Error', respuesta['mensaje'], 'error');
                }

                if (respuesta['status'] == 21) {
                    swal('Error', respuesta['mensaje'], 'error');
                }
                if (respuesta['status'] == 500) {
                    swal('Error', respuesta['mensaje'], 'error');
                }
            }
        },
        error: function (xhr, status) {
            swal('Disculpe, existió un problema');
            console.log(xhr);
        }
    });

}

// funcion que obtiene los datos de antecedentes


function get_antecedentes(id, form) {

    // solicito datos en ajax
    $.ajax({
        type: "POST",
        url: "antecedentes_persona.php",
        dataType: "json",
        data: {
            id: id
        },
        // si los datos son correctos entonces ...
        success: function (respuesta) {
            // si la respuesta es positiva
            if (respuesta['status'] == 1) {

                // salta de acuerdo al formulario
                switch (form) {

                    case 2:
                        // obtengo el valor de los antecedentes medicos
                        $("#ac_medicos").val(respuesta["antecedentes_patologicos_medicos"]);
                        // obtengo el valor de los antecedentes quirurgicos
                        $("#ac_quirurgicos").val(respuesta["antecedentes_patologicos_quirurgicos"]);
                        // obtengo el valor de los antecedentes quirurgicos
                        $("#ac_toxicos").val(respuesta["antecedentes_patologicos_toxicos"]);
                        // obtengo el valor de los antecedentes quirurgicos
                        $("#ac_psiquiatricos").val(respuesta["antecedentes_patologicos_psiquiatricos"]);
                        // obtengo el valor de los antecedentes quirurgicos
                        $("#ac_psicologicos").val(respuesta["antecedentes_patologicos_psicologicos"]);
                        // obtengo el valor de los antecedentes quirurgicos
                        $("#ac_morbilidad").val(respuesta["antecedentes_patologicos_morbilidad"]);


                        break;
                }

            } else {
                if (respuesta['status'] == 20) {
                    swal('Error', respuesta['mensaje'], 'error');
                }
                if (respuesta['status'] == 21) {
                    swal('Error', respuesta['mensaje'], 'error');
                }
            }
        },
        error: function (xhr, status) {
            swal('Disculpe, existió un problema');
            console.log(xhr);
        }
    });

}

// funcion para copiar los datos de un acudinte
/**
 * Copia los datos de una persona al objeto acudiente y redirige al siguiente paso.
 * @param {Object} personax - El objeto persona (padre o madre).
 * @param {number} ea - El estado de acción (1 para flujo normal, 2 para flujo de edición).
 */
function cp_acudiente(personax, ea) {

    if (personax.omitir == 1) {
        swal('Omitir', 'Persona no valida', 'info');
        return;
    }

    // tomo una copia de los datos del padre o la madre
    // (una copia y no el mismo objeto, para que al limpiar o cambiar
    // el acudiente no se modifique tambien el padre o la madre)
    acudiente = Object.assign({}, personax);

    // Redirección condicionada por el parámetro ea
    if (ea == 1) {
        // va la pagina 21 de gestion matriculas
        gestion_matriculas(21);
    } else if (ea == 2) {
        // va la pagina 44 de editar matricula
        flujo_editar_matricula(alumno["id_matricula"], 46);
    }
}



/**
 * Función para mostrar un error en un campo específico del formulario.
 * @param {string} campoId - El ID del input que tiene el error.
 * @param {string} mensaje - El mensaje de error a mostrar.
 */
function mostrarError(campoId, mensaje) {
    // Agrega la clase 'is-invalid' de Bootstrap para resaltar el campo en rojo
    $("#" + campoId).addClass('is-invalid');
    // Muestra el mensaje de error en el div de ayuda correspondiente
    $("#ayuda_" + campoId.substring(3)).text(mensaje).addClass('text-danger');
}

/**
 * Función para limpiar los errores de un campo específico.
 * @param {string} campoId - El ID del input a limpiar.
 */
function limpiarError(campoId) {
    $("#" + campoId).removeClass('is-invalid');
    // Restaura el texto de ayuda original si es necesario
    $("#ayuda_" + campoId.substring(3)).removeClass('text-danger');
}


/**
 * Función principal que valida todos los campos del formulario antes de enviar.
 * @returns {boolean} - Devuelve true si el formulario es válido, false en caso contrario.
 */
function validarFormularioPersona() {
    try {
        let esValido = true;

        // Limpiar errores previos antes de volver a validar
        $('.form-control').each(function () {
            limpiarError($(this).attr('id'));
        });

        // 1. Validación de Nombres (ad_nombres)
        const nombres = ($("#ad_nombres").val() || "").trim();
        if (nombres === "") {
            mostrarError('ad_nombres', 'El nombre es obligatorio.');
            esValido = false;
        } else if (nombres.length < 3) {
            mostrarError('ad_nombres', 'El nombre debe tener al menos 3 caracteres.');
            esValido = false;
        }

        // 2. Validación de Apellidos (ad_apellidos)
        const apellidos = ($("#ad_apellidos").val() || "").trim();
        if (apellidos === "") {
            mostrarError('ad_apellidos', 'El apellido es obligatorio.');
            esValido = false;
        } else if (apellidos.length < 3) {
            mostrarError('ad_apellidos', 'El apellido debe tener al menos 3 caracteres.');
            esValido = false;
        }

        // 3. Validación de Identificación (ad_identificacion)
        const identificacion = ($("#ad_identificacion").val() || "").trim();
        if (identificacion === "") {
            mostrarError('ad_identificacion', 'El número de identificación es obligatorio.');
            esValido = false;
        } else if (!/^\d+$/.test(identificacion)) { // Expresión regular para verificar si son solo números
            mostrarError('ad_identificacion', 'La identificación solo debe contener números.');
            esValido = false;
        }

        // 4. Validación de Correo Personal (ad_correo) - Opcional pero si se escribe, debe ser válido
        const correo = ($("#ad_correo").val() || "").trim();
        const regexCorreo = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
        if (correo !== "" && !regexCorreo.test(correo)) {
            mostrarError('ad_correo', 'El formato del correo no es válido.');
            esValido = false;
        }

        // 5. Validación de Correo Institucional (ad_i_correo) - Opcional
        const iCorreo = ($("#ad_i_correo").val() || "").trim();
        if (iCorreo !== "" && !regexCorreo.test(iCorreo)) {
            mostrarError('ad_i_correo', 'El formato del correo institucional no es válido.');
            esValido = false;
        }

        // 6. Validación de Celular (ad_celular)
        const celular = ($("#ad_celular").val() || "").trim();
        if (celular === "") {
            mostrarError('ad_celular', 'El número de celular es obligatorio.');
            esValido = false;
        } else if (!/^\d{10}$/.test(celular)) { // Valida que sean exactamente 10 dígitos numéricos
            mostrarError('ad_celular', 'El celular debe contener 10 dígitos numéricos.');
            esValido = false;
        }

        // 7. Validación de Teléfono Fijo (ad_telefono) - Opcional
        const telefono = ($("#ad_telefono").val() || "").trim();
        if (telefono !== "" && !/^\d+$/.test(telefono)) {
            mostrarError('ad_telefono', 'El teléfono fijo solo debe contener números.');
            esValido = false;
        }

        // 8. Validación de Fecha de Nacimiento (ad_nacimiento)
        const nacimiento = $("#ad_nacimiento").val();
        if (nacimiento === "") {
            mostrarError('ad_nacimiento', 'La fecha de nacimiento es obligatoria.');
            esValido = false;
        } else {
            const fechaNacimiento = new Date(nacimiento);
            const fechaMinima = new Date('1920-01-01');
            const fechaActual = new Date();
            if (fechaNacimiento < fechaMinima || fechaNacimiento > fechaActual) {
                mostrarError('ad_nacimiento', 'La fecha de nacimiento no es válida.');
                esValido = false;
            }
        }

        // 9. Validación de Sexo (ad_sexo): 1 = femenino, 2 = masculino
        const sexo = $("#ad_sexo").val();
        if (sexo !== "1" && sexo !== "2") {
            mostrarError('ad_sexo', 'Seleccione el sexo.');
            esValido = false;
        }

        return esValido;
    } catch (error) {
        // En caso de un error inesperado (como elementos faltantes en el DOM)
        console.error("Error en validarFormularioPersona:", error);
        return false;
    }
}
