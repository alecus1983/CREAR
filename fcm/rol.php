<?php


//clase que identifica los roles que puede tener una persona
//en la institucion (estudiante, docente, administrativo, padre,
//madre, acudiente). Una persona puede tener varios roles: la
//relacion se guarda en la tabla persona_rol
class rol extends imcrea
{
    // codigo del rol
    public $id_rol;
    // nombre del rol
    public $rol;
    // 1 si el rol recibe correo institucional sugerido
    public $correo_institucional;

    // constructor de la clase
    public function __construct()
    {
        // hereda parametros de la clase padre
        parent::__construct();
    }

    // lista el total de los roles: [id_rol, rol, correo_institucional]
    public function lista()
    {
        $texto = "SELECT id_rol, rol, correo_institucional FROM rol ORDER BY id_rol";
        $c = $this->_db->query($texto);

        $aa = array();
        while ($a = $c->fetch_array(MYSQLI_ASSOC)) {
            array_push($aa, array($a["id_rol"], $a["rol"], $a["correo_institucional"]));
        }
        return $aa;
    }

    // retorna el codigo de un rol a partir de su nombre, o 0 si no existe
    public function id_rol_por_nombre(string $rol): int
    {
        $stmt = $this->_db->prepare("SELECT id_rol FROM rol WHERE rol = ?");
        $stmt->bind_param("s", $rol);
        $stmt->execute();
        $id = 0;
        $stmt->bind_result($id);
        $stmt->fetch();
        $stmt->close();
        return intval($id);
    }

    /**
     * @brief Indica si una persona tiene alguno de los roles dados.
     * @param int   $id_personas Código de la persona.
     * @param array $roles       Nombres de los roles (ej. ['administrativo', 'administrador']).
     * @return bool
     */
    public function tiene_rol($id_personas, array $roles): bool
    {
        $id_personas = intval($id_personas);
        if ($id_personas <= 0 || empty($roles)) {
            return false;
        }
        $marcas = implode(',', array_fill(0, count($roles), '?'));
        $stmt = $this->_db->prepare("SELECT COUNT(*) FROM persona_rol pr JOIN rol r ON r.id_rol = pr.id_rol
                                     WHERE pr.id_personas = ? AND r.rol IN ($marcas)");
        $tipos = 'i' . str_repeat('s', count($roles));
        $stmt->bind_param($tipos, $id_personas, ...array_values($roles));
        $stmt->execute();
        $n = 0;
        $stmt->bind_result($n);
        $stmt->fetch();
        $stmt->close();
        return $n > 0;
    }

    // retorna los codigos de los roles de una persona
    public function get_roles_persona($id_personas)
    {
        $id_personas = intval($id_personas);
        $stmt = $this->_db->prepare("SELECT id_rol FROM persona_rol WHERE id_personas = ? ORDER BY id_rol");
        $stmt->bind_param("i", $id_personas);
        $stmt->execute();
        $roles = array_map('intval', array_column($stmt->get_result()->fetch_all(MYSQLI_ASSOC), 'id_rol'));
        $stmt->close();
        return $roles;
    }

    /**
     * Tabla que determina cada rol que se deduce de los datos de la institucion.
     * El rol administrativo no se deduce: se asigna a mano.
     */
    const TABLA_POR_ROL = array(
        'estudiante'    => 'u_alumnos',
        'docente'       => 'u_docentes',
        'administrador' => 'u_docentes',
        'padre'         => 'padres',
        'madre'         => 'madres',
        'acudiente'     => 'acudientes'
    );

    /**
     * Condicion adicional sobre la tabla del rol: el administrador es el
     * docente con la columna admin = 1 (usada por docentes.php para los permisos).
     */
    const CONDICION_POR_ROL = array(
        'administrador' => ' AND admin = 1'
    );

    /**
     * @brief Ajusta un rol deducido de una persona segun los datos actuales.
     * @param int    $id_personas Código de la persona.
     * @param string $rol         estudiante, docente, administrador, padre, madre o acudiente.
     * @return bool true si se pudo ajustar.
     *
     * Si la persona aparece en la tabla del rol (ej. padres para el rol padre)
     * se le asigna el rol; si ya no aparece (ej. se desvinculo de su ultimo hijo)
     * se le quita. Se llama cada vez que se agrega o elimina un vinculo.
     */
    public function sincronizar_rol($id_personas, string $rol): bool
    {
        $id_personas = intval($id_personas);
        if ($id_personas <= 0 || !isset(self::TABLA_POR_ROL[$rol])) {
            return false;
        }

        try {
            // la tabla y la condicion salen de listas fijas, no de datos del usuario
            $tabla = self::TABLA_POR_ROL[$rol];
            $condicion = self::CONDICION_POR_ROL[$rol] ?? '';
            $stmt = $this->_db->prepare("SELECT COUNT(*) FROM `$tabla` WHERE id_personas = ?" . $condicion);
            $stmt->bind_param("i", $id_personas);
            $stmt->execute();
            $n = 0;
            $stmt->bind_result($n);
            $stmt->fetch();
            $stmt->close();

            if ($n > 0) {
                $sql = "INSERT IGNORE INTO persona_rol (id_personas, id_rol, fecha)
                        SELECT ?, id_rol, CURDATE() FROM rol WHERE rol = ?";
            } else {
                $sql = "DELETE pr FROM persona_rol pr JOIN rol r ON r.id_rol = pr.id_rol
                        WHERE pr.id_personas = ? AND r.rol = ?";
            }
            $stmt = $this->_db->prepare($sql);
            $stmt->bind_param("is", $id_personas, $rol);
            $ok = $stmt->execute();
            $stmt->close();
            return $ok;
        } catch (Exception $e) {
            error_log("Error en sincronizar_rol: " . $e->getMessage());
            return false;
        }
    }

    /**
     * @brief Agrega roles a una persona, sin quitar los que ya tiene.
     * @param int   $id_personas Código de la persona.
     * @param array $roles       Códigos de los roles (tabla rol).
     * @return bool true si se guardaron todos los roles.
     *
     * Los roles que la persona ya tiene se ignoran (INSERT IGNORE), igual que
     * los códigos que no existen en la tabla rol.
     */
    public function agregar_roles_persona($id_personas, array $roles)
    {
        $id_personas = intval($id_personas);
        $validos = array_column($this->lista(), 0);
        $stmt = $this->_db->prepare("INSERT IGNORE INTO persona_rol (id_personas, id_rol, fecha) VALUES (?, ?, CURDATE())");
        if ($stmt === false) {
            return false;
        }

        $ok = true;
        foreach (array_unique(array_map('intval', $roles)) as $id_rol) {
            if (!in_array($id_rol, array_map('intval', $validos), true)) {
                continue;
            }
            $stmt->bind_param("ii", $id_personas, $id_rol);
            $ok = $stmt->execute() && $ok;
        }
        $stmt->close();
        return $ok;
    }
}
