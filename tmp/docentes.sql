-- Actualiza personas.i_correo de los docentes matriculados en 2026 con su cuenta de Google Workspace
-- (tmp/usuarios.csv), emparejando por nombre y apellido y aceptando iniciales (ej. 'P.' = Palacios).
-- Generado automaticamente: REVISAR ANTES DE EJECUTAR.
--
-- docentes                 : 15
-- actualizaciones seguras  : 4 (incluye Lizeth Conejo, confirmada a mano)
-- dudosos (comentados)     : 8
-- sin cuenta parecida      : 3

START TRANSACTION;

-- ===================== ACTUALIZACIONES SEGURAS =====================
-- ASLY FERNANDA BURBANO -> Asly Fernanda Burbano Valencia [/] (puntaje 1.07) | antes: vacio
UPDATE imcreati_datam.personas SET i_correo = 'asly.burbano@imcreativo.edu.co' WHERE id_personas = 102;
-- ANGELA MARIA CASTILLO -> ANGELA MARIA CASTILLO TEGUE [/] (puntaje 1.07) | antes: vacio
UPDATE imcreati_datam.personas SET i_correo = 'angelamariacastillo@imcreativo.edu.co' WHERE id_personas = 71;
-- KELLY NAVARRETE -> Kely Johanna Navarrete López [/] (puntaje 1.05) | antes: vacio
UPDATE imcreati_datam.personas SET i_correo = 'kelynavarrete@imcreativo.edu.co' WHERE id_personas = 755;
-- LIZETH G. CONEJO R. -> Lizeth Gabriela Conejo [/] (confirmado a mano) | antes: vacio
UPDATE imcreati_datam.personas SET i_correo = 'gabrielaconejo@imcreativo.edu.co' WHERE id_personas = 842;

COMMIT;

-- ===================== DUDOSOS: revisar y descomentar la linea correcta =====================
-- [ya tiene este correo] LORENA CASTRO P. (id_personas 846) | antes: lorena.castro@imcreativo.edu.co
--   UPDATE imcreati_datam.personas SET i_correo = 'lorena.castro@imcreativo.edu.co' WHERE id_personas = 846;  -- Lorena Castro [/Docentes] (puntaje 0.82)
-- [ya tiene este correo] DAYANA DEL CARMEN CUPIDO (id_personas 243) | antes: dayana.c.cupido@imcreativo.edu.co
--   UPDATE imcreati_datam.personas SET i_correo = 'dayana.c.cupido@imcreativo.edu.co' WHERE id_personas = 243;  -- Dayana Cupido [/Docentes] (puntaje 0.82)
-- [ya tiene este correo] FRANCY ELENA MINA ZAPATA (id_personas 370) | antes: francyelenaminazapata@imcreativo.edu.co
--   UPDATE imcreati_datam.personas SET i_correo = 'francyelenaminazapata@imcreativo.edu.co' WHERE id_personas = 370;  -- FRANCY ELENA MINA ZAPATA [/] (puntaje 1.10)
-- [varias cuentas con nombre parecido] CAROLINA PALACIOS C. (id_personas 147) | antes: carolina.palacios@imcreativo.edu.co
--   UPDATE imcreati_datam.personas SET i_correo = 'coordinacion@imcreativo.edu.co' WHERE id_personas = 147;  -- CAROLINA PALACIOS [/Docentes] (puntaje 1.15)
--   UPDATE imcreati_datam.personas SET i_correo = 'documentosdegraduacion@imcreativo.edu.co' WHERE id_personas = 147;  -- CAROLINA PALACIOS [/Docentes] (puntaje 1.15)
--   UPDATE imcreati_datam.personas SET i_correo = 'carolina@imcreativo.edu.co' WHERE id_personas = 147;  -- carolina palacios carabali [/] (puntaje 1.10)
-- [ya tiene este correo] DIANA MARCELA QUITUMBO RIVERA (id_personas 255) | antes: dianarivera@imcreativo.edu.co
--   UPDATE imcreati_datam.personas SET i_correo = 'dianarivera@imcreativo.edu.co' WHERE id_personas = 255;  -- Diana Marcela Quitumbo Rivera [/] (puntaje 1.10)
--   UPDATE imcreati_datam.personas SET i_correo = 'dianaqr@imcreativo.edu.co' WHERE id_personas = 255;  -- Diana Quitumbo Rivera [/] (puntaje 0.85)
--   UPDATE imcreati_datam.personas SET i_correo = 'dianaquitumbo@imcreativo.edu.co' WHERE id_personas = 255;  -- Diana Marcela Quitumbo [/] (puntaje 0.85)
-- [ya tiene este correo] PAOLA A RAMIREZ (id_personas 1130) | antes: paola.a.ramirez@imcreativo.edu.co
--   UPDATE imcreati_datam.personas SET i_correo = 'paola.a.ramirez@imcreativo.edu.co' WHERE id_personas = 1130;  -- Paola Ramirez [/Docentes] (puntaje 1.15)
-- [ya tiene este correo] LEONARDO REYES (id_personas 814) | antes: leonardo.reyes@imcreativo.edu.co
--   UPDATE imcreati_datam.personas SET i_correo = 'leonardo.reyes@imcreativo.edu.co' WHERE id_personas = 814;  -- Leonardo Reyes [/Docentes] (puntaje 1.15)
-- [ya tiene este correo] SANDRA M. RIASCOS (id_personas 1220) | antes: sandra.m.riazcos@imcreativo.edu.co
--   UPDATE imcreati_datam.personas SET i_correo = 'sandra.m.riazcos@imcreativo.edu.co' WHERE id_personas = 1220;  -- Sandra Riazcos [/Docentes] (puntaje 1.15)
--   UPDATE imcreati_datam.personas SET i_correo = 'sandra@imcreativo.edu.co' WHERE id_personas = 1220;  -- sandra riascos [/] (puntaje 0.77)

-- ===================== SIN CUENTA PARECIDA =====================
-- DILSY L. BALANTA P. (id_personas 275)
-- ROSA MARIA RAMIREZ TORRES (id_personas 1157)
-- EDUARD FELIPE SANDOVAL CHAMIZAS (id_personas 289)
