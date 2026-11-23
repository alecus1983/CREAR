<?php

// Clase personas que extiende de imcrea
// Representa a las personas que intervienen en la organización
// Se han implementado mejoras de seguridad, manejo de errores y refactorización.

class personas extends imcrea
{

    // Atributos
    public $id_persona;
    public $admin;
    public $nombres;
    public $apellidos;
    public $identificacion;
    public $tipo_identificacion;
    public $nacimiento;
    public $expedido_en; // Municipio donde fue expedido el documento
    public $municipio_nacimiento;
    public $sexo; // 1 = femenino, 2 = masculino
    public $correo;
    public $i_correo;
    public $celular;
    public $telefono;
    public $u_alumnos; // Clave foránea de la persona cuando es alumno
    public $u_docentes; // Clave foránea de la persona cuando es docente
    public $direccion_residencia;
    public $barrio;
    public $estrato;
    public $zona; // 1 = urbana, 2 = rural
    public $equipo_tecnologico; // equipo para la comunicacion virtual: 1 = celular, 2 = tablet, 3 = computador
    public $sisben;
    public $familias_accion;
    public $regimen_salud;
    public $eps;
    public $vive_con;
    public $victima_conflicto;
    public $tipo_victima_conflicto;
    public $municipio_expulsor;
    public $discapacitado;
    public $tipo_discapacidad;
    public $capacidad_excepcional;
    public $etnia;
    public $tipo_etnia;
    public $resguardo_consejo;
    public $ips;
    public $tipo_sangre;
    public $rh;
    public $capacidad_exepcional; // Nota: revisar si es un duplicado de capacidad_excepcional

    // Atributos para antecedentes patológicos
    public $antecedentes_patologicos_medicos;
    public $antecedentes_patologicos_quirurgicos;
    public $antecedentes_patologicos_toxicos;
    public $antecedentes_patologicos_psiquiatricos;
    public $antecedentes_patologicos_psicologicos;
    public $antecedentes_patologicos_morbilidad;

    /**
     * Constructor de la clase.
     * Hereda parámetros de la clase padre y inicializa los atributos.
     */
    public function __construct()
    {
        parent::__construct();

        // Inicializar atributos a valores por defecto para un estado consistente
        $this->id_persona = null;
        $this->nombres = '';
        $this->apellidos = '';
        $this->identificacion = '';
        $this->tipo_identificacion = '';
        $this->nacimiento = '';
        $this->expedido_en = '';
        $this->municipio_nacimiento = '';
        $this->sexo = null;
        $this->correo = '';
        $this->i_correo = '';
        $this->celular = '';
        $this->telefono = '';
        $this->u_alumnos = null;
        $this->u_docentes = null;
        $this->direccion_residencia = '';
        $this->barrio = '';
        $this->estrato = null;
        $this->zona = null;
        $this->equipo_tecnologico = null;
        $this->sisben = null;
        $this->familias_accion = null;
        $this->regimen_salud = null;
        $this->eps = '';
        $this->vive_con = '';
        $this->victima_conflicto = null;
        $this->tipo_victima_conflicto = '';
        $this->municipio_expulsor = '';
        $this->discapacitado = null;
        $this->tipo_discapacidad = '';
        $this->capacidad_excepcional = '';
        $this->etnia = null;
        $this->tipo_etnia = '';
        $this->resguardo_consejo = '';
        $this->ips = '';
        $this->tipo_sangre = '';
        $this->rh = '';
        $this->capacidad_exepcional = '';
        $this->antecedentes_patologicos_medicos = '';
        $this->antecedentes_patologicos_quirurgicos = '';
        $this->antecedentes_patologicos_toxicos = '';
        $this->antecedentes_patologicos_psiquiatricos = '';
        $this->antecedentes_patologicos_psicologicos = '';
        $this->antecedentes_patologicos_morbilidad = '';
    }

    /**
     * Busca personas en función del nombre, apellido y/o número de identificación.
     * Utiliza sentencias preparadas para mayor seguridad.
     *
     * @return array Un array de arrays con nombres, apellidos, identificación, id_personas, i_correo y u_alumnos.
     */
    public function buscar_persona()
    {
        try {
            // condiciones y parámetros de la consulta, solo se filtra
            // por los campos que realmente trae el criterio de búsqueda
            $condiciones = array();
            $parametros = array();
            // parámetros usados en el ordenamiento
            $orden = "";
            $parametros_orden = array();

            // cada palabra de nombres y apellidos debe coincidir, sin importar
            // el orden ni los espacios (ej. "carlos juan" encuentra "Juan Carlos")
            foreach (array('nombres' => $this->nombres, 'apellidos' => $this->apellidos) as $campo => $valor) {
                $palabras = preg_split('/\s+/u', trim((string) $valor), -1, PREG_SPLIT_NO_EMPTY);
                foreach ($palabras as $palabra) {
                    $condiciones[] = "$campo LIKE ?";
                    $parametros[] = "%" . addcslashes($palabra, '\\%_') . "%";
                }
            }

            // la identificación se compara sin puntos, comas, guiones ni espacios
            $identificacion = preg_replace('/[\s.,\-]+/u', '', (string) $this->identificacion);
            if ($identificacion !== '') {
                $col_identificacion = "REPLACE(REPLACE(REPLACE(REPLACE(identificacion, '.', ''), ',', ''), '-', ''), ' ', '')";
                $condiciones[] = "$col_identificacion LIKE ?";
                $parametros[] = "%" . addcslashes($identificacion, '\\%_') . "%";
                // primero la coincidencia exacta y luego las que inician con el número
                $orden = "($col_identificacion = ?) DESC, ($col_identificacion LIKE ?) DESC, ";
                $parametros_orden[] = $identificacion;
                $parametros_orden[] = addcslashes($identificacion, '\\%_') . "%";
            }

            $q = "SELECT nombres, apellidos, identificacion, id_personas, i_correo, u_alumnos FROM personas";
            if (count($condiciones) > 0) {
                $q .= " WHERE " . implode(" AND ", $condiciones);
            }
            $q .= " ORDER BY " . $orden . "apellidos, nombres, id_personas LIMIT 25";

            $stmt = $this->_db->prepare($q);

            if ($stmt === false) {
                throw new Exception("Error al preparar la consulta de búsqueda de persona: " . $this->_db->error);
            }

            $parametros = array_merge($parametros, $parametros_orden);
            if (count($parametros) > 0) {
                $stmt->bind_param(str_repeat("s", count($parametros)), ...$parametros);
            }
            $stmt->execute();
            $result = $stmt->get_result();

            $aa = array();
            while ($resultado = $result->fetch_array(MYSQLI_NUM)) {
                array_push($aa, array($resultado[0], $resultado[1], $resultado[2], $resultado[3], $resultado[4], $resultado[5]));
            }

            $stmt->close();
            return $aa;
        } catch (Exception $e) {
            error_log("Error en buscar_persona: " . $e->getMessage());
            return []; // Retorna un array vacío en caso de error
        }
    }

