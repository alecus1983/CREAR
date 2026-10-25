<?php

class padres extends imcrea {


    // Constructor: establece la conexión a la base de datos
    public function __construct() {
        //   constructor de la clase padre
        parent::__construct();
    }

    /**
     * Verifica si ya existe un registro en la tabla padres para el id_hijo dado.
     *
     * @param int $id_hijo  El id_persona del alumno (hijo).
     * @return bool  True si ya existe el vínculo, false si no.
     */
    public function existe_hijo(int $id_hijo): bool {
        try {
            $sql  = "SELECT COUNT(*) FROM padres WHERE id_hijo = ?";
            $stmt = $this->_db->prepare($sql);
            if ($stmt === false) {
                throw new Exception("Error al preparar existe_hijo: " . $this->_db->error);
            }
            $stmt->bind_param("i", $id_hijo);
            $stmt->execute();
            $stmt->bind_result($count);
            $stmt->fetch();
            $stmt->close();
            return $count > 0;
        } catch (Exception $e) {
            error_log("Error en existe_hijo: " . $e->getMessage());
            return false;
        }
    }

    /**
     * Obtiene el id_personas del padre vinculado al hijo (el registro más reciente).
     *
     * @param int $id_hijo  El id_persona del alumno (hijo).
     * @return int  El id_personas del padre, o 0 si no hay vínculo.
     */
    public function get_id_persona_por_hijo(int $id_hijo): int
    {
        try {
            $sql  = "SELECT id_personas FROM padres WHERE id_hijo = ? ORDER BY fecha DESC LIMIT 1";
            $stmt = $this->_db->prepare($sql);
            if ($stmt === false) {
                throw new Exception("Error al preparar get_id_persona_por_hijo (padres): " . $this->_db->error);
            }
            $id_personas = 0;
            $stmt->bind_param("i", $id_hijo);
            $stmt->execute();
            $stmt->bind_result($id_personas);
            $stmt->fetch();
            $stmt->close();
            return (int) $id_personas;
        } catch (Exception $e) {
            error_log("Error en get_id_persona_por_hijo (padres): " . $e->getMessage());
            return 0;
        }
    }

    // Método para insertar un nuevo registro
    public function add($id_personas, $id_hijo, $fecha) {
        try {
            $sql  = "INSERT INTO padres (id_personas, id_hijo, fecha) VALUES (?, ?, ?)";
            $stmt = $this->_db->prepare($sql);
            if ($stmt === false) {
                throw new Exception("Error al preparar add padres: " . $this->_db->error);
            }
            $stmt->bind_param("iis", $id_personas, $id_hijo, $fecha);
            $stmt->execute();
            $lastId = $this->_db->insert_id;
            $stmt->close();
            // la persona queda con el rol padre (tabla persona_rol)
            if ($lastId) {
                (new rol())->sincronizar_rol($id_personas, 'padre');
            }
            return $lastId;
        } catch (Exception $e) {
            error_log("Error al insertar en padres: " . $e->getMessage());
            return false;
        }
    }

    // Método para actualizar un registro
    public function update($id_padres, $id_personas, $id_hijo, $fecha) {
        try {
            $sql = "UPDATE padres SET id_personas = $id_personas, id_hijo = $id_hijo, fecha = $fecha WHERE id_padres = $id_padres";
            $stmt = $this->_db->query($sql);
            $lastId = $this->_db->insert_id;
            return $lastId;
      
        } catch (Exception $e) {
            die("Error al actualizar: " . $e->getMessage());
        }
    }

    // Método para eliminar un registro por su PK
    public function del($id_padres) {
        try {
            $sql  = "DELETE FROM padres WHERE id_padres = ?";
            $stmt = $this->_db->prepare($sql);
            if ($stmt === false) {
                throw new Exception("Error al preparar del padres: " . $this->_db->error);
            }
            $stmt->bind_param("i", $id_padres);
            $stmt->execute();
            $rows = $this->_db->affected_rows;
            $stmt->close();
            return $rows;
        } catch (Exception $e) {
            error_log("Error al eliminar en padres: " . $e->getMessage());
            return false;
        }
    }

    /**
     * Elimina el vínculo padre-hijo filtrando por id_hijo (id_persona del alumno).
     *
     * @param int $id_hijo  El id_persona del alumno.
     * @return int|false    Número de filas afectadas o false en caso de error.
     */
    public function del_por_hijo(int $id_hijo) {
        try {
            // personas vinculadas al hijo, para ajustar su rol despues de borrar
            $stmt = $this->_db->prepare("SELECT DISTINCT id_personas FROM padres WHERE id_hijo = ?");
            $stmt->bind_param("i", $id_hijo);
            $stmt->execute();
            $personas = array_column($stmt->get_result()->fetch_all(MYSQLI_ASSOC), 'id_personas');
            $stmt->close();

            $sql  = "DELETE FROM padres WHERE id_hijo = ?";
            $stmt = $this->_db->prepare($sql);
            if ($stmt === false) {
                throw new Exception("Error al preparar del_por_hijo (padres): " . $this->_db->error);
            }
            $stmt->bind_param("i", $id_hijo);
            $stmt->execute();
            $rows = $this->_db->affected_rows;
            $stmt->close();
            // si la persona ya no es padre de ningun otro alumno, pierde el rol
            $ro = new rol();
            foreach ($personas as $id_persona) {
                $ro->sincronizar_rol($id_persona, 'padre');
            }
            return $rows;
        } catch (Exception $e) {
            error_log("Error en del_por_hijo (padres): " . $e->getMessage());
            return false;
        }
    }

    // Método para obtener todos los registros
    public function get_all() {
        try {
            $sql = "SELECT * FROM padres";
            $stmt = $this->_db->query($sql);
            return $stmt->fetch_all(MYSQLI_ASSOC); // Retorna todos los registros como un arreglo asociativo
        } catch (Exception $e) {
            die("Error al obtener los registros: " . $e->getMessage());
        }
    }
    
}

?>