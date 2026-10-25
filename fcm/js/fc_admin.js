// codigo de persona
let id_persona = 0;
// codigo de alumno
let id_alumno = 0;

// objeto tipo acudiente
let acudiente = {
  id_acudiente: 0,
  id_persona: 0,
  id_hijo: 0,
  fecha: "",
  nombres: "",
  apellidos: "",
  identificacion: "",
  tipo_identificacion: "",
  nacimiento: "",
  correo: "",
  i_correo: "",
  celular: "",
  telefono: ""
};

// objeto tipo padre
let padre = {
  id_padre: 0,
  id_persona: 0,
  id_hijo: 0,
  fecha: "",
  nombres: "",
  apellidos: "",
  identificacion: "",
  tipo_identificacion: "",
  nacimiento: "",
  correo: "",
  i_correo: "",
  celular: "",
  telefono: ""
};

// objeto tipo madre
let madre = {
  id_padre: 0,
  id_persona: 0,
  id_hijo: 0,
  fecha: "",
  nombres: "",
  apellidos: "",
  identificacion: "",
  tipo_identificacion: "",
  nacimiento: "",
  correo: "",
  i_correo: "",
  celular: "",
  telefono: ""
};

/**
 * Limpia todos los atributos del objeto persona (padre o madre),
 * restableciendo sus valores por defecto, excepto el atributo 'omitir'
 * que conserva el valor que lo disparó.
 *
 * @param {Object} obj - El objeto a limpiar (padre o madre).
 */
function limpiarPersona(obj) {
  obj.id_padre = 0;
  obj.id_persona = 0;
  obj.id_hijo = 0;
  obj.fecha = "";
  obj.nombres = "";
  obj.apellidos = "";
  obj.identificacion = "";
  obj.tipo_identificacion = "";
  obj.nacimiento = "";
  obj.correo = "";
  obj.i_correo = "";
  obj.celular = "";
  obj.telefono = "";
}

// ─── Setter reactivo para padre.omitir ───────────────────────────────────────
// Al asignar padre.omitir = 1:
//   1. Se limpian automáticamente los demás atributos del objeto.
//   2. Se elimina el vínculo padre-hijo en la tabla `padres` mediante AJAX.
(function () {
  let _omitirPadre = 0;
  Object.defineProperty(padre, 'omitir', {
    get: function () { return _omitirPadre; },
    set: function (valor) {
      _omitirPadre = valor;
      if (valor == 1) {
        // 1. Limpiar atributos del objeto padre
        limpiarPersona(padre);
        console.log('padre.omitir = 1 → atributos del padre limpiados.');

        // 2. Eliminar el vínculo en la base de datos (si existe)
        var idHijo = alumno['id_persona'] || 0;
        if (idHijo > 0) {
          $.ajax({
            type: 'POST',
            url: 'desvincular_padre_hijo.php',
            dataType: 'json',
            data: { id_hijo: idHijo },
            success: function (resp) {
              if (resp['status'] == 1) {
                console.log('Vínculo padre-hijo eliminado (filas: ' + resp['filas_afect'] + ').');
              } else if (resp['status'] == 2) {
                console.log('No había vínculo padre-hijo registrado para este alumno.');
              } else {
                console.warn('desvincular_padre_hijo: ' + (resp['mensaje'] || 'error desconocido'));
              }
            },
            error: function (xhr) {
              console.error('Error AJAX desvincular_padre_hijo:', xhr);
            }
          });
        } else {
          console.log('padre.omitir = 1 → alumno.id_persona no disponible, no se ejecutó la desvinculación.');
        }
      }
    },
    enumerable: true,
    configurable: true
  });
})();

// ─── Setter reactivo para madre.omitir ───────────────────────────────────────
// Al asignar madre.omitir = 1:
//   1. Se limpian automáticamente los demás atributos del objeto.
//   2. Se elimina el vínculo madre-hijo en la tabla `madres` mediante AJAX.
(function () {
  let _omitirMadre = 0;
  Object.defineProperty(madre, 'omitir', {
    get: function () { return _omitirMadre; },
    set: function (valor) {
      _omitirMadre = valor;
      if (valor == 1) {
        // 1. Limpiar atributos del objeto madre
        limpiarPersona(madre);
        console.log('madre.omitir = 1 → atributos de la madre limpiados.');

        // 2. Eliminar el vínculo en la base de datos (si existe)
        var idHijo = alumno['id_persona'] || 0;
        if (idHijo > 0) {
          $.ajax({
            type: 'POST',
            url: 'desvincular_madre_hijo.php',
            dataType: 'json',
            data: { id_hijo: idHijo },
            success: function (resp) {
              if (resp['status'] == 1) {
                console.log('Vínculo madre-hijo eliminado (filas: ' + resp['filas_afect'] + ').');
              } else if (resp['status'] == 2) {
                console.log('No había vínculo madre-hijo registrado para este alumno.');
              } else {
                console.warn('desvincular_madre_hijo: ' + (resp['mensaje'] || 'error desconocido'));
              }
            },
            error: function (xhr) {
              console.error('Error AJAX desvincular_madre_hijo:', xhr);
            }
          });
        } else {
          console.log('madre.omitir = 1 → alumno.id_persona no disponible, no se ejecutó la desvinculación.');
        }
      }
    },
    enumerable: true,
    configurable: true
  });
})();