    /**
     * Obtiene los datos de una persona en base a su ID.
     *
     * @param int $id El ID de la persona.
     * @return array|null Un array asociativo con los datos de la persona o null si no se encuentra.
     */
    public function get_persona_por_id($id)
    {
        try {
            if (!is_numeric($id)) {
                throw new InvalidArgumentException("El ID de la persona debe ser un valor numérico.");
            }

            $q = "SELECT * FROM personas WHERE id_personas = ? ";
            $stmt = $this->_db->prepare($q);

            if ($stmt === false) {
                throw new Exception("Error al preparar la consulta get_persona_por_id: " . $this->_db->error);
            }

            $stmt->bind_param("i", $id);
            $stmt->execute();
            $result = $stmt->get_result();
            $a = $result->fetch_array(MYSQLI_ASSOC);

            if ($a) {

                // Asignar los valores a las propiedades del objeto
                $this->id_persona = $a['id_personas'];
                $this->nombres = $a['nombres'];
                $this->apellidos = $a['apellidos'];
                $this->identificacion = $a['identificacion'];
                $this->tipo_identificacion = $a['tipo_identificacion'];
                $this->nacimiento = $a['nacimiento'];
                $this->expedido_en = $a['expedido_en'];
                $this->municipio_nacimiento = $a['municipio_nacimiento'];
                $this->sexo = $a['sexo'];
                $this->correo = $a['correo'];
                $this->i_correo = $a['i_correo'];
                $this->celular = $a['celular'];
                $this->telefono = $a['telefono'];
                $this->u_alumnos = $a['u_alumnos'];
                $this->u_docentes = $a['u_docentes'];
                $this->direccion_residencia = $a['direccion_residencia'];
                $this->barrio = $a['barrio'];
                $this->estrato = $a['estrato'];
                $this->zona = $a['zona'];
                $this->equipo_tecnologico = $a['equipo_tecnologico'];
                $this->sisben = $a['sisben'];
                $this->familias_accion = $a['familias_accion'];
                $this->regimen_salud = $a['regimen_salud'];
                $this->eps = $a['eps'];
                $this->vive_con = $a['vive_con'];
                $this->victima_conflicto = $a['victima_conflicto'];
                $this->tipo_victima_conflicto = $a['tipo_victima_conflicto'];
                $this->municipio_expulsor = $a['municipio_expulsor'];
                $this->discapacitado = $a['discapacitado'];
                $this->tipo_discapacidad = $a['tipo_discapacidad'];
                $this->capacidad_excepcional = $a['capacidad_excepcional'];
                $this->etnia = $a['etnia'];
                $this->tipo_etnia = $a['tipo_etnia'];
                $this->resguardo_consejo = $a['resguardo_consejo'];
                $this->ips = $a['ips'];
                $this->tipo_sangre = $a['tipo_sangre'];
                $this->rh = $a['rh'];
                $this->capacidad_exepcional = $a['capacidad_excepcional'];
                $this->antecedentes_patologicos_medicos = $a['antecedentes_patologicos_medicos'];
                $this->antecedentes_patologicos_quirurgicos = $a['antecedentes_patologicos_quirurgicos'];
                $this->antecedentes_patologicos_toxicos = $a['antecedentes_patologicos_toxicos'];
                $this->antecedentes_patologicos_psiquiatricos = $a['antecedentes_patologicos_psiquiatricos'];
                $this->antecedentes_patologicos_psicologicos = $a['antecedentes_patologicos_psicologicos'];
                $this->antecedentes_patologicos_morbilidad = $a['antecedentes_patologicos_morbilidad'];
            }

            $stmt->close();
            return $a; // Retorna el array asociativo con los datos
        } catch (Exception $e) {
            error_log("Error en get_persona_por_id: " . $e->getMessage());
            return null;
        }
    }

    /**
     * Obtiene los datos de una persona en base al ID de alumno.
     *
     * @param int $id_alumno El ID del alumno.
     * @return array|null Un array asociativo con los datos de la persona o null si no se encuentra.
     */
    public function get_persona_por_id_alumno($id_alumno)
    {
        try {
            if (!is_numeric($id_alumno)) {
                throw new InvalidArgumentException("El ID del alumno debe ser un valor numérico.");
            }

            $q = "SELECT p.* FROM personas p 
                  INNER JOIN u_alumnos a ON p.id_personas = a.id_personas 
                  WHERE a.id_alumnos = ?";
            $stmt = $this->_db->prepare($q);

            if ($stmt === false) {
                throw new Exception("Error al preparar la consulta get_persona_por_id_alumno: " . $this->_db->error);
            }

            $stmt->bind_param("i", $id_alumno);
            $stmt->execute();
            $result = $stmt->get_result();
            $a = $result->fetch_array(MYSQLI_ASSOC);

            if ($a) {
                // Asignar los valores a las propiedades del objeto (opcional pero consistente con get_persona_por_id)
                $this->id_persona = $a['id_personas'];
                $this->nombres = $a['nombres'];
                $this->apellidos = $a['apellidos'];
                $this->identificacion = $a['identificacion'];
                // ... se podrían asignar más si fuera necesario, pero para la respuesta AJAX el array es suficiente
            }

            $stmt->close();
            return $a;
        } catch (Exception $e) {
            error_log("Error en get_persona_por_id_alumno: " . $e->getMessage());
            return null;
        }
    }


