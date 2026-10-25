-- tabla rol: roles que puede tener una persona en la institucion
-- correo_institucional: 1 si el rol recibe correo institucional sugerido
CREATE TABLE imcreati_datam.rol (
  `id_rol` int(11) NOT NULL AUTO_INCREMENT,
  `rol` varchar(30) NOT NULL,
  `correo_institucional` tinyint(1) NOT NULL DEFAULT 0,
  PRIMARY KEY (`id_rol`),
  UNIQUE KEY `rol` (`rol`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_spanish_ci COMMENT='Roles que puede tener una persona';

INSERT INTO imcreati_datam.rol (`id_rol`, `rol`, `correo_institucional`) VALUES
  (1, 'estudiante', 1),
  (2, 'docente', 1),
  (3, 'administrativo', 1),
  (4, 'padre', 0),
  (5, 'madre', 0),
  (6, 'acudiente', 0);

-- tabla persona_rol: roles de cada persona (una persona puede tener varios roles)
CREATE TABLE imcreati_datam.persona_rol (
  `id_personas` int(13) NOT NULL,
  `id_rol` int(11) NOT NULL,
  `fecha` date DEFAULT NULL,
  PRIMARY KEY (`id_personas`, `id_rol`),
  KEY `id_rol` (`id_rol`),
  CONSTRAINT `fk_persona_rol_persona` FOREIGN KEY (`id_personas`)
    REFERENCES `personas` (`id_personas`) ON UPDATE CASCADE ON DELETE CASCADE,
  CONSTRAINT `fk_persona_rol_rol` FOREIGN KEY (`id_rol`)
    REFERENCES `rol` (`id_rol`) ON UPDATE CASCADE ON DELETE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_spanish_ci COMMENT='Roles de cada persona';

-- carga inicial a partir de las relaciones existentes
-- (el rol administrativo no se puede deducir: se asigna a mano)
INSERT IGNORE INTO imcreati_datam.persona_rol (id_personas, id_rol, fecha)
  SELECT DISTINCT id_personas, 1, CURDATE() FROM imcreati_datam.u_alumnos;
INSERT IGNORE INTO imcreati_datam.persona_rol (id_personas, id_rol, fecha)
  SELECT DISTINCT id_personas, 2, CURDATE() FROM imcreati_datam.u_docentes;
INSERT IGNORE INTO imcreati_datam.persona_rol (id_personas, id_rol, fecha)
  SELECT DISTINCT id_personas, 4, CURDATE() FROM imcreati_datam.padres;
INSERT IGNORE INTO imcreati_datam.persona_rol (id_personas, id_rol, fecha)
  SELECT DISTINCT id_personas, 5, CURDATE() FROM imcreati_datam.madres;
INSERT IGNORE INTO imcreati_datam.persona_rol (id_personas, id_rol, fecha)
  SELECT DISTINCT id_personas, 6, CURDATE() FROM imcreati_datam.acudientes;