// objeto docente
let docente = {
  id_docente: 0,
  id_persona: 0,
  fecha: "",
  nombres: "",
  apellidos: "",
  identificacion: "",
  tipo_identificacion: "",
  nacimiento: "",
  correo: "",
  i_correo: "",
  celular: "",
  telefono: ""
};

// objeto almno
let alumno = {
  id_alumno: 0,
  id_persona: 0,
  id_grado: 0,
  id_jornada: 0,
  year: 0,
  id_curso: 0,
  id_escolaridad: 0,
  fecha: "",
  nombres: "",
  apellidos: "",
  identificacion: "",
  tipo_identificacion: "",
  nacimiento: "",
  correo: "",
  i_correo: "",
  celular: "",
  telefono: "",
  direccion_residencia: "",
  barrio: "",
  estrato: "",
  zona: "",
  equipo_tecnologico: "",
  sisben: "",
  familias_accion: false,
  regimen_salud: false,
  eps: "",
  vive_con: "",
  tipo_victima_conflicto: "",
  municipio_expulsor: "",
  discapacitado: false,
  tipo_discapacidad: "",
  capacidad_excepcional: "",
  etnia: false,
  tipo_etnia: "",
  resguardo_consejo: "",
  antecedentes_patologicos_medicos: "",
  antecedentes_patologicos_quirurgicos: "",
  antecedentes_patologicos_toxicos: "",
  antecedentes_patologicos_psiquiatricos: "",
  antecedentes_patologicos_psicologicos: "",
  antecedentes_patologicos_morbilidad: "",
  ips: "",
  rh: "",
  tipo_sangre: "",
  // modalidad de estudio: codigo de la tabla modalidad (llave foranea en matricula)
  id_modalidad: "",
  // datos de la institucion de procedencia (tabla matricula)
  proviene_otra_institucion: 0,
  institucion_anterior: "",
  tipo_institucion: "",
  situacion_academica: "",
  municipio_institucion: "",
  fecha_retiro: "",
  motivo_retiro: ""
};

// objeto persona
let persona = {
  id_persona: 0,
  nombres: "",
  apellidos: "",
  identificacion: "",
  tipo_identificacion: "",
  nacimiento: "",
  correo: "",
  i_correo: "",
  celular: "",
  telefono: "",
  u_alumno: "",
  u_docentes: "",
  direccion_residencia: "",
  barrio: "",
  estrato: "",
  zona: "",
  equipo_tecnologico: "",
  sisben: "",
  familias_accion: false,
  regimen_salud: false,
  eps: "",
  vive_con: "",
  tipo_victima_conflicto: "",
  municipio_expulsor: "",
  discapacitado: false,
  tipo_discapacidad: "",
  capacidad_excepcional: "",
  etnia: false,
  tipo_etnia: "",
  resguardo_consejo: "",
  antecedentes_patologicos_medicos: "",
  antecedentes_patologicos_quirurgicos: "",
  antecedentes_patologicos_toxicos: "",
  antecedentes_patologicos_psiquiatricos: "",
  antecedentes_patologicos_psicologicos: "",
  antecedentes_patologicos_morbilidad: "",
  ips: "",
  rh: "",
  tipo_sangre: ""
};

// objeto personax
let personax = {
  id_persona: 0,
  nombres: "",
  apellidos: "",
  identificacion: "",
  tipo_identificacion: "",
  nacimiento: "",
  correo: "",
  i_correo: "",
  celular: "",
  telefono: "",
  u_alumno: "",
  u_docentes: "",
  direccion_residencia: "",
  barrio: "",
  estrato: "",
  zona: "",
  equipo_tecnologico: "",
  sisben: "",
  familias_accion: false,
  regimen_salud: false,
  eps: "",
  vive_con: "",
  tipo_victima_conflicto: "",
  municipio_expulsor: "",
  discapacitado: false,
  tipo_discapacidad: "",
  capacidad_excepcional: "",
  etnia: false,
  tipo_etnia: "",
  resguardo_consejo: "",
  antecedentes_patologicos_medicos: "",
  antecedentes_patologicos_quirurgicos: "",
  antecedentes_patologicos_toxicos: "",
  antecedentes_patologicos_psiquiatricos: "",
  antecedentes_patologicos_psicologicos: "",
  antecedentes_patologicos_morbilidad: "",
  ips: "",
  rh: "",
  tipo_sangre: ""
};