    // funcion para actualizar los parametros de
    // una persona a partir de un array
    public function update_persona(array $data)
    {
        try {
            // 1. Validar ID de persona
            if (empty($this->id_persona)) {
                // throw new InvalidArgumentException("ID de persona no establecido para la actualización.");
            }

            // 2. Validar que haya datos para actualizar
            if (empty($data)) {
                return false;
            }

            $setClauses = [];
            $params = [];
            $types = '';

            // 3. Construir SET dinámico
            foreach ($data as $key => $value) {
                // Solo actualizar atributos existentes en la clase
                if (property_exists($this, $key)) {
                    // Excepción para que nacimiento admita valores nulos
                    if ($key === 'nacimiento' && (empty($value) || $value === 'null')) {
                        $value = null;
                    }

                    $setClauses[] = "$key = ?";
                    $params[] = $value;

                    // Determinar tipo de dato para bind_param
                    if (is_null($value)) {
                        $types .= 's'; // mysqli_stmt_bind_param accepts NULL for string types
                    } elseif (is_int($value)) {
                        $types .= 'i';
                    } elseif (is_float($value)) {
                        $types .= 'd';
                    } else {
                        $types .= 's';
                    }
                }
            }


            // 4. Verificar que haya campos válidos
            if (empty($setClauses)) {
                return false;
            }

            // 5. Construir la consulta
            $sql = "UPDATE personas SET " . implode(', ', $setClauses) . " WHERE id_personas = ?";

            // 6. Preparar la consulta
            $stmt = $this->_db->prepare($sql);


            // 7. Agregar el ID de persona a los parámetros
            $params[] = $this->id_persona;
            $types .= 'i'; // Suponiendo que el ID es un entero

            // 8. Vincular parámetros
            $bind_args = array_merge([$types], $params);

            $refs = $this->refValues($bind_args);

            if (!call_user_func_array([$stmt, 'bind_param'], $refs)) {
                throw new Exception("Error al vincular parámetros: " . $stmt->error);
            }

            // 9. Ejecutar consulta
            if (!$stmt->execute()) {
                throw new Exception("Error al ejecutar actualización: " . $stmt->error);
            }
            //echo "validado 9";
            $stmt->close();
            return true;
        } catch (Exception $e) {
            error_log("Error en update_persona: " . $e->getMessage());
            return false;
        }
    }

    /**
     * Convierte un array en referencias para bind_param.
     * Necesario porque bind_param requiere referencias.
     */
    private function refValues(array &$arr)
    {
        // A partir de PHP 5.3, se necesita pasar referencias
        $refs = [];
        foreach ($arr as $key => &$value) {
            $refs[$key] = &$value;
        }
        return $refs;
    }


    /**
     * Verifica si una identificación ya existe en la tabla personas.
     *
     * @param string $identificacion El número de identificación a comprobar.
     * @return bool True si ya existe, false si no.
     */
    public function existe_identificacion(string $identificacion): bool
    {
        try {
            $q = "SELECT COUNT(*) FROM personas WHERE identificacion = ?";
            $stmt = $this->_db->prepare($q);

            if ($stmt === false) {
                throw new Exception("Error al preparar la consulta existe_identificacion: " . $this->_db->error);
            }

            $stmt->bind_param("s", $identificacion);
            $stmt->execute();
            // se inicializa para que tenga valor aunque fetch no retorne fila
            $count = 0;
            $stmt->bind_result($count);
            $stmt->fetch();
            $stmt->close();

            return $count > 0;
        } catch (Exception $e) {
            error_log("Error en existe_identificacion: " . $e->getMessage());
            return false;
        }
    }


    /**
     * Verifica si un correo institucional ya está asignado a alguna persona.
     *
     * @param string $i_correo El correo institucional a comprobar.
     * @return bool True si ya existe, false si no.
     */
    public function existe_i_correo(string $i_correo): bool
    {
        try {
            $q = "SELECT COUNT(*) FROM personas WHERE LOWER(TRIM(i_correo)) = ?";
            $stmt = $this->_db->prepare($q);

            if ($stmt === false) {
                throw new Exception("Error al preparar la consulta existe_i_correo: " . $this->_db->error);
            }

            $i_correo = strtolower(trim($i_correo));
            $stmt->bind_param("s", $i_correo);
            $stmt->execute();
            $count = 0;
            $stmt->bind_result($count);
            $stmt->fetch();
            $stmt->close();

            return $count > 0;
        } catch (Exception $e) {
            error_log("Error en existe_i_correo: " . $e->getMessage());
            // ante la duda se considera ocupado, para no sugerir un correo repetido
            return true;
        }
    }


    /**
     * Busca las personas que tienen un correo institucional.
     *
     * @param string $i_correo Correo institucional.
     * @return array Códigos de las personas con ese correo (normalmente una sola).
     */
    public function get_ids_por_i_correo(string $i_correo): array
    {
        $i_correo = strtolower(trim($i_correo));
        if ($i_correo === '') {
            return [];
        }
        $stmt = $this->_db->prepare("SELECT id_personas FROM personas WHERE LOWER(TRIM(i_correo)) = ?");
        $stmt->bind_param("s", $i_correo);
        $stmt->execute();
        $ids = array_map('intval', array_column($stmt->get_result()->fetch_all(MYSQLI_ASSOC), 'id_personas'));
        $stmt->close();
        return $ids;
    }


