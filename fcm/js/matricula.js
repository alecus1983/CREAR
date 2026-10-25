// ─────────────────────────────────────────────────────────────────────────────
// Loader overlay con contador de referencia.
// Permite que cargas anidadas (avance → paginas) no cierren el overlay
// prematuramente: solo se oculta cuando TODAS las peticiones terminaron.
// ─────────────────────────────────────────────────────────────────────────────
var _loaderCount = 0;

function loaderShow() {
  _loaderCount++;
  $('#loader-overlay').show();
  $('#loader').show();
}

function loaderHide() {
  _loaderCount = Math.max(0, _loaderCount - 1);
  if (_loaderCount === 0) {
    $('#loader-overlay').hide();
    $('#loader').hide();
  }
}

// funcion que consulta una matricula realizada

function consultar_matricula(id_matricula) {
  // variable que almacena
  // el resultado
  let res = 0;

  // envio los dato por ajax
  // mediante el metodo post
  // en el archivo consulta_matricula.php

  $.ajax({
    type: "POST",
    async: false,
    url: "consultar_matricula.php",
    data: {
      id_matricula: id_matricula
    },

    success: function (respuesta) {
      // salida por consola
      // console.log(respuesta);
      // paso los atributos a la variable matricula
      // a un objeto json y lo retorno
      res = JSON.parse(respuesta);

    }
    ,
    error: function (xhr, status) {
      swal('Disculpe, existió un problema' + status);
      console.log(xhr);
    }
  });
  // restorna la respuesta
  return res;
}

/**
 * Verifica en la tabla matricula si el alumno ya tiene una matrícula con el
 * en el año indicados. Si existe, muestra una
 * alerta y marca los campos grado y curso como inválidos.
 *
 * @param {Object} datos - { id_alumno, id_persona, year, id_matricula (a excluir al editar) }
 * @returns {Promise<boolean>} true si ya existe una matrícula igual.
 */
function verificar_matricula_duplicada(datos) {

  const id_grado = $("#ac_grado").val();
  const id_curso = $("#ac_curso").val();

  $("#ac_grado, #ac_curso").removeClass("is-invalid");

  if (!id_grado || id_curso === null || id_curso === "" || !datos.year) {
    return Promise.resolve(false);
  }

  return new Promise(function (resolve) {
    $.ajax({
      type: "POST",
      url: "verificar_matricula_duplicada.php",
      dataType: "json",
      data: {
        id_alumno: datos.id_alumno || 0,
        id_persona: datos.id_persona || 0,
        id_matricula: datos.id_matricula || 0,
        id_grado: id_grado,
        id_curso: id_curso,
        year: datos.year
      },
      success: function (respuesta) {
        if (respuesta['status'] == 1) {
          $("#ac_grado, #ac_curso").addClass("is-invalid");
          swal('Matrícula duplicada',
            'El estudiante ya se encuentra matriculado en el grado ' + $("#ac_grado option:selected").text() +
            ', curso ' + $("#ac_curso option:selected").text() + ' del año ' + datos.year +
            ' (matrícula ' + respuesta['id_matricula'] + '). \n Dirijase al módulo editar matricula para continuar con la edicción.',
            'warning');
          resolve(true);
        } else {
          resolve(false);
        }
      },
      error: function (xhr) {
        swal('Disculpe, existió un problema al verificar la matrícula');
        console.log(xhr);
        // ante la duda no se permite continuar
        resolve(true);
      }
    });
  });
}

// Estructura de seleccion  para gestionar el formulario de agregra matriculas
// requiere como parametro de entrada el item del formulario