// variable de matriculas
let matricula = {
  id: "",
  id_alumno: "",
  id_grado: "",
  id_jornada: "",
  year: "",
  mes: "",
  retiro: "",
  id_curso: ""
};

// codigo de docente
let id_docente = 0;

// funcion que carga las semanas correctas cuando cambia
// el Periodo de calificaciones
// funcion para cargar las materias en el cuadro de dialogo
// de acurdo al grado seleccionado

/**
 * Valida un conjunto de campos de formulario.
 * @param {Array} fields - Un array de objetos, donde cada objeto representa un campo a validar.
 * Ej: [{id: 'ac_jornada', name: 'Jornada', type: 'select'}]
 * @returns {boolean} - Devuelve true si todos los campos son válidos, de lo contrario, false.
 */
function validarFormulario(fields) {
  for (const field of fields) {
    const element = $(`#${field.id}`);
    let isValid = true;

    if (!element.length) {
      console.error(`Elemento no encontrado: #${field.id}`);
      continue;
    }

    const value = element.val();

    switch (field.type) {
      case 'select':
        if (value === null || value === "-1" || value === "") {
          isValid = false;
        }
        break;
      case 'text':
        if (value.trim() === "") {
          isValid = false;
        }
        break;
      // Puedes agregar más tipos de validación (email, number, etc.)
    }

    if (!isValid) {
      swal('Campo Requerido', `Por favor, complete el campo: ${field.name}`, 'warning');
      element.css('border-color', 'red'); // Resaltar el campo inválido
      return false;
    } else {
      element.css('border-color', ''); // Restablecer el borde si es válido
    }
  }
  return true;
}


function load_materias() {
  var id_docente = $("#id_docente").val();
  var id_grado = $("#id_g").val();
  var year = $("#years").val();
  // carga las materias dentro del selector de materias
  carga("#id_ms", "materias_grado.php", {
    grados: id_grado,
    id: id_docente,
    year: year
  });

  // coloco el fondo al selector materias
  $('#id_ms').css('background-color', 'lightblue');

}

// Estructura  para  editar matriculas
function editar_matriculas(item, dato) {

  switch (item) {
    // tomo el codigo de la matricula
    // y visualizo los datos principales
    // del estudiante en 
    case 1:
      // solicito el valor de la matricula
      // con el id  proveniente en el valor dato
      matricula = consultar_matricula(dato);

      $("#avance").html("");
      $("#tabla").html("");
      // cargo el formulario para un estudiante
      $("#avance").load("formulario_editar_matricula_1.html",
        function () {
          // si retorno un  numero de matricula dado
          // entonces 
          if (matricula.id) {
            // agrego al div #paginas
            // el  formulario html
            $("#paginas").append(
              "<ul>" +
              "<li>código de la matricula : " + matricula.id + "</li>" +
              "<li>código del alumno : " + matricula.id_alumno + "</li>" +
              "</ul>"
            )
          };
        });


      break;

    // edito los datos de la residencia
    case 2:

      break;
    // Edito los dato academicos
    case 3:

      break;
    // edito los datos de afiliaciones
    case 4:

      break;

    // edito los antecedentes patologicos
    case 5:

      break;

  }
}




// funcion que realiza la matricula de un alumno
// requiere el codigo del alumno
// el codigo de la jornad
// el codigo del curso
// y  el año, se asume el mes de ingreso y de retiro

function matricular(onSuccess) {

  $.ajax({
    type: "POST",
    url: "matricular_alumno.php",
    dataType: "json",
    // fusionamos el objeto alumno con el año seleccionado en #years
    data: Object.assign({}, alumno, { year: $("#years").val() }),
    // si los datos son correctos entonces ...
    success: function (respuesta) {
      // si la respuesta es positiva
      if (respuesta['status'] == 1) {
        swal('Se matriculó el alumno con éxito');
        // Invocar el callback si fue proporcionado,
        // pasando el id de la matrícula y la fecha
        if (typeof onSuccess === 'function') {
          onSuccess(respuesta['id_matricula'], respuesta['fecha']);
        }
      } else {
        swal('Error', respuesta['message'] || 'No se pudo realizar la matrícula', 'error');
      }
    },
    error: function (xhr, status) {
      swal('Disculpe, existió un problema al matricular el alumno');
      console.log(xhr);
    }
  });
}