    /**
     * Normaliza un nombre o apellido para el correo institucional y lo separa en palabras:
     * minúsculas, sin tildes, ñ como n, sin partículas (de, del, la, las, los, y),
     * los apellidos con guion quedan unidos y solo se conservan letras.
     *
     * @param string $texto Nombres o apellidos tal como se digitaron.
     * @return array Palabras normalizadas (ej. "María José" -> ["maria", "jose"]).
     */
    public static function palabras_correo(string $texto): array
    {
        $texto = mb_strtolower(trim($texto), 'UTF-8');
        $texto = strtr($texto, [
            'á' => 'a',
            'é' => 'e',
            'í' => 'i',
            'ó' => 'o',
            'ú' => 'u',
            'à' => 'a',
            'è' => 'e',
            'ì' => 'i',
            'ò' => 'o',
            'ù' => 'u',
            'ä' => 'a',
            'ë' => 'e',
            'ï' => 'i',
            'ö' => 'o',
            'ü' => 'u',
            'ñ' => 'n',
            'ç' => 'c'
        ]);

        $particulas = ['de', 'del', 'la', 'las', 'los', 'y'];
        $palabras = [];
        foreach (preg_split('/\s+/', $texto, -1, PREG_SPLIT_NO_EMPTY) as $p) {
            // se eliminan guiones, puntos y demas simbolos (Pérez-Gómez -> perezgomez)
            $p = preg_replace('/[^a-z]/', '', $p);
            if ($p !== '' && !in_array($p, $particulas, true)) {
                $palabras[] = $p;
            }
        }
        return $palabras;
    }


    /**
     * Sugiere un correo institucional libre según el instructivo de correos:
     *   1. primernombre.primerapellido
     *   2. si existe: + las 2 primeras letras del segundo apellido
     *      (o del segundo nombre, si no tiene segundo apellido)
     *   3. si no tiene segundo apellido ni segundo nombre: + número consecutivo desde 2
     * Si el correo de la regla 2 también existe se agrega un número consecutivo
     * (regla complementaria, pendiente de aprobación).
     *
     * Solo se verifica contra personas.i_correo; no consulta Google Workspace.
     *
     * @param string $nombres   Nombres de la persona.
     * @param string $apellidos Apellidos de la persona.
     * @return array|null ['correo' => ..., 'regla' => ...] o null si faltan nombre o apellido.
     */
    public function sugerir_i_correo(string $nombres, string $apellidos): ?array
    {
        $dominio = '@imcreativo.edu.co';
        $n = self::palabras_correo($nombres);
        $a = self::palabras_correo($apellidos);

        if (empty($n) || empty($a)) {
            return null;
        }

        // regla 1
        $base = $n[0] . '.' . $a[0];
        if (!$this->existe_i_correo($base . $dominio)) {
            return ['correo' => $base . $dominio, 'regla' => '1'];
        }

        // regla 2: segundo apellido o, si no tiene, segundo nombre
        $segundo = $a[1] ?? ($n[1] ?? null);
        if ($segundo !== null) {
            $base = $base . substr($segundo, 0, 2);
            if (!$this->existe_i_correo($base . $dominio)) {
                return ['correo' => $base . $dominio, 'regla' => '2'];
            }
            $regla = '2 + número (propuesta)';
        } else {
            $regla = '3';
        }

        // regla 3 (o regla complementaria): primer número consecutivo libre desde 2
        for ($i = 2; $i < 1000; $i++) {
            if (!$this->existe_i_correo($base . $i . $dominio)) {
                return ['correo' => $base . $i . $dominio, 'regla' => $regla];
            }
        }
        return null;
    }