function gestion_matriculas(item) {

  // datos para verificar si el alumno ya tiene una matricula igual
  // (el id_alumno se busca a partir de la persona en el servidor)
  const datos_verificacion = function () {
    return { id_persona: alumno["id_persona"], year: $("#years").val() };
  };

  // estructura de seleccion
  switch (item) {

    // 1. INFORMACION DEL ESTUDIANTE

    case 1: // cargo el primer formulario de matricula
      // se limpian la modalidad y los datos de la institucion de procedencia del alumno anterior
      alumno.id_modalidad = "";
      alumno.proviene_otra_institucion = 0;
      alumno.institucion_anterior = "";
      alumno.tipo_institucion = "";
      alumno.situacion_academica = "";
      alumno.municipio_institucion = "";
      alumno.fecha_retiro = "";
      alumno.motivo_retiro = "";
      $("#avance").html("");
      $("#tabla").html("");
      loaderShow();
      $("#avance").load("formulario_matricula_1.html", function () { loaderHide(); });
      break;

    case 2: // para personas nuevas coloco este formulario
      $("#avance").html("");
      $("#tabla").html("");
      loaderShow();
      $("#avance").load("formulario_matricula_2.html", function () {
        loaderHide();
        loaderShow();
        $("#paginas").load("formulario_agregar_persona.html", function () {
          loaderHide();
          $("#paginas").append('<div style="padding-top: 10px;" class="d-flex justify-content-end mb-3 gap-2" ><button type="button" class="btn btn-black" onclick="gestion_matriculas(1)">atras</button><button type="button" class="btn btn-dark" onclick="agregar_persona(4,alumno,1)">agregar</button></div>');
        });
      });
      break;

    case 3: // para personas antiguas coloco este formulario
      $("#avance").html("");
      $("#tabla").html("");
      loaderShow();
      $("#avance").load("formulario_matricula_3.html", function () {
        loaderHide();
        $("#paginas").append('<div style="padding-top: 10px;" class="d-flex justify-content-end mb-3 gap-2" ><button type="button" class="btn btn-black" onclick="gestion_matriculas(1)">atras</button></div>');
      });
      break;

    // SELECCIONAR ALUMNO	
    case 4:
      // Verificamos de forma segura que la data exista antes de cargar visualmente la página
      if (!alumno || !alumno["id_persona"]) {
        swal('Atención', 'No se ha cargado ningún alumno. Por favor selecciona uno.', 'warning');
        return; // Detenemos la carga si no hay alumno seleccionado.
      }

      // Verificamos de forma segura que la data exista antes de cargar visualmente la página
      if (!alumno["identificacion"]) {
        swal('Atención', 'El alumno no tiene identificación, por favor actualice el documento de identidad.', 'warning');

        return; // Detenemos la carga si no hay alumno seleccionado.
      }

      verificar_matricula_duplicada(datos_verificacion());

      //  borro el avance
      $("#avance").html("");
      $("#tabla").html("");

      loaderShow();
      $("#avance").load("formulario_matricula_4.html", function (response, status) {
        loaderHide();
        if (status === "error") {
          swal('Error', 'Hubo un problema cargando el módulo', 'error');
          return;
        }

        $("#paginas").html("<p>Se ha selecionado la persona <b>"
          + alumno["nombres"] + " " + alumno["apellidos"]
          + "</b>, con identificacion " + alumno["identificacion"] + "</p>");
        $("#paginas").append('<div style="padding-top: 10px;" class="d-flex justify-content-end mb-3 gap-2" ><button type="button" class="btn btn-black" onclick="gestion_matriculas(1)">atras</button><button type="button" class="btn btn-dark" onclick="gestion_matriculas(5);">siguiente</button></div>');
      });
      break;

    // recoleccion de la direccion del alumno
    case 5:
      $("#avance").html("");
      $("#tabla").html("");
      loaderShow();
      $("#avance").load("formulario_matricula_5.html", function () {
        loaderHide();

        // se limpian los datos para no mostrar la direccion de otro estudiante
        alumno["direccion_residencia"] = "";
        alumno["barrio"] = "";
        alumno["estrato"] = "";
        alumno["zona"] = "";
        alumno["equipo_tecnologico"] = "";

        // obtengo la direccion de la persona (peticion asincrona)
        const peticion_direccion = get_direccion(alumno, 2);

        loaderShow();
        $("#paginas").load("formulario_actualizar_direccion.html", function () {

          // se espera a que lleguen los datos de la base de datos
          // antes de poblar los campos del formulario
          peticion_direccion.always(function () {
            loaderHide();

            if (typeof poblarFormularioDireccion === 'function') {
              poblarFormularioDireccion(
                alumno["direccion_residencia"],
                alumno["barrio"],
                alumno["estrato"],
                alumno["zona"],
                alumno["equipo_tecnologico"]
              );
            } else {
              // Fallback seguro si el script del formulario aún no cargó
              $("#ac_direccion").val(alumno["direccion_residencia"] || "");
              $("#ac_barrio").val(alumno["barrio"] || "");
              $("#ac_estrato").val(String(alumno["estrato"] || "3"));
              $("#ac_zona").val(String(alumno["zona"] || ""));
              $("#ac_equipo_tecnologico").val(String(alumno["equipo_tecnologico"] || ""));
            }
          });

          // encabezado del estudiante
          $("#paginas").prepend("<p>Se ha seleccionado la persona <b>"
            + alumno["nombres"] + " "
            + alumno["apellidos"] + "</b>, código: "
            + alumno["id_persona"] + " — identificación: "
            + alumno["identificacion"] + "</p>");

          $("#paginas").append('<div style="padding-top: 10px;" class="d-flex justify-content-end mb-3 gap-2" ><button type="button" class="btn btn-black" onclick="gestion_matriculas(1)">atras</button><button type="button" class="btn btn-dark" onclick="update_direccion(2,alumno,1);">siguiente</button></div>');
        });
      });


      break;

    // DATOS ACADEMICOS

    case 6:
      // borro el contenido del div
      $("#avance").html("");
      // borro el contenido del div
      $("#tabla").html("");

      loaderShow();
      $("#avance").load("formulario_matricula_6.html", function () {
        loaderHide();
        // llamo a la funcion de listar jornadas
        lista_jornadas("#ac_jornada");
        // cargo las modalidades desde la tabla modalidad
        lista_modalidades("#ac_modalidad");
        // llamo a la funcion lista escolaridad
        // en el camobo  
        lista_escolaridad("#ac_escolaridad");

        // agrego botones  atras y siguiente
        $("#paginas").append('<div style="padding-top: 10px;" class="d-flex justify-content-end mb-3 gap-2" ><button type="button" class="btn btn-black" onclick="gestion_matriculas(5)">atras</button><button type="button" class="btn btn-dark" id="btn-siguiente-6">siguiente</button></div>');



        // al seleccionar el grado o el curso se verifica la matricula
        $("#ac_grado, #ac_curso").on('change', function () {
          verificar_matricula_duplicada(datos_verificacion());
        });

        // restauro la modalidad y los datos de la institucion de procedencia si ya se habian diligenciado
        $("#ac_modalidad").val(alumno.id_modalidad);
        mostrar_institucion_anterior();

        $("#btn-siguiente-6").on('click', function () {
          const camposAValidar = [
            { id: 'ac_jornada', name: 'Jornada', type: 'select' },
            { id: 'ac_escolaridad', name: 'Escolaridad', type: 'select' },
            { id: 'ac_grado', name: 'Grado', type: 'select' },
            { id: 'ac_curso', name: 'Curso', type: 'select' },
            { id: 'ac_modalidad', name: 'Modalidad', type: 'select' }
          ];

          // si proviene de otra institucion se exigen sus datos principales
          camposAValidar.push(...campos_institucion_anterior());

          if (validarFormulario(camposAValidar)) {
            // no se permite continuar si ya existe una matricula igual
            verificar_matricula_duplicada(datos_verificacion()).then(function (existe) {
              if (!existe) {
                // Si la validación es exitosa, se actualizan los datos y se procede al siguiente paso
                update_grado_matricula(); // Asumo que esta función actualiza el objeto 'alumno'
                gestion_matriculas(7); // Ir al siguiente paso
              }
            });
          }
        });
      });
      break;

    // AFILIACIONES

    case 7:
      // criterio de inicio
      $("#avance").html("");
      $("#tabla").html("");

      loaderShow();
      $("#avance").load("formulario_matricula_7.html", function () {
        loaderHide();
        loaderShow();
        $("#paginas").load("formulario_actualizar_afiliaciones.html", function () {
          loaderHide();
          $("#paginas").prepend("<p>Datos de afiliacion del alumno <b>" + alumno["nombres"]
            + " " + alumno["apellidos"] + "</b>, con codigo " + alumno["id_persona"]
            + ", con identificacion " + alumno["identificacion"] + "</p>");
          // obtengo los datos de afiliacion en 
          // este formuulario 	
          get_afiliacion(alumno["id_persona"], 2);

          $("#paginas").append('<div style="padding-top: 10px;" class="d-flex justify-content-end mb-3 gap-2" ><button type="button" class="btn btn-black" onclick="gestion_matriculas(6)">atras</button><button type="button" class="btn btn-dark" id="btn-siguiente-7">siguiente</button></div>');

          $("#btn-siguiente-7").on('click', function () {
            const camposAValidar = [
              { id: 'ac_eps', name: 'EPS', type: 'select' },
              { id: 'ac_ips', name: 'IPS', type: 'select' },
              { id: 'ac_tipo_sangre', name: 'Tipo de sangre', type: 'select' },
              { id: 'ac_sisben', name: 'Sisben', type: 'select' }
            ];

            if (validarFormulario(camposAValidar)) {
              // Si la validación es exitosa, se actualizan los datos y se procede al siguiente paso
              update_afiliaciones(1); // Asumo que esta función actualiza el objeto 'alumno'
              gestion_matriculas(8); // Ir al siguiente paso
            }
          });
        });
      });

      break;

    // datos para actualizar datos patologicos	

    case 8:

      $("#avance").html("");
      $("#tabla").html("");

      loaderShow();
      $("#avance").load("formulario_matricula_8.html", function () {
        loaderHide();
        loaderShow();
        $("#paginas").load("formulario_actualizar_antecedentes_patologicos.html", function () {
          loaderHide();

          // se carga los datos del encabezado del estudiante
          $("#paginas").prepend("<p>Se ha selecionado la persona <b>"
            + alumno["nombres"] + " " + alumno["apellidos"]
            + "</b>, con codigo " + alumno["id_persona"]
            + ", con identificacion " + alumno["identificacion"] + "</p>");
          // agrego el boton 
          // boton de agregar antecedentes
          $("#paginas").append('<div style="padding-top: 10px;" class="d-flex justify-content-end mb-3 gap-2" ><button type="button" class="btn btn-black" onclick="gestion_matriculas(7)">atras</button><button type="button" class="btn btn-dark" id="btn-siguiente-8" onclick="actualizar_antecedentes_patologicos(alumno,1);">siguiente</button></div>');

          // cargo los valores en un nuevo formulario
          get_antecedentes(alumno["id_persona"], 2);


        });

      });


      break;

    // DATOS DEL PADRE
    case 9:
      $("#avance").html("");
      $("#tabla").html("");
      $("#avance").load("formulario_matricula_9.html");

      break;

    // AGREGAR  PADRE

    case 10:
      // borro el contenido del div
      $("#avance").html("");
      // borro el contenido de la tala
      $("#tabla").html("");
      // cargo el formulario 10
      $("#avance").load("formulario_matricula_10.html", function () {
        //agrega el formulario de personas
        $("#paginas").load("formulario_agregar_persona.html",
          function () {
            // padres, madres y acudientes no reciben correo institucional sugerido
            sin_correo_sugerido();
            $("#paginas").append(
              '<div style="padding-top: 10px;" class="d-flex justify-content-end mb-3 gap-2" ><button type="button" class="btn btn-black" onclick="gestion_matriculas(9)">atras</button><button type="button" class="btn btn-dark" onclick="agregar_persona(12,padre,1)">agregar</button></div>');


            //          $("#paginas").prepend('<div class="d-flex justify-content-end mb-3 gap-2"><button type="button" class="btn btn-secondary" onclick="gestion_matriculas(9)">atras</button><button type="button" class="btn btn-secondary" onclick="agregar_persona(12,padre,1)">agregar</button></div>');
          });

      });
      break;

    // PADRE REGISTRADO

    case 11:
      $("#avance").html("");
      $("#tabla").html("");
      // Cargar formulario_matricula_11.html
      $("#avance").load("formulario_matricula_11.html", function () {

        // $("#paginas").append('<button type="button" class="btn btn-secondary" onclick="gestion_matriculas(9)">atras</button>');
      });
      break;

    // PADRE SELECCIONADO
    case 12:
      $("#avance").html("");
      $("#tabla").html("");
      padre.omitir = 0;



      //  cargo el formulario 11 de matricula en el campo avance
      $("#avance").load("formulario_matricula_12.html", function () {
        // cargo el contenido dentro la seccion paginas dentro del formulario
        $("#paginas").html("<p>Se ha selecionado el padre <b>"
          + padre["nombres"] + " " + padre["apellidos"]
          + "</b> , con identificacion " + padre["identificacion"] + "</p>");

        $("#paginas").append('<div style="padding-top: 10px;" class="d-flex justify-content-end mb-3 gap-2" ><button type="button" class="btn btn-black" onclick="gestion_matriculas(8)">atras</button><button type="button" class="btn btn-dark" onclick="gestion_matriculas(13);">aceptar</button></div>');


      });
      break;

    // DATOS DE LA MADRE
    case 13:
      $("#avance").html("");
      $("#tabla").html("");

      if (padre.omitir == 0) {

        // Verificar si ya existe el vínculo padre-hijo en la tabla padres.
        // Si no existe, lo inserta antes de avanzar al formulario de la madre.
        $.ajax({
          type: "POST",
          url: "vincular_padre_hijo.php",
          dataType: "json",
          data: {
            id_padre: padre["id_persona"],
            id_hijo: alumno["id_persona"]
          },
          success: function (respuesta) {
            if (respuesta["status"] == 1) {
              // Vínculo creado exitosamente → avanzar al formulario de la madre
              console.log("Vínculo padre-hijo creado (id_padres: " + respuesta["id_padres"] + ")");
              $("#avance").load("formulario_matricula_13.html");
            } else if (respuesta["status"] == 2) {
              // El vínculo ya existía → avanzar normalmente
              console.log("Vínculo padre-hijo ya existía.");
              $("#avance").load("formulario_matricula_13.html");
            } else {
              // Error al crear el vínculo
              swal("Error", "No se pudo registrar el vínculo padre-hijo: " + (respuesta["mensaje"] || ""), "error");
            }
          },
          error: function (xhr) {
            console.error("Error AJAX vincular_padre_hijo:", xhr);
            swal("Error", "Ocurrió un problema al registrar el vínculo padre-hijo.", "error");
          }
        });

      } else {
        $("#avance").load("formulario_matricula_13.html");
      }
      break;


    // MADRE NUEVA

    case 14:
      $("#avance").html("");
      $("#tabla").html("");

      $("#avance").load("formulario_matricula_14.html", function () {
        //	agrega el formulario de personas
        $("#paginas").load("formulario_agregar_persona.html", function () {
          // padres, madres y acudientes no reciben correo institucional sugerido
          sin_correo_sugerido();

          $("#paginas").append('<div style="padding-top: 10px;" class="d-flex justify-content-end mb-3 gap-2" ><button type="button" class="btn btn-black" onclick="gestion_matriculas(13)">atras</button><button type="button" class="btn btn-dark" onclick="agregar_persona(16,madre,1)">agregar</button></div>');

          //$("#paginas").prepend('<div class="d-flex justify-content-end mb-3 gap-2"><button type="button" class="btn btn-secondary" onclick="gestion_matriculas(13)">atras</button><button type="button" class="btn btn-secondary" onclick="agregar_persona(16,madre,1)">agregar</button></div>');
        });

      });
      break;

    // MADRE REGISTRADA
    case 15:
      $("#avance").html("");
      $("#tabla").html("");
      // Cargar formulario_matricula_15.html
      $("#avance").load("formulario_matricula_15.html", function () {

        //$("#paginas").append('<button type="button" class="btn btn-secondary" onclick="gestion_matriculas(13)">atras</button>');
      });
      break;

    // MADRE SELECCIONADA
    case 16:
      $("#avance").html("");
      $("#tabla").html("");
      madre.omitir = 0;
      //  cargo el formulario 16 de matricula en el campo avance
      $("#avance").load("formulario_matricula_16.html", function () {
        // cargo el contenido dentro la seccion paginas dentro del formulario
        $("#paginas").html("<p>Se ha selecionado la madre <b>"
          + madre["nombres"] + " " + madre["apellidos"]
          + "</b>, con codigo " + madre["id_persona"]
          + ", con identificacion " + madre["identificacion"] + "</p>");

        $("#paginas").append('<div style="padding-top: 10px;" class="d-flex justify-content-end mb-3 gap-2" ><button type="button" class="btn btn-black" onclick="gestion_matriculas(13)">atras</button><button type="button" class="btn btn-dark" onclick="gestion_matriculas(17);">aceptar</button></div>');

        //$("#paginas").append('<button type="button" class="btn btn-secondary" onclick="gestion_matriculas(13)">atras</button>');
        //$("#paginas").append('<button type="button" class="btn btn-dark" onclick="gestion_matriculas(17);">siguiente</button>');

      });
      break;

    // DATOS DEL ACUDIENTE
    case 17:
      $("#avance").html("");
      $("#tabla").html("");

      if (madre.omitir == 0) {

        // Verificar/insertar vínculo madre-hijo en tabla madres.
        $.ajax({
          type: "POST",
          url: "vincular_madre_hijo.php",
          dataType: "json",
          data: {
            id_madre: madre["id_persona"],
            id_hijo: alumno["id_persona"]
          },
          success: function (respMadre) {
            if (respMadre["status"] == 1) {
              console.log("Vínculo madre-hijo creado (id_madres: " + respMadre["id_madres"] + ")");
            } else if (respMadre["status"] == 2) {
              console.log("Vínculo madre-hijo ya existía.");
            } else {
              swal("Error", "No se pudo registrar el vínculo madre-hijo: " + (respMadre["mensaje"] || ""), "error");
              return;
            }
            // Avanzar al formulario del acudiente
            $("#avance").load("formulario_matricula_17.html");
          },
          error: function (xhr) {
            console.error("Error AJAX vincular_madre_hijo:", xhr);
            swal("Error", "Ocurrió un problema al registrar el vínculo madre-hijo.", "error");
          }
        });

      } else {
        $("#avance").load("formulario_matricula_17.html");
      }
      break;

    // AGREGAR ACUDIENTE
    case 18:
      $("#avance").html("");
      $("#tabla").html("");
      $("#avance").load("formulario_matricula_18.html", function () {
        //	agrega el formulario de personas
        $("#paginas").load("formulario_agregar_persona.html", function () {
          // padres, madres y acudientes no reciben correo institucional sugerido
          sin_correo_sugerido();

          $("#paginas").append('<div style="padding-top: 10px;" class="d-flex justify-content-end mb-3 gap-2" ><button type="button" class="btn btn-black" onclick="gestion_matriculas(17)">atras</button><button type="button" class="btn btn-dark" onclick="agregar_persona(20,acudiente,1)">agregar</button></div>');

        });

      });
      break;

    // ACUDIENTE REGISTRADO
    case 19:
      $("#avance").html("");
      $("#tabla").html("");
      // Cargar formulario_matricula_19.html, que busca al acudiente entre las
      // personas registradas; al seleccionarlo salta al resumen (21)
      $("#avance").load("formulario_matricula_19.html", function () {

        $("#paginas").append('<div style="padding-top: 10px;" class="d-flex justify-content-end mb-3 gap-2" ><button type="button" class="btn btn-black" onclick="gestion_matriculas(17)">atras</button></div>');

      });
      break;

    // ACUDIENTE SELECCIONADO
    case 20:
      $("#avance").html("");
      $("#tabla").html("");

      // Cargar formulario_matricula_20.html
      // (el vínculo acudiente-hijo se registra en el paso 21)
      $("#avance").load("formulario_matricula_20.html", function () {

        // cargo el contenido dentro la seccion paginas dentro del formulario
        $("#paginas").html("<p>Se ha selecionado la persona <b>"
          + acudiente["nombres"] + " " + acudiente["apellidos"]
          + "</b>, con codigo " + acudiente["id_persona"]
          + ", con identificacion " + acudiente["identificacion"] + "</p>");

        $("#paginas").append('<div style="padding-top: 10px;" class="d-flex justify-content-end mb-3 gap-2" ><button type="button" class="btn btn-black" onclick="gestion_matriculas(17)">atras</button><button type="button" class="btn btn-dark" onclick="gestion_matriculas(21);">agregar</button></div>');

      });
      break;

    // RESUMEN DE LA MATRICULA
    case 21:
      $("#avance").html("");
      $("#tabla").html("");

      // Verificar/insertar el vínculo acudiente-hijo en tabla acudientes
      $.ajax({
        type: "POST",
        url: "vincular_acudiente_hijo.php",
        dataType: "json",
        data: {
          id_acudiente: acudiente["id_persona"],
          id_hijo: alumno["id_persona"]
        },
        success: function (respAcud) {
          if (respAcud["status"] == 1) {
            console.log("Vínculo acudiente-hijo creado (id_acudientes: " + respAcud["id_acudientes"] + ")");
          } else if (respAcud["status"] == 2) {
            console.log("Vínculo acudiente-hijo ya existía.");
          } else {
            console.warn("No se pudo registrar el acudiente-hijo: " + (respAcud["mensaje"] || ""));
          }
          cargar_resumen_matricula();
        },
        error: function (xhr) {
          console.error("Error AJAX vincular_acudiente_hijo (case 21):", xhr);
          cargar_resumen_matricula();
        }
      });

      function cargar_resumen_matricula() {
        $("#avance").load("formulario_matricula_21.html", function () {

          $("#paginas").html("<p>Los datos de la matricula son :</p>");
          $("#paginas").append("<p> <i><h3>Datos del alumno</h3></i></p>");
          $("#paginas").append("<p> nombre : <b>" + alumno["nombres"] + " " + alumno["apellidos"] + "</b></p>");
          $("#paginas").append("<p> tipo de identificacion  : <b>" + alumno["tipo_identificacion"] + "</b></p>");
          $("#paginas").append("<p> identificacion : <b>" + alumno["identificacion"] + "</b></p>");
          $("#paginas").append("<p> grado : <b>" + alumno["id_grado"] + "</b></p>");
          $("#paginas").append("<p> jornada : <b>" + alumno["id_jornada"] + "</b></p>");
          $("#paginas").append("<p> curso : <b>" + alumno["id_curso"] + "</b></p>");
          $("#paginas").append("<p> escolaridad : <b>" + alumno["id_escolaridad"] + "</b></p>");
          $("#paginas").append("<p> año : <b>" + alumno["year"] + "</b></p>");
          $("#paginas").append("<p> fecha : <b>" + alumno["fecha"] + "</b></p>");
          $("#paginas").append("<p> nacimiento : <b>" + alumno["nacimiento"] + "</b></p>");
          $("#paginas").append("<p> correo : <b>" + alumno["correo"] + "</b></p>");
          $("#paginas").append("<p> correo institucional : <b>" + alumno["i_correo"] + "</b></p>");
          $("#paginas").append("<p> celular : <b>" + alumno["celular"] + "</b></p>");
          $("#paginas").append("<p> telefono : <b>" + alumno["telefono"] + "</b></p>");
          $("#paginas").append("<p> dirección : <b>" + alumno["direccion_residencia"] + "</b></p>");
          $("#paginas").append("<p> barrio : <b>" + alumno["barrio"] + "</b></p>");
          $("#paginas").append("<p> estrato : <b>" + alumno["estrato"] + "</b></p>");
          $("#paginas").append("<p> sisben : <b>" + alumno["sisben"] + "</b></p>");
          $("#paginas").append("<p> eps : <b>" + alumno["eps"] + "</b></p>");
          $("#paginas").append("<p> vive_con : <b>" + alumno["vive_con"] + "</b></p>");

          $("#paginas").append("<p> <i><h3>Datos del padre :</h3></i></p>");
          $("#paginas").append("<p> nombre : <b>" + padre["nombres"] + " " + padre["apellidos"] + "</b></p>");
          $("#paginas").append("<p> identificacion : <b>" + padre["identificacion"] + "</b></p>");
          $("#paginas").append("<p> nacimiento : <b>" + padre["nacimiento"] + "</b></p>");
          $("#paginas").append("<p> correo : <b>" + padre["correo"] + "</b></p>");
          $("#paginas").append("<p> celular : <b>" + padre["celular"] + "</b></p>");

          $("#paginas").append("<p> <i><h3>Datos de la madre</h3></i></p>");
          $("#paginas").append("<p> nombre : <b>" + madre["nombres"] + " " + madre["apellidos"] + "</b></p>");
          $("#paginas").append("<p> identificacion : <b>" + madre["identificacion"] + "</b></p>");
          $("#paginas").append("<p> nacimiento : <b>" + madre["nacimiento"] + "</b></p>");
          $("#paginas").append("<p> correo : <b>" + madre["correo"] + "</b></p>");
          $("#paginas").append("<p> celular : <b>" + madre["celular"] + "</b></p>");

          $("#paginas").append("<p> <i><h3>Datos del acudiente</h3></i></p>");
          $("#paginas").append("<p> nombre : <b>" + acudiente["nombres"] + " " + acudiente["apellidos"] + "</b></p>");
          $("#paginas").append("<p> identificacion : <b>" + acudiente["identificacion"] + "</b></p>");

          $("#paginas").append('<button type="button" class="btn btn-secondary" onclick="gestion_matriculas(17)">atras</button>');
          $("#paginas").append('<button type="button" class="btn btn-outline-success" onclick="gestion_matriculas(22);">finalizar</button>');

        }); // fin del load formulario_matricula_21.html
      }     // fin de cargar_resumen_matricula()
      break;

    // DATOS FINALES
    case 22:
      $("#avance").html("");
      $("#tabla").html("");
      $("#avance").load("formulario_matricula_22.html");

      swal({
        title: '¿Estás seguro?',
        text: "¿Está seguro que desea generar la matrícula para el estudiante " + alumno["nombres"] + " " + alumno["apellidos"] + "?",
        icon: 'warning',
        buttons: ["cancelar", "generar"],
      }).then((result) => {
        if (result) {

          // si el alumno no tiene un id_alumno entonces 
          // establece el codigo de alumno
          verificar_alumno(alumno["id_persona"]);

          matricular(function (id_matricula) {
            alumno['ultima_matricula_id'] = id_matricula;
            imprimir_matricula(id_matricula);
          });

          $("#paginas").html("<p>Se ha completado la matrícula del alumno ");
          $("#paginas").append("<b>" + alumno["nombres"] + " " + alumno["apellidos"] + "</b></p>");

          $("#paginas").append(
            '<div style="padding-top: 10px;" class="d-flex justify-content-end mb-3 gap-2">' +
            '<button type="button" class="btn btn-dark" onclick="aviso_year_matricula($(\'#years\').val()); gestion_matriculas(1)">Nueva Matrícula</button>' +
            '<button type="button" class="btn btn-outline-success" ' +
            'onclick="imprimir_matricula(alumno[\'ultima_matricula_id\'])">' +
            'Ver PDF Matrícula' +
            '</button>' +
            '</div>'
          );

        } else {
          swal('Cancelado', 'No se ha realizado ningún cambio.', 'error');
          gestion_matriculas(21);
        }
      });
      break;

  } // fin del switch






  function cargar_resumen_matricula() {
    //  cargo el formulario 21 de matricula en el campo avance
    $("#avance").load("formulario_matricula_21.html", function () {

      // cargo el contenido dentro la seccion paginas dentro del formulario
      $("#paginas").html("<p>Los datos de la matricula son :</p>");
      // muestro los datos del alumnos
      $("#paginas").append("<p> <i><h3>Datos del alumno</h3></i></p>");
      $("#paginas").append("<p> nombre : <b>" + alumno["nombres"] + " " + alumno["apellidos"] + "</b></p>");
      $("#paginas").append("<p> tipo de identificacion  : <b>" + alumno["tipo_identificacion"] + "</b></p>");


      $("#paginas").append("<table>");
      $("#paginas").append("<thead>");
      $("#paginas").append("<tr>");
      $("#paginas").append("<th>");
      $("#paginas").append("Campo");
      $("#paginas").append("</th>");
      $("#paginas").append("<th>");
      $("#paginas").append("Valor");
      $("#paginas").append("</th>");
      $("#paginas").append("</tr>");
      $("#paginas").append("</thead>");

      $("#paginas").append("<tbody>");
      $("#paginas").append("<tr><td>");
      $("#paginas").append("identificacion ");
      $("#paginas").append(alumno["identificacion"]);
      $("#paginas").append("</td></tr>");

      $("#paginas").append("<p> grado : <b>" + alumno["id_grado"] + "</b></p>");
      $("#paginas").append("<p> jornada : <b>" + alumno["id_jornada"] + "</b></p>");
      $("#paginas").append("<p> curso : <b>" + alumno["id_curso"] + "</b></p>");
      $("#paginas").append("<p> escolaridad : <b>" + alumno["id_escolaridad"] + "</b></p>");
      $("#paginas").append("<p> año : <b>" + alumno["year"] + "</b></p>");
      $("#paginas").append("<p> fecha : <b>" + alumno["fecha"] + "</b></p>");
      $("#paginas").append("<p> nacimiento : <b>" + alumno["nacimiento"] + "</b></p>");
      $("#paginas").append("<p> correo : <b>" + alumno["correo"] + "</b></p>");
      $("#paginas").append("<p> correo institucional : <b>" + alumno["i_correo"] + "</b></p>");
      $("#paginas").append("<p> celular : <b>" + alumno["celular"] + "</b></p>");
      $("#paginas").append("<p> telefono : <b>" + alumno["telefono"] + "</b></p>");
      $("#paginas").append("<p> dirección : <b>" + alumno["direccion_residencia"] + "</b></p>");
      $("#paginas").append("<p> barrio : <b>" + alumno["barrio"] + "</b></p>");
      $("#paginas").append("<p> curso : <b>" + alumno["id_curso"] + "</b></p>");
      $("#paginas").append("<p> estrato : <b>" + alumno["estrato"] + "</b></p>");
      $("#paginas").append("<p> sisben : <b>" + alumno["sisben"] + "</b></p>");
      $("#paginas").append("<p> eps : <b>" + alumno["eps"] + "</b></p>");
      $("#paginas").append("<p> vivie_con : <b>" + alumno["vivie_con"] + "</b></p>");

      // muestro los datos del padre
      $("#paginas").append("<p> <i><h3>Datos del padre :</h3></i></p>");
      $("#paginas").append("<p> nombre : <b>" + padre["nombres"] + " " + padre["apellidos"] + "</b></p>");
      $("#paginas").append("<p> tipo de identificacion  : <b>" + padre["tipo_identificacion"] + "</b></p>");
      $("#paginas").append("<p> identificacion : <b>" + padre["identificacion"] + "</b></p>");
      $("#paginas").append("<p> nacimiento : <b>" + padre["nacimiento"] + "</b></p>");
      $("#paginas").append("<p> correo : <b>" + padre["correo"] + "</b></p>");
      $("#paginas").append("<p> correo institucional : <b>" + padre["i_correo"] + "</b></p>");
      $("#paginas").append("<p> celular : <b>" + padre["celular"] + "</b></p>");
      $("#paginas").append("<p> telefono : <b>" + padre["telefono"] + "</b></p>");

      // muestro los datos de la madre
      $("#paginas").append("<p> <i><h3>Datos de la madre</h3></i></p>");
      $("#paginas").append("<p> nombre : <b>" + madre["nombres"] + " " + madre["apellidos"] + "</b></p>");
      $("#paginas").append("<p> tipo de identificacion  : <b>" + madre["tipo_identificacion"] + "</b></p>");
      $("#paginas").append("<p> identificacion : <b>" + madre["identificacion"] + "</b></p>");
      $("#paginas").append("<p> nacimiento : <b>" + madre["nacimiento"] + "</b></p>");
      $("#paginas").append("<p> correo : <b>" + madre["correo"] + "</b></p>");
      $("#paginas").append("<p> correo institucional : <b>" + madre["i_correo"] + "</b></p>");
      $("#paginas").append("<p> celular : <b>" + madre["celular"] + "</b></p>");
      $("#paginas").append("<p> telefono : <b>" + madre["telefono"] + "</b></p>");
      $("#paginas").append("</td>");
      $("#paginas").append("</tr>");
      $("#paginas").append("</tbody>");
      $("#paginas").append("</table>");
      // muestro los botones de aceptar
      $("#paginas").append('<button type="button" class="btn btn-secondary" onclick="gestion_matriculas(17)">atras</button>');
      $("#paginas").append('<button type="button" class="btn btn-outline-success" onclick="gestion_matriculas(22);">finalizar</button>');

    }); // fin del load formulario_matricula_21.html
  }   // fin de cargar_resumen_matricula()
  // break;


  // DATOS FINALES

  //   case 21:
  // $("#avance").html("");
  // $("#tabla").html("");
  // $("#avance").load("formulario_matricula_21.html");

  // // Muestra la alerta de confirmación usando SweetAlert2

  // swal({
  //   title: '¿Estás seguro?',
  //   text: "¿Está seguro que desea generar la matrícula para el estudiante " + alumno["nombres"] + " " + alumno["apellidos"] + "?",
  //   icon: 'warning',
  //   buttons: ["cancelar", "generar"],
  // }).then((result) => {
  //   if (result) { // Si el usuario hace clic en "generar"

  //     // Revisar si el alumno tiene código y asignarle uno si no lo tiene
  //     verificar_alumno(alumno["id_persona"]);


  //     // Realizar la matrícula del alumno y, al completarse,
  //     // guardar el id y fecha en el objeto alumno, luego abrir el PDF.
  //     matricular(function (id_matricula, fecha) {
  //       // Guardar en el objeto global para que el botón 'Ver PDF' pueda accederlos
  //       alumno['ultima_matricula_id'] = id_matricula;
  //       alumno['ultima_matricula_fecha'] = fecha;
  //       // Abrir el PDF automáticamente
  //       imprimir_matricula(id_matricula, fecha);
  //     });



  //     $("#paginas").html("<p>Se ha completado la matrícula del alumno ");
  //     $("#paginas").append("<b>" + alumno["nombres"] + " " + alumno["apellidos"] + "</b></p>");

  //     // Botones de acción post-matrícula
  //     $("#paginas").append(
  //       '<div style="padding-top: 10px;" class="d-flex justify-content-end mb-3 gap-2">' +
  //       '<button type="button" class="btn btn-dark" onclick="gestion_matriculas(1)">Nueva Matrícula</button>' +
  //       '<button type="button" class="btn btn-outline-success" ' +
  //       'onclick="imprimir_matricula(alumno[\'ultima_matricula_id\'], alumno[\'ultima_matricula_fecha\'])">' +
  //       'Ver PDF Matrícula' +
  //       '</button>' +
  //       '</div>'
  //     );

  //     // Cargar el siguiente formulario
  //     ///$("#avance").load("formulario_matricula_20.html");

  //   } else { // Si el usuario hace clic en "cancelar"
  //     swal(
  //       'Cancelado',
  //       'No se ha realizado ningún cambio.',
  //       'error'
  //     );

  //     // Llamar a la función que maneja la gestión de matrículas
  //     gestion_matriculas(19);
  //   }
  // });




  // break;


}


