-- la tabla curso pasa a InnoDB para poder ser referenciada por llaves foraneas
ALTER TABLE imcreati_datam.curso ENGINE=InnoDB;

-- matricula.id_curso es llave foranea a curso.id_curso
-- (todas las matriculas existentes apuntan a un curso valido: 0 = A, 1 = B)
ALTER TABLE imcreati_datam.matricula
  ADD KEY `id_curso` (`id_curso`),
  ADD CONSTRAINT `fk_matricula_curso` FOREIGN KEY (`id_curso`)
    REFERENCES `curso` (`id_curso`) ON UPDATE CASCADE ON DELETE RESTRICT;