/**
 * Función que realiza la edición de la matrícula de un alumno.
 * Envía los datos del objeto global 'alumno' al servidor.
 * Retorna la petición para poder esperar el resultado.
 */
function editar_matricula() {
  return $.ajax({
    type: "POST",
    url: "editar_matricula.php",
    dataType: "json",
    data: alumno,
    success: function (respuesta) {
      if (respuesta['status'] == 1) {
        swal('Se actualizó la matrícula con éxito');
      } else {
        swal('Error: ' + respuesta['message']);
      }
    },
    error: function (xhr, status) {
      swal('Disculpe, existió un problema al actualizar la matrícula');
      console.log(xhr);
    }
  });
}

// muesta el formulario de docentes en un grado 
function matricula_docente() {

  // se invoca al metodo ajax para solicitar
  // el listado de estudiantes
  $.ajax({
    type: "POST",
    url: "listado_matricula_docente.php",
    dataType: "json",
    data: {
      years: $("#years").val(),
      periodo: $("#periodos").val(),
      semana: $("#semana").val(),
      id_g: $("#id_g").val(),
      id_ms: $("#id_ms").val(),
      id_jornada: $("#jornada").val(),
      id_curso: $("#id_c").val(),

    },
    // si los datos son correctos entonces ...
    success: function (respuesta) {
      // si la respuesta es positiva
      if (respuesta['status'] == 1) {
        //swal('Datos actualizados');
        //$("#calificador").html(respuesta);
        $("#avance").html(respuesta['html']);
      } else {
        if (respuesta['status'] == 21) {
          swal('Grado', 'Porfavor seleccione un grado', 'error');
        }
        if (respuesta['status'] == 22) {
          swal('Año', 'Porfavor seleccione un año', 'error');
        }
        if (respuesta['status'] == 23) {
          swal('Jornada', 'Porfavor seleccione un jornada', 'error');
        }
        if (respuesta['status'] == 24) {
          swal('Semana', 'Porfavor seleccione una semana', 'error');
        }

      }
    },
    error: function (xhr, status) {
      swal('Disculpe, existió un problema');
      console.log(xhr);
    }
  });

}

// funcion para cargar la lista de  estudiantes en el
// div calificador
function load_lista_estudiantes() {

  // se invoca al metodo ajax para solicitar
  // el listado de estudiantes
  $.ajax({
    type: "POST",
    url: "listado_estudiantes.php",
    data: {
      years: $("#years").val(),
      id_g: $("#id_g").val(),
      id_ms: $("#id_ms").val(),
      id_jornada: $("#jornada").val(),
      periodo: $("#periodos").val(),
      curso: $("#id_c").val(),
      semana: $("#semana").val(),
      escolaridad: $("#escolaridad").val()
    },
    // si los datos son correctos entonces ...
    success: function (respuesta) {

      $("#calificador").html(respuesta);
      $("#resultado").html("");

    },
    error: function (xhr, status) {
      swal('Disculpe, existió un problema');
      console.log(xhr);
    }
  });

}

// el listado de estudiantes matriculados en un grado
// en un curso y una jornada

function listado_matricula_escolaridad_jornada() {

  // se envian datos al servidor
  $.ajax({
    type: "POST",
    url: "listado_matricula_escolaridad.php",
    dataType: "json",
    data: {
      years: $("#years").val(),
      id_escolaridad: $("#escolaridad").val(),
      id_jornada: $("#jornada").val()
    },
    // si los datos son correctos entonces ...
    success: function (respuesta) {
      // si la respuesta es positiva
      if (respuesta['status'] == 1) {
        // coloco la respuesta en el div
        // avance
        $("#avance").html(respuesta['html']);
        // coloco el año  de acuerdo al criterio  seleccionado
        $("#ano").html($("#years").val());
      } else {
        // si la respuesta es erronea 
        if (respuesta['status'] == 22) {
          swal('Escolaridad', 'Porfavor seleccione una escolaridad', 'error');
        }
      }
    },
    error: function (xhr, status) {
      swal('Disculpe, existió un problema');
      console.log(xhr);
    }
  });
}

// el listado de estudiantes matriculados en un grado
// en un curso y una jornada