// consulto si el estudiante es nuevo o antiguo

// si es nuevo solicito los datos y lo selecciono

// si es antiguo lo busco y selecciono

// obtengo el estudiante seleccionado

// 2. ACTUALIZO INFORMACION PATOLOGICA	

// actualizo antecedentes patologicos


// si tiene padre asociado lo actualizo

// si no tiene padre asociado reviso si es un padre registrado o no registrado

// si es registrado lo selecciono 

// si no esta registrado lo registro





/**
 * Carga desde la base de datos el padre, la madre y el acudiente vinculados
 * al alumno (tablas padres, madres y acudientes) en los objetos globales
 * padre, madre y acudiente. Si no hay vínculo, el objeto queda limpio.
 *
 * @param {number} id_persona_alumno - El id_persona del alumno.
 * @returns {jqXHR} La petición, para poder esperar a que lleguen los datos.
 */
function cargar_familia_alumno(id_persona_alumno) {

  // el acudiente pudo quedar apuntando al mismo objeto del padre o la madre;
  // se separa para que al llenarlo no se sobrescriban sus datos
  if (acudiente === padre || acudiente === madre) {
    acudiente = Object.assign({}, acudiente);
  }

  // se limpian los objetos para no mostrar la familia de otro estudiante
  // (no se usa omitir, porque eso elimina el vínculo en la base de datos)
  limpiarPersona(padre);
  limpiarPersona(madre);
  limpiarPersona(acudiente);

  return $.ajax({
    type: "POST",
    url: "get_familia_alumno.php",
    dataType: "json",
    data: { id_persona: id_persona_alumno },
    success: function (respuesta) {
      if (respuesta['status'] == 1) {
        if (respuesta['padre']) { Object.assign(padre, respuesta['padre']); }
        if (respuesta['madre']) { Object.assign(madre, respuesta['madre']); }
        if (respuesta['acudiente']) { Object.assign(acudiente, respuesta['acudiente']); }
      }
    },
    error: function (xhr) {
      swal('Disculpe, existió un problema al obtener los datos del padre, la madre y el acudiente');
      console.log(xhr);
    }
  });
}

