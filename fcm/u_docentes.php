<?php

// clase de docentes a partir de la clase de personas
class u_docentes extends personas
{

    // Constructor: establece la conexión a la base de datos
    public function __construct()
    {
        //   constructor de la clase padre
        parent::__construct();
    }

    /**
     * Retorna el codigo de docente de una persona, o 0 si no es docente.
     *
     * @param int $id_personas Código de la persona.
     * @return int
     */
    public function get_id_docente_persona($id_personas): int
    {
        $id_personas = intval($id_personas);
        $stmt = $this->_db->prepare("SELECT id_docente FROM u_docentes WHERE id_personas = ? LIMIT 1");
        $stmt->bind_param("i", $id_personas);
        $stmt->execute();
        $id = 0;
        $stmt->bind_result($id);
        $stmt->fetch();
        $stmt->close();
        return intval($id);
    }

    /**
     * Datos de docente de varias personas en una sola consulta.
     *
     * @param array $ids_personas Códigos de las personas.
     * @return array [id_personas => ['id_docente' => ..., 'admin' => ...]] solo de las que son docentes.
     */
    public function get_docentes_personas(array $ids_personas): array
    {
        $ids = array_filter(array_map('intval', $ids_personas));
        $docentes = [];
        if (empty($ids)) {
            return $docentes;
        }
        $r = $this->_db->query("SELECT id_personas, id_docente, admin FROM u_docentes WHERE id_personas IN (" . implode(',', $ids) . ")");
        while ($d = $r->fetch_assoc()) {
            $docentes[intval($d['id_personas'])] = $d;
        }
        return $docentes;
    }

    /**
     * Cantidad de docentes administradores (admin = 1).
     *
     * @return int
     */
    public function contar_admin(): int
    {
        $r = $this->_db->query("SELECT COUNT(*) FROM u_docentes WHERE admin = 1");
        return intval($r->fetch_row()[0]);
    }

    /**
     * Hace o quita administrador a un docente: actualiza la columna admin
     * de u_docentes (usada para los permisos) y el rol administrador.
     *
     * @param int $id_personas Código de la persona (debe ser docente).
     * @param int $admin       1 para hacer administrador, 0 para quitarlo.
     * @return bool true si se actualizó.
     */
    public function set_admin($id_personas, int $admin): bool
    {
        $id_personas = intval($id_personas);
        $admin = $admin === 1 ? 1 : 0;

        $stmt = $this->_db->prepare("UPDATE u_docentes SET admin = ? WHERE id_personas = ?");
        if (!$stmt) {
            return false;
        }
        $stmt->bind_param("ii", $admin, $id_personas);
        $ok = $stmt->execute();
        $stmt->close();

        // el rol administrador se ajusta segun la columna admin
        if ($ok) {
            (new rol())->sincronizar_rol($id_personas, 'administrador');
        }
        return $ok;
    }

    /**
     * Da de alta a una persona como docente en la tabla u_docentes y le asigna
     * el rol docente (tabla persona_rol). Si la persona ya es docente, retorna
     * su codigo sin crear otro registro.
     *
     * La columna id_docente no es AUTO_INCREMENT, por eso el codigo se calcula
     * como el maximo actual + 1 (igual que en u_alumnos::add_alumno).
     *
     * @param int $id_personas Código de la persona.
     * @return int|false Código del docente, o false si no se pudo crear.
     */
    public function add_docente($id_personas)
    {
        $id_personas = intval($id_personas);
        if ($id_personas <= 0) {
            return false;
        }

        // si ya es docente no se crea otro registro
        $existente = $this->get_id_docente_persona($id_personas);
        if ($existente > 0) {
            (new rol())->sincronizar_rol($id_personas, 'docente');
            return $existente;
        }

        try {
            $res = $this->_db->query("SELECT COALESCE(MAX(id_docente), 0) + 1 FROM u_docentes");
            $nuevo_id = intval($res->fetch_row()[0]);
            $fecha = date("Y-m-d");

            // los docentes nuevos no son administradores (admin = 0)
            $stmt = $this->_db->prepare("INSERT INTO u_docentes (id_docente, id_personas, fecha, admin) VALUES (?, ?, ?, 0)");
            if (!$stmt) {
                throw new Exception("Error en la preparación de la consulta docentes: " . $this->_db->error);
            }
            $stmt->bind_param("iis", $nuevo_id, $id_personas, $fecha);
            $ok = $stmt->execute();
            $stmt->close();
            if (!$ok) {
                return false;
            }

            // la persona queda con el rol docente (tabla persona_rol)
            (new rol())->sincronizar_rol($id_personas, 'docente');
            return $nuevo_id;
        } catch (Exception $e) {
            error_log("Error en add_docente: " . $e->getMessage());
            return false;
        }
    }

    // Método para eliminar un registro
    public function delete_docente($id_docentes)
    {
        $sql = "DELETE FROM u_docentes WHERE id_docentes = ?";
        $stmt = $this->_db->prepare($sql);
        if (!$stmt) {
            return "Error en la preparación de la consulta: " . $this->_db->error;
        }
        $stmt->bind_param("i", $id_docentes);
        $stmt->execute();
        if ($stmt->affected_rows > 0) {
            $stmt->close();
            return "Registro eliminado correctamente.";
        }
        $stmt->close();
        return "No se encontró el registro a eliminar.";
    }

    // Método para actualizar un registro
    public function update_docente($id_docentes, $id_personas, $fecha)
    {
        $sql = "UPDATE u_docentes SET id_personas = ?, fecha = ? WHERE id_docentes = ?";
        $stmt = $this->_db->prepare($sql);
        if (!$stmt) {
            return "Error en la preparación de la consulta actulizar docente: " . $this->_db->error;
        }
        $stmt->bind_param("isi", $id_personas, $fecha, $id_docentes);
        $stmt->execute();
        if ($stmt->affected_rows > 0) {
            $stmt->close();
            return "Registro actualizado correctamente.";
        }
        $stmt->close();
        return "No se encontraron cambios o el registro no existe.";
    }

    // Método para obtener registros
    public function get_docente($id_docentes = null)
    {
        if ($id_docentes) {
            // Obtener un solo registro
            $sql = "SELECT * FROM u_docentes WHERE id_docentes = ?";
            $stmt = $this->_db->prepare($sql);
            if (!$stmt) {
                return "Error en la preparación de la consulta get alumno: " . $this->_db->error;
            }
            $stmt->bind_param("i", $id_docentes);
            $stmt->execute();
            $result = $stmt->get_result();
            $data = $result->fetch_assoc();
            $stmt->close();
            return $data ?: "No se encontró el registro.";
        }
        else {
            // Obtener todos los registros
            $sql = "SELECT * FROM u_docentes";
            $result = $this->_db->query($sql);
            if ($result->num_rows > 0) {
                return $result->fetch_all(MYSQLI_ASSOC);
            }
            return "No hay registros.";
        }
    }

}