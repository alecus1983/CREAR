-- rol administrador: docentes con permisos de administracion del sistema
-- (antes solo se indicaba con la columna u_docentes.admin = 1, que se conserva
-- porque docentes.php la usa para los permisos)
INSERT INTO imcreati_datam.rol (`id_rol`, `rol`, `correo_institucional`) VALUES
  (7, 'administrador', 1);

-- carga inicial: docentes con admin = 1
INSERT IGNORE INTO imcreati_datam.persona_rol (id_personas, id_rol, fecha)
  SELECT DISTINCT id_personas, 7, CURDATE() FROM imcreati_datam.u_docentes WHERE admin = 1;