/**
 * Guarda en la base de datos el padre, la madre y el acudiente seleccionados
 * en los objetos globales (tablas padres, madres y acudientes). Si alguno
 * cambió, se reemplaza su vínculo con el alumno; si no, queda igual.
 *
 * @returns {jqXHR} La petición, para poder esperar el resultado.
 */
function guardar_familia_alumno() {
  return $.ajax({
    type: "POST",
    url: "guardar_familia_alumno.php",
    dataType: "json",
    data: {
      id_hijo: alumno["id_persona"],
      id_padre: padre["id_persona"] || 0,
      id_madre: madre["id_persona"] || 0,
      id_acudiente: acudiente["id_persona"] || 0
    }
  });
}

// funcion para editar matricula
// id es el  codigo del alumno
// item es el item del formulario al que ingreso
// cargar_familia: true cuando se inicia la edicion (desde el listado), para
// cargar el padre, la madre y el acudiente desde la base de datos. En los
// demas pasos no se recargan, para no perder un cambio hecho en la edicion.
function flujo_editar_matricula(id_matricula, item, cargar_familia) {

  // consulto la matricula
  r = consultar_matricula(id_matricula);
  // se limpian los datos de la direccion para no mostrar los de otro estudiante
  alumno["direccion_residencia"] = "";
  alumno["barrio"] = "";
  alumno["estrato"] = "";
  alumno["zona"] = "";
  alumno["equipo_tecnologico"] = "";

  // indica si se obtuvieron los datos de la persona del alumno
  let persona_encontrada = false;

  // seleciono la persona y, cuando se conoce su id_persona,
  // obtengo la direccion de la persona
  const peticion_datos = get_persona_alumno(r["id_alumno"], alumno).then(function (respuesta) {
    if (respuesta['status'] == 1) {
      persona_encontrada = true;
      const peticiones = [get_direccion(alumno)];
      if (cargar_familia) {
        peticiones.push(cargar_familia_alumno(alumno["id_persona"]));
      }
      return $.when.apply($, peticiones);
    }
  });
  // asigno el codigo al alumno
  alumno["id_alumno"] = r["id_alumno"];
  // al iniciar la edicion (desde el listado) se cargan los datos guardados de la
  // institucion de procedencia; en los pasos siguientes se conservan los editados
  if (cargar_familia) {
    // aviso si la matricula es del año en curso y ya es agosto o despues
    aviso_year_matricula(r["year"]);
    alumno.id_modalidad = r["id_modalidad"] || "";
    alumno.proviene_otra_institucion = r["proviene_otra_institucion"] == 1 ? 1 : 0;
    alumno.institucion_anterior = r["institucion_anterior"] || "";
    alumno.tipo_institucion = r["tipo_institucion"] || "";
    alumno.situacion_academica = r["situacion_academica"] || "";
    alumno.municipio_institucion = r["municipio_institucion"] || "";
    alumno.fecha_retiro = r["fecha_retiro"] || "";
    alumno.motivo_retiro = r["motivo_retiro"] || "";
  }
  // asigno el codigo de la matricula
  alumno["id_matricula"] = r["id"];
  // asigno el año de la matricula para no perderlo al editar
  alumno["year"] = r["year"];

  // inicia el formulario solo cuando llegan los datos de la persona
  // (id_persona, nombres, direccion), para que ningun paso use los
  // datos de otro estudiante
  loaderShow();
  peticion_datos.always(function () {
    loaderHide();
    if (persona_encontrada) {
      mostrar_paso();
    }
  });

  // estructura de seleccion
  // de acuerdo al item se carga un formulario
  function mostrar_paso() {
    switch (item) {

      // 1. ACTUALIZAR DIRECCION

      case 31:

        // borro el contenido de los divs
        $("#avance").html("");
        $("#tabla").html("");
        loaderShow();
        $("#avance").load("formulario_editar_matricula_1.html", function () {
          loaderHide();
          loaderShow();
          $("#paginas").load("formulario_actualizar_direccion.html", function () {
            // los datos de la persona y su direccion ya llegaron (ver mostrar_paso)
            loaderHide();

            if (typeof poblarFormularioDireccion === 'function') {
              poblarFormularioDireccion(
                alumno["direccion_residencia"],
                alumno["barrio"],
                alumno["estrato"],
                alumno["zona"],
                alumno["equipo_tecnologico"]
              );
            } else {
              $("#ac_direccion").val(alumno["direccion_residencia"] || "");
              $("#ac_barrio").val(alumno["barrio"] || "");
              $("#ac_estrato").val(String(alumno["estrato"] || "3"));
              $("#ac_zona").val(String(alumno["zona"] || ""));
              $("#ac_equipo_tecnologico").val(String(alumno["equipo_tecnologico"] || ""));
            }

            // agrego los botones 
            $("#paginas").append('<button id="editar_direccion" class="btn btn btn-dark" >agregar/actualizar</button>');
            $("#editar_direccion").on("click", function () {
              // 1. Definir los campos a validar
              const camposAValidar = [
                { id: 'ac_direccion', name: 'Dirección', type: 'text' },
                { id: 'ac_barrio', name: 'Barrio', type: 'text' },
                { id: 'ac_estrato', name: 'Estrato', type: 'select' },
                { id: 'ac_zona', name: 'Zona', type: 'select' },
                { id: 'ac_equipo_tecnologico', name: 'Equipo tecnológico', type: 'select' }

              ];

              // 2. Ejecutar la validación
              if (validarFormulario(camposAValidar)) {
                // Si la validación es exitosa, se actualizan los datos y se procede al siguiente paso
                update_direccion(2, alumno, 2); // actualiza la direccion dentro de las matriculas
                flujo_editar_matricula(alumno['id_matricula'], 32); // Ir al siguiente paso
              }
            });
            // agrego el encabezado del estudiante
            $("#paginas").prepend("<p>Se esta editando la matrícula <b>" + id_matricula +
              "</b> de la persona <b>" +
              alumno["nombres"] + " " +
              alumno["apellidos"] + "</b>, con codigo de alumno " +
              alumno["id_alumno"] + ", con identificacion " +
              alumno["identificacion"] + "</p>");

          });


        });
        break;

      // DATOS ACADEMICOS

      case 32:
        // borro el contenido del div
        $("#avance").html("");
        // borro el contenido del div
        $("#tabla").html("");

        loaderShow();
        $("#avance").load("formulario_editar_matricula_2.html", function () {
          loaderHide();
          // llamo a la funcion de listar jornadas
          lista_jornadas("#ac_jornada");
          // cargo las modalidades desde la tabla modalidad
          lista_modalidades("#ac_modalidad");
          // llamo a la funcion lista escolaridad
          // en el camobo  
          lista_escolaridad("#ac_escolaridad");

          lista_grados(r["id_escolaridad"], "#ac_grado", $("#id_docente").val(), true);

          // Selecciono los valores de la matricula
          $("#ac_escolaridad").val(r["id_escolaridad"]);
          $("#ac_jornada").val(r["id_jornada"]);
          $("#ac_grado").val(r["id_grado"]);
          $("#ac_curso").val(r["id_curso"]);

          // modalidad y datos de la institucion de procedencia
          $("#ac_modalidad").val(alumno.id_modalidad);
          mostrar_institucion_anterior();

          // Se reemplaza el botón original por uno que primero valida
          $("#paginas").append('<button type="button" class="btn btn-secondary">atras</button>');
          $("#paginas").append('<button id="32-siguiente" class="btn btn btn-dark" >Siguiente</button>');

          // al editar no se verifica si la matricula ya existe: es la misma
          // matricula que se esta editando (la verificacion aplica a matriculas nuevas)
          $("#32-siguiente").on('click', function () {
            const camposAValidar = [
              { id: 'ac_jornada', name: 'Jornada', type: 'select' },
              { id: 'ac_escolaridad', name: 'Escolaridad', type: 'select' },
              { id: 'ac_grado', name: 'Grado', type: 'select' },
              { id: 'ac_curso', name: 'Curso', type: 'select' },
              { id: 'ac_modalidad', name: 'Modalidad', type: 'select' }
            ];

            // si proviene de otra institucion se exigen sus datos principales
            camposAValidar.push(...campos_institucion_anterior());

            if (validarFormulario(camposAValidar)) {
              // Si la validación es exitosa, se actualizan los datos y se procede al siguiente paso
              update_grado_matricula(); // actualiza el grado dentro de las matriculas
              flujo_editar_matricula(alumno["id_matricula"], 33); // Ir al siguiente paso
            }
          });
        });
        break;

      case 33:

        // ACTUALIZAR AFILIACIONES

        // criterio de inicio
        $("#avance").html("");
        $("#tabla").html("");

        loaderShow();
        $("#avance").load("formulario_editar_matricula_3.html", function () {
          loaderHide();
          loaderShow();
          $("#paginas").load("formulario_actualizar_afiliaciones.html", function () {
            loaderHide();
            $("#paginas").prepend("<p>Se ha selecionado la persona <b>" + alumno["nombres"]
              + " " + alumno["apellidos"] + "</b>, con codigo " + alumno["id_persona"]
              + ", con identificacion " + alumno["identificacion"] + "</p>");
            // obtengo los datos de afiliacion en 
            // este formuulario 	
            get_afiliacion(alumno["id_persona"], 2);

            $("#paginas").append("<button id='33-siguiente' class='btn btn btn-dark' >Siguiente</button>");
            $("#paginas").append("<button id='33-atras' class='btn btn btn-secondary' >Atras</button>");

            $("#33-atras").on('click', function () {
              flujo_editar_matricula(alumno["id_matricula"], 32);
            });
            $("#33-siguiente").on('click', function () {
              const camposAValidar = [
                { id: 'ac_eps', name: 'EPS', type: 'select' },
                { id: 'ac_ips', name: 'IPS', type: 'select' },
                { id: 'ac_tipo_sangre', name: 'Tipo de sangre', type: 'select' }
              ];

              if (validarFormulario(camposAValidar)) {
                // Si la validación es exitosa, se actualizan los datos.
                // El paso 34 se cargará automáticamente al finalizar la petición AJAX.
                update_afiliaciones(2);
              }
            });
          });
        });

        break;

      case 34:

        // ACTUALIZAR ANTECEDENTES PATOLOGICOS

        // criterio de inicio
        $("#avance").html("");
        $("#tabla").html("");

        loaderShow();
        $("#avance").load("formulario_editar_matricula_4.html", function () {
          loaderHide();
          loaderShow();
          $("#paginas").load("formulario_actualizar_antecedentes_patologicos.html", function () {
            loaderHide();
            $("#paginas").append("<button id='actualizar_antecedentes_patologicos' class='btn btn btn-dark' onclick='actualizar_antecedentes_patologicos(alumno, 2);'>agregar/actualizar</button>");
            $("#paginas").append("<button type='button' class='btn btn-secondary' onclick='flujo_editar_matricula(alumno['id_matricula'], 33)'>atras</button>");
            // cargo los valores en un nuevo formulario
            get_antecedentes(alumno["id_persona"], 2);
          });

          $("#paginas").prepend("<p>Modificando antecedentes patologicos de <b>" + alumno["nombres"]
            + " " + alumno["apellidos"] + "</b>, con codigo " + alumno["id_persona"]
            + ", con identificacion " + alumno["identificacion"] + "</p>");

        });

        break;

      // DATOS DEL PADRE
      case 35:
        $("#avance").html("");
        $("#tabla").html("");
        loaderShow();
        $("#avance").load("formulario_editar_matricula_5.html", function () { loaderHide(); });
        break;

      // AGREGAR  PADRE

      case 36:
        $("#avance").html("");
        $("#tabla").html("");
        loaderShow();
        $("#avance").load("formulario_editar_matricula_6.html", function () {
          loaderHide();
          loaderShow();
          $("#paginas").load("formulario_agregar_persona.html", function () {
            // padres, madres y acudientes no reciben correo institucional sugerido
            sin_correo_sugerido();
            loaderHide();
            $("#paginas").prepend('<div class="d-flex justify-content-end mb-3 gap-2"><button type="button" class="btn btn-secondary" onclick="flujo_editar_matricula(alumno[\'id_matricula\'],35)">atras</button><button type="button" class="btn btn-secondary" onclick="agregar_persona(38,padre,2)">agregar</button></div>');
          });
        });
        break;

      // PADRE REGISTRADO

      case 37:
        $("#avance").html("");
        $("#tabla").html("");
        loaderShow();
        $("#avance").load("formulario_editar_matricula_7.html", function () {
          loaderHide();
          $("#paginas").append('<button type="button" class="btn btn-secondary" onclick="flujo_editar_matricula(alumno[\'id_matricula\'],35)">atras</button>');
        });
        break;

      // PADRE SELECCIONADO
      case 38:
        $("#avance").html("");
        $("#tabla").html("");
        loaderShow();
        $("#avance").load("formulario_editar_matricula_8.html", function () {
          loaderHide();
          // cargo el contenido dentro la seccion paginas dentro del formulario
          $("#paginas").html("<p>Se ha selecionado la persona <b>"
            + padre["nombres"] + " " + padre["apellidos"]
            + "</b>, con codigo " + padre["id_persona"]
            + ", con identificacion " + padre["identificacion"] + "</p>");
          $("#paginas").append('<button type="button" class="btn btn-secondary" onclick="flujo_editar_matricula(alumno[\'id_matricula\'],35)">atras</button>');
          $("#paginas").append('<button type="button" class="btn btn-dark" onclick="flujo_editar_matricula(alumno[\'id_matricula\'],39);">siguiente</button>');

        });
        break;

      // DATOS DE LA MADRE
      case 39:
        $("#avance").html("");
        $("#tabla").html("");
        loaderShow();
        $("#avance").load("formulario_editar_matricula_9.html", function () { loaderHide(); });
        break;

      // MADRE NUEVA

      case 40:
        $("#avance").html("");
        $("#tabla").html("");

        loaderShow();
        $("#avance").load("formulario_editar_matricula_10.html", function () {
          loaderHide();
          loaderShow();
          $("#paginas").load("formulario_agregar_persona.html", function () {
            // padres, madres y acudientes no reciben correo institucional sugerido
            sin_correo_sugerido();
            loaderHide();
            $("#paginas").prepend('<div class="d-flex justify-content-end mb-3 gap-2"><button type="button" class="btn btn-secondary" onclick="flujo_editar_matricula(alumno[id_matricula],39)">atras</button><button type="button" class="btn btn-secondary" onclick="agregar_persona(42,madre,2)">agregar</button></div>');
          });

        });
        break;

      // MADRE REGISTRADA
      case 41:
        $("#avance").html("");
        $("#tabla").html("");
        loaderShow();
        $("#avance").load("formulario_editar_matricula_11.html", function () {
          loaderHide();
          $("#paginas").append('<button type="button" class="btn btn-secondary" onclick="flujo_editar_matricula(alumno[id_matricula],39)  ">atras</button>');
        });
        break;

      // MADRE SELECCIONADA
      case 42:
        $("#avance").html("");
        $("#tabla").html("");
        loaderShow();
        $("#avance").load("formulario_editar_matricula_12.html", function () {
          loaderHide();
          // cargo el contenido dentro la seccion paginas dentro del formulario
          $("#paginas").html("<p>Se ha selecionado la persona <b>"
            + madre["nombres"] + " " + madre["apellidos"]
            + "</b>, con codigo " + madre["id_persona"]
            + ", con identificacion " + madre["identificacion"] + "</p>");
          $("#paginas").append('<button type="button" class="btn btn-secondary" onclick="flujo_editar_matricula(alumno[\'id_matricula\'],39)">atras</button>');
          $("#paginas").append('<button type="button" class="btn btn-dark" onclick="flujo_editar_matricula(alumno[\'id_matricula\'],43);">siguiente</button>');

        });
        break;

      // DATOS DEL ACUDIENTE

      case 43:
        $("#avance").html("");
        $("#tabla").html("");
        loaderShow();
        $("#avance").load("formulario_editar_matricula_13.html", function () { loaderHide(); });
        break;

      // AGREGAR ACUDIENTE
      case 44:
        $("#avance").html("");
        $("#tabla").html("");
        loaderShow();
        $("#avance").load("formulario_editar_matricula_14.html", function () {
          loaderHide();
          loaderShow();
          $("#paginas").load("formulario_agregar_persona.html", function () {
            // padres, madres y acudientes no reciben correo institucional sugerido
            sin_correo_sugerido();
            loaderHide();
            $("#paginas").prepend('<div class="d-flex justify-content-end mb-3 gap-2"><button type="button" class="btn btn-secondary" onclick="flujo_editar_matricula(alumno[\'id_matricula\'],42)">atras</button><button type="button" class="btn btn-secondary" onclick="agregar_persona(45,acudinte,2)">agregar</button></div>');
          });
        });
        break;

      // ACUDIENTE REGISTRADO
      case 45:
        $("#avance").html("");
        $("#tabla").html("");
        loaderShow();
        $("#avance").load("formulario_editar_matricula_15.html", function () {
          loaderHide();
          //  se cargan los botones
          $("#paginas").append('<button type="button" class="btn btn-secondary" onclick="flujo_editar_matricula(alumno[\'id_matricula\'],42)">atras</button>');
          $("#paginas").append('<button type="button" class="btn btn-dark" onclick="flujo_editar_matricula(alumno[\'id_matricula\'],45);">siguiente</button>');

        });
        break;

      // ACUDIENTE SELECCIONADO

      case 46:
        $("#avance").html("");
        $("#tabla").html("");
        loaderShow();
        $("#avance").load("formulario_editar_matricula_16.html", function () {
          loaderHide();

          // cargo el contenido dentro la seccion paginas dentro del formulario
          $("#paginas").html("<p>Se ha selecionado la persona <b>"
            + acudiente["nombres"] + " " + acudiente["apellidos"]
            + "</b>, con codigo " + acudiente["id_persona"]
            + ", con identificacion " + acudiente["identificacion"] + "</p>");
          $("#paginas").append('<button type="button" class="btn btn-secondary" onclick="flujo_editar_matricula(alumno[\'id_matricula\'],42)">atras</button>');
          $("#paginas").append('<button type="button" class="btn btn-dark" onclick="flujo_editar_matricula(alumno[\'id_matricula\'],47);">siguiente</button>');

        });
        break;
      // resumen de la matricual

      // resumen de la matricula
      case 47:
        // limpio el formulario
        $("#avance").html("");
        $("#tabla").html("");
        loaderShow();
        $("#avance").load("formulario_editar_matricula_17.html", function () {
          loaderHide();

          // cargo el contenido dentro la seccion paginas dentro del formulario
          $("#paginas").html("<p>Los datos de la matricula son :</p>");
          // muestro los datos del alumnos
          $("#paginas").append("<p> <i><h3>Datos del alumno</h3></i></p>");
          $("#paginas").append("<p> nombre : <b>" + alumno["nombres"] + " " + alumno["apellidos"] + "</b></p>");
          $("#paginas").append("<p> tipo de identificacion  : <b>" + alumno["tipo_identificacion"] + "</b></p>");
          $("#paginas").append("<p> identificacion : <b>" + alumno["identificacion"] + "</b></p>");
          $("#paginas").append("<p> grado : <b>" + alumno["id_grado"] + "</b></p>");
          $("#paginas").append("<p> jornada : <b>" + alumno["id_jornada"] + "</b></p>");
          $("#paginas").append("<p> curso : <b>" + alumno["id_curso"] + "</b></p>");
          $("#paginas").append("<p> escolaridad : <b>" + alumno["id_escolaridad"] + "</b></p>");
          $("#paginas").append("<p> año : <b>" + alumno["year"] + "</b></p>");
          $("#paginas").append("<p> fecha : <b>" + alumno["fecha"] + "</b></p>");
          $("#paginas").append("<p> nacimiento : <b>" + alumno["nacimiento"] + "</b></p>");
          $("#paginas").append("<p> correo : <b>" + alumno["correo"] + "</b></p>");
          $("#paginas").append("<p> correo institucional : <b>" + alumno["i_correo"] + "</b></p>");
          $("#paginas").append("<p> celular : <b>" + alumno["celular"] + "</b></p>");
          $("#paginas").append("<p> telefono : <b>" + alumno["telefono"] + "</b></p>");
          $("#paginas").append("<p> dirección : <b>" + alumno["direccion_residencia"] + "</b></p>");
          $("#paginas").append("<p> barrio : <b>" + alumno["barrio"] + "</b></p>");
          $("#paginas").append("<p> curso : <b>" + alumno["id_curso"] + "</b></p>");
          $("#paginas").append("<p> estrato : <b>" + alumno["estrato"] + "</b></p>");
          $("#paginas").append("<p> sisben : <b>" + alumno["sisben"] + "</b></p>");
          $("#paginas").append("<p> eps : <b>" + alumno["eps"] + "</b></p>");
          $("#paginas").append("<p> vivie_con : <b>" + alumno["vivie_con"] + "</b></p>");

          // muestro los datos del padre
          $("#paginas").append("<p> <i><h3>Datos del padre :</h3></i></p>");
          $("#paginas").append("<p> nombre : <b>" + padre["nombres"] + " " + padre["apellidos"] + "</b></p>");
          $("#paginas").append("<p> tipo de identificacion  : <b>" + padre["tipo_identificacion"] + "</b></p>");
          $("#paginas").append("<p> identificacion : <b>" + padre["identificacion"] + "</b></p>");
          $("#paginas").append("<p> nacimiento : <b>" + padre["nacimiento"] + "</b></p>");
          $("#paginas").append("<p> correo : <b>" + padre["correo"] + "</b></p>");
          $("#paginas").append("<p> correo institucional : <b>" + padre["i_correo"] + "</b></p>");
          $("#paginas").append("<p> celular : <b>" + padre["celular"] + "</b></p>");
          $("#paginas").append("<p> telefono : <b>" + padre["telefono"] + "</b></p>");

          // muestro los datos de la madre
          $("#paginas").append("<p> <i><h3>Datos de la madre</h3></i></p>");
          $("#paginas").append("<p> nombre : <b>" + madre["nombres"] + " " + madre["apellidos"] + "</b></p>");
          $("#paginas").append("<p> tipo de identificacion  : <b>" + madre["tipo_identificacion"] + "</b></p>");
          $("#paginas").append("<p> identificacion : <b>" + madre["identificacion"] + "</b></p>");
          $("#paginas").append("<p> nacimiento : <b>" + madre["nacimiento"] + "</b></p>");
          $("#paginas").append("<p> correo : <b>" + madre["correo"] + "</b></p>");
          $("#paginas").append("<p> correo institucional : <b>" + madre["i_correo"] + "</b></p>");
          $("#paginas").append("<p> celular : <b>" + madre["celular"] + "</b></p>");
          $("#paginas").append("<p> telefono : <b>" + madre["telefono"] + "</b></p>");

          // muestro los botones de aceptar
          $("#paginas").append('<button type="button" class="btn btn-secondary" onclick="flujo_editar_matricula(alumno[\`id_matricula\`],42)">atras</button>');
          $("#paginas").append('<button type="button" class="btn btn-outline-success" onclick="flujo_editar_matricula(alumno[\`id_matricula\`],48);">finalizar</button>');

        });
        break;


      case 48:
        $("#avance").html("");
        $("#tabla").html("");
        loaderShow();
        $("#avance").load("formulario_editar_matricula_18.html", function () { loaderHide(); });

        // Muestra la alerta de confirmación usando SweetAlert2

        swal({
          title: '¿Estás seguro?',
          text: "¿Está seguro que desea generar la matrícula para el estudiante " + alumno["nombres"] + " " + alumno["apellidos"] + "?",
          icon: 'warning',
          buttons: ["cancelar", "generar"],
        }).then((result) => {
          if (result) { // Si el usuario hace clic en "generar"

            // Revisar si el alumno tiene código y asignarle uno si no lo tiene
            verificar_alumno(alumno["id_persona"]);


            // Realizar la edición de la matrícula del alumno y, si fue
            // exitosa, guardar el padre, la madre y el acudiente
            editar_matricula().then(function (respuesta) {
              if (respuesta['status'] != 1) {
                // editar_matricula() ya mostró el error
                return;
              }

              guardar_familia_alumno().then(function (resp_familia) {
                if (resp_familia['status'] == 1) {
                  $("#paginas").html("<p>Se ha completado la matricula del alumno ");
                  $("#paginas").append(alumno["nombres"] + " " + alumno["apellidos"] + " </p>");

                  // boton para ver el PDF de la matricula editada
                  $("#paginas").append(
                    '<div style="padding-top: 10px;" class="d-flex justify-content-end mb-3 gap-2">' +
                    '<button type="button" class="btn btn-outline-success" ' +
                    'onclick="imprimir_matricula(alumno[\'id_matricula\'])">' +
                    'Ver PDF Matrícula' +
                    '</button>' +
                    '</div>'
                  );

                  // Confirmar que la información ha sido procesada correctamente
                  swal(
                    'Agregado!',
                    'La información ha sido actualizada correctamente.',
                    'success'
                  );
                } else {
                  swal('Error', 'Se actualizó la matrícula, pero no el padre, la madre o el acudiente. '
                    + (resp_familia['mensaje'] || ''), 'error');
                }
              }, function (xhr) {
                swal('Error', 'Se actualizó la matrícula, pero ocurrió un problema al guardar el padre, la madre y el acudiente.', 'error');
                console.log(xhr);
              });
            });

            // Cargar el siguiente formulario
            ///$("#avance").load("formulario_matricula_20.html");

          } else { // Si el usuario hace clic en "cancelar"
            swal(
              'Cancelado',
              'No se ha realizado ningún cambio.',
              'error'
            );

            // Llamar a la función que maneja la gestión de matrículas
            flujo_editar_matricula(alumno["id_matricula"], 46);
          }
        });




        break;


    }
  } // fin de mostrar_paso()
}