function listado_matricula_grado() {


  // funcion ajax para importar
  // los datos desde el archivo listado_matricula_grado.php
  $.ajax({
    type: "POST",
    url: "listado_matricula_grado.php",
    dataType: "json",
    data: {
      years: $("#years").val(),
      id_grado: $("#id_g").val(),
      id_curso: $("#id_c").val(),
      id_jornada: $("#jornada").val()

    },
    // si los datos son correctos entonces ...
    success: function (respuesta) {
      // si la respuesta es positiva
      if (respuesta['status'] == 1) {
        //swal('Datos actualizados');
        //$("#calificador").html(respuesta);
        $("#avance").html(respuesta['html']);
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

// filtra las filas del listado de estudiantes matriculados
// segun el texto escrito en el campo de busqueda
function filtrar_matriculados() {
  const texto = ($("#filtro_matriculados").val() || "").toLowerCase().trim();
  const filas = $("#tabla_matriculados tr");

  filas.each(function () {
    $(this).toggle($(this).text().toLowerCase().indexOf(texto) > -1);
  });

  $("#total_matriculados").text(filas.filter(":visible").length + " de " + filas.length + " estudiantes");
}

// el listado se carga por ajax, por eso el evento se delega en document
$(document).on("input", "#filtro_matriculados", filtrar_matriculados);

// funcion que muestra la lista de estudiantes  matriculados
// durante un año
function listado_estudiantes_matriculados() {

  // se invoca al metodo ajax para solicitar
  // el listado de estudiantes
  $.ajax({
    type: "POST",
    url: "listado_estudiantes_matriculados_ano.php",
    dataType: "json",
    data: {
      years: $("#years").val(),

    },
    // si los datos son correctos entonces ...
    success: function (respuesta) {
      // si la respuesta es positiva
      if (respuesta['status'] == 1) {
        //swal('Datos actualizados');
        //$("#calificador").html(respuesta);
        $("#avance").html(respuesta['html']);
        // muestro el total de estudiantes en el listado
        filtrar_matriculados();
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

// funcion que agrega una matricaula docente al listado
function agregar_matricula_docente() {

  // se invoca al metodo ajax para solicitar
  // el listado de estudiantes
  $.ajax({
    type: "POST",
    url: "add_matricula_docente.php",
    dataType: "json",
    data: {
      years: $("#years").val(),
      periodo: $("#periodos").val(),
      semana: $("#semana").val(),
      id_g: $("#id_g").val(),
      id_ms: $("#id_materia_md").val(),
      id_jornada: $("#jornada").val(),
      id_curso: $("#id_c").val(),
      id_docente: $("#id_docente_mt").val()
    },
    // si los datos son correctos entonces ...
    success: function (respuesta) {
      // si la respuesta es positiva
      if (respuesta['status'] == 1) {
        //swal('Datos actualizados');

        swal('Actualizacion', 'Se insertaron los dastos con éxito', 'success');
        matricula_docente();
      } else {
        if (respuesta['status'] == 21) {
          swal('Grado', 'Porfavor seleccione un grado', 'error');
        }
        if (respuesta['status'] == 22) {
          swal('Año', 'Porfavor seleccione un año', 'error');
        }
        if (respuesta['status'] == 23) {
          swal('Jornada', 'Porfavor seleccione un jornada', 'error');
        }
        if (respuesta['status'] == 24) {
          swal('Semana', 'Porfavor seleccione una semana', 'error');
        }
        if (respuesta['status'] == 25) {
          swal('Materia', 'Porfavor seleccione una materia', 'error');
        }
        if (respuesta['status'] == 26) {
          swal('Curso', 'Porfavor seleccione un curso', 'error');
        }
        if (respuesta['status'] == 27) {
          swal('Docente', 'Porfavor seleccione un docente', 'error');
        }
      }
    },
    error: function (xhr, status) {
      swal('Disculpe, existió un problema');
      console.log(xhr);
    }
  });
}

// elimina la matricula docente
function eliminar_matricula_docente(id) {

  // se invoca al metodo ajax para solicitar
  // el listado de estudiantes
  $.ajax({
    type: "POST",
    url: "del_matricula_docente.php",
    dataType: "json",
    data: {
      id: id
    },
    // si los datos son correctos entonces ...
    success: function (respuesta) {
      // si la respuesta es positiva
      if (respuesta['status'] == 1) {
        //swal('Datos actualizados');
        swal('Actualizacion', 'Se elimino el docente del curso', 'success');
        matricula_docente();
      } else {
        if (respuesta['status'] == 20) {
          swal('Error', 'Hubo un error al eliminar la matricula docente', 'error');
        }
        if (respuesta['status'] == 21) {
          swal('Error', 'Hubo un error al eliminar la matricula docente', 'error');
        }
      }
    },
    error: function (xhr, status) {
      swal('Disculpe, existió un problema');
      console.log(xhr);
    }
  });
}

// actualiza el formulario
function actualizar() {
  load_materias();
  load_lista_estudiantes();
}


function boletin() {
  // almaceno el valor del grado
  grado = $("#id_g").val();

  if (grado == -1) {
    // en caso de que no se halla digitado un grado 
    swal("Datos", "Por favor seleccione un grado", "info");
  } else if (grado < 7 || grado > 9) {
    // llama a la funcion generar para generar el boletin
    // que corresponde al modelo de primaria
    //crear_pdf();

    var year = $("#years").val();
    // se almacena la variable periodos con el periodo academico
    // a seleccionar
    var periodos = $('select#periodos').val();
    // la variable grados guarda codigo del grado del estudiante
    var grados = $("#id_g").val();
    // agrego la jornada
    var jornada = $("#jornada").val();
    // describo el curso
    var curso = $("#id_c").val();
    // si no ha seleccionado grado
    if (grados < 0) {
      swal("Favor seleccione un grado");
    } else if (periodos < 0) {
      swal("Favor seleccione un periodo");
    } else {

      // se almacenan todas las variables dentro
      // de la variable parametros
      var parametros = "year=" + year +
        "&periodos=" +
        periodos +
        "&grado=" + grados +
        "&jornada=" + jornada +
        "&curso=" + curso;

      console.log("los parametros son : %s", parametros);
      // abro boletin en una nueva ventana
      // llamando para ello al archivo cetificado.php
      window.open("generar_p.php?" + parametros);
    }
  } else {
    // llama a la funcion generarx la cual genera el boletin tipo preescolar
    obtener_pdf();
  }
}



// genera los certificados de calificaciones (computados como
// el cuarto periodo) para el grado, jornada y curso seleccionados
// llamando al archivo certificado.php
function certificado() {
  var year = $("#years").val();
  var grados = $("#id_g").val();
  var jornada = $("#jornada").val();
  var curso = $("#id_c").val();

  if (grados == null || grados < 0) {
    swal("Datos", "Por favor seleccione un grado", "info");
  } else {
    var parametros = "year=" + year +
      "&grado=" + grados +
      "&jornada=" + jornada +
      "&curso=" + curso;

    console.log("los parametros del certificado son : %s", parametros);
    // abro los certificados en una nueva ventana
    window.open("certificado.php?" + parametros);
  }
}

function boletin_disciplina() {


  var year = $("#years").val();
  // se almacena la variable periodos con el periodo academico
  // a seleccionar
  var periodos = $('select#periodos').val();

  // el informe reporta todos los grados y jornadas del año,
  // solo se requiere el periodo
  if (!(periodos >= 1 && periodos <= 4)) {
    swal("Favor seleccione un periodo");
  } else {

    // se almacenan todas las variables dentro
    // de la variable parametros
    var parametros = "year=" + year +
      "&periodos=" + periodos;

    console.log("los parametros son : %s", parametros);
    // abro el informe en una nueva ventana
    window.open("generar_disciplina.php?" + parametros);
  }
}


// funcion que muestra en una tabla el cuadro de notas de todos los
// estudiantes de un grado, curso y jornada en una materia, para el año
// y hasta el periodo seleccionados. Las notas se toman de la tabla c_{year}
function cuadro() {

  // Validaciones
  const campos = [
    { id: '#periodos', valor_vacio: '-1', mensaje: 'Por favor, seleccione un periodo.' },
    { id: '#id_g', valor_vacio: '-1', mensaje: 'Por favor, seleccione un grado.' },
    { id: '#id_ms', valor_vacio: '-1', mensaje: 'Por favor, seleccione una materia.' }
  ];
  for (const campo of campos) {
    const valor = $(campo.id).val();
    if (valor == null || valor === '' || valor == campo.valor_vacio) {
      swal("Atención", campo.mensaje, "warning");
      $(campo.id).css('background-color', 'lightcoral'); // Resaltar el campo
      return; // Detiene la ejecución
    }
  }

  $("#avance").html("");
  $("#tabla").html("");
  loaderShow();

  $.ajax({
    type: "POST",
    url: "cuadro_notas.php",
    dataType: "json",
    data: {
      years: $("#years").val(),
      periodo: $("#periodos").val(),
      jornada: $("#jornada").val(),
      id_g: $("#id_g").val(),
      id_curso: $("#id_c").val(),
      id_materia: $("#id_ms").val()
    },
    success: function (respuesta) {
      if (respuesta['status'] == 1) {
        $("#avance").html(respuesta['html']);
      } else {
        swal('Cuadro de notas', respuesta['message'] || 'No se pudo generar el cuadro de notas', 'info');
      }
    },
    error: function (xhr, status) {
      swal('Disculpe, existió un problema al generar el cuadro de notas');
      console.log(xhr);
    },
    complete: function () {
      loaderHide();
    }
  });
}

function crear_pdf() {
  // esta función permite generar un un boletin en formato pdf
  // se almacena  en la variable año
  // alamcena el año seleccionado ( año lectivo calendario A)
  var a = 1;
  //var year = $("#years").val();
  // se almacena la variable periodos con el periodo academico
  // a seleccionar
  //var periodos = $('select#periodos').val();
  // la variable grados guarda codigo del grado del estudiante
  //var grados = $("#id_g").val();
  // agrego la jornada
  // jornada = $("#jornada").val();
  // describo el curso
  //var curso = $("#id_c").val();
  // si no ha seleccionado grado
  // if (grados < 0) {
  //  swal("Favor seleccione un grado");
  //} else if (periodos < 0) {
  //  swal("Favor seleccione un periodo");
  //} else {

  // se almacenan todas las variables dentro
  // de la variable parametros
  //var parametros = "year=" + year +
  //	"&periodos=" +
  //	periodos +
  //	"&grado=" + grados +
  //	"&jornada=" + jornada +
  //	"&curso=" + curso;

  //  console.log("los parametros son : %s", parametros);
  // abro boletin en una nueva ventana
  // llamando para ello al archivo cetificado.php
  //  window.open("generar_p.php?" + parametros);
  //} 

}



function obtener_pdf() {
  // esta funcion crea un pdf para preescolar
  // se almacena el año en la variable year
  var year = $("#years").val();
  // se almacena el periodo
  var periodos = $("#periodos").val();
  // y se almacenan las variables grados
  var gradosx = $("#id_g").val();
  var grados = $("#id_g").val();

  // se almacenan todas las variables dentro de la variable parametros
  var parametros = "year=" + year + "&periodos=" + periodos + "&grados=" + gradosx + "&id_gs=" + gradosx + "";
  console.log("los parametros son : %s", parametros);
  window.open("generar_preescolar.php?" + parametros);
}

// agrega las jornadas disponibles
// carga en el selector id las modalidades de la tabla modalidad
function lista_modalidades(id) {

  $.ajax({
    type: "POST",
    async: false,
    url: "lista_modalidades.php",
    dataType: "json",

    success: function (respuesta) {
      respuesta.forEach((element) => {
        $(id).append($("<option>", { value: element[0], text: element[1] }));
      });
    },
    error: function (xhr, status) {
      swal('Disculpe, existió un problema al cargar las modalidades' + status);
      console.log(xhr);
    }

  });

}

function lista_jornadas(id) {

  $.ajax({
    type: "POST",
    async: false,
    url: "lista_jornadas.php",
    data: {
      id: id
    },

    success: function (respuesta) {

      res = JSON.parse(respuesta);

      res.forEach((element) => {
        console.log(element)
        valor = element[0];
        texto = element[1];
        $(id).append("<option value = " + valor + ">" + texto + "</option>");
      });

    },
    error: function (xhr, status) {
      swal('Disculpe, existió un problema' + status);
      console.log(xhr);
    }

  });

}



// Esta funcion verifica si la persona con codigo
// id_persona tiene un codigo de estudiante, si no
// le asigna un codigo
function verificar_alumno(id_personax) {

  $.ajax({
    type: "POST",
    async: false,
    url: "verificar_alumno.php",
    data: {
      id_persona: id_personax
    },
    // si ña respuesta es afirmativa
    success: function (respuesta) {
      // asigno al atributo id_alumno el codigo
      //obtenido
      alumno["id_alumno"] = respuesta;
    },
    // si ocurre un error
    error: function (xhr, status) {
      swal('Disculpe, existió un problema al obtener el codigo del alumno' + status);
      console.log(xhr);
    }
  });
}

// funcion que muestra la lista de estudiantes  matriculados
function listado_estudiantes_certificado() {

  // se invoca al metodo ajax para solicitar
  // el listado de estudiantes
  $.ajax({
    type: "POST",
    url: "listado_estudiantes_certificado.php",
    dataType: "json",
    data: {
      years: $("#years").val(),

    },
    // si los datos son correctos entonces ...
    success: function (respuesta) {
      // si la respuesta es positiva
      if (respuesta['status'] == 1) {
        //swal('Datos actualizados');
        //$("#calificador").html(respuesta);
        $("#avance").html(respuesta['html']);
      } else {

        if (respuesta['status'] == 22) { swal('Año', 'Porfavor seleccione un año', 'error'); }

      }
    },
    error: function (xhr, status) {
      swal('Disculpe, existió un problema');
      console.log(xhr);
    }
  });

}

function crear_certificado(matricula) {

  // por el método GET
  var parametros = "matricula=" + matricula;
  // muestro los parámetos por consola
  console.log("los parametros del certificado son : %s", parametros);
  // abro el certificado en una nueva ventana
  // llamando para ello al archivo cetificado.php
  window.open("certificado.php?" + parametros);
}

// genera la constancia de matricula de un alumno
// id_alumno : codigo del alumno
// year : año de la matricula (opcional), si no se envia
//        se toma la matricula mas reciente del alumno
function constacia(id_alumno, year) {

  // por el método GET
  var parametros = "id_alumno=" + id_alumno;
  if (year) {
    parametros += "&year=" + year;
  }
  // abro la constancia en una nueva ventana
  // llamando para ello al archivo constancia.php
  window.open("constancia.php?" + parametros);
}

// funcion para actualizar el año
// en el documento HTML
function funcion_actualizar_ano() {
  var ano = $("#years").val();
  $("#ano").html(ano);
  $("#tabla").html("");
  $("#avance").html("");
  $("#grafica").html("");


}

// funcion que muestra el listado de docentes matriculados
// en la tabla matricula_docente para el año del campo #years,
// usa el archivo listado_docentes.php
// responde en html en el div #avance
function listado_docentes() {

  // se invoca al metodo ajax para solicitar
  // el listado de docentes
  $.ajax({
    type: "POST",
    url: "listado_docentes.php",
    dataType: "json",
    data: {
      years: $("#years").val()
    },
    // si los datos son correctos entonces ...
    success: function (respuesta) {
      // si la respuesta es positiva
      if (respuesta['status'] == 1) {
        // coloco la respuesta en html
        // en el div avance
        $("#avance").html(respuesta['html']);
      } else {
        // si no se ha especificado el año
        if (respuesta['status'] == 22) { swal('Año', 'Porfavor seleccione un año', 'error'); }
      }
    },
    // si huvo  un error
    error: function (xhr, status) {
      swal('Disculpe, existió un problema');
      console.log(xhr);
    }
  });

}

// carga en el div avance el formulario del limite de la linea roja
// (registro extraordinario de notas, fc_red.php): solo administradores
function limite_linea_roja() {
  $("#avance").html("");
  $("#tabla").html("");
  $.ajax({
    type: "GET",
    url: "limite_linea_roja.php",
    // evita que el beforeSend global borre la tabla
    beforeSend: function () { },
    success: function (html) {
      $("#avance").html(html);
      cargar_semanas_limite();
    },
    error: function (xhr) {
      $("#avance").html(xhr.responseText || "");
    }
  });
}

// llena el selector de semanas del limite con las semanas registradas
// del año y periodo elegidos (tabla semanas)
function cargar_semanas_limite() {
  var semana_actual = parseInt($("#form_limite_linea_roja").data("semana")) || 0;
  var seleccionada = parseInt($("#limite_semana").val()) || semana_actual;
  $.ajax({
    type: "POST",
    url: "load_semanas.php",
    dataType: "json",
    data: {
      year: parseInt($("#limite_year").val()) || 0,
      periodo: $("#limite_periodo").val()
    },
    beforeSend: function () { },
    success: function (data) {
      var semanas = Object.values(data || {});
      var $s = $("#limite_semana").empty();
      if (semanas.length === 0) {
        $s.append('<option value="">Sin semanas</option>');
        return;
      }
      semanas.forEach(function (s) {
        $s.append($("<option>").val(s).text(s).prop("selected", parseInt(s) === seleccionada));
      });
    }
  });
}

$(document).on("change", "#limite_year, #limite_periodo", cargar_semanas_limite);

// guarda el limite de la linea roja y recarga el formulario
$(document).on("submit", "#form_limite_linea_roja", function (e) {
  e.preventDefault();
  $.ajax({
    type: "POST",
    url: "limite_linea_roja.php",
    dataType: "json",
    data: $(this).serialize(),
    beforeSend: function () { },
    success: function (r) {
      if (r.status == 1) {
        swal("Guardado", "El límite de la línea roja se actualizó.", "success");
        limite_linea_roja();
      } else {
        swal("No se guardó", r.message, "error");
      }
    },
    error: function (xhr) {
      var r = xhr.responseJSON || {};
      swal("No se guardó", r.message || "Error al guardar el límite", "error");
    }
  });
});
