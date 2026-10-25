-- tabla limite: periodo y semana en que los docentes pueden registrar o
-- corregir notas en fc_red.php, y fecha limite para hacerlo (inclusive).
-- Tiene una sola fila (id = 1). Los administradores y administrativos no
-- estan sujetos a este limite.
CREATE TABLE imcreati_datam.limite (
  `id` int(11) NOT NULL,
  `year` int(4) NOT NULL,
  `periodo` int(1) NOT NULL,
  `semana` int(2) NOT NULL,
  `fecha` date NOT NULL COMMENT 'ultimo dia en que los docentes pueden registrar notas',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_spanish_ci
  COMMENT='Periodo, semana y fecha limite para el registro extraordinario de notas';

-- valores iniciales: AJUSTAR antes de usar
INSERT INTO imcreati_datam.limite (`id`, `year`, `periodo`, `semana`, `fecha`) VALUES
  (1, 2026, 4, 27, '2026-11-01');

-- para cambiar el limite mas adelante:
-- UPDATE imcreati_datam.limite SET year = 2026, periodo = 4, semana = 29, fecha = '2026-11-08' WHERE id = 1;