/**
 * Puente para actualizar las afiliaciones del alumno global.
 * @param {number} ea - 1 para flujo normal (gestion_matriculas), 2 para edición (editar_matricula).
 */
function update_afiliaciones(ea) {
  actualizar_afiliaciones(alumno, ea);
}

/**
 * imprimir_matricula()
 * Genera e imprime en PDF el comprobante de matrícula del alumno.
 *
 * Recibe como parámetros opcionales el id de matrícula y la fecha
 * obtenidos de la respuesta del servidor al llamar a matricular().
 * Los datos de alumno, padre y madre provienen de los objetos globales
 * `alumno`, `padre` y `madre` definidos en fc_admin.js.
 *
 * @param {number} [id_matricula] - ID de la matrícula en la tabla matricula.
 */
/**
 * Muestra un aviso cuando se matricula o edita un estudiante en el año en curso
 * y ya es agosto o un mes posterior: a esa altura lo usual es que la matricula
 * corresponda al año lectivo siguiente.
 *
 * @param {number|string} year - Año de la matricula.
 */
function aviso_year_matricula(year) {
  const hoy = new Date();
  // getMonth() va de 0 (enero) a 11 (diciembre): agosto es 7
  if (parseInt(year, 10) === hoy.getFullYear() && hoy.getMonth() >= 7) {
    swal('Verifique el año',
      'Atención, la matrícula corresponde al año (' + year + ') y ya esta finalizando el año. '
      + 'Si la matrícula es para el próximo año lectivo, seleccione el año ' + (hoy.getFullYear() + 1) + '.',
      'warning');
  }
}

function imprimir_matricula(id_matricula) {
  // Construir los parámetros de la URL para el generador de PDF
  const params = new URLSearchParams({
    id_matricula: id_matricula || 0
  });

  // Abre el PDF en una nueva pestaña del navegador
  window.open('imprimir_matricula.php?' + params.toString(), '_blank');
}
