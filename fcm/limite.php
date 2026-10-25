<?php


//clase que identifica el limite para el registro extraordinario de notas
//(fc_red.php): periodo y semana en que los docentes pueden registrar o
//corregir notas, y la fecha limite (inclusive) para hacerlo.
//La tabla limite tiene una sola fila (id = 1)
class limite extends imcrea
{
    public $year;
    public $periodo;
    public $semana;
    // ultimo dia en que los docentes pueden registrar notas (YYYY-MM-DD)
    public $fecha;

    // constructor de la clase: carga el limite vigente
    public function __construct()
    {
        parent::__construct();
        $this->cargar();
    }

    // carga los datos de la tabla limite; si no hay limite quedan en null
    public function cargar()
    {
        $this->year = $this->periodo = $this->semana = $this->fecha = null;
        $r = $this->_db->query("SELECT year, periodo, semana, fecha FROM limite WHERE id = 1");
        $a = $r ? $r->fetch_assoc() : null;
        if ($a) {
            $this->year = intval($a['year']);
            $this->periodo = intval($a['periodo']);
            $this->semana = intval($a['semana']);
            $this->fecha = $a['fecha'];
        }
    }

    // true si hay un limite cargado y la fecha limite no ha pasado (incluye el dia limite)
    public function vigente(): bool
    {
        return $this->fecha !== null && $this->fecha >= date('Y-m-d');
    }

    // guarda el limite (crea la fila id = 1 si no existe). Valida que el periodo
    // este entre 1 y 4, que la semana pertenezca a ese periodo en la tabla semanas
    // y que la fecha sea valida. Retorna '' si guardo, o el mensaje de error
    public function guardar($year, $periodo, $semana, $fecha): string
    {
        $year = intval($year);
        $periodo = intval($periodo);
        $semana = intval($semana);
        $f = DateTime::createFromFormat('Y-m-d', (string) $fecha);
        if ($year < 2000 || $year > 2100) {
            return 'El año no es válido';
        }
        if ($periodo < 1 || $periodo > 4) {
            return 'El periodo debe estar entre 1 y 4';
        }
        if (!$f || $f->format('Y-m-d') !== $fecha) {
            return 'La fecha límite no es válida';
        }
        $st = $this->_db->prepare("SELECT 1 FROM semanas WHERE year = ? AND id_periodo = ? AND semana = ?");
        $y = (string) $year;
        $st->bind_param('sii', $y, $periodo, $semana);
        $st->execute();
        $existe = $st->get_result()->fetch_row() !== null;
        $st->close();
        if (!$existe) {
            return "La semana $semana no está registrada en el periodo $periodo de $year";
        }
        $st = $this->_db->prepare("INSERT INTO limite (id, year, periodo, semana, fecha) VALUES (1, ?, ?, ?, ?)
            ON DUPLICATE KEY UPDATE year = VALUES(year), periodo = VALUES(periodo),
            semana = VALUES(semana), fecha = VALUES(fecha)");
        $st->bind_param('iiis', $year, $periodo, $semana, $fecha);
        $ok = $st->execute();
        $st->close();
        if (!$ok) {
            return 'No se pudo guardar el límite';
        }
        $this->cargar();
        return '';
    }

    // fecha limite en formato dd/mm/YYYY, para mostrar
    public function fecha_texto(): string
    {
        $f = $this->fecha ? DateTime::createFromFormat('Y-m-d', $this->fecha) : false;
        return $f ? $f->format('d/m/Y') : '';
    }
}