    /**
     * Agrega una nueva persona a la base de datos.
     * Requiere que los atributos públicos nombres, apellidos, identificacion, tipo_identificacion,
     * nacimiento, correo, i_correo, celular, telefono estén previamente seteados en el objeto.
     * expedido_en, municipio_nacimiento y sexo son opcionales.
     *
     * @return bool True si la inserción fue exitosa, false en caso contrario.
     */
    public function add()
    {
        try {
            // Validación básica de entrada
            if (empty($this->nombres) || empty($this->apellidos) || empty($this->identificacion)) {
                throw new InvalidArgumentException("Nombres, apellidos e identificación son campos obligatorios.");
            }
            if (!is_numeric($this->identificacion)) {
                throw new InvalidArgumentException("La identificación debe ser un valor numérico.");
            }
            // Agrega más validaciones según sea necesario para otros campos

            $q = "INSERT INTO personas
                            (nombres, apellidos, identificacion, tipo_identificacion,
                             nacimiento, correo, i_correo, celular, telefono,
                             expedido_en, municipio_nacimiento, sexo)
                            VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)";


            $stmt = $this->_db->prepare($q);

            if ($stmt === false) {
                throw new Exception("Error al preparar la consulta de adición de persona: " . $this->_db->error);
            }

            $stmt->bind_param(
                "ssissssssssi",
                $this->nombres,
                $this->apellidos,
                $this->identificacion,
                $this->tipo_identificacion,
                $this->nacimiento,
                $this->correo,
                $this->i_correo,
                $this->celular,
                $this->telefono,
                $this->expedido_en,
                $this->municipio_nacimiento,
                $this->sexo
            );

            $c = $stmt->execute();

            if ($c === true) {
                $this->id_persona = $this->_db->insert_id;
                $stmt->close();
                return true;
            } else {
                // Esto podría ocurrir si execute() falla por alguna razón no capturada por prepare()
                throw new Exception("Error al insertar nueva persona: " . $stmt->error);
            }
        } catch (Exception $e) {
            error_log('Error en add: ' . $e->getMessage());
            return false;
        }
    }


    /**
     * Elimina una persona de la base de datos dado su ID.
     *
     * @param int $id_personas El ID de la persona a eliminar.
     * @return bool True si la eliminación fue exitosa, false en caso contrario.
     */
    public function del($id_personas)
    {
        try {
            if (!is_numeric($id_personas)) {
                throw new InvalidArgumentException("El ID de la persona debe ser un valor numérico.");
            }

            $q = "DELETE FROM personas WHERE id_personas = ?";
            $stmt = $this->_db->prepare($q);

            if ($stmt === false) {
                throw new Exception("Error al preparar la consulta de eliminación de persona: " . $this->_db->error);
            }

            $stmt->bind_param("i", $id_personas);
            $c = $stmt->execute();



            if ($c === true) {
                $stmt->close();
                echo "eliminada";
                return true;
            } else {
                echo "no eliminada";
                throw new Exception("Error al eliminar la persona con ID " . $id_personas . ": " . $stmt->error);
            }
        } catch (Exception $e) {
            error_log("Error en del: " . $e->getMessage());
            return false;
        }
    }


    /**
     * Verifica si una persona está registrada en la tabla u_alumnos o u_docentes.
     * 
     * @param int $id_persona El ID de la persona a verificar.
     * @return array|null Un array con el tipo de vínculo ('alumno', 'docente' o 'ambos') o null si no tiene.
     */
    public function esAlumnoODocente($id_persona)
    {
        try {
            $vinculos = [];

            // Verificar en u_alumnos
            $q1 = "SELECT id_alumnos FROM u_alumnos WHERE id_personas = ?";
            $stmt1 = $this->_db->prepare($q1);
            $stmt1->bind_param("i", $id_persona);
            $stmt1->execute();
            if ($stmt1->get_result()->num_rows > 0) {
                $vinculos[] = 'alumno';
            }
            $stmt1->close();

            // Verificar en u_docentes
            $q2 = "SELECT id_docentes FROM u_docentes WHERE id_personas = ?";
            $stmt2 = $this->_db->prepare($q2);
            $stmt2->bind_param("i", $id_persona);
            $stmt2->execute();
            if ($stmt2->get_result()->num_rows > 0) {
                $vinculos[] = 'docente';
            }
            $stmt2->close();

            if (empty($vinculos)) {
                return null;
            }

            return [
                'tipo' => count($vinculos) > 1 ? 'ambos' : $vinculos[0]
            ];
        } catch (Exception $e) {
            error_log("Error en esAlumnoODocente: " . $e->getMessage());
            return null;
        }
    }

    /**
     * Elimina una persona de la base de datos por su ID.
     *
     * @param int $personId El ID de la persona a eliminar.
     * @return bool Devuelve true si la eliminación fue exitosa, de lo contrario false.
     */
    public function deleteById($personId)
    {
        $stmt = null; // Inicializar la variable fuera del bloque try
        try {
            // 1. Validar que el ID sea un entero válido
            if (!filter_var($personId, FILTER_VALIDATE_INT) || $personId <= 0) {
                throw new InvalidArgumentException("El ID proporcionado no es válido.");
            }

            // 2. Preparar la consulta
            $query = "DELETE FROM personas WHERE id_personas = ?";
            $stmt = $this->_db->prepare($query);

            if ($stmt === false) {
                // Usamos RuntimeException para errores que ocurren durante la ejecución
                throw new RuntimeException("Error al preparar la consulta de eliminación: " . $this->_db->error);
            }

            // 3. Vincular el parámetro y ejecutar
            $stmt->bind_param("i", $personId);

            if (!$stmt->execute()) {
                throw new RuntimeException("Error al ejecutar la eliminación para el ID " . $personId . ": " . $stmt->error);
            }

            // 4. Verificar si alguna fila fue afectada
            if ($stmt->affected_rows === 0) {
                // Opcional: Considerar esto un error si se esperaba que el ID existiera
                // throw new Exception("No se encontró ninguna persona con el ID " . $personId . " para eliminar.");
                return false; // O simplemente retornar false si el ID no existía
            }

            return true; // Éxito

        } catch (Exception $e) {
            // Registrar el error detallado para el desarrollador
            error_log("Error en deleteById: " . $e->getMessage());
            // Devolver un simple false a quien llamó la función
            return false;
        } finally {
            // 5. Garantizar que el statement se cierre siempre
            if ($stmt) {
                $stmt->close();
            }
        }
    }

    /**
     * Obtiene la dirección de residencia, estrato y barrio de una persona.
     *
     * @param int $id_persona El ID de la persona.
     * @return array|null Un array asociativo con los datos de la dirección o null si no se encuentra.
     */
    public function get_direccion($id_persona)
    {
        try {
            if (!is_numeric($id_persona)) {
                throw new InvalidArgumentException("El ID de la persona debe ser un valor numérico.");
            }

            $q = "SELECT direccion_residencia, estrato, barrio, zona, equipo_tecnologico FROM personas WHERE id_personas = ?";
            $stmt = $this->_db->prepare($q);

            if ($stmt === false) {
                throw new Exception("Error al preparar la consulta get_direccion: " . $this->_db->error);
            }

            $stmt->bind_param("i", $id_persona);
            $stmt->execute();
            $result = $stmt->get_result();
            $a = $result->fetch_array(MYSQLI_ASSOC);

            $stmt->close();
            return $a;
        } catch (Exception $e) {
            error_log("Error en get_direccion: " . $e->getMessage());
            return null;
        }
    }

    /**
     * Obtiene los datos de afiliaciones de una persona.
     *
     * @param int $id_persona El ID de la persona.
     * @return array|null Un array asociativo con los datos de afiliación o null si no se encuentra.
     */
    public function get_afiliacion($id_persona)
    {
        try {
            if (!is_numeric($id_persona)) {
                throw new InvalidArgumentException("El ID de la persona no es válido.");
            }

            $q = "SELECT sisben, familias_accion, regimen_salud, eps, vive_con, tipo_victima_conflicto, municipio_expulsor, discapacitado, tipo_discapacidad, capacidad_excepcional, etnia, tipo_etnia, resguardo_consejo, ips, tipo_sangre, rh FROM personas WHERE id_personas = ?";
            $stmt = $this->_db->prepare($q);

            if ($stmt === false) {
                throw new Exception("Error al preparar la consulta de afiliación: " . $this->_db->error);
            }

            $stmt->bind_param("i", $id_persona);
            $stmt->execute();
            $result = $stmt->get_result();
            $a = $result->fetch_array(MYSQLI_ASSOC);

            $stmt->close();
            return $a;
        } catch (Exception $e) {
            error_log("Error en get_afiliacion: " . $e->getMessage());
            return null;
        }
    }


    /**
     * Obtiene los datos de los antecedentes patológicos de una persona.
     *
     * @param int $id_persona El ID de la persona.
     * @return array|null Un array asociativo con los datos de antecedentes o null si no se encuentra.
     */
    public function get_antecedentes($id_persona)
    {
        try {
            if (!is_numeric($id_persona)) {
                throw new InvalidArgumentException("El ID de la persona no es válido.");
            }

            $q = "SELECT antecedentes_patologicos_medicos,
                antecedentes_patologicos_quirurgicos,
                antecedentes_patologicos_toxicos,
                antecedentes_patologicos_psiquiatricos,
                antecedentes_patologicos_psicologicos,
                antecedentes_patologicos_morbilidad FROM personas WHERE id_personas = ?";

            $stmt = $this->_db->prepare($q);

            if ($stmt === false) {
                throw new Exception("Error al preparar la consulta de antecedentes: " . $this->_db->error);
            }

            $stmt->bind_param("i", $id_persona);
            $stmt->execute();
            $result = $stmt->get_result();
            $a = $result->fetch_array(MYSQLI_ASSOC);

            $stmt->close();
            return $a;
        } catch (Exception $e) {
            error_log("Error en get_antecedentes: " . $e->getMessage());
            return null;
        }
    }


    /**
     * Actualiza el correo personal de una persona.
     */
    public function actualizar_correo_persona()
    {
        $query = "UPDATE personas SET correo = ? WHERE id_personas = ?";
        //echo $query;
        $stmt = $this->_db->prepare($query);

        // Limpiar datos
        $this->correo = htmlspecialchars(strip_tags($this->correo));


        // Vincular parámetros
        $stmt->bind_param("si", $this->correo, $this->id_persona);

        // Ejecutar consulta
        if ($stmt->execute()) {
            return true;
        }
        return false;
    }


    /**
     * Actualiza el correo personal de una persona.
     */
    public function actualizar_direccion_residencia()
    {
        $query = "UPDATE personas SET direccion_residencia = ?, barrio = ?, estrato = ?, zona = ?, equipo_tecnologico = ?  WHERE id_personas = ?";
        //echo $query;
        $stmt = $this->_db->prepare($query);

        // zona (1 = urbana, 2 = rural) y equipo tecnologico (1 = celular, 2 = tablet, 3 = computador)
        // se guardan como null si no tienen un valor valido
        $zona = in_array((int) $this->zona, [1, 2], true) ? (int) $this->zona : null;
        $equipo_tecnologico = in_array((int) $this->equipo_tecnologico, [1, 2, 3], true) ? (int) $this->equipo_tecnologico : null;

        // Vincular parámetros
        $stmt->bind_param("ssiiii", $this->direccion_residencia, $this->barrio, $this->estrato, $zona, $equipo_tecnologico, $this->id_persona);

        // Ejecutar consulta
        if ($stmt->execute()) {
            return true;
        }
        return false;
    }

    /**
     * Actualiza el correo institucional de una persona.
     */
    public function actualizar_i_correo_persona()
    {
        $query = "UPDATE personas SET i_correo = ? WHERE id_personas = ?";
        $stmt = $this->_db->prepare($query);

        $this->i_correo = htmlspecialchars(strip_tags($this->i_correo));

        $stmt->bind_param("si", $this->i_correo, $this->id_persona);

        if ($stmt->execute()) {
            return true;
        }
        return false;
    }

    /**
     * Actualiza el teléfono de una persona.
     */
    public function actualizar_telefono_persona()
    {
        $query = "UPDATE personas SET telefono = ? WHERE id_personas = ?";
        $stmt = $this->_db->prepare($query);

        $this->telefono = htmlspecialchars(strip_tags($this->telefono));


        $stmt->bind_param("si", $this->telefono, $this->id_persona);

        if ($stmt->execute()) {
            return true;
        }
        return false;
    }

    /**
     * Actualiza el celular de una persona.
     */
    public function actualizar_celular_persona()
    {
        $query = "UPDATE personas SET celular = ? WHERE id_personas = ?";
        $stmt = $this->_db->prepare($query);

        $this->celular = htmlspecialchars(strip_tags($this->celular));


        $stmt->bind_param("si", $this->celular, $this->id_persona);

        if ($stmt->execute()) {
            return true;
        }
        return false;
    }

    /**
     * Actualiza la fecha de nacimiento de una persona.
     */
    public function actualizar_nacimiento_persona()
    {
        $query = "UPDATE personas SET nacimiento = ?  WHERE id_personas = ?";
        $stmt = $this->_db->prepare($query);

        $this->nacimiento = htmlspecialchars(strip_tags($this->nacimiento));


        $stmt->bind_param("si", $this->nacimiento, $this->id_persona);

        if ($stmt->execute()) {
            return true;
        }
        return false;
    }

    /**
     * Actualiza el municipio donde fue expedido el documento de una persona.
     */
    public function actualizar_expedido_en_persona()
    {
        $query = "UPDATE personas SET expedido_en = ?  WHERE id_personas = ?";
        $stmt = $this->_db->prepare($query);

        $this->expedido_en = htmlspecialchars(strip_tags($this->expedido_en));

        $stmt->bind_param("si", $this->expedido_en, $this->id_persona);

        if ($stmt->execute()) {
            return true;
        }
        return false;
    }

    /**
     * Actualiza el municipio de nacimiento de una persona.
     */
    public function actualizar_municipio_nacimiento_persona()
    {
        $query = "UPDATE personas SET municipio_nacimiento = ?  WHERE id_personas = ?";
        $stmt = $this->_db->prepare($query);

        $this->municipio_nacimiento = htmlspecialchars(strip_tags($this->municipio_nacimiento));

        $stmt->bind_param("si", $this->municipio_nacimiento, $this->id_persona);

        if ($stmt->execute()) {
            return true;
        }
        return false;
    }

    /**
     * Actualiza el sexo de una persona (1 = femenino, 2 = masculino).
     */
    public function actualizar_sexo_persona()
    {
        if (!in_array((int) $this->sexo, [1, 2], true)) {
            return false;
        }

        $query = "UPDATE personas SET sexo = ?  WHERE id_personas = ?";
        $stmt = $this->_db->prepare($query);

        $this->sexo = (int) $this->sexo;

        $stmt->bind_param("ii", $this->sexo, $this->id_persona);

        if ($stmt->execute()) {
            return true;
        }
        return false;
    }

    /**
     * Actualiza los nombres y apellidos de una persona.
     */
    public function actualizar_nombres_persona()
    {
        $query = "UPDATE personas SET nombres = ?, apellidos = ? WHERE id_personas = ?";
        $stmt = $this->_db->prepare($query);

        $this->nombres = htmlspecialchars(strip_tags($this->nombres));
        $this->apellidos = htmlspecialchars(strip_tags($this->apellidos));


        $stmt->bind_param("ssi", $this->nombres, $this->apellidos, $this->id_persona);

        if ($stmt->execute()) {
            return true;
        }
        return false;
    }

    /**
     * Actualiza el tipo de identificación y el número de identificación de una persona.
     */
    public function actualizar_identificacion_persona()
    {
        $query = "UPDATE personas SET tipo_identificacion = ?, identificacion = ? WHERE id_personas = ?";
        $stmt = $this->_db->prepare($query);

        $this->tipo_identificacion = htmlspecialchars(strip_tags($this->tipo_identificacion));
        $this->identificacion = htmlspecialchars(strip_tags($this->identificacion));


        $stmt->bind_param("ssi", $this->tipo_identificacion, $this->identificacion, $this->id_persona);

        if ($stmt->execute()) {
            return true;
        }
        return false;
    }


    /**
     * Actualiza los datos de antecedentes que tiene la persona.
     */
    public function actualizar_antecedentes()
    {
        $query = "UPDATE personas SET antecedentes_patologicos_medicos = ?,
                                      antecedentes_patologicos_quirurgicos = ?,
                                      antecedentes_patologicos_toxicos = ?,
                                      antecedentes_patologicos_psiquiatricos = ?,
                                      antecedentes_patologicos_psicologicos = ?,
                                      antecedentes_patologicos_morbilidad = ?
                                      WHERE id_personas = ?";

        $stmt = $this->_db->prepare($query);

        $this->antecedentes_patologicos_medicos = htmlspecialchars(strip_tags($this->antecedentes_patologicos_medicos));
        $this->antecedentes_patologicos_morbilidad = htmlspecialchars(strip_tags($this->antecedentes_patologicos_morbilidad));
        $this->antecedentes_patologicos_psicologicos = htmlspecialchars(strip_tags($this->antecedentes_patologicos_psicologicos));
        $this->antecedentes_patologicos_psiquiatricos = htmlspecialchars(strip_tags($this->antecedentes_patologicos_psiquiatricos));
        $this->antecedentes_patologicos_quirurgicos = htmlspecialchars(strip_tags($this->antecedentes_patologicos_quirurgicos));
        $this->antecedentes_patologicos_toxicos = htmlspecialchars(strip_tags($this->antecedentes_patologicos_toxicos));

        $stmt->bind_param(
            "ssssssi",
            $this->antecedentes_patologicos_medicos,
            $this->antecedentes_patologicos_morbilidad,
            $this->antecedentes_patologicos_psicologicos,
            $this->antecedentes_patologicos_psiquiatricos,
            $this->antecedentes_patologicos_quirurgicos,
            $this->antecedentes_patologicos_toxicos,
            $this->id_persona
        );

        if ($stmt->execute()) {
            return true;
        }
        return false;
    }


    /**
     * Actualiza los datos de afiliaciones que tiene la persona.
     */
    public function actualizar_afiliacion()
    {
        $query = "UPDATE personas SET sisben = ?,
                                      vive_con = ?,
                                      etnia = ?,
                                      tipo_etnia = ?,
                                      resguardo_consejo = ?,
                                      familias_accion = ?,
                                      tipo_victima_conflicto = ?,
                                      municipio_expulsor = ?,
                                      discapacitado = ?,
                                      tipo_discapacidad = ?,
                                      capacidad_excepcional = ?,
                                      regimen_salud = ?,
                                      eps = ?,
                                      ips = ?,
                                      tipo_sangre = ?,
                                      rh = ?
                                      WHERE id_personas = ?";

        $stmt = $this->_db->prepare($query);

        // Sanitize only text (VARCHAR) fields
        $this->vive_con              = htmlspecialchars(strip_tags((string)($this->vive_con ?? '')));
        $this->tipo_etnia            = htmlspecialchars(strip_tags((string)($this->tipo_etnia ?? '')));
        $this->resguardo_consejo     = htmlspecialchars(strip_tags((string)($this->resguardo_consejo ?? '')));
        $this->tipo_victima_conflicto = htmlspecialchars(strip_tags((string)($this->tipo_victima_conflicto ?? '')));
        $this->municipio_expulsor    = htmlspecialchars(strip_tags((string)($this->municipio_expulsor ?? '')));
        $this->tipo_discapacidad     = htmlspecialchars(strip_tags((string)($this->tipo_discapacidad ?? '')));
        $this->capacidad_excepcional = htmlspecialchars(strip_tags((string)($this->capacidad_excepcional ?? '')));
        $this->eps                   = htmlspecialchars(strip_tags((string)($this->eps ?? '')));
        $this->ips                   = htmlspecialchars(strip_tags((string)($this->ips ?? '')));
        // sisben, tipo_sangre, rh are also varchars — no sanitization needed beyond what PHP sends

        // Type string matches actual DB column types:
        //   s = VARCHAR: sisben(3), vive_con(30), tipo_etnia(50), resguardo_consejo(100),
        //                tipo_victima_conflicto(100), municipio_expulsor(100), tipo_discapacidad(50),
        //                capacidad_excepcional(100), eps(100), ips(100), tipo_sangre(2), rh(3)
        //   i = INT/TINYINT/BIT: etnia(tinyint1), familias_accion(bit1), discapacitado(tinyint4),
        //                        regimen_salud(int1), id_persona(int13)
        $stmt->bind_param(
            "ssississississssi",
            $this->sisben,
            $this->vive_con,
            $this->etnia,
            $this->tipo_etnia,
            $this->resguardo_consejo,
            $this->familias_accion,
            $this->tipo_victima_conflicto,
            $this->municipio_expulsor,
            $this->discapacitado,
            $this->tipo_discapacidad,
            $this->capacidad_excepcional,
            $this->regimen_salud,
            $this->eps,
            $this->ips,
            $this->tipo_sangre,
            $this->rh,
            $this->id_persona
        );

        if ($stmt->execute()) {
            return true;
        }
        return false;
    }

    /**
     * Busca personas con nombre o apellido similar al ingresado.
     * Útil para detectar posibles duplicados antes de insertar.
     *
     * @param string $nombres   Nombre a buscar (búsqueda parcial).
     * @param string $apellidos Apellido a buscar (búsqueda parcial).
     * @return array  Array de coincidencias con id_persona, nombres, apellidos e identificacion.
     */
    public function buscar_nombre_similar(string $nombres, string $apellidos): array
    {
        $resultados = [];
        try {
            $nombre_like   = '%' . strtolower(trim($nombres))   . '%';
            $apellido_like = '%' . strtolower(trim($apellidos)) . '%';

            $q = "SELECT id_personas, nombres, apellidos, identificacion
                  FROM personas
                  WHERE LOWER(nombres) LIKE ? OR LOWER(apellidos) LIKE ?
                  ORDER BY nombres, apellidos
                  LIMIT 10";

            $stmt = $this->_db->prepare($q);

            if ($stmt === false) {
                throw new Exception("Error al preparar buscar_nombre_similar: " . $this->_db->error);
            }

            $stmt->bind_param("ss", $nombre_like, $apellido_like);
            $stmt->execute();
            $result = $stmt->get_result();

            while ($fila = $result->fetch_assoc()) {
                $resultados[] = [
                    'id_persona'     => $fila['id_personas'],
                    'nombres'        => ucwords(strtolower($fila['nombres'])),
                    'apellidos'      => ucwords(strtolower($fila['apellidos'])),
                    'identificacion' => $fila['identificacion']
                ];
            }
            $stmt->close();
        } catch (Exception $e) {
            error_log("Error en buscar_nombre_similar: " . $e->getMessage());
        }
        return $resultados;
    }


    // funcion que confirma si es administrador

    public  function is_admin($id_persona)
    {
        // descripcion de la consulata
        $query = "select * from u_docentes where id_personas = ?";
        // echo $query.$id_persona;
        // preparo la consulta
        $stmt = $this->_db->prepare($query);
        // asigno los parametros de la consulta     
        $stmt->bind_param("i", $id_persona);

        if ($stmt->execute()) {
            $result = $stmt->get_result();
            $a = $result->fetch_array(MYSQLI_ASSOC);
            // echo var_dump($a);
            if ($a["admin"] == 1) {
                return $a["admin"];
            }
        }
        return false;
    }

    // ---

    /**
     * Obtiene el id_personas del padre a partir del id_alumno.
     *
     * La cadena de relaciones es:
     *   u_alumnos.id_alumnos  → personas.u_alumno  (el alumno como persona)
     *   personas.id_personas  → padres.id_hijo     (el padre del alumno)
     *   padres.id_personas    → resultado           (el padre como persona)
     *
     * @param  int       $id_alumno  El ID del registro en u_alumnos (id_alumnos).
     * @return int|null              El id_personas del padre, o null si no se encuentra.
     */
    public function get_id_padre_por_id_alumno(int $id_alumno): ?int
    {
        try {
            if ($id_alumno <= 0) {
                throw new InvalidArgumentException("El id_alumno debe ser un entero positivo.");
            }

            /*
             * Paso 1: obtener el id_personas del alumno a partir de su id_alumno
             *         (personas.u_alumnos = id_alumno  ó  u_alumnos.id_alumnos = id_alumno)
             *
             * Paso 2: buscar en la tabla padres la fila donde id_hijo = id_personas_alumno
             *         y devolver el id_personas del padre.
             *
             * Se usa un único JOIN para hacerlo en una sola consulta.
             */
            $sql = "SELECT pa.id_personas
                    FROM   u_alumnos   ua
                    JOIN   personas    p   ON p.id_personas = ua.id_personas
                    JOIN   padres      pa  ON pa.id_hijo    = p.id_personas
                    WHERE  ua.id_alumnos = ?
                    LIMIT  1";

            $stmt = $this->_db->prepare($sql);

            if ($stmt === false) {
                throw new \RuntimeException(
                    "Error al preparar get_id_padre_por_id_alumno: " . $this->_db->error
                );
            }

            $stmt->bind_param("i", $id_alumno);
            $stmt->execute();
            $result = $stmt->get_result();
            $fila   = $result->fetch_assoc();
            $stmt->close();

            return $fila ? (int) $fila['id_personas'] : null;
        } catch (\Exception $e) {
            error_log("Error en get_id_padre_por_id_alumno: " . $e->getMessage());
            return null;
        }
    }
}
