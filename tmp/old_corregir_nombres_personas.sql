-- Corrige los nombres y apellidos de la tabla personas:
--   1. repara las letras con tilde y la eñe guardadas con doble o triple codificacion
--      (ej. 'BOLAÃ‘OS' -> 'Bolaños', 'AVENDAÃƑÂƑÃ‚Â‘O' -> 'Avendaño')
--   2. deja cada palabra con la inicial en mayuscula y el resto en minuscula
--      (ej. 'ANA SOFIA ' -> 'Ana Sofia'), quitando los espacios de sobra
--      salvo las particulas de, del, la y los, que van en minuscula (ej. 'Maria del Mar')
--
-- personas revisadas           : 1534
-- personas que cambian         : 1532
-- con codificacion reparada    : 71
-- campos para revision manual  : 0 (al final, no se modifican)
--
-- Cada UPDATE solo se aplica si el nombre no ha cambiado desde que se genero el script.

-- el archivo esta en UTF-8: necesario para que la eñe y las tildes se guarden bien
SET NAMES utf8mb4;

START TRANSACTION;

-- ABIGAIL GRISALES FORY -> Abigail Grisales Fory
UPDATE imcreati_datam.personas SET nombres = 'Abigail', apellidos = 'Grisales Fory' WHERE id_personas = 1 AND nombres = 'ABIGAIL' AND apellidos = 'GRISALES FORY';
-- ADELMO CARABALI RAMIREZ -> Adelmo Carabali Ramirez
UPDATE imcreati_datam.personas SET nombres = 'Adelmo', apellidos = 'Carabali Ramirez' WHERE id_personas = 2 AND nombres = 'ADELMO' AND apellidos = 'CARABALI RAMIREZ';
-- ADRIAN CLAROS BAUTISTA -> Adrian Claros Bautista
UPDATE imcreati_datam.personas SET nombres = 'Adrian', apellidos = 'Claros Bautista' WHERE id_personas = 3 AND nombres = 'ADRIAN' AND apellidos = 'CLAROS BAUTISTA';
-- ADRIAN PAVI BETANCOURT -> Adrian Pavi Betancourt
UPDATE imcreati_datam.personas SET nombres = 'Adrian', apellidos = 'Pavi Betancourt' WHERE id_personas = 4 AND nombres = 'ADRIAN ' AND apellidos = 'PAVI BETANCOURT ';
-- ADRIAN CAMILO VARGAS DIAZ -> Adrian Camilo Vargas Diaz
UPDATE imcreati_datam.personas SET nombres = 'Adrian Camilo', apellidos = 'Vargas Diaz' WHERE id_personas = 5 AND nombres = 'ADRIAN CAMILO' AND apellidos = 'VARGAS DIAZ';
-- ADRIAN FELIPE GONZALES C. -> Adrian Felipe Gonzales C.
UPDATE imcreati_datam.personas SET nombres = 'Adrian Felipe', apellidos = 'Gonzales C.' WHERE id_personas = 6 AND nombres = 'ADRIAN FELIPE' AND apellidos = 'GONZALES C.';
-- AILEEN ANDREA MEJIA BUITRAGO -> Aileen Andrea Mejia Buitrago
UPDATE imcreati_datam.personas SET nombres = 'Aileen Andrea', apellidos = 'Mejia Buitrago' WHERE id_personas = 7 AND nombres = 'AILEEN ANDREA' AND apellidos = 'MEJIA BUITRAGO';
-- ALAN ALEXANDER SOSCUE ORTIZ -> Alan Alexander Soscue Ortiz
UPDATE imcreati_datam.personas SET nombres = 'Alan Alexander', apellidos = 'Soscue Ortiz' WHERE id_personas = 8 AND nombres = 'ALAN ALEXANDER' AND apellidos = 'SOSCUE ORTIZ';
-- ALAN DAVID CASTILLO GONZALIAS -> Alan David Castillo Gonzalias
UPDATE imcreati_datam.personas SET nombres = 'Alan David', apellidos = 'Castillo Gonzalias' WHERE id_personas = 10 AND nombres = 'ALAN DAVID' AND apellidos = 'CASTILLO GONZALIAS';
-- ALAN DAVID BELALCAZAR PORTILLA -> Alan David Belalcazar Portilla
UPDATE imcreati_datam.personas SET nombres = 'Alan David', apellidos = 'Belalcazar Portilla' WHERE id_personas = 9 AND nombres = 'ALAN DAVID' AND apellidos = 'BELALCAZAR PORTILLA';
-- ALAN EMMANUEL HERRERA MEDINA -> Alan Emmanuel Herrera Medina
UPDATE imcreati_datam.personas SET nombres = 'Alan Emmanuel', apellidos = 'Herrera Medina' WHERE id_personas = 11 AND nombres = 'ALAN EMMANUEL' AND apellidos = 'HERRERA MEDINA';
-- ALAN GABRIEL GONZALEZ CARABALI -> Alan Gabriel Gonzalez Carabali
UPDATE imcreati_datam.personas SET nombres = 'Alan Gabriel', apellidos = 'Gonzalez Carabali' WHERE id_personas = 12 AND nombres = 'ALAN GABRIEL' AND apellidos = 'GONZALEZ CARABALI';
-- ALAN MANUEL RUIZ ZAPATA -> Alan Manuel Ruiz Zapata
UPDATE imcreati_datam.personas SET nombres = 'Alan Manuel', apellidos = 'Ruiz Zapata' WHERE id_personas = 13 AND nombres = 'ALAN MANUEL' AND apellidos = 'RUIZ ZAPATA';
-- ALEJANDRA DIAZ MUÑOZ -> Alejandra Diaz Muñoz
UPDATE imcreati_datam.personas SET nombres = 'Alejandra', apellidos = 'Diaz Muñoz' WHERE id_personas = 14 AND nombres = 'ALEJANDRA' AND apellidos = 'DIAZ MUÑOZ';
-- ALEJANDRA MARTINEZ CASTRO -> Alejandra Martinez Castro
UPDATE imcreati_datam.personas SET nombres = 'Alejandra', apellidos = 'Martinez Castro' WHERE id_personas = 15 AND nombres = 'ALEJANDRA' AND apellidos = 'MARTINEZ CASTRO';
-- ALEJANDRA VILLANI GUASAQUILLO -> Alejandra Villani Guasaquillo
UPDATE imcreati_datam.personas SET nombres = 'Alejandra', apellidos = 'Villani Guasaquillo' WHERE id_personas = 16 AND nombres = 'ALEJANDRA ' AND apellidos = 'VILLANI GUASAQUILLO ';
-- ALEJANDRO OREJUELA USSA -> Alejandro Orejuela Ussa
UPDATE imcreati_datam.personas SET nombres = 'Alejandro', apellidos = 'Orejuela Ussa' WHERE id_personas = 18 AND nombres = 'ALEJANDRO' AND apellidos = 'OREJUELA USSA';
-- ALEJANDRO PALACIOS C. -> Alejandro Palacios C.
UPDATE imcreati_datam.personas SET nombres = 'Alejandro', apellidos = 'Palacios C.' WHERE id_personas = 19 AND nombres = 'ALEJANDRO' AND apellidos = 'PALACIOS C.';
-- ALEJANDRO LLANTEN REVELO -> Alejandro Llanten Revelo
UPDATE imcreati_datam.personas SET nombres = 'Alejandro', apellidos = 'Llanten Revelo' WHERE id_personas = 17 AND nombres = 'ALEJANDRO' AND apellidos = 'LLANTEN REVELO';
-- ALEJANDRO TORO CAMPO -> Alejandro Toro Campo
UPDATE imcreati_datam.personas SET nombres = 'Alejandro', apellidos = 'Toro Campo' WHERE id_personas = 20 AND nombres = 'ALEJANDRO ' AND apellidos = 'TORO CAMPO';
-- ALEX ALBERTO MOSQUERA LOBOA -> Alex Alberto Mosquera Loboa
UPDATE imcreati_datam.personas SET nombres = 'Alex Alberto', apellidos = 'Mosquera Loboa' WHERE id_personas = 21 AND nombres = 'ALEX ALBERTO' AND apellidos = 'MOSQUERA LOBOA';
-- ALEXA FERNANDA CARABALI PERDOMO -> Alexa Fernanda Carabali Perdomo
UPDATE imcreati_datam.personas SET nombres = 'Alexa Fernanda', apellidos = 'Carabali Perdomo' WHERE id_personas = 22 AND nombres = 'ALEXA FERNANDA' AND apellidos = 'CARABALI PERDOMO';
-- ALEXANDER ANGEL RAMIREZ -> Alexander Angel Ramirez
UPDATE imcreati_datam.personas SET nombres = 'Alexander', apellidos = 'Angel Ramirez' WHERE id_personas = 23 AND nombres = 'ALEXANDER ' AND apellidos = 'ANGEL RAMIREZ ';
-- ALEXCA DERMIRA ROMERO AVILES -> Alexca Dermira Romero Aviles
UPDATE imcreati_datam.personas SET nombres = 'Alexca Dermira', apellidos = 'Romero Aviles' WHERE id_personas = 24 AND nombres = 'ALEXCA DERMIRA ' AND apellidos = 'ROMERO AVILES ';
-- ALHAN SANTIAGO TENORIO RAMOS -> Alhan Santiago Tenorio Ramos
UPDATE imcreati_datam.personas SET nombres = 'Alhan Santiago', apellidos = 'Tenorio Ramos' WHERE id_personas = 25 AND nombres = 'ALHAN SANTIAGO' AND apellidos = 'TENORIO RAMOS';
-- ALICE  VIOLETA MUÑOZ  R. -> Alice Violeta Muñoz R.
UPDATE imcreati_datam.personas SET nombres = 'Alice Violeta', apellidos = 'Muñoz R.' WHERE id_personas = 26 AND nombres = 'ALICE  VIOLETA' AND apellidos = 'MUÑOZ  R.';
-- ALICE VALERIA CUETIA LOPEZ -> Alice Valeria Cuetia Lopez
UPDATE imcreati_datam.personas SET nombres = 'Alice Valeria', apellidos = 'Cuetia Lopez' WHERE id_personas = 27 AND nombres = 'ALICE VALERIA' AND apellidos = 'CUETIA LOPEZ';
-- ALINSON MICHELL TOMBE GUALICHE -> Alinson Michell Tombe Gualiche
UPDATE imcreati_datam.personas SET nombres = 'Alinson Michell', apellidos = 'Tombe Gualiche' WHERE id_personas = 28 AND nombres = 'ALINSON MICHELL' AND apellidos = 'TOMBE GUALICHE';
-- ALISON RAMIREZ ARANGO -> Alison Ramirez Arango
UPDATE imcreati_datam.personas SET nombres = 'Alison', apellidos = 'Ramirez Arango' WHERE id_personas = 29 AND nombres = 'ALISON' AND apellidos = 'RAMIREZ ARANGO';
-- ALISON GERARDIN BALANTA GIL -> Alison Gerardin Balanta Gil
UPDATE imcreati_datam.personas SET nombres = 'Alison Gerardin', apellidos = 'Balanta Gil' WHERE id_personas = 30 AND nombres = 'ALISON GERARDIN' AND apellidos = 'BALANTA GIL';
-- ALISON SOFIA PRIETO ORTIZ -> Alison Sofia Prieto Ortiz
UPDATE imcreati_datam.personas SET nombres = 'Alison Sofia', apellidos = 'Prieto Ortiz' WHERE id_personas = 31 AND nombres = 'ALISON SOFIA ' AND apellidos = 'PRIETO ORTIZ';
-- ALLAN DAVID CUBIDES LARGO -> Allan David Cubides Largo
UPDATE imcreati_datam.personas SET nombres = 'Allan David', apellidos = 'Cubides Largo' WHERE id_personas = 32 AND nombres = 'ALLAN DAVID ' AND apellidos = 'CUBIDES LARGO';
-- ALLAN FELIPE BETANCUR DIAZ -> Allan Felipe Betancur Diaz
UPDATE imcreati_datam.personas SET nombres = 'Allan Felipe', apellidos = 'Betancur Diaz' WHERE id_personas = 33 AND nombres = 'ALLAN FELIPE' AND apellidos = 'BETANCUR DIAZ';
-- ALVARO URIBE VELEZ -> Alvaro Uribe Velez
UPDATE imcreati_datam.personas SET nombres = 'Alvaro', apellidos = 'Uribe Velez' WHERE id_personas = 34 AND nombres = 'ALVARO' AND apellidos = 'URIBE VELEZ';
-- ANA CARABALI V. -> Ana Carabali V.
UPDATE imcreati_datam.personas SET nombres = 'Ana', apellidos = 'Carabali V.' WHERE id_personas = 35 AND nombres = 'ANA' AND apellidos = 'CARABALI V.';
-- ANA CRISTINA BOLAÑOS PALACIOS -> Ana Cristina Bolaños Palacios
UPDATE imcreati_datam.personas SET nombres = 'Ana Cristina', apellidos = 'Bolaños Palacios' WHERE id_personas = 36 AND nombres = 'ANA CRISTINA' AND apellidos = 'BOLAÑOS PALACIOS';
-- ANA ISABEL LEIRA ONEDA -> Ana Isabel Leira Oneda
UPDATE imcreati_datam.personas SET nombres = 'Ana Isabel', apellidos = 'Leira Oneda' WHERE id_personas = 37 AND nombres = 'ANA ISABEL ' AND apellidos = 'LEIRA ONEDA';
-- ANA MARIA REYES CHAMIZAS -> Ana Maria Reyes Chamizas
UPDATE imcreati_datam.personas SET nombres = 'Ana Maria', apellidos = 'Reyes Chamizas' WHERE id_personas = 38 AND nombres = 'ANA MARIA' AND apellidos = 'REYES CHAMIZAS';
-- ANA MARIA LEDEZMA LARRAHONDO -> Ana Maria Ledezma Larrahondo
UPDATE imcreati_datam.personas SET nombres = 'Ana Maria', apellidos = 'Ledezma Larrahondo' WHERE id_personas = 39 AND nombres = 'ANA MARIA ' AND apellidos = 'LEDEZMA LARRAHONDO';
-- ANA SALOME VANEGAS ARANGO -> Ana Salome Vanegas Arango
UPDATE imcreati_datam.personas SET nombres = 'Ana Salome', apellidos = 'Vanegas Arango' WHERE id_personas = 40 AND nombres = 'ANA SALOME' AND apellidos = 'VANEGAS ARANGO';
-- ANA SOFIA RIVERA CICLOS -> Ana Sofia Rivera Ciclos
UPDATE imcreati_datam.personas SET nombres = 'Ana Sofia', apellidos = 'Rivera Ciclos' WHERE id_personas = 47 AND nombres = 'ANA SOFIA' AND apellidos = 'RIVERA CICLOS';
-- ANA SOFIA MORENO VERA -> Ana Sofia Moreno Vera
UPDATE imcreati_datam.personas SET nombres = 'Ana Sofia', apellidos = 'Moreno Vera' WHERE id_personas = 48 AND nombres = 'ANA SOFIA' AND apellidos = 'MORENO VERA';
-- ANA SOFIA VARGAS OSPINA -> Ana Sofia Vargas Ospina
UPDATE imcreati_datam.personas SET nombres = 'Ana Sofia', apellidos = 'Vargas Ospina' WHERE id_personas = 41 AND nombres = 'ANA SOFIA' AND apellidos = 'VARGAS OSPINA';
-- ANA SOFIA ASOS GUAZA -> Ana Sofia Asos Guaza
UPDATE imcreati_datam.personas SET nombres = 'Ana Sofia', apellidos = 'Asos Guaza' WHERE id_personas = 42 AND nombres = 'ANA SOFIA' AND apellidos = 'ASOS GUAZA';
-- ANA SOFIA MONSALVE ASTUDILLO -> Ana Sofia Monsalve Astudillo
UPDATE imcreati_datam.personas SET nombres = 'Ana Sofia', apellidos = 'Monsalve Astudillo' WHERE id_personas = 43 AND nombres = 'ANA SOFIA' AND apellidos = 'MONSALVE ASTUDILLO';
-- ANA SOFIA GOMEZ REBOLLEDO -> Ana Sofia Gomez Rebolledo
UPDATE imcreati_datam.personas SET nombres = 'Ana Sofia', apellidos = 'Gomez Rebolledo' WHERE id_personas = 44 AND nombres = 'ANA SOFIA' AND apellidos = 'GOMEZ REBOLLEDO';
-- ANA SOFIA GOMES VALLEJO -> Ana Sofia Gomes Vallejo
UPDATE imcreati_datam.personas SET nombres = 'Ana Sofia', apellidos = 'Gomes Vallejo' WHERE id_personas = 45 AND nombres = 'ANA SOFIA' AND apellidos = 'GOMES VALLEJO';
-- ANA SOFIA CASTIBLANCO LOPEZ -> Ana Sofia Castiblanco Lopez
UPDATE imcreati_datam.personas SET nombres = 'Ana Sofia', apellidos = 'Castiblanco Lopez' WHERE id_personas = 46 AND nombres = 'ANA SOFIA' AND apellidos = 'CASTIBLANCO LOPEZ';
-- ANA SOFIA ARBOLEDA BOLAÃ‘OS -> Ana Sofia Arboleda Bolaños
UPDATE imcreati_datam.personas SET nombres = 'Ana Sofia', apellidos = 'Arboleda Bolaños' WHERE id_personas = 49 AND nombres = 'ANA SOFIA ' AND apellidos = 'ARBOLEDA BOLAÃ‘OS ';
-- ANA SOFIA HENAO BONILLA -> Ana Sofia Henao Bonilla
UPDATE imcreati_datam.personas SET nombres = 'Ana Sofia', apellidos = 'Henao Bonilla' WHERE id_personas = 50 AND nombres = 'ANA SOFIA ' AND apellidos = 'HENAO BONILLA ';
-- ANDERSON SANTIAGO SERRATO VELSQUEZ -> Anderson Santiago Serrato Velsquez
UPDATE imcreati_datam.personas SET nombres = 'Anderson Santiago', apellidos = 'Serrato Velsquez' WHERE id_personas = 51 AND nombres = 'ANDERSON SANTIAGO' AND apellidos = 'SERRATO VELSQUEZ';
-- ANDRES VILLAMIL QUINTANA -> Andres Villamil Quintana
UPDATE imcreati_datam.personas SET nombres = 'Andres', apellidos = 'Villamil Quintana' WHERE id_personas = 52 AND nombres = 'ANDRES' AND apellidos = 'VILLAMIL QUINTANA';
-- ANDRES ALEJANDRO ARTEAGA TRUJILLO -> Andres Alejandro Arteaga Trujillo
UPDATE imcreati_datam.personas SET nombres = 'Andres Alejandro', apellidos = 'Arteaga Trujillo' WHERE id_personas = 53 AND nombres = 'ANDRES ALEJANDRO' AND apellidos = 'ARTEAGA TRUJILLO';
-- ANDRES CAMILO CASTRO SARRIA -> Andres Camilo Castro Sarria
UPDATE imcreati_datam.personas SET nombres = 'Andres Camilo', apellidos = 'Castro Sarria' WHERE id_personas = 54 AND nombres = 'ANDRES CAMILO' AND apellidos = 'CASTRO SARRIA';
-- ANDRES FELIPE BOLAÑOS PALACIOS -> Andres Felipe Bolaños Palacios
UPDATE imcreati_datam.personas SET nombres = 'Andres Felipe', apellidos = 'Bolaños Palacios' WHERE id_personas = 61 AND nombres = 'ANDRES FELIPE' AND apellidos = 'BOLAÑOS PALACIOS';
-- ANDRES FELIPE BOLAÑOS -> Andres Felipe Bolaños
UPDATE imcreati_datam.personas SET nombres = 'Andres Felipe', apellidos = 'Bolaños' WHERE id_personas = 60 AND nombres = 'ANDRES FELIPE' AND apellidos = 'BOLAÑOS';
-- ANDRES FELIPE BAUTISTA GONZALES -> Andres Felipe Bautista Gonzales
UPDATE imcreati_datam.personas SET nombres = 'Andres Felipe', apellidos = 'Bautista Gonzales' WHERE id_personas = 56 AND nombres = 'ANDRES FELIPE' AND apellidos = 'BAUTISTA GONZALES';
-- ANDRES FELIPE GIL -> Andres Felipe Gil
UPDATE imcreati_datam.personas SET nombres = 'Andres Felipe', apellidos = 'Gil' WHERE id_personas = 55 AND nombres = 'ANDRES FELIPE' AND apellidos = 'GIL';
-- ANDRES FELIPE VELAZCO URREGO -> Andres Felipe Velazco Urrego
UPDATE imcreati_datam.personas SET nombres = 'Andres Felipe', apellidos = 'Velazco Urrego' WHERE id_personas = 57 AND nombres = 'ANDRES FELIPE' AND apellidos = 'VELAZCO URREGO';
-- ANDRES FELIPE PAZ BEDOYA -> Andres Felipe Paz Bedoya
UPDATE imcreati_datam.personas SET nombres = 'Andres Felipe', apellidos = 'Paz Bedoya' WHERE id_personas = 58 AND nombres = 'ANDRES FELIPE' AND apellidos = 'PAZ BEDOYA';
-- ANDRES FELIPE ROJAS BENAVIDEZ -> Andres Felipe Rojas Benavidez
UPDATE imcreati_datam.personas SET nombres = 'Andres Felipe', apellidos = 'Rojas Benavidez' WHERE id_personas = 59 AND nombres = 'ANDRES FELIPE' AND apellidos = 'ROJAS BENAVIDEZ';
-- ANDRES FELIPE MURCIA RAMOS -> Andres Felipe Murcia Ramos
UPDATE imcreati_datam.personas SET nombres = 'Andres Felipe', apellidos = 'Murcia Ramos' WHERE id_personas = 62 AND nombres = 'ANDRES FELIPE ' AND apellidos = 'MURCIA RAMOS';
-- ANDRES GERONIMO DAZA MONTILLA -> Andres Geronimo Daza Montilla
UPDATE imcreati_datam.personas SET nombres = 'Andres Geronimo', apellidos = 'Daza Montilla' WHERE id_personas = 63 AND nombres = 'ANDRES GERONIMO' AND apellidos = 'DAZA MONTILLA ';
-- ANDRES ISAAC PRADO FIGUEROA -> Andres Isaac Prado Figueroa
UPDATE imcreati_datam.personas SET nombres = 'Andres Isaac', apellidos = 'Prado Figueroa' WHERE id_personas = 64 AND nombres = 'ANDRES ISAAC' AND apellidos = 'PRADO FIGUEROA';
-- ANDRES JOSE LEMUS AVENDAÃƑÂƑÃ‚Â‘O -> Andres Jose Lemus Avendaño
UPDATE imcreati_datam.personas SET nombres = 'Andres Jose', apellidos = 'Lemus Avendaño' WHERE id_personas = 65 AND nombres = 'ANDRES JOSE' AND apellidos = 'LEMUS AVENDAÃƑÂƑÃ‚Â‘O';
-- ANDREY CUMBAL -> Andrey Cumbal
UPDATE imcreati_datam.personas SET nombres = 'Andrey', apellidos = 'Cumbal' WHERE id_personas = 66 AND nombres = 'ANDREY ' AND apellidos = 'CUMBAL ';
-- ANDRY PALTA COLLAZOS -> Andry Palta Collazos
UPDATE imcreati_datam.personas SET nombres = 'Andry', apellidos = 'Palta Collazos' WHERE id_personas = 67 AND nombres = 'ANDRY' AND apellidos = 'PALTA COLLAZOS';
-- ANGEL ANDRES FORY GOMEZ -> Angel Andres Fory Gomez
UPDATE imcreati_datam.personas SET nombres = 'Angel Andres', apellidos = 'Fory Gomez' WHERE id_personas = 68 AND nombres = 'ANGEL ANDRES ' AND apellidos = 'FORY GOMEZ ';
-- ÁNGEL DANIELA ESTRAD LÓPEZ LUCUMI -> Ángel Daniela Estrad López Lucumi
UPDATE imcreati_datam.personas SET nombres = 'Ángel Daniela Estrad', apellidos = 'López Lucumi' WHERE id_personas = 69 AND nombres = 'ÁNGEL DANIELA ESTRAD' AND apellidos = 'LÓPEZ LUCUMI';
-- ANGEL EMILIO AMU SALAZAR -> Angel Emilio Amu Salazar
UPDATE imcreati_datam.personas SET nombres = 'Angel Emilio', apellidos = 'Amu Salazar' WHERE id_personas = 70 AND nombres = 'ANGEL EMILIO ' AND apellidos = 'AMU SALAZAR';
-- ANGELA MARIA CASTILLO -> Angela Maria Castillo
UPDATE imcreati_datam.personas SET nombres = 'Angela Maria', apellidos = 'Castillo' WHERE id_personas = 71 AND nombres = 'ANGELA MARIA ' AND apellidos = 'CASTILLO';
-- ANGELICA VARGAS -> Angelica Vargas
UPDATE imcreati_datam.personas SET nombres = 'Angelica', apellidos = 'Vargas' WHERE id_personas = 72 AND nombres = 'ANGELICA' AND apellidos = 'VARGAS';
-- ANGELICA TORO MARTINEZ -> Angelica Toro Martinez
UPDATE imcreati_datam.personas SET nombres = 'Angelica', apellidos = 'Toro Martinez' WHERE id_personas = 73 AND nombres = 'ANGELICA ' AND apellidos = 'TORO MARTINEZ';
-- ANGELICA VELASQUEZ PALACIOS -> Angelica Velasquez Palacios
UPDATE imcreati_datam.personas SET nombres = 'Angelica', apellidos = 'Velasquez Palacios' WHERE id_personas = 74 AND nombres = 'ANGELICA ' AND apellidos = 'VELASQUEZ PALACIOS ';
-- ANGELICA JULIANA ZUÃ‘IGA MORANO -> Angelica Juliana Zuñiga Morano
UPDATE imcreati_datam.personas SET nombres = 'Angelica Juliana', apellidos = 'Zuñiga Morano' WHERE id_personas = 75 AND nombres = 'ANGELICA JULIANA' AND apellidos = 'ZUÃ‘IGA MORANO';
-- ANGELICA LIZETH MARTINEZ TORO -> Angelica Lizeth Martinez Toro
UPDATE imcreati_datam.personas SET nombres = 'Angelica Lizeth', apellidos = 'Martinez Toro' WHERE id_personas = 76 AND nombres = 'ANGELICA LIZETH ' AND apellidos = 'MARTINEZ TORO';
-- ANGELY ANIELA MERA CASTILLO -> Angely Aniela Mera Castillo
UPDATE imcreati_datam.personas SET nombres = 'Angely Aniela', apellidos = 'Mera Castillo' WHERE id_personas = 77 AND nombres = 'ANGELY ANIELA' AND apellidos = 'MERA CASTILLO';
-- ANGIE DANIELA ESTRADA -> Angie Daniela Estrada
UPDATE imcreati_datam.personas SET nombres = 'Angie Daniela', apellidos = 'Estrada' WHERE id_personas = 78 AND nombres = 'ANGIE DANIELA' AND apellidos = 'ESTRADA';
-- ANGIE MARCELA GOMEZ VARONA -> Angie Marcela Gomez Varona
UPDATE imcreati_datam.personas SET nombres = 'Angie Marcela', apellidos = 'Gomez Varona' WHERE id_personas = 79 AND nombres = 'ANGIE MARCELA' AND apellidos = 'GOMEZ VARONA';
-- ANGIE MISHELL OSPINA LEGUIZAMON -> Angie Mishell Ospina Leguizamon
UPDATE imcreati_datam.personas SET nombres = 'Angie Mishell', apellidos = 'Ospina Leguizamon' WHERE id_personas = 80 AND nombres = 'ANGIE MISHELL' AND apellidos = 'OSPINA LEGUIZAMON';
-- ANGIE TATIANA VERA ALVAREZ -> Angie Tatiana Vera Alvarez
UPDATE imcreati_datam.personas SET nombres = 'Angie Tatiana', apellidos = 'Vera Alvarez' WHERE id_personas = 81 AND nombres = 'ANGIE TATIANA' AND apellidos = 'VERA ALVAREZ ';
-- ANGIE VANESSA PRECIADO ORTIZ -> Angie Vanessa Preciado Ortiz
UPDATE imcreati_datam.personas SET nombres = 'Angie Vanessa', apellidos = 'Preciado Ortiz' WHERE id_personas = 82 AND nombres = 'ANGIE VANESSA' AND apellidos = 'PRECIADO ORTIZ';
-- ANGY GIMENA ZAPATA SAUCEDO -> Angy Gimena Zapata Saucedo
UPDATE imcreati_datam.personas SET nombres = 'Angy Gimena', apellidos = 'Zapata Saucedo' WHERE id_personas = 83 AND nombres = 'ANGY GIMENA' AND apellidos = 'ZAPATA SAUCEDO';
-- ANNI LUCIANA MORA ALVEAR -> Anni Luciana Mora Alvear
UPDATE imcreati_datam.personas SET nombres = 'Anni Luciana', apellidos = 'Mora Alvear' WHERE id_personas = 84 AND nombres = 'ANNI LUCIANA' AND apellidos = 'MORA ALVEAR';
-- ANNIE LORENA CALIX HOLGUIN -> Annie Lorena Calix Holguin
UPDATE imcreati_datam.personas SET nombres = 'Annie Lorena', apellidos = 'Calix Holguin' WHERE id_personas = 85 AND nombres = 'ANNIE LORENA' AND apellidos = 'CALIX HOLGUIN';
-- ANNIE LUCIA ESCOBAR RUIZ -> Annie Lucia Escobar Ruiz
UPDATE imcreati_datam.personas SET nombres = 'Annie Lucia', apellidos = 'Escobar Ruiz' WHERE id_personas = 86 AND nombres = 'ANNIE LUCIA' AND apellidos = 'ESCOBAR RUIZ';
-- ANNIE NAOMI OSORIO LOPEZ -> Annie Naomi Osorio Lopez
UPDATE imcreati_datam.personas SET nombres = 'Annie Naomi', apellidos = 'Osorio Lopez' WHERE id_personas = 87 AND nombres = 'ANNIE NAOMI ' AND apellidos = 'OSORIO LOPEZ ';
-- ANTHONY DIAZ PEREZ -> Anthony Diaz Perez
UPDATE imcreati_datam.personas SET nombres = 'Anthony', apellidos = 'Diaz Perez' WHERE id_personas = 88 AND nombres = 'ANTHONY' AND apellidos = 'DIAZ PEREZ';
-- ANTHONY LEON RIVERA VALENCIA -> Anthony Leon Rivera Valencia
UPDATE imcreati_datam.personas SET nombres = 'Anthony Leon', apellidos = 'Rivera Valencia' WHERE id_personas = 89 AND nombres = 'ANTHONY LEON' AND apellidos = 'RIVERA VALENCIA ';
-- ANTONELLA GOMEZ RIAZCOS -> Antonella Gomez Riazcos
UPDATE imcreati_datam.personas SET nombres = 'Antonella', apellidos = 'Gomez Riazcos' WHERE id_personas = 90 AND nombres = 'ANTONELLA' AND apellidos = 'GOMEZ RIAZCOS';
-- ANTONY SANTIAGO MASCOBETTO C. -> Antony Santiago Mascobetto C.
UPDATE imcreati_datam.personas SET nombres = 'Antony Santiago', apellidos = 'Mascobetto C.' WHERE id_personas = 91 AND nombres = 'ANTONY SANTIAGO' AND apellidos = 'MASCOBETTO C.';
-- ANYELI SIRLAY MUÑOZ ANGULO -> Anyeli Sirlay Muñoz Angulo
UPDATE imcreati_datam.personas SET nombres = 'Anyeli Sirlay', apellidos = 'Muñoz Angulo' WHERE id_personas = 92 AND nombres = 'ANYELI SIRLAY' AND apellidos = 'MUÑOZ ANGULO';
-- ANYI KATERINE ORTEGA URBANO -> Anyi Katerine Ortega Urbano
UPDATE imcreati_datam.personas SET nombres = 'Anyi Katerine', apellidos = 'Ortega Urbano' WHERE id_personas = 93 AND nombres = 'ANYI KATERINE' AND apellidos = 'ORTEGA URBANO';
-- ARIADNA ROJAS CHECA -> Ariadna Rojas Checa
UPDATE imcreati_datam.personas SET nombres = 'Ariadna', apellidos = 'Rojas Checa' WHERE id_personas = 94 AND nombres = 'ARIADNA' AND apellidos = 'ROJAS CHECA';
-- ARIANA ISABELA MARTINEZ ADRADA -> Ariana Isabela Martinez Adrada
UPDATE imcreati_datam.personas SET nombres = 'Ariana Isabela', apellidos = 'Martinez Adrada' WHERE id_personas = 95 AND nombres = 'ARIANA ISABELA' AND apellidos = 'MARTINEZ ADRADA';
-- ARIANA VALENTINA GUZMAN ARIAS -> Ariana Valentina Guzman Arias
UPDATE imcreati_datam.personas SET nombres = 'Ariana Valentina', apellidos = 'Guzman Arias' WHERE id_personas = 96 AND nombres = 'ARIANA VALENTINA' AND apellidos = 'GUZMAN ARIAS';
-- ASHLEY GINETH SAENZ GUERRA -> Ashley Gineth Saenz Guerra
UPDATE imcreati_datam.personas SET nombres = 'Ashley Gineth', apellidos = 'Saenz Guerra' WHERE id_personas = 97 AND nombres = 'ASHLEY GINETH' AND apellidos = 'SAENZ GUERRA ';
-- ASHLEY YANIRA MUESES AREVALO -> Ashley Yanira Mueses Arevalo
UPDATE imcreati_datam.personas SET nombres = 'Ashley Yanira', apellidos = 'Mueses Arevalo' WHERE id_personas = 98 AND nombres = 'ASHLEY YANIRA' AND apellidos = 'MUESES AREVALO';
-- ASHLY MARCELA MINA PALACIOS -> Ashly Marcela Mina Palacios
UPDATE imcreati_datam.personas SET nombres = 'Ashly Marcela', apellidos = 'Mina Palacios' WHERE id_personas = 99 AND nombres = 'ASHLY MARCELA' AND apellidos = 'MINA PALACIOS';
-- ASHLY NICOLE MORALES REALPE -> Ashly Nicole Morales Realpe
UPDATE imcreati_datam.personas SET nombres = 'Ashly Nicole', apellidos = 'Morales Realpe' WHERE id_personas = 100 AND nombres = 'ASHLY NICOLE ' AND apellidos = 'MORALES REALPE';
-- ASHLY YANIRA MUESES AREVALO -> Ashly Yanira Mueses Arevalo
UPDATE imcreati_datam.personas SET nombres = 'Ashly Yanira', apellidos = 'Mueses Arevalo' WHERE id_personas = 101 AND nombres = 'ASHLY YANIRA' AND apellidos = 'MUESES AREVALO';
-- ASLY FERNANDA BURBANO -> Asly Fernanda Burbano
UPDATE imcreati_datam.personas SET nombres = 'Asly Fernanda', apellidos = 'Burbano' WHERE id_personas = 102 AND nombres = 'ASLY FERNANDA' AND apellidos = 'BURBANO';
-- AXEL VASQUEZ GONZALEZ -> Axel Vasquez Gonzalez
UPDATE imcreati_datam.personas SET nombres = 'Axel', apellidos = 'Vasquez Gonzalez' WHERE id_personas = 103 AND nombres = 'AXEL' AND apellidos = 'VASQUEZ GONZALEZ';
-- AXEL DAVID ALVAREZ LARROHONDO -> Axel David Alvarez Larrohondo
UPDATE imcreati_datam.personas SET nombres = 'Axel David', apellidos = 'Alvarez Larrohondo' WHERE id_personas = 104 AND nombres = 'AXEL DAVID' AND apellidos = 'ALVAREZ LARROHONDO';
-- AYLEEN NICOLK CIFUENTES -> Ayleen Nicolk Cifuentes
UPDATE imcreati_datam.personas SET nombres = 'Ayleen Nicolk', apellidos = 'Cifuentes' WHERE id_personas = 105 AND nombres = 'AYLEEN NICOLK ' AND apellidos = 'CIFUENTES';
-- AYLEEN TALIANA CHAMIZO GONZALES -> Ayleen Taliana Chamizo Gonzales
UPDATE imcreati_datam.personas SET nombres = 'Ayleen Taliana', apellidos = 'Chamizo Gonzales' WHERE id_personas = 106 AND nombres = 'AYLEEN TALIANA' AND apellidos = 'CHAMIZO GONZALES';
-- AYLIN MICHAEL HERNANDEZ CAMPO -> Aylin Michael Hernandez Campo
UPDATE imcreati_datam.personas SET nombres = 'Aylin Michael', apellidos = 'Hernandez Campo' WHERE id_personas = 107 AND nombres = 'AYLIN MICHAEL' AND apellidos = 'HERNANDEZ CAMPO';
-- AYLIN SAMANTHA BARRERA MORA -> Aylin Samantha Barrera Mora
UPDATE imcreati_datam.personas SET nombres = 'Aylin Samantha', apellidos = 'Barrera Mora' WHERE id_personas = 108 AND nombres = 'AYLIN SAMANTHA ' AND apellidos = 'BARRERA MORA ';
-- BAKER DANIEL ADRIAN PEREZ CORDOBA -> Baker Daniel Adrian Perez Cordoba
UPDATE imcreati_datam.personas SET nombres = 'Baker Daniel Adrian', apellidos = 'Perez Cordoba' WHERE id_personas = 109 AND nombres = 'BAKER DANIEL ADRIAN' AND apellidos = 'PEREZ CORDOBA';
-- BERLAY ALEJANDRO NAZARIT HURTADO -> Berlay Alejandro Nazarit Hurtado
UPDATE imcreati_datam.personas SET nombres = 'Berlay Alejandro', apellidos = 'Nazarit Hurtado' WHERE id_personas = 110 AND nombres = 'BERLAY ALEJANDRO' AND apellidos = 'NAZARIT HURTADO';
-- BIBIANA XIMENA PINZON MUÑOZ -> Bibiana Ximena Pinzon Muñoz
UPDATE imcreati_datam.personas SET nombres = 'Bibiana Ximena', apellidos = 'Pinzon Muñoz' WHERE id_personas = 111 AND nombres = 'BIBIANA XIMENA' AND apellidos = 'PINZON MUÑOZ';
-- BOHORQUEZ SANTANA ALISON SOFIA -> Bohorquez Santana Alison Sofia
UPDATE imcreati_datam.personas SET nombres = 'Bohorquez Santana', apellidos = 'Alison Sofia' WHERE id_personas = 112 AND nombres = 'BOHORQUEZ SANTANA' AND apellidos = 'ALISON SOFIA';
-- BOHORQUEZ SANTANA EDINSON YESID -> Bohorquez Santana Edinson Yesid
UPDATE imcreati_datam.personas SET nombres = 'Bohorquez Santana', apellidos = 'Edinson Yesid' WHERE id_personas = 113 AND nombres = 'BOHORQUEZ SANTANA' AND apellidos = 'EDINSON YESID';
-- BOWIE JOEL ROSERO P. -> Bowie Joel Rosero P.
UPDATE imcreati_datam.personas SET nombres = 'Bowie Joel', apellidos = 'Rosero P.' WHERE id_personas = 114 AND nombres = 'BOWIE JOEL' AND apellidos = 'ROSERO P.';
-- BOWIE JOEL ROSERO PRECIADO -> Bowie Joel Rosero Preciado
UPDATE imcreati_datam.personas SET nombres = 'Bowie Joel', apellidos = 'Rosero Preciado' WHERE id_personas = 115 AND nombres = 'BOWIE JOEL' AND apellidos = 'ROSERO PRECIADO';
-- BRAYAN UL CONDA -> Brayan Ul Conda
UPDATE imcreati_datam.personas SET nombres = 'Brayan', apellidos = 'Ul Conda' WHERE id_personas = 116 AND nombres = 'BRAYAN' AND apellidos = 'UL CONDA';
-- BRAYAN ALEXANDER COSSIO SARRAZOLA -> Brayan Alexander Cossio Sarrazola
UPDATE imcreati_datam.personas SET nombres = 'Brayan Alexander', apellidos = 'Cossio Sarrazola' WHERE id_personas = 117 AND nombres = 'BRAYAN ALEXANDER' AND apellidos = 'COSSIO SARRAZOLA';
-- BRAYAN ORLANDO DIZU GIRALDO -> Brayan Orlando Dizu Giraldo
UPDATE imcreati_datam.personas SET nombres = 'Brayan Orlando', apellidos = 'Dizu Giraldo' WHERE id_personas = 118 AND nombres = 'BRAYAN ORLANDO' AND apellidos = 'DIZU GIRALDO';
-- BRAYAN TOMAS RUALES BUELVAS -> Brayan Tomas Ruales Buelvas
UPDATE imcreati_datam.personas SET nombres = 'Brayan Tomas', apellidos = 'Ruales Buelvas' WHERE id_personas = 119 AND nombres = 'BRAYAN TOMAS ' AND apellidos = 'RUALES BUELVAS ';
-- BREHYNNER JOSE MONTALVO SALAS -> Brehynner Jose Montalvo Salas
UPDATE imcreati_datam.personas SET nombres = 'Brehynner Jose', apellidos = 'Montalvo Salas' WHERE id_personas = 120 AND nombres = 'BREHYNNER JOSE' AND apellidos = 'MONTALVO SALAS';
-- BRIHANNA DEL MAR SUNS TORRES -> Brihanna del Mar Suns Torres
UPDATE imcreati_datam.personas SET nombres = 'Brihanna del Mar', apellidos = 'Suns Torres' WHERE id_personas = 121 AND nombres = 'BRIHANNA DEL MAR ' AND apellidos = 'SUNS TORRES ';
-- BRILLYD ALEJANDRA LOAIZA COLLAZOS -> Brillyd Alejandra Loaiza Collazos
UPDATE imcreati_datam.personas SET nombres = 'Brillyd Alejandra', apellidos = 'Loaiza Collazos' WHERE id_personas = 122 AND nombres = 'BRILLYD ALEJANDRA' AND apellidos = 'LOAIZA COLLAZOS';
-- BRIYETTE JHOANA VALENCIA BOLAÑOS -> Briyette Jhoana Valencia Bolaños
UPDATE imcreati_datam.personas SET nombres = 'Briyette Jhoana', apellidos = 'Valencia Bolaños' WHERE id_personas = 123 AND nombres = 'BRIYETTE JHOANA' AND apellidos = 'VALENCIA BOLAÑOS';
-- BRYAN JAVIER ORTIZ GARCIA -> Bryan Javier Ortiz Garcia
UPDATE imcreati_datam.personas SET nombres = 'Bryan Javier', apellidos = 'Ortiz Garcia' WHERE id_personas = 124 AND nombres = 'BRYAN JAVIER ' AND apellidos = 'ORTIZ GARCIA ';
-- CALEB BUENO CARDONA -> Caleb Bueno Cardona
UPDATE imcreati_datam.personas SET nombres = 'Caleb', apellidos = 'Bueno Cardona' WHERE id_personas = 125 AND nombres = 'CALEB ' AND apellidos = 'BUENO CARDONA ';
-- CALEB EDUARDO GUTIERREZ RODRIGUEZ -> Caleb Eduardo Gutierrez Rodriguez
UPDATE imcreati_datam.personas SET nombres = 'Caleb Eduardo', apellidos = 'Gutierrez Rodriguez' WHERE id_personas = 126 AND nombres = 'CALEB EDUARDO' AND apellidos = 'GUTIERREZ RODRIGUEZ';
-- CAMILA CORTES ESCOBAR -> Camila Cortes Escobar
UPDATE imcreati_datam.personas SET nombres = 'Camila', apellidos = 'Cortes Escobar' WHERE id_personas = 127 AND nombres = 'CAMILA' AND apellidos = 'CORTES ESCOBAR';
-- CAMILA ANDREA ANGULO PEREZ -> Camila Andrea Angulo Perez
UPDATE imcreati_datam.personas SET nombres = 'Camila Andrea', apellidos = 'Angulo Perez' WHERE id_personas = 128 AND nombres = 'CAMILA ANDREA' AND apellidos = 'ANGULO PEREZ';
-- CAMILA ANDREINA ALVAREZ SANCHEZ -> Camila Andreina Alvarez Sanchez
UPDATE imcreati_datam.personas SET nombres = 'Camila Andreina', apellidos = 'Alvarez Sanchez' WHERE id_personas = 129 AND nombres = 'CAMILA ANDREINA' AND apellidos = 'ALVAREZ SANCHEZ ';
-- CAMILO ANDRES LOPEZ DIAZ -> Camilo Andres Lopez Diaz
UPDATE imcreati_datam.personas SET nombres = 'Camilo Andres', apellidos = 'Lopez Diaz' WHERE id_personas = 130 AND nombres = 'CAMILO ANDRES' AND apellidos = 'LOPEZ DIAZ';
-- CAMILO ANDRES MARTINEZ SARRIA -> Camilo Andres Martinez Sarria
UPDATE imcreati_datam.personas SET nombres = 'Camilo Andres', apellidos = 'Martinez Sarria' WHERE id_personas = 131 AND nombres = 'CAMILO ANDRES' AND apellidos = 'MARTINEZ SARRIA';
-- CAMILO STIK MELO CARVAJAL -> Camilo Stik Melo Carvajal
UPDATE imcreati_datam.personas SET nombres = 'Camilo Stik', apellidos = 'Melo Carvajal' WHERE id_personas = 132 AND nombres = 'CAMILO STIK' AND apellidos = 'MELO CARVAJAL';
-- CANAMEJOY NARVAEZ TOMAS ALEJANDRO -> Canamejoy Narvaez Tomas Alejandro
UPDATE imcreati_datam.personas SET nombres = 'Canamejoy Narvaez', apellidos = 'Tomas Alejandro' WHERE id_personas = 133 AND nombres = 'CANAMEJOY NARVAEZ' AND apellidos = 'TOMAS ALEJANDRO';
-- CAREN DANIELA YULE YULE -> Caren Daniela Yule Yule
UPDATE imcreati_datam.personas SET nombres = 'Caren Daniela', apellidos = 'Yule Yule' WHERE id_personas = 134 AND nombres = 'CAREN DANIELA' AND apellidos = 'YULE YULE';
-- CARLA SOPHIA MUÑOZ JIMENES -> Carla Sophia Muñoz Jimenes
UPDATE imcreati_datam.personas SET nombres = 'Carla Sophia', apellidos = 'Muñoz Jimenes' WHERE id_personas = 135 AND nombres = 'CARLA SOPHIA' AND apellidos = 'MUÑOZ JIMENES';
-- CARLOS ANDRES FISCAL ROJAS -> Carlos Andres Fiscal Rojas
UPDATE imcreati_datam.personas SET nombres = 'Carlos Andres', apellidos = 'Fiscal Rojas' WHERE id_personas = 136 AND nombres = 'CARLOS ANDRES ' AND apellidos = 'FISCAL ROJAS';
-- CARLOS DANIEL MACHADO ALZATE -> Carlos Daniel Machado Alzate
UPDATE imcreati_datam.personas SET nombres = 'Carlos Daniel', apellidos = 'Machado Alzate' WHERE id_personas = 137 AND nombres = 'CARLOS DANIEL' AND apellidos = 'MACHADO ALZATE';
-- CARLOS DAVID GONZALES -> Carlos David Gonzales
UPDATE imcreati_datam.personas SET nombres = 'Carlos David', apellidos = 'Gonzales' WHERE id_personas = 138 AND nombres = 'CARLOS DAVID' AND apellidos = 'GONZALES';
-- CARLOS ESTEBAN TORRES PINEDA -> Carlos Esteban Torres Pineda
UPDATE imcreati_datam.personas SET nombres = 'Carlos Esteban', apellidos = 'Torres Pineda' WHERE id_personas = 139 AND nombres = 'CARLOS ESTEBAN' AND apellidos = 'TORRES PINEDA';
-- CARLOS GERMAN GAMBA PALTA -> Carlos German Gamba Palta
UPDATE imcreati_datam.personas SET nombres = 'Carlos German', apellidos = 'Gamba Palta' WHERE id_personas = 140 AND nombres = 'CARLOS GERMAN ' AND apellidos = 'GAMBA PALTA';
-- CARLOS HERNAN RODALLEGA -> Carlos Hernan Rodallega
UPDATE imcreati_datam.personas SET nombres = 'Carlos Hernan', apellidos = 'Rodallega' WHERE id_personas = 141 AND nombres = 'CARLOS HERNAN' AND apellidos = 'RODALLEGA';
-- CARMEN C. ZAPATA MINA -> Carmen C. Zapata Mina
UPDATE imcreati_datam.personas SET nombres = 'Carmen C.', apellidos = 'Zapata Mina' WHERE id_personas = 142 AND nombres = 'CARMEN C.' AND apellidos = 'ZAPATA MINA';
-- CARMEN T CAJIAO R. -> Carmen T Cajiao R.
UPDATE imcreati_datam.personas SET nombres = 'Carmen T', apellidos = 'Cajiao R.' WHERE id_personas = 143 AND nombres = 'CARMEN T' AND apellidos = 'CAJIAO R.';
-- CAROL ANDREA GONZALES CAVICHE -> Carol Andrea Gonzales Caviche
UPDATE imcreati_datam.personas SET nombres = 'Carol Andrea', apellidos = 'Gonzales Caviche' WHERE id_personas = 144 AND nombres = 'CAROL ANDREA' AND apellidos = 'GONZALES CAVICHE';
-- CAROLINA MINA -> Carolina Mina
UPDATE imcreati_datam.personas SET nombres = 'Carolina', apellidos = 'Mina' WHERE id_personas = 146 AND nombres = 'CAROLINA' AND apellidos = 'MINA';
-- CAROLINA PALACIOS C. -> Carolina Palacios C.
UPDATE imcreati_datam.personas SET nombres = 'Carolina', apellidos = 'Palacios C.' WHERE id_personas = 147 AND nombres = 'CAROLINA' AND apellidos = 'PALACIOS C.';
-- CAROLINA ROMAN -> Carolina Roman
UPDATE imcreati_datam.personas SET nombres = 'Carolina', apellidos = 'Roman' WHERE id_personas = 145 AND nombres = 'CAROLINA' AND apellidos = 'ROMAN';
-- CATALINA HERNANDEZ AREVALO -> Catalina Hernandez Arevalo
UPDATE imcreati_datam.personas SET nombres = 'Catalina', apellidos = 'Hernandez Arevalo' WHERE id_personas = 148 AND nombres = 'CATALINA' AND apellidos = 'HERNANDEZ AREVALO';
-- CATALINA LONDOÑO Q -> Catalina Londoño Q
UPDATE imcreati_datam.personas SET nombres = 'Catalina', apellidos = 'Londoño Q' WHERE id_personas = 150 AND nombres = 'CATALINA' AND apellidos = 'LONDOÑO Q';
-- CATALINA LONDOÃ±O QUIJANO -> Catalina Londoño Quijano
UPDATE imcreati_datam.personas SET nombres = 'Catalina', apellidos = 'Londoño Quijano' WHERE id_personas = 149 AND nombres = 'CATALINA' AND apellidos = 'LONDOÃ±O QUIJANO';
-- CATERINE SANCHEZ DOMINGEZ -> Caterine Sanchez Domingez
UPDATE imcreati_datam.personas SET nombres = 'Caterine', apellidos = 'Sanchez Domingez' WHERE id_personas = 151 AND nombres = 'CATERINE' AND apellidos = 'SANCHEZ DOMINGEZ';
-- CATERINE DOMINGUEZ SANCHEZ -> Caterine Dominguez Sanchez
UPDATE imcreati_datam.personas SET nombres = 'Caterine', apellidos = 'Dominguez Sanchez' WHERE id_personas = 152 AND nombres = 'CATERINE' AND apellidos = 'DOMINGUEZ SANCHEZ';
-- CELESTE LOPEZ MEDINA -> Celeste Lopez Medina
UPDATE imcreati_datam.personas SET nombres = 'Celeste', apellidos = 'Lopez Medina' WHERE id_personas = 153 AND nombres = 'CELESTE' AND apellidos = 'LOPEZ MEDINA';
-- CESAR ANDRES AMU MARTINEZ -> Cesar Andres Amu Martinez
UPDATE imcreati_datam.personas SET nombres = 'Cesar Andres', apellidos = 'Amu Martinez' WHERE id_personas = 154 AND nombres = 'CESAR ANDRES' AND apellidos = 'AMU MARTINEZ';
-- CHELSIE MARIANA MINA ORDOÃ‘EZ -> Chelsie Mariana Mina Ordoñez
UPDATE imcreati_datam.personas SET nombres = 'Chelsie Mariana', apellidos = 'Mina Ordoñez' WHERE id_personas = 155 AND nombres = 'CHELSIE MARIANA' AND apellidos = 'MINA ORDOÃ‘EZ';
-- CHRISTIAN ANDRES BERMUDEZ CARABALI -> Christian Andres Bermudez Carabali
UPDATE imcreati_datam.personas SET nombres = 'Christian Andres', apellidos = 'Bermudez Carabali' WHERE id_personas = 156 AND nombres = 'CHRISTIAN ANDRES' AND apellidos = 'BERMUDEZ CARABALI';
-- CHRISTIAN DAVID BOLAÑOS ESCOBAR -> Christian David Bolaños Escobar
UPDATE imcreati_datam.personas SET nombres = 'Christian David', apellidos = 'Bolaños Escobar' WHERE id_personas = 157 AND nombres = 'CHRISTIAN DAVID' AND apellidos = 'BOLAÑOS ESCOBAR';
-- CHRISTIAN EMMANUEL LOPEZ DAZA -> Christian Emmanuel Lopez Daza
UPDATE imcreati_datam.personas SET nombres = 'Christian Emmanuel', apellidos = 'Lopez Daza' WHERE id_personas = 158 AND nombres = 'CHRISTIAN EMMANUEL' AND apellidos = 'LOPEZ DAZA';
-- CHRISTIAN FERNANDO CAMPO CASANOVA -> Christian Fernando Campo Casanova
UPDATE imcreati_datam.personas SET nombres = 'Christian Fernando', apellidos = 'Campo Casanova' WHERE id_personas = 159 AND nombres = 'CHRISTIAN FERNANDO' AND apellidos = 'CAMPO CASANOVA';
-- CLAUDIA LORENA TRULLO -> Claudia Lorena Trullo
UPDATE imcreati_datam.personas SET nombres = 'Claudia Lorena', apellidos = 'Trullo' WHERE id_personas = 160 AND nombres = 'CLAUDIA LORENA' AND apellidos = 'TRULLO';
-- CONEJO RINCON JUAN DAVID -> Conejo Rincon Juan David
UPDATE imcreati_datam.personas SET nombres = 'Conejo Rincon', apellidos = 'Juan David' WHERE id_personas = 161 AND nombres = 'CONEJO RINCON' AND apellidos = 'JUAN DAVID';
-- CONNY ASTRID CASTELLANO VILLAMIL -> Conny Astrid Castellano Villamil
UPDATE imcreati_datam.personas SET nombres = 'Conny Astrid', apellidos = 'Castellano Villamil' WHERE id_personas = 162 AND nombres = 'CONNY ASTRID' AND apellidos = 'CASTELLANO VILLAMIL';
-- CRISTHIAN CARABALI URTADO -> Cristhian Carabali Urtado
UPDATE imcreati_datam.personas SET nombres = 'Cristhian', apellidos = 'Carabali Urtado' WHERE id_personas = 163 AND nombres = 'CRISTHIAN' AND apellidos = 'CARABALI URTADO';
-- CRISTIAN REINOSO -> Cristian Reinoso
UPDATE imcreati_datam.personas SET nombres = 'Cristian', apellidos = 'Reinoso' WHERE id_personas = 164 AND nombres = 'CRISTIAN' AND apellidos = 'REINOSO';
-- CRISTIAN REINOSO CAICEDO -> Cristian Reinoso Caicedo
UPDATE imcreati_datam.personas SET nombres = 'Cristian', apellidos = 'Reinoso Caicedo' WHERE id_personas = 165 AND nombres = 'CRISTIAN' AND apellidos = 'REINOSO CAICEDO';
-- CRISTIAN ALEJANDRO MEZU CARABALI -> Cristian Alejandro Mezu Carabali
UPDATE imcreati_datam.personas SET nombres = 'Cristian Alejandro', apellidos = 'Mezu Carabali' WHERE id_personas = 166 AND nombres = 'CRISTIAN ALEJANDRO' AND apellidos = 'MEZU CARABALI';
-- CRISTIAN ALEXANDER ECHAVARRIA CRUZ -> Cristian Alexander Echavarria Cruz
UPDATE imcreati_datam.personas SET nombres = 'Cristian Alexander', apellidos = 'Echavarria Cruz' WHERE id_personas = 167 AND nombres = 'CRISTIAN ALEXANDER' AND apellidos = 'ECHAVARRIA CRUZ';
-- CRISTIAN DAVID BUITRAGO B. -> Cristian David Buitrago B.
UPDATE imcreati_datam.personas SET nombres = 'Cristian David', apellidos = 'Buitrago B.' WHERE id_personas = 168 AND nombres = 'CRISTIAN DAVID' AND apellidos = 'BUITRAGO B.';
-- CRISTIAN DAVID BUITRAGO -> Cristian David Buitrago
UPDATE imcreati_datam.personas SET nombres = 'Cristian David', apellidos = 'Buitrago' WHERE id_personas = 169 AND nombres = 'CRISTIAN DAVID' AND apellidos = 'BUITRAGO';
-- CRISTIAN ESTIBEN REBELO -> Cristian Estiben Rebelo
UPDATE imcreati_datam.personas SET nombres = 'Cristian Estiben', apellidos = 'Rebelo' WHERE id_personas = 170 AND nombres = 'CRISTIAN ESTIBEN' AND apellidos = 'REBELO ';
-- CRISTIAN FABIAN OROZCO GUAZA -> Cristian Fabian Orozco Guaza
UPDATE imcreati_datam.personas SET nombres = 'Cristian Fabian', apellidos = 'Orozco Guaza' WHERE id_personas = 171 AND nombres = 'CRISTIAN FABIAN' AND apellidos = 'OROZCO GUAZA';
-- CRISTIAN FELIPE VARGAS MUÃ‘OZ -> Cristian Felipe Vargas Muñoz
UPDATE imcreati_datam.personas SET nombres = 'Cristian Felipe', apellidos = 'Vargas Muñoz' WHERE id_personas = 172 AND nombres = 'CRISTIAN FELIPE' AND apellidos = 'VARGAS MUÃ‘OZ';
-- CRISTIAN SEBASTISAN OSORIO SANCHEZ -> Cristian Sebastisan Osorio Sanchez
UPDATE imcreati_datam.personas SET nombres = 'Cristian Sebastisan', apellidos = 'Osorio Sanchez' WHERE id_personas = 173 AND nombres = 'CRISTIAN SEBASTISAN ' AND apellidos = 'OSORIO SANCHEZ';
-- CRISTIAN STIVEN REVELO MILLAN -> Cristian Stiven Revelo Millan
UPDATE imcreati_datam.personas SET nombres = 'Cristian Stiven', apellidos = 'Revelo Millan' WHERE id_personas = 174 AND nombres = 'CRISTIAN STIVEN' AND apellidos = 'REVELO MILLAN';
-- CRRISTIN YUSEP DIAZ REINOISO -> Crristin Yusep Diaz Reinoiso
UPDATE imcreati_datam.personas SET nombres = 'Crristin Yusep', apellidos = 'Diaz Reinoiso' WHERE id_personas = 175 AND nombres = 'CRRISTIN YUSEP' AND apellidos = 'DIAZ REINOISO';
-- DAHIANA ORTIZ RODAS -> Dahiana Ortiz Rodas
UPDATE imcreati_datam.personas SET nombres = 'Dahiana', apellidos = 'Ortiz Rodas' WHERE id_personas = 176 AND nombres = 'DAHIANA ' AND apellidos = 'ORTIZ RODAS ';
-- DAHIANA VALENTINA CASTRO VITONAS -> Dahiana Valentina Castro Vitonas
UPDATE imcreati_datam.personas SET nombres = 'Dahiana Valentina', apellidos = 'Castro Vitonas' WHERE id_personas = 177 AND nombres = 'DAHIANA VALENTINA' AND apellidos = 'CASTRO VITONAS';
-- DAIMAR FERNANDA SANCHEZ -> Daimar Fernanda Sanchez
UPDATE imcreati_datam.personas SET nombres = 'Daimar Fernanda', apellidos = 'Sanchez' WHERE id_personas = 178 AND nombres = 'DAIMAR FERNANDA' AND apellidos = 'SANCHEZ';
-- DALAY NAHIARA CABEZAS VELASCO -> Dalay Nahiara Cabezas Velasco
UPDATE imcreati_datam.personas SET nombres = 'Dalay Nahiara', apellidos = 'Cabezas Velasco' WHERE id_personas = 179 AND nombres = 'DALAY NAHIARA' AND apellidos = 'CABEZAS VELASCO';
-- DANA ALEJANDRA LUCUMI LUCUMI -> Dana Alejandra Lucumi Lucumi
UPDATE imcreati_datam.personas SET nombres = 'Dana Alejandra', apellidos = 'Lucumi Lucumi' WHERE id_personas = 180 AND nombres = 'DANA ALEJANDRA' AND apellidos = 'LUCUMI LUCUMI';
-- DANA CAMILA AGUIRRE LUCUMI -> Dana Camila Aguirre Lucumi
UPDATE imcreati_datam.personas SET nombres = 'Dana Camila', apellidos = 'Aguirre Lucumi' WHERE id_personas = 181 AND nombres = 'DANA CAMILA ' AND apellidos = 'AGUIRRE LUCUMI';
-- DANA ISABELA PEÃ‘A DIAZ -> Dana Isabela Peña Diaz
UPDATE imcreati_datam.personas SET nombres = 'Dana Isabela', apellidos = 'Peña Diaz' WHERE id_personas = 182 AND nombres = 'DANA ISABELA' AND apellidos = 'PEÃ‘A DIAZ';
-- DANA SOFIA CASTILLO HEREDIA -> Dana Sofia Castillo Heredia
UPDATE imcreati_datam.personas SET nombres = 'Dana Sofia', apellidos = 'Castillo Heredia' WHERE id_personas = 183 AND nombres = 'DANA SOFIA' AND apellidos = 'CASTILLO HEREDIA';
-- DANA VALENTINA GUZMAN ERAZO -> Dana Valentina Guzman Erazo
UPDATE imcreati_datam.personas SET nombres = 'Dana Valentina', apellidos = 'Guzman Erazo' WHERE id_personas = 185 AND nombres = 'DANA VALENTINA' AND apellidos = 'GUZMAN ERAZO';
-- DANA VALENTINA PIAMBA MOPAN -> Dana Valentina Piamba Mopan
UPDATE imcreati_datam.personas SET nombres = 'Dana Valentina', apellidos = 'Piamba Mopan' WHERE id_personas = 184 AND nombres = 'DANA VALENTINA' AND apellidos = 'PIAMBA MOPAN';
-- DANIEL MORENO O. -> Daniel Moreno O.
UPDATE imcreati_datam.personas SET nombres = 'Daniel', apellidos = 'Moreno O.' WHERE id_personas = 187 AND nombres = 'DANIEL' AND apellidos = 'MORENO O.';
-- DANIEL CADENA TELLO -> Daniel Cadena Tello
UPDATE imcreati_datam.personas SET nombres = 'Daniel', apellidos = 'Cadena Tello' WHERE id_personas = 186 AND nombres = 'DANIEL' AND apellidos = 'CADENA TELLO';
-- DANIEL GRUESO HERNANDEZ -> Daniel Grueso Hernandez
UPDATE imcreati_datam.personas SET nombres = 'Daniel', apellidos = 'Grueso Hernandez' WHERE id_personas = 188 AND nombres = 'DANIEL ' AND apellidos = 'GRUESO HERNANDEZ';
-- DANIEL CARDENAS TELLO -> Daniel Cardenas Tello
UPDATE imcreati_datam.personas SET nombres = 'Daniel', apellidos = 'Cardenas Tello' WHERE id_personas = 189 AND nombres = 'DANIEL ' AND apellidos = 'CARDENAS TELLO';
-- DANIEL ERAZO -> Daniel Erazo
UPDATE imcreati_datam.personas SET nombres = 'Daniel', apellidos = 'Erazo' WHERE id_personas = 190 AND nombres = 'DANIEL ' AND apellidos = 'ERAZO ';
-- DANIEL A. CONTRERAS -> Daniel A. Contreras
UPDATE imcreati_datam.personas SET nombres = 'Daniel A.', apellidos = 'Contreras' WHERE id_personas = 191 AND nombres = 'DANIEL A.' AND apellidos = 'CONTRERAS';
-- DANIEL ALDIVIER OIME NOGUERA -> Daniel Aldivier Oime Noguera
UPDATE imcreati_datam.personas SET nombres = 'Daniel Aldivier', apellidos = 'Oime Noguera' WHERE id_personas = 192 AND nombres = 'DANIEL ALDIVIER' AND apellidos = 'OIME NOGUERA';
-- DANIEL ALEJANDRO CUERAN BOTINA -> Daniel Alejandro Cueran Botina
UPDATE imcreati_datam.personas SET nombres = 'Daniel Alejandro', apellidos = 'Cueran Botina' WHERE id_personas = 193 AND nombres = 'DANIEL ALEJANDRO' AND apellidos = 'CUERAN BOTINA ';
-- DANIEL ALEJANDRO ERAZO ENRRIQUEZ -> Daniel Alejandro Erazo Enrriquez
UPDATE imcreati_datam.personas SET nombres = 'Daniel Alejandro', apellidos = 'Erazo Enrriquez' WHERE id_personas = 195 AND nombres = 'DANIEL ALEJANDRO' AND apellidos = 'ERAZO ENRRIQUEZ';
-- DANIEL ALEJANDRO ERAZO ENRIQUEZ -> Daniel Alejandro Erazo Enriquez
UPDATE imcreati_datam.personas SET nombres = 'Daniel Alejandro', apellidos = 'Erazo Enriquez' WHERE id_personas = 194 AND nombres = 'DANIEL ALEJANDRO' AND apellidos = 'ERAZO ENRIQUEZ';
-- DANIEL ALEJANDRO CARVAJAL TELLEZ -> Daniel Alejandro Carvajal Tellez
UPDATE imcreati_datam.personas SET nombres = 'Daniel Alejandro', apellidos = 'Carvajal Tellez' WHERE id_personas = 196 AND nombres = 'DANIEL ALEJANDRO' AND apellidos = 'CARVAJAL TELLEZ';
-- DANIEL ANDRES PEÑA RODRIGUEZ -> Daniel Andres Peña Rodriguez
UPDATE imcreati_datam.personas SET nombres = 'Daniel Andres', apellidos = 'Peña Rodriguez' WHERE id_personas = 197 AND nombres = 'DANIEL ANDRES' AND apellidos = 'PEÑA RODRIGUEZ ';
-- DANIEL ESTEBAN RODRÍGUEZ HURTADO -> Daniel Esteban Rodríguez Hurtado
UPDATE imcreati_datam.personas SET nombres = 'Daniel Esteban', apellidos = 'Rodríguez Hurtado' WHERE id_personas = 198 AND nombres = 'DANIEL ESTEBAN' AND apellidos = 'RODRÍGUEZ HURTADO';
-- DANIEL FELIPE VILLAMIZAR PEREZ -> Daniel Felipe Villamizar Perez
UPDATE imcreati_datam.personas SET nombres = 'Daniel Felipe', apellidos = 'Villamizar Perez' WHERE id_personas = 199 AND nombres = 'DANIEL FELIPE' AND apellidos = 'VILLAMIZAR PEREZ';
-- DANIEL FERNANDO RENGIFO BOLAÑOS -> Daniel Fernando Rengifo Bolaños
UPDATE imcreati_datam.personas SET nombres = 'Daniel Fernando', apellidos = 'Rengifo Bolaños' WHERE id_personas = 200 AND nombres = 'DANIEL FERNANDO' AND apellidos = 'RENGIFO BOLAÑOS';
-- DANIEL HUMBERTO RAMIREZ SARMIENTO -> Daniel Humberto Ramirez Sarmiento
UPDATE imcreati_datam.personas SET nombres = 'Daniel Humberto', apellidos = 'Ramirez Sarmiento' WHERE id_personas = 201 AND nombres = 'DANIEL HUMBERTO' AND apellidos = 'RAMIREZ SARMIENTO ';
-- DANIEL RICARDO SOLARTE DAZA -> Daniel Ricardo Solarte Daza
UPDATE imcreati_datam.personas SET nombres = 'Daniel Ricardo', apellidos = 'Solarte Daza' WHERE id_personas = 202 AND nombres = 'DANIEL RICARDO' AND apellidos = 'SOLARTE DAZA';
-- DANIEL STIVEN PINCHAO ARAUJO -> Daniel Stiven Pinchao Araujo
UPDATE imcreati_datam.personas SET nombres = 'Daniel Stiven', apellidos = 'Pinchao Araujo' WHERE id_personas = 203 AND nombres = 'DANIEL STIVEN' AND apellidos = 'PINCHAO ARAUJO';
-- DANIELA AGUILAR DIAZ -> Daniela Aguilar Diaz
UPDATE imcreati_datam.personas SET nombres = 'Daniela', apellidos = 'Aguilar Diaz' WHERE id_personas = 204 AND nombres = 'DANIELA' AND apellidos = 'AGUILAR DIAZ';
-- DANIELA BUCURU CHARA -> Daniela Bucuru Chara
UPDATE imcreati_datam.personas SET nombres = 'Daniela', apellidos = 'Bucuru Chara' WHERE id_personas = 205 AND nombres = 'DANIELA' AND apellidos = 'BUCURU CHARA';
-- DANIELA GUTIERREZ REALPE -> Daniela Gutierrez Realpe
UPDATE imcreati_datam.personas SET nombres = 'Daniela', apellidos = 'Gutierrez Realpe' WHERE id_personas = 206 AND nombres = 'DANIELA ' AND apellidos = 'GUTIERREZ REALPE ';
-- DANIELA ALEJANDRA CARDONA QUINTERO -> Daniela Alejandra Cardona Quintero
UPDATE imcreati_datam.personas SET nombres = 'Daniela Alejandra', apellidos = 'Cardona Quintero' WHERE id_personas = 207 AND nombres = 'DANIELA ALEJANDRA' AND apellidos = 'CARDONA QUINTERO';
-- DANIELA ANDREA VARGAS V. -> Daniela Andrea Vargas V.
UPDATE imcreati_datam.personas SET nombres = 'Daniela Andrea', apellidos = 'Vargas V.' WHERE id_personas = 208 AND nombres = 'DANIELA ANDREA' AND apellidos = 'VARGAS V.';
-- DANIELA VANNESA ZUÑIGA GUETIO -> Daniela Vannesa Zuñiga Guetio
UPDATE imcreati_datam.personas SET nombres = 'Daniela Vannesa', apellidos = 'Zuñiga Guetio' WHERE id_personas = 209 AND nombres = 'DANIELA VANNESA' AND apellidos = 'ZUÑIGA GUETIO';
-- DANILO EMMANUEL CORDOBA ENRRIQUEZ -> Danilo Emmanuel Cordoba Enrriquez
UPDATE imcreati_datam.personas SET nombres = 'Danilo Emmanuel', apellidos = 'Cordoba Enrriquez' WHERE id_personas = 210 AND nombres = 'DANILO EMMANUEL' AND apellidos = 'CORDOBA ENRRIQUEZ';
-- DANNA CAMILA TANGARIFE RUIZ -> Danna Camila Tangarife Ruiz
UPDATE imcreati_datam.personas SET nombres = 'Danna Camila', apellidos = 'Tangarife Ruiz' WHERE id_personas = 211 AND nombres = 'DANNA CAMILA' AND apellidos = 'TANGARIFE RUIZ';
-- DANNA CAMILA CALDERON TRULLO -> Danna Camila Calderon Trullo
UPDATE imcreati_datam.personas SET nombres = 'Danna Camila', apellidos = 'Calderon Trullo' WHERE id_personas = 212 AND nombres = 'DANNA CAMILA' AND apellidos = 'CALDERON TRULLO';
-- DANNA ELIZABETH BENAVIDEZ CHAVEZ -> Danna Elizabeth Benavidez Chavez
UPDATE imcreati_datam.personas SET nombres = 'Danna Elizabeth', apellidos = 'Benavidez Chavez' WHERE id_personas = 213 AND nombres = 'DANNA ELIZABETH' AND apellidos = 'BENAVIDEZ CHAVEZ';
-- DANNA GABRIELA BENAVIDEZ -> Danna Gabriela Benavidez
UPDATE imcreati_datam.personas SET nombres = 'Danna Gabriela', apellidos = 'Benavidez' WHERE id_personas = 214 AND nombres = 'DANNA GABRIELA' AND apellidos = 'BENAVIDEZ';
-- DANNA ISABELA BERMEO TRUJILLO -> Danna Isabela Bermeo Trujillo
UPDATE imcreati_datam.personas SET nombres = 'Danna Isabela', apellidos = 'Bermeo Trujillo' WHERE id_personas = 215 AND nombres = 'DANNA ISABELA' AND apellidos = 'BERMEO TRUJILLO';
-- DANNA ISABELA SANCHEZ REINOSO -> Danna Isabela Sanchez Reinoso
UPDATE imcreati_datam.personas SET nombres = 'Danna Isabela', apellidos = 'Sanchez Reinoso' WHERE id_personas = 216 AND nombres = 'DANNA ISABELA ' AND apellidos = 'SANCHEZ REINOSO';
-- DANNA ISABELLA PEÑA DIAZ -> Danna Isabella Peña Diaz
UPDATE imcreati_datam.personas SET nombres = 'Danna Isabella', apellidos = 'Peña Diaz' WHERE id_personas = 217 AND nombres = 'DANNA ISABELLA' AND apellidos = 'PEÑA DIAZ ';
-- DANNA LIZETH RAMIREZ RODRIGUEZ -> Danna Lizeth Ramirez Rodriguez
UPDATE imcreati_datam.personas SET nombres = 'Danna Lizeth', apellidos = 'Ramirez Rodriguez' WHERE id_personas = 218 AND nombres = 'DANNA LIZETH' AND apellidos = 'RAMIREZ RODRIGUEZ';
-- DANNA MARIANA ACOSTA -> Danna Mariana Acosta
UPDATE imcreati_datam.personas SET nombres = 'Danna Mariana', apellidos = 'Acosta' WHERE id_personas = 219 AND nombres = 'DANNA MARIANA' AND apellidos = 'ACOSTA';
-- DANNA MARIANA ACOSTA ZAMBRANO -> Danna Mariana Acosta Zambrano
UPDATE imcreati_datam.personas SET nombres = 'Danna Mariana', apellidos = 'Acosta Zambrano' WHERE id_personas = 220 AND nombres = 'DANNA MARIANA' AND apellidos = 'ACOSTA ZAMBRANO';
-- DANNA SOFIA DAZA MONTILLA -> Danna Sofia Daza Montilla
UPDATE imcreati_datam.personas SET nombres = 'Danna Sofia', apellidos = 'Daza Montilla' WHERE id_personas = 221 AND nombres = 'DANNA SOFIA' AND apellidos = 'DAZA MONTILLA ';
-- DANNA SOFIA HEREDIA CASTILLO -> Danna Sofia Heredia Castillo
UPDATE imcreati_datam.personas SET nombres = 'Danna Sofia', apellidos = 'Heredia Castillo' WHERE id_personas = 222 AND nombres = 'DANNA SOFIA ' AND apellidos = 'HEREDIA CASTILLO ';
-- DANNA SOPHIA MORENO MONTILLA -> Danna Sophia Moreno Montilla
UPDATE imcreati_datam.personas SET nombres = 'Danna Sophia', apellidos = 'Moreno Montilla' WHERE id_personas = 223 AND nombres = 'DANNA SOPHIA' AND apellidos = 'MORENO MONTILLA';
-- DANNA VALENTINA MUÑOZ PATIÑO -> Danna Valentina Muñoz Patiño
UPDATE imcreati_datam.personas SET nombres = 'Danna Valentina', apellidos = 'Muñoz Patiño' WHERE id_personas = 224 AND nombres = 'DANNA VALENTINA ' AND apellidos = 'MUÑOZ PATIÑO ';
-- DARA SOFIA CAMACHO ZUÃ‘IGA -> Dara Sofia Camacho Zuñiga
UPDATE imcreati_datam.personas SET nombres = 'Dara Sofia', apellidos = 'Camacho Zuñiga' WHERE id_personas = 225 AND nombres = 'DARA SOFIA ' AND apellidos = 'CAMACHO ZUÃ‘IGA ';
-- DAREY ESMERALDA VELASCO HILAMO -> Darey Esmeralda Velasco Hilamo
UPDATE imcreati_datam.personas SET nombres = 'Darey Esmeralda', apellidos = 'Velasco Hilamo' WHERE id_personas = 226 AND nombres = 'DAREY ESMERALDA' AND apellidos = 'VELASCO HILAMO';
-- DARIANA VALENCIA BANGUERO -> Dariana Valencia Banguero
UPDATE imcreati_datam.personas SET nombres = 'Dariana', apellidos = 'Valencia Banguero' WHERE id_personas = 227 AND nombres = 'DARIANA' AND apellidos = 'VALENCIA BANGUERO';
-- DARIO MONTILLA NARVAEZ -> Dario Montilla Narvaez
UPDATE imcreati_datam.personas SET nombres = 'Dario', apellidos = 'Montilla Narvaez' WHERE id_personas = 228 AND nombres = 'DARIO' AND apellidos = 'MONTILLA NARVAEZ';
-- DARLY ANDREA CAMACHO ZUÑIGA -> Darly Andrea Camacho Zuñiga
UPDATE imcreati_datam.personas SET nombres = 'Darly Andrea', apellidos = 'Camacho Zuñiga' WHERE id_personas = 229 AND nombres = 'DARLY ANDREA' AND apellidos = 'CAMACHO ZUÑIGA';
-- DARWIN PALACIOS ZUÃ‘IGA -> Darwin Palacios Zuñiga
UPDATE imcreati_datam.personas SET nombres = 'Darwin', apellidos = 'Palacios Zuñiga' WHERE id_personas = 230 AND nombres = 'DARWIN' AND apellidos = 'PALACIOS ZUÃ‘IGA';
-- DARWIN JESUS BALANTA MINA -> Darwin Jesus Balanta Mina
UPDATE imcreati_datam.personas SET nombres = 'Darwin Jesus', apellidos = 'Balanta Mina' WHERE id_personas = 231 AND nombres = 'DARWIN JESUS ' AND apellidos = 'BALANTA MINA ';
-- DAVID SALAZAR CAÃ‘AS -> David Salazar Cañas
UPDATE imcreati_datam.personas SET nombres = 'David', apellidos = 'Salazar Cañas' WHERE id_personas = 232 AND nombres = 'DAVID' AND apellidos = 'SALAZAR CAÃ‘AS';
-- DAVID GONZALES MENDEZ -> David Gonzales Mendez
UPDATE imcreati_datam.personas SET nombres = 'David', apellidos = 'Gonzales Mendez' WHERE id_personas = 233 AND nombres = 'DAVID' AND apellidos = 'GONZALES MENDEZ';
-- DAVID MENECES ALVAREZ -> David Meneces Alvarez
UPDATE imcreati_datam.personas SET nombres = 'David', apellidos = 'Meneces Alvarez' WHERE id_personas = 234 AND nombres = 'DAVID' AND apellidos = 'MENECES ALVAREZ';
-- DAVID  EDUARDO CHAMIZO CHEPE -> David Eduardo Chamizo Chepe
UPDATE imcreati_datam.personas SET nombres = 'David Eduardo', apellidos = 'Chamizo Chepe' WHERE id_personas = 235 AND nombres = 'DAVID  EDUARDO ' AND apellidos = 'CHAMIZO CHEPE';
-- DAVID CAMILO CAMPO TROMPETA -> David Camilo Campo Trompeta
UPDATE imcreati_datam.personas SET nombres = 'David Camilo', apellidos = 'Campo Trompeta' WHERE id_personas = 236 AND nombres = 'DAVID CAMILO' AND apellidos = 'CAMPO TROMPETA';
-- DAVID FELIPE PALECHOR YULE -> David Felipe Palechor Yule
UPDATE imcreati_datam.personas SET nombres = 'David Felipe', apellidos = 'Palechor Yule' WHERE id_personas = 237 AND nombres = 'DAVID FELIPE' AND apellidos = 'PALECHOR YULE';
-- DAVID SANTIAGO BOTERO MURCIA -> David Santiago Botero Murcia
UPDATE imcreati_datam.personas SET nombres = 'David Santiago', apellidos = 'Botero Murcia' WHERE id_personas = 238 AND nombres = 'DAVID SANTIAGO' AND apellidos = 'BOTERO MURCIA';
-- DAVIDS ESTEFAN BALANTA CAICEDO -> Davids Estefan Balanta Caicedo
UPDATE imcreati_datam.personas SET nombres = 'Davids Estefan', apellidos = 'Balanta Caicedo' WHERE id_personas = 239 AND nombres = 'DAVIDS ESTEFAN ' AND apellidos = 'BALANTA CAICEDO';
-- DAYAN PALACIOS ZUÃ‘IGA -> Dayan Palacios Zuñiga
UPDATE imcreati_datam.personas SET nombres = 'Dayan', apellidos = 'Palacios Zuñiga' WHERE id_personas = 240 AND nombres = 'DAYAN ' AND apellidos = 'PALACIOS ZUÃ‘IGA';
-- DAYANA CAROLINA BOLAÃ‘OS P. -> Dayana Carolina Bolaños P.
UPDATE imcreati_datam.personas SET nombres = 'Dayana Carolina', apellidos = 'Bolaños P.' WHERE id_personas = 242 AND nombres = 'DAYANA CAROLINA' AND apellidos = 'BOLAÃ‘OS P.';
-- DAYANA CAROLINA BOLAÑOS PALACIOS -> Dayana Carolina Bolaños Palacios
UPDATE imcreati_datam.personas SET nombres = 'Dayana Carolina', apellidos = 'Bolaños Palacios' WHERE id_personas = 241 AND nombres = 'DAYANA CAROLINA' AND apellidos = 'BOLAÑOS PALACIOS';
-- DAYANA DEL CARMEN CUPIDO -> Dayana del Carmen Cupido
UPDATE imcreati_datam.personas SET nombres = 'Dayana del Carmen', apellidos = 'Cupido' WHERE id_personas = 243 AND nombres = 'DAYANA DEL CARMEN' AND apellidos = 'CUPIDO';
-- DAYANA NICOL TENORIO RINCÓN -> Dayana Nicol Tenorio Rincón
UPDATE imcreati_datam.personas SET nombres = 'Dayana Nicol', apellidos = 'Tenorio Rincón' WHERE id_personas = 244 AND nombres = 'DAYANA NICOL ' AND apellidos = 'TENORIO RINCÓN ';
-- DAYRO ANDRES BALANTA MOJICA -> Dayro Andres Balanta Mojica
UPDATE imcreati_datam.personas SET nombres = 'Dayro Andres', apellidos = 'Balanta Mojica' WHERE id_personas = 245 AND nombres = 'DAYRO ANDRES' AND apellidos = 'BALANTA MOJICA';
-- DEIBER NICOLAS CARABALI OREJUELA -> Deiber Nicolas Carabali Orejuela
UPDATE imcreati_datam.personas SET nombres = 'Deiber Nicolas', apellidos = 'Carabali Orejuela' WHERE id_personas = 246 AND nombres = 'DEIBER NICOLAS' AND apellidos = 'CARABALI OREJUELA';
-- DEINER DANILO DAGUA -> Deiner Danilo Dagua
UPDATE imcreati_datam.personas SET nombres = 'Deiner Danilo', apellidos = 'Dagua' WHERE id_personas = 247 AND nombres = 'DEINER DANILO ' AND apellidos = 'DAGUA';
-- DEINER FELIPE HERNANDEZ PANTOJA -> Deiner Felipe Hernandez Pantoja
UPDATE imcreati_datam.personas SET nombres = 'Deiner Felipe', apellidos = 'Hernandez Pantoja' WHERE id_personas = 248 AND nombres = 'DEINER FELIPE' AND apellidos = 'HERNANDEZ PANTOJA';
-- DEISY JOHANA OROZCO FAJARDO -> Deisy Johana Orozco Fajardo
UPDATE imcreati_datam.personas SET nombres = 'Deisy Johana', apellidos = 'Orozco Fajardo' WHERE id_personas = 249 AND nombres = 'DEISY JOHANA' AND apellidos = 'OROZCO FAJARDO';
-- DENZEL YESID ANZOLA MERA -> Denzel Yesid Anzola Mera
UPDATE imcreati_datam.personas SET nombres = 'Denzel Yesid', apellidos = 'Anzola Mera' WHERE id_personas = 250 AND nombres = 'DENZEL YESID' AND apellidos = 'ANZOLA MERA';
-- DEYAN STERLIN ALOMIA ZUÃ‘IGA -> Deyan Sterlin Alomia Zuñiga
UPDATE imcreati_datam.personas SET nombres = 'Deyan Sterlin', apellidos = 'Alomia Zuñiga' WHERE id_personas = 251 AND nombres = 'DEYAN STERLIN' AND apellidos = 'ALOMIA ZUÃ‘IGA';
-- DEYNER FELIPE HERNANDEZ PANTOJA -> Deyner Felipe Hernandez Pantoja
UPDATE imcreati_datam.personas SET nombres = 'Deyner Felipe', apellidos = 'Hernandez Pantoja' WHERE id_personas = 252 AND nombres = 'DEYNER FELIPE' AND apellidos = 'HERNANDEZ PANTOJA';
-- DIANA C. TRUJILLO -> Diana C. Trujillo
UPDATE imcreati_datam.personas SET nombres = 'Diana C.', apellidos = 'Trujillo' WHERE id_personas = 253 AND nombres = 'DIANA C.' AND apellidos = 'TRUJILLO';
-- DIANA FERNANDA SARRIA DAZA -> Diana Fernanda Sarria Daza
UPDATE imcreati_datam.personas SET nombres = 'Diana Fernanda', apellidos = 'Sarria Daza' WHERE id_personas = 254 AND nombres = 'DIANA FERNANDA ' AND apellidos = 'SARRIA DAZA';
-- DIANA MARCELA QUITUMBO RIVERA -> Diana Marcela Quitumbo Rivera
UPDATE imcreati_datam.personas SET nombres = 'Diana Marcela', apellidos = 'Quitumbo Rivera' WHERE id_personas = 255 AND nombres = 'DIANA MARCELA' AND apellidos = 'QUITUMBO RIVERA';
-- DIANA MARCELA RAMOS MEJIA -> Diana Marcela Ramos Mejia
UPDATE imcreati_datam.personas SET nombres = 'Diana Marcela', apellidos = 'Ramos Mejia' WHERE id_personas = 256 AND nombres = 'DIANA MARCELA' AND apellidos = 'RAMOS MEJIA';
-- DIANA MARCELA BALANTA MOJICA -> Diana Marcela Balanta Mojica
UPDATE imcreati_datam.personas SET nombres = 'Diana Marcela', apellidos = 'Balanta Mojica' WHERE id_personas = 257 AND nombres = 'DIANA MARCELA' AND apellidos = 'BALANTA MOJICA';
-- DIANNY SHARLOTHE TRUJILLO ARROLLO -> Dianny Sharlothe Trujillo Arrollo
UPDATE imcreati_datam.personas SET nombres = 'Dianny Sharlothe', apellidos = 'Trujillo Arrollo' WHERE id_personas = 258 AND nombres = 'DIANNY SHARLOTHE' AND apellidos = 'TRUJILLO ARROLLO';
-- DIAS BUENOS -> Dias Buenos
UPDATE imcreati_datam.personas SET nombres = 'Dias', apellidos = 'Buenos' WHERE id_personas = 259 AND nombres = 'DIAS' AND apellidos = 'BUENOS';
-- DIEGO ALEJANDRO FERNANDEZ CASTRO -> Diego Alejandro Fernandez Castro
UPDATE imcreati_datam.personas SET nombres = 'Diego Alejandro', apellidos = 'Fernandez Castro' WHERE id_personas = 260 AND nombres = 'DIEGO ALEJANDRO' AND apellidos = 'FERNANDEZ CASTRO';
-- DIEGO ALEJANDRO ESCUE ZULUAGA -> Diego Alejandro Escue Zuluaga
UPDATE imcreati_datam.personas SET nombres = 'Diego Alejandro', apellidos = 'Escue Zuluaga' WHERE id_personas = 261 AND nombres = 'DIEGO ALEJANDRO' AND apellidos = 'ESCUE ZULUAGA ';
-- DIEGO ALEXANDER ERAZO SERRATO -> Diego Alexander Erazo Serrato
UPDATE imcreati_datam.personas SET nombres = 'Diego Alexander', apellidos = 'Erazo Serrato' WHERE id_personas = 262 AND nombres = 'DIEGO ALEXANDER' AND apellidos = 'ERAZO SERRATO';
-- DIEGO FELIPE MANCILLA LUCUMI -> Diego Felipe Mancilla Lucumi
UPDATE imcreati_datam.personas SET nombres = 'Diego Felipe', apellidos = 'Mancilla Lucumi' WHERE id_personas = 263 AND nombres = 'DIEGO FELIPE ' AND apellidos = 'MANCILLA LUCUMI';
-- DIEGO FERNANDO BOHORQUEZ MUÃ‘OZ -> Diego Fernando Bohorquez Muñoz
UPDATE imcreati_datam.personas SET nombres = 'Diego Fernando', apellidos = 'Bohorquez Muñoz' WHERE id_personas = 264 AND nombres = 'DIEGO FERNANDO' AND apellidos = 'BOHORQUEZ MUÃ‘OZ ';
-- DIEGO LUIS ANGOLA MINA -> Diego Luis Angola Mina
UPDATE imcreati_datam.personas SET nombres = 'Diego Luis', apellidos = 'Angola Mina' WHERE id_personas = 265 AND nombres = 'DIEGO LUIS' AND apellidos = 'ANGOLA MINA';
-- DILAN MEZU ARTEAGA -> Dilan Mezu Arteaga
UPDATE imcreati_datam.personas SET nombres = 'Dilan', apellidos = 'Mezu Arteaga' WHERE id_personas = 266 AND nombres = 'DILAN' AND apellidos = 'MEZU ARTEAGA';
-- DILAN CAMILO MUÑOZ MOSQUERA -> Dilan Camilo Muñoz Mosquera
UPDATE imcreati_datam.personas SET nombres = 'Dilan Camilo', apellidos = 'Muñoz Mosquera' WHERE id_personas = 267 AND nombres = 'DILAN CAMILO ' AND apellidos = 'MUÑOZ MOSQUERA';
-- DILAN ESNEIDER PERDOMO BALANTA -> Dilan Esneider Perdomo Balanta
UPDATE imcreati_datam.personas SET nombres = 'Dilan Esneider', apellidos = 'Perdomo Balanta' WHERE id_personas = 268 AND nombres = 'DILAN ESNEIDER' AND apellidos = 'PERDOMO BALANTA';
-- DILAN FARID MONTERO -> Dilan Farid Montero
UPDATE imcreati_datam.personas SET nombres = 'Dilan Farid', apellidos = 'Montero' WHERE id_personas = 269 AND nombres = 'DILAN FARID ' AND apellidos = 'MONTERO';
-- DILAN SANTIAGO RAMOS UZURIAGA -> Dilan Santiago Ramos Uzuriaga
UPDATE imcreati_datam.personas SET nombres = 'Dilan Santiago', apellidos = 'Ramos Uzuriaga' WHERE id_personas = 270 AND nombres = 'DILAN SANTIAGO' AND apellidos = 'RAMOS UZURIAGA';
-- DILAN SANTIAGO CANAMEJOY NARVAEZ -> Dilan Santiago Canamejoy Narvaez
UPDATE imcreati_datam.personas SET nombres = 'Dilan Santiago', apellidos = 'Canamejoy Narvaez' WHERE id_personas = 271 AND nombres = 'DILAN SANTIAGO' AND apellidos = 'CANAMEJOY NARVAEZ';
-- DILAN SEBASTIAN SALAZAR CARDENAS -> Dilan Sebastian Salazar Cardenas
UPDATE imcreati_datam.personas SET nombres = 'Dilan Sebastian', apellidos = 'Salazar Cardenas' WHERE id_personas = 272 AND nombres = 'DILAN SEBASTIAN' AND apellidos = 'SALAZAR CARDENAS';
-- DILAN STIVEN MEZU ARTEAGA -> Dilan Stiven Mezu Arteaga
UPDATE imcreati_datam.personas SET nombres = 'Dilan Stiven', apellidos = 'Mezu Arteaga' WHERE id_personas = 273 AND nombres = 'DILAN STIVEN ' AND apellidos = 'MEZU ARTEAGA ';
-- DILANN ANDREY GRUESO GAITAN -> Dilann Andrey Grueso Gaitan
UPDATE imcreati_datam.personas SET nombres = 'Dilann Andrey', apellidos = 'Grueso Gaitan' WHERE id_personas = 274 AND nombres = 'DILANN ANDREY' AND apellidos = 'GRUESO GAITAN';
-- DILSY L. BALANTA P. -> Dilsy L. Balanta P.
UPDATE imcreati_datam.personas SET nombres = 'Dilsy L.', apellidos = 'Balanta P.' WHERE id_personas = 275 AND nombres = 'DILSY L.' AND apellidos = 'BALANTA P.';
-- DOMINICK ORDOÑEZ MUÑOZ -> Dominick Ordoñez Muñoz
UPDATE imcreati_datam.personas SET nombres = 'Dominick', apellidos = 'Ordoñez Muñoz' WHERE id_personas = 276 AND nombres = 'DOMINICK' AND apellidos = 'ORDOÑEZ MUÑOZ';
-- DULCE MARIA CUELLAR -> Dulce Maria Cuellar
UPDATE imcreati_datam.personas SET nombres = 'Dulce Maria', apellidos = 'Cuellar' WHERE id_personas = 277 AND nombres = 'DULCE MARIA' AND apellidos = 'CUELLAR';
-- DULCE MARIA LUCUMI REALPE -> Dulce Maria Lucumi Realpe
UPDATE imcreati_datam.personas SET nombres = 'Dulce Maria', apellidos = 'Lucumi Realpe' WHERE id_personas = 278 AND nombres = 'DULCE MARIA' AND apellidos = 'LUCUMI REALPE ';
-- DUVAN ANDRES POPO CARABALI -> Duvan Andres Popo Carabali
UPDATE imcreati_datam.personas SET nombres = 'Duvan Andres', apellidos = 'Popo Carabali' WHERE id_personas = 279 AND nombres = 'DUVAN ANDRES' AND apellidos = 'POPO CARABALI';
-- DUVAN ANDRES YULE LUCUMI -> Duvan Andres Yule Lucumi
UPDATE imcreati_datam.personas SET nombres = 'Duvan Andres', apellidos = 'Yule Lucumi' WHERE id_personas = 280 AND nombres = 'DUVAN ANDRES' AND apellidos = 'YULE LUCUMI';
-- DUVAN STIVEN CARABALI ZAPATA -> Duvan Stiven Carabali Zapata
UPDATE imcreati_datam.personas SET nombres = 'Duvan Stiven', apellidos = 'Carabali Zapata' WHERE id_personas = 281 AND nombres = 'DUVAN STIVEN' AND apellidos = 'CARABALI ZAPATA';
-- DYLAN ALEXIS FIGUEROA COLLAZOS -> Dylan Alexis Figueroa Collazos
UPDATE imcreati_datam.personas SET nombres = 'Dylan Alexis', apellidos = 'Figueroa Collazos' WHERE id_personas = 282 AND nombres = 'DYLAN ALEXIS' AND apellidos = 'FIGUEROA COLLAZOS';
-- DYLAN CAMILO VIDAL MINA -> Dylan Camilo Vidal Mina
UPDATE imcreati_datam.personas SET nombres = 'Dylan Camilo', apellidos = 'Vidal Mina' WHERE id_personas = 283 AND nombres = 'DYLAN CAMILO' AND apellidos = 'VIDAL MINA';
-- DYLAN MATHIAS AGREDA GONZALEZ -> Dylan Mathias Agreda Gonzalez
UPDATE imcreati_datam.personas SET nombres = 'Dylan Mathias', apellidos = 'Agreda Gonzalez' WHERE id_personas = 284 AND nombres = 'DYLAN MATHIAS' AND apellidos = 'AGREDA GONZALEZ';
-- DYLAN SANTIAGO DAZA CIFUENTES -> Dylan Santiago Daza Cifuentes
UPDATE imcreati_datam.personas SET nombres = 'Dylan Santiago', apellidos = 'Daza Cifuentes' WHERE id_personas = 285 AND nombres = 'DYLAN SANTIAGO' AND apellidos = 'DAZA CIFUENTES';
-- DYLAN STIVEN PEREZ RENGIFO -> Dylan Stiven Perez Rengifo
UPDATE imcreati_datam.personas SET nombres = 'Dylan Stiven', apellidos = 'Perez Rengifo' WHERE id_personas = 286 AND nombres = 'DYLAN STIVEN' AND apellidos = 'PEREZ RENGIFO';
-- DYLAN THIAGO ACEVEDO YOUNG -> Dylan Thiago Acevedo Young
UPDATE imcreati_datam.personas SET nombres = 'Dylan Thiago', apellidos = 'Acevedo Young' WHERE id_personas = 287 AND nombres = 'DYLAN THIAGO' AND apellidos = 'ACEVEDO YOUNG';
-- EDDIER ENRRIQUE JIMENEZ PIAMBA -> Eddier Enrrique Jimenez Piamba
UPDATE imcreati_datam.personas SET nombres = 'Eddier Enrrique', apellidos = 'Jimenez Piamba' WHERE id_personas = 288 AND nombres = 'EDDIER ENRRIQUE' AND apellidos = 'JIMENEZ PIAMBA';
-- EDUARD FELIPE SANDOVAL CHAMIZAS -> Eduard Felipe Sandoval Chamizas
UPDATE imcreati_datam.personas SET nombres = 'Eduard Felipe', apellidos = 'Sandoval Chamizas' WHERE id_personas = 289 AND nombres = 'EDUARD FELIPE' AND apellidos = 'SANDOVAL CHAMIZAS';
-- EDWARD DANIEL RAMIREZ HOLGUIN -> Edward Daniel Ramirez Holguin
UPDATE imcreati_datam.personas SET nombres = 'Edward Daniel', apellidos = 'Ramirez Holguin' WHERE id_personas = 290 AND nombres = 'EDWARD DANIEL' AND apellidos = 'RAMIREZ HOLGUIN';
-- EDWIN JHOAN CAMPO GUERRERO -> Edwin Jhoan Campo Guerrero
UPDATE imcreati_datam.personas SET nombres = 'Edwin Jhoan', apellidos = 'Campo Guerrero' WHERE id_personas = 291 AND nombres = 'EDWIN JHOAN' AND apellidos = 'CAMPO GUERRERO';
-- EDWIN SANTIAGO MONTOYA IPIA -> Edwin Santiago Montoya Ipia
UPDATE imcreati_datam.personas SET nombres = 'Edwin Santiago', apellidos = 'Montoya Ipia' WHERE id_personas = 292 AND nombres = 'EDWIN SANTIAGO' AND apellidos = 'MONTOYA IPIA';
-- EILEEN TATIANA VALERO TOMBE -> Eileen Tatiana Valero Tombe
UPDATE imcreati_datam.personas SET nombres = 'Eileen Tatiana', apellidos = 'Valero Tombe' WHERE id_personas = 293 AND nombres = 'EILEEN TATIANA' AND apellidos = 'VALERO TOMBE';
-- ELAYS ALHANA URQUIZO PONCE -> Elays Alhana Urquizo Ponce
UPDATE imcreati_datam.personas SET nombres = 'Elays Alhana', apellidos = 'Urquizo Ponce' WHERE id_personas = 294 AND nombres = 'ELAYS ALHANA' AND apellidos = 'URQUIZO PONCE';
-- ELIAN ENRIQUE TABARES LUCUMI -> Elian Enrique Tabares Lucumi
UPDATE imcreati_datam.personas SET nombres = 'Elian Enrique', apellidos = 'Tabares Lucumi' WHERE id_personas = 295 AND nombres = 'ELIAN ENRIQUE' AND apellidos = 'TABARES LUCUMI';
-- ELIAN JOSE MUÑ‘OZ YONDA -> Elian Jose Muñoz Yonda
UPDATE imcreati_datam.personas SET nombres = 'Elian Jose', apellidos = 'Muñoz Yonda' WHERE id_personas = 296 AND nombres = 'ELIAN JOSE' AND apellidos = 'MUÑ‘OZ YONDA';
-- ELIANA COLLAHUAZO -> Eliana Collahuazo
UPDATE imcreati_datam.personas SET nombres = 'Eliana', apellidos = 'Collahuazo' WHERE id_personas = 297 AND nombres = 'ELIANA' AND apellidos = 'COLLAHUAZO';
-- ELIZABETH BENAVIDEZ -> Elizabeth Benavidez
UPDATE imcreati_datam.personas SET nombres = 'Elizabeth', apellidos = 'Benavidez' WHERE id_personas = 298 AND nombres = 'ELIZABETH ' AND apellidos = 'BENAVIDEZ';
-- EMANUEL VIVAS ESCOBAR -> Emanuel Vivas Escobar
UPDATE imcreati_datam.personas SET nombres = 'Emanuel', apellidos = 'Vivas Escobar' WHERE id_personas = 300 AND nombres = 'EMANUEL' AND apellidos = 'VIVAS ESCOBAR';
-- EMANUEL VARELA ALVAREZ -> Emanuel Varela Alvarez
UPDATE imcreati_datam.personas SET nombres = 'Emanuel', apellidos = 'Varela Alvarez' WHERE id_personas = 301 AND nombres = 'EMANUEL' AND apellidos = 'VARELA ALVAREZ';
-- EMANUEL DUARTE COY -> Emanuel Duarte Coy
UPDATE imcreati_datam.personas SET nombres = 'Emanuel', apellidos = 'Duarte Coy' WHERE id_personas = 299 AND nombres = 'EMANUEL' AND apellidos = 'DUARTE COY';
-- EMANUEL HURTADO LALINDE -> Emanuel Hurtado Lalinde
UPDATE imcreati_datam.personas SET nombres = 'Emanuel', apellidos = 'Hurtado Lalinde' WHERE id_personas = 302 AND nombres = 'EMANUEL' AND apellidos = 'HURTADO LALINDE';
-- EMANUEL VIAFARA ESCOBAR -> Emanuel Viafara Escobar
UPDATE imcreati_datam.personas SET nombres = 'Emanuel', apellidos = 'Viafara Escobar' WHERE id_personas = 303 AND nombres = 'EMANUEL' AND apellidos = 'VIAFARA ESCOBAR';
-- EMANUEL REYES CASTAÃ‘EDA -> Emanuel Reyes Castañeda
UPDATE imcreati_datam.personas SET nombres = 'Emanuel', apellidos = 'Reyes Castañeda' WHERE id_personas = 304 AND nombres = 'EMANUEL ' AND apellidos = 'REYES CASTAÃ‘EDA';
-- EMANUEL MUÃƑÂ‘OZ BELTRAN -> Emanuel Muñoz Beltran
UPDATE imcreati_datam.personas SET nombres = 'Emanuel', apellidos = 'Muñoz Beltran' WHERE id_personas = 305 AND nombres = 'EMANUEL ' AND apellidos = 'MUÃƑÂ‘OZ BELTRAN';
-- EMANUEL ALEXANDER RODRIGUEZ ANDRADE -> Emanuel Alexander Rodriguez Andrade
UPDATE imcreati_datam.personas SET nombres = 'Emanuel Alexander', apellidos = 'Rodriguez Andrade' WHERE id_personas = 306 AND nombres = 'EMANUEL ALEXANDER' AND apellidos = 'RODRIGUEZ ANDRADE';
-- EMELY VALERIA PAVI GUEJIA -> Emely Valeria Pavi Guejia
UPDATE imcreati_datam.personas SET nombres = 'Emely Valeria', apellidos = 'Pavi Guejia' WHERE id_personas = 307 AND nombres = 'EMELY VALERIA' AND apellidos = 'PAVI GUEJIA';
-- EMERSON JAIR RIASCOS MENESES -> Emerson Jair Riascos Meneses
UPDATE imcreati_datam.personas SET nombres = 'Emerson Jair', apellidos = 'Riascos Meneses' WHERE id_personas = 308 AND nombres = 'EMERSON JAIR' AND apellidos = 'RIASCOS MENESES';
-- EMILIA ELENA RAMOS S. -> Emilia Elena Ramos S.
UPDATE imcreati_datam.personas SET nombres = 'Emilia Elena', apellidos = 'Ramos S.' WHERE id_personas = 309 AND nombres = 'EMILIA ELENA' AND apellidos = 'RAMOS S.';
-- EMILIO CRESPO VALENCIA -> Emilio Crespo Valencia
UPDATE imcreati_datam.personas SET nombres = 'Emilio', apellidos = 'Crespo Valencia' WHERE id_personas = 310 AND nombres = 'EMILIO' AND apellidos = 'CRESPO VALENCIA';
-- EMILLY FLOREZ USURIAGA -> Emilly Florez Usuriaga
UPDATE imcreati_datam.personas SET nombres = 'Emilly', apellidos = 'Florez Usuriaga' WHERE id_personas = 311 AND nombres = 'EMILLY' AND apellidos = 'FLOREZ USURIAGA';
-- EMILY CLAROS VASQUEZ -> Emily Claros Vasquez
UPDATE imcreati_datam.personas SET nombres = 'Emily', apellidos = 'Claros Vasquez' WHERE id_personas = 312 AND nombres = 'EMILY' AND apellidos = 'CLAROS VASQUEZ';
-- EMILY SALDAÑA QUINTERO -> Emily Saldaña Quintero
UPDATE imcreati_datam.personas SET nombres = 'Emily', apellidos = 'Saldaña Quintero' WHERE id_personas = 313 AND nombres = 'EMILY' AND apellidos = 'SALDAÑA QUINTERO';
-- EMILY JULIANA HERNANDEZ CADENA -> Emily Juliana Hernandez Cadena
UPDATE imcreati_datam.personas SET nombres = 'Emily Juliana', apellidos = 'Hernandez Cadena' WHERE id_personas = 314 AND nombres = 'EMILY JULIANA' AND apellidos = 'HERNANDEZ CADENA';
-- EMMAMUEL ALEXANDER MINA RAMOS -> Emmamuel Alexander Mina Ramos
UPDATE imcreati_datam.personas SET nombres = 'Emmamuel Alexander', apellidos = 'Mina Ramos' WHERE id_personas = 315 AND nombres = 'EMMAMUEL ALEXANDER' AND apellidos = 'MINA RAMOS ';
-- EMMANUEL VIVAS ESCOBAR -> Emmanuel Vivas Escobar
UPDATE imcreati_datam.personas SET nombres = 'Emmanuel', apellidos = 'Vivas Escobar' WHERE id_personas = 321 AND nombres = 'EMMANUEL' AND apellidos = 'VIVAS ESCOBAR';
-- EMMANUEL PIEDRAHITA ORDOÑEZ -> Emmanuel Piedrahita Ordoñez
UPDATE imcreati_datam.personas SET nombres = 'Emmanuel', apellidos = 'Piedrahita Ordoñez' WHERE id_personas = 322 AND nombres = 'EMMANUEL' AND apellidos = 'PIEDRAHITA ORDOÑEZ';
-- EMMANUEL HENAO FRANCO -> Emmanuel Henao Franco
UPDATE imcreati_datam.personas SET nombres = 'Emmanuel', apellidos = 'Henao Franco' WHERE id_personas = 320 AND nombres = 'EMMANUEL' AND apellidos = 'HENAO FRANCO';
-- EMMANUEL VIAFARA CARABALI -> Emmanuel Viafara Carabali
UPDATE imcreati_datam.personas SET nombres = 'Emmanuel', apellidos = 'Viafara Carabali' WHERE id_personas = 316 AND nombres = 'EMMANUEL' AND apellidos = 'VIAFARA CARABALI';
-- EMMANUEL CAICEDO SANDOVAL -> Emmanuel Caicedo Sandoval
UPDATE imcreati_datam.personas SET nombres = 'Emmanuel', apellidos = 'Caicedo Sandoval' WHERE id_personas = 317 AND nombres = 'EMMANUEL' AND apellidos = 'CAICEDO SANDOVAL';
-- EMMANUEL BETANCOURTH BANGUERO -> Emmanuel Betancourth Banguero
UPDATE imcreati_datam.personas SET nombres = 'Emmanuel', apellidos = 'Betancourth Banguero' WHERE id_personas = 318 AND nombres = 'EMMANUEL' AND apellidos = 'BETANCOURTH BANGUERO';
-- EMMANUEL OSORIO HENAO -> Emmanuel Osorio Henao
UPDATE imcreati_datam.personas SET nombres = 'Emmanuel', apellidos = 'Osorio Henao' WHERE id_personas = 319 AND nombres = 'EMMANUEL' AND apellidos = 'OSORIO HENAO';
-- EMMANUEL MINA MINA -> Emmanuel Mina Mina
UPDATE imcreati_datam.personas SET nombres = 'Emmanuel', apellidos = 'Mina Mina' WHERE id_personas = 323 AND nombres = 'EMMANUEL ' AND apellidos = 'MINA MINA ';
-- ENAR ALEXIS ANGULO BOLAÑOS -> Enar Alexis Angulo Bolaños
UPDATE imcreati_datam.personas SET nombres = 'Enar Alexis', apellidos = 'Angulo Bolaños' WHERE id_personas = 324 AND nombres = 'ENAR ALEXIS' AND apellidos = 'ANGULO BOLAÑOS';
-- ENHA GUADALUPE TOMBE RINCON -> Enha Guadalupe Tombe Rincon
UPDATE imcreati_datam.personas SET nombres = 'Enha Guadalupe', apellidos = 'Tombe Rincon' WHERE id_personas = 325 AND nombres = 'ENHA GUADALUPE' AND apellidos = 'TOMBE RINCON';
-- ERICA NORELY RUALES -> Erica Norely Ruales
UPDATE imcreati_datam.personas SET nombres = 'Erica Norely', apellidos = 'Ruales' WHERE id_personas = 326 AND nombres = 'ERICA NORELY' AND apellidos = 'RUALES';
-- ERICK JAVIER SANDOVAL ORTEGA -> Erick Javier Sandoval Ortega
UPDATE imcreati_datam.personas SET nombres = 'Erick Javier', apellidos = 'Sandoval Ortega' WHERE id_personas = 327 AND nombres = 'ERICK JAVIER' AND apellidos = 'SANDOVAL ORTEGA';
-- ERIKA ALEXANDRA CHARRIA ISAZA -> Erika Alexandra Charria Isaza
UPDATE imcreati_datam.personas SET nombres = 'Erika Alexandra', apellidos = 'Charria Isaza' WHERE id_personas = 328 AND nombres = 'ERIKA ALEXANDRA' AND apellidos = 'CHARRIA ISAZA';
-- ERIKA LORENA ISAZA C. -> Erika Lorena Isaza C.
UPDATE imcreati_datam.personas SET nombres = 'Erika Lorena', apellidos = 'Isaza C.' WHERE id_personas = 329 AND nombres = 'ERIKA LORENA' AND apellidos = 'ISAZA C.';
-- ESCALONA DUGLEIMA YELITZA -> Escalona Dugleima Yelitza
UPDATE imcreati_datam.personas SET nombres = 'Escalona', apellidos = 'Dugleima Yelitza' WHERE id_personas = 330 AND nombres = 'ESCALONA' AND apellidos = 'DUGLEIMA YELITZA';
-- ESTEBAN PARDO SANDOVAL -> Esteban Pardo Sandoval
UPDATE imcreati_datam.personas SET nombres = 'Esteban', apellidos = 'Pardo Sandoval' WHERE id_personas = 331 AND nombres = 'ESTEBAN' AND apellidos = 'PARDO SANDOVAL';
-- ESTEBAN ARCILA RIVERA -> Esteban Arcila Rivera
UPDATE imcreati_datam.personas SET nombres = 'Esteban', apellidos = 'Arcila Rivera' WHERE id_personas = 334 AND nombres = 'ESTEBAN ' AND apellidos = 'ARCILA RIVERA';
-- ESTEBAN MORA COLLAZOS -> Esteban Mora Collazos
UPDATE imcreati_datam.personas SET nombres = 'Esteban', apellidos = 'Mora Collazos' WHERE id_personas = 333 AND nombres = 'ESTEBAN ' AND apellidos = 'MORA COLLAZOS ';
-- ESTEBAN CASTILLO IMBACHI -> Esteban Castillo Imbachi
UPDATE imcreati_datam.personas SET nombres = 'Esteban', apellidos = 'Castillo Imbachi' WHERE id_personas = 332 AND nombres = 'ESTEBAN ' AND apellidos = 'CASTILLO IMBACHI';
-- ESTEBAN A. LOBOA A. -> Esteban A. Loboa A.
UPDATE imcreati_datam.personas SET nombres = 'Esteban A.', apellidos = 'Loboa A.' WHERE id_personas = 335 AND nombres = 'ESTEBAN A.' AND apellidos = 'LOBOA A.';
-- ESTEBAN DAVID VALENCIA VASQUEZ -> Esteban David Valencia Vasquez
UPDATE imcreati_datam.personas SET nombres = 'Esteban David', apellidos = 'Valencia Vasquez' WHERE id_personas = 336 AND nombres = 'ESTEBAN DAVID ' AND apellidos = 'VALENCIA VASQUEZ';
-- ESTEBAN SANTIAGO NIEVES ENCARNACION -> Esteban Santiago Nieves Encarnacion
UPDATE imcreati_datam.personas SET nombres = 'Esteban Santiago', apellidos = 'Nieves Encarnacion' WHERE id_personas = 337 AND nombres = 'ESTEBAN SANTIAGO' AND apellidos = 'NIEVES ENCARNACION ';
-- ESTEFANNY CAMILA RIVAS NARVAEZ -> Estefanny Camila Rivas Narvaez
UPDATE imcreati_datam.personas SET nombres = 'Estefanny Camila', apellidos = 'Rivas Narvaez' WHERE id_personas = 338 AND nombres = 'ESTEFANNY CAMILA' AND apellidos = 'RIVAS NARVAEZ';
-- ESTEFANY GIRALDO HORTUA -> Estefany Giraldo Hortua
UPDATE imcreati_datam.personas SET nombres = 'Estefany', apellidos = 'Giraldo Hortua' WHERE id_personas = 339 AND nombres = 'ESTEFANY' AND apellidos = 'GIRALDO HORTUA';
-- ESTHER A. PINZON S. -> Esther A. Pinzon S.
UPDATE imcreati_datam.personas SET nombres = 'Esther A.', apellidos = 'Pinzon S.' WHERE id_personas = 340 AND nombres = 'ESTHER A.' AND apellidos = 'PINZON S.';
-- ETHAN GAEL SALAZAR PAZU -> Ethan Gael Salazar Pazu
UPDATE imcreati_datam.personas SET nombres = 'Ethan Gael', apellidos = 'Salazar Pazu' WHERE id_personas = 341 AND nombres = 'ETHAN GAEL' AND apellidos = 'SALAZAR PAZU';
-- EULER MARINO LASSO -> Euler Marino Lasso
UPDATE imcreati_datam.personas SET nombres = 'Euler Marino', apellidos = 'Lasso' WHERE id_personas = 342 AND nombres = 'EULER MARINO' AND apellidos = 'LASSO';
-- EVAN FREDT MONRROY FORERO -> Evan Fredt Monrroy Forero
UPDATE imcreati_datam.personas SET nombres = 'Evan Fredt', apellidos = 'Monrroy Forero' WHERE id_personas = 343 AND nombres = 'EVAN FREDT' AND apellidos = 'MONRROY FORERO';
-- EVELIN DANIELA AMU MARTINEZ -> Evelin Daniela Amu Martinez
UPDATE imcreati_datam.personas SET nombres = 'Evelin Daniela', apellidos = 'Amu Martinez' WHERE id_personas = 344 AND nombres = 'EVELIN DANIELA' AND apellidos = 'AMU MARTINEZ';
-- EVELIN SKARLIN ROJAS PAJA -> Evelin Skarlin Rojas Paja
UPDATE imcreati_datam.personas SET nombres = 'Evelin Skarlin', apellidos = 'Rojas Paja' WHERE id_personas = 345 AND nombres = 'EVELIN SKARLIN' AND apellidos = 'ROJAS PAJA';
-- EVELLYN SHARLOT ROJAS PAJA -> Evellyn Sharlot Rojas Paja
UPDATE imcreati_datam.personas SET nombres = 'Evellyn Sharlot', apellidos = 'Rojas Paja' WHERE id_personas = 346 AND nombres = 'EVELLYN SHARLOT' AND apellidos = 'ROJAS PAJA';
-- EVELYN DAYANA TABORDA PEÑA -> Evelyn Dayana Taborda Peña
UPDATE imcreati_datam.personas SET nombres = 'Evelyn Dayana', apellidos = 'Taborda Peña' WHERE id_personas = 347 AND nombres = 'EVELYN DAYANA' AND apellidos = 'TABORDA PEÑA';
-- EVELYN PAOLA SARMIENTO E. -> Evelyn Paola Sarmiento E.
UPDATE imcreati_datam.personas SET nombres = 'Evelyn Paola', apellidos = 'Sarmiento E.' WHERE id_personas = 348 AND nombres = 'EVELYN PAOLA' AND apellidos = 'SARMIENTO E.';
-- EVELYN SKARIN ROSAS PAJA -> Evelyn Skarin Rosas Paja
UPDATE imcreati_datam.personas SET nombres = 'Evelyn Skarin', apellidos = 'Rosas Paja' WHERE id_personas = 349 AND nombres = 'EVELYN SKARIN' AND apellidos = 'ROSAS PAJA';
-- EVELYN VALERIA CASTILLO MINA -> Evelyn Valeria Castillo Mina
UPDATE imcreati_datam.personas SET nombres = 'Evelyn Valeria', apellidos = 'Castillo Mina' WHERE id_personas = 350 AND nombres = 'EVELYN VALERIA' AND apellidos = 'CASTILLO MINA';
-- EYLEN SOFIA OREJUELA CHOCUE -> Eylen Sofia Orejuela Chocue
UPDATE imcreati_datam.personas SET nombres = 'Eylen Sofia', apellidos = 'Orejuela Chocue' WHERE id_personas = 351 AND nombres = 'EYLEN SOFIA' AND apellidos = 'OREJUELA CHOCUE ';
-- EYMI MENECES BELTRAN -> Eymi Meneces Beltran
UPDATE imcreati_datam.personas SET nombres = 'Eymi', apellidos = 'Meneces Beltran' WHERE id_personas = 352 AND nombres = 'EYMI ' AND apellidos = 'MENECES BELTRAN';
-- FABER ALEICER GUIETIO CRUZ -> Faber Aleicer Guietio Cruz
UPDATE imcreati_datam.personas SET nombres = 'Faber Aleicer', apellidos = 'Guietio Cruz' WHERE id_personas = 353 AND nombres = 'FABER ALEICER' AND apellidos = 'GUIETIO CRUZ';
-- FABIAN A. IRIARTE CASTRO -> Fabian A. Iriarte Castro
UPDATE imcreati_datam.personas SET nombres = 'Fabian A.', apellidos = 'Iriarte Castro' WHERE id_personas = 354 AND nombres = 'FABIAN A.' AND apellidos = 'IRIARTE CASTRO';
-- FABIAN ANDRES BOLAÑOS ROSERO -> Fabian Andres Bolaños Rosero
UPDATE imcreati_datam.personas SET nombres = 'Fabian Andres', apellidos = 'Bolaños Rosero' WHERE id_personas = 357 AND nombres = 'FABIAN ANDRES' AND apellidos = 'BOLAÑOS ROSERO';
-- FABIAN ANDRES MEDINA GARCIA -> Fabian Andres Medina Garcia
UPDATE imcreati_datam.personas SET nombres = 'Fabian Andres', apellidos = 'Medina Garcia' WHERE id_personas = 355 AND nombres = 'FABIAN ANDRES' AND apellidos = 'MEDINA GARCIA';
-- FABIAN ANDRES MINA SANDOVAL -> Fabian Andres Mina Sandoval
UPDATE imcreati_datam.personas SET nombres = 'Fabian Andres', apellidos = 'Mina Sandoval' WHERE id_personas = 356 AND nombres = 'FABIAN ANDRES' AND apellidos = 'MINA SANDOVAL';
-- FABIAN IVAN BARRIOS PACUE -> Fabian Ivan Barrios Pacue
UPDATE imcreati_datam.personas SET nombres = 'Fabian Ivan', apellidos = 'Barrios Pacue' WHERE id_personas = 358 AND nombres = 'FABIAN IVAN' AND apellidos = 'BARRIOS PACUE';
-- FABIO A. ZAMBRANO -> Fabio A. Zambrano
UPDATE imcreati_datam.personas SET nombres = 'Fabio A.', apellidos = 'Zambrano' WHERE id_personas = 359 AND nombres = 'FABIO A.' AND apellidos = 'ZAMBRANO';
-- FABIOLA SOLARTE -> Fabiola Solarte
UPDATE imcreati_datam.personas SET nombres = 'Fabiola', apellidos = 'Solarte' WHERE id_personas = 360 AND nombres = 'FABIOLA' AND apellidos = 'SOLARTE';
-- FANOR VALENCIA GARCIA -> Fanor Valencia Garcia
UPDATE imcreati_datam.personas SET nombres = 'Fanor', apellidos = 'Valencia Garcia' WHERE id_personas = 361 AND nombres = 'FANOR' AND apellidos = 'VALENCIA GARCIA';
-- FARID LEITON BOTINA -> Farid Leiton Botina
UPDATE imcreati_datam.personas SET nombres = 'Farid', apellidos = 'Leiton Botina' WHERE id_personas = 362 AND nombres = 'FARID' AND apellidos = 'LEITON BOTINA';
-- FARID CAMILO VASQUEZ V. -> Farid Camilo Vasquez V.
UPDATE imcreati_datam.personas SET nombres = 'Farid Camilo', apellidos = 'Vasquez V.' WHERE id_personas = 364 AND nombres = 'FARID CAMILO' AND apellidos = 'VASQUEZ V.';
-- FARID CAMILO CRUZ BURBANO -> Farid Camilo Cruz Burbano
UPDATE imcreati_datam.personas SET nombres = 'Farid Camilo', apellidos = 'Cruz Burbano' WHERE id_personas = 363 AND nombres = 'FARID CAMILO' AND apellidos = 'CRUZ BURBANO';
-- FELIPE FIGUEROA LEGIZAMON -> Felipe Figueroa Legizamon
UPDATE imcreati_datam.personas SET nombres = 'Felipe', apellidos = 'Figueroa Legizamon' WHERE id_personas = 365 AND nombres = 'FELIPE' AND apellidos = 'FIGUEROA LEGIZAMON';
-- FHARES JAFETH RAMOS ERAZO -> Fhares Jafeth Ramos Erazo
UPDATE imcreati_datam.personas SET nombres = 'Fhares Jafeth', apellidos = 'Ramos Erazo' WHERE id_personas = 366 AND nombres = 'FHARES JAFETH' AND apellidos = 'RAMOS ERAZO';
-- FIGUEROA LEGUIZAMON FELIPE -> Figueroa Leguizamon Felipe
UPDATE imcreati_datam.personas SET nombres = 'Figueroa Leguizamon', apellidos = 'Felipe' WHERE id_personas = 367 AND nombres = 'FIGUEROA LEGUIZAMON' AND apellidos = 'FELIPE';
-- FLOR NATALIA CORREA ARROLLO -> Flor Natalia Correa Arrollo
UPDATE imcreati_datam.personas SET nombres = 'Flor Natalia', apellidos = 'Correa Arrollo' WHERE id_personas = 368 AND nombres = 'FLOR NATALIA' AND apellidos = 'CORREA ARROLLO';
-- FRANCISCO JAVIER CORREA ARROLLO -> Francisco Javier Correa Arrollo
UPDATE imcreati_datam.personas SET nombres = 'Francisco Javier', apellidos = 'Correa Arrollo' WHERE id_personas = 369 AND nombres = 'FRANCISCO JAVIER' AND apellidos = 'CORREA ARROLLO';
-- FRANCY ELENA MINA ZAPATA -> Francy Elena Mina Zapata
UPDATE imcreati_datam.personas SET nombres = 'Francy Elena', apellidos = 'Mina Zapata' WHERE id_personas = 370 AND nombres = 'FRANCY ELENA' AND apellidos = 'MINA ZAPATA';
-- FRANK CAMILO GONZALES ABONIA -> Frank Camilo Gonzales Abonia
UPDATE imcreati_datam.personas SET nombres = 'Frank Camilo', apellidos = 'Gonzales Abonia' WHERE id_personas = 371 AND nombres = 'FRANK CAMILO' AND apellidos = 'GONZALES ABONIA';
-- FRANK JHOAN MOYA FERNANDEZ -> Frank Jhoan Moya Fernandez
UPDATE imcreati_datam.personas SET nombres = 'Frank Jhoan', apellidos = 'Moya Fernandez' WHERE id_personas = 372 AND nombres = 'FRANK JHOAN' AND apellidos = 'MOYA FERNANDEZ';
-- FRANKIER ANDRES VIDAL MEJIA -> Frankier Andres Vidal Mejia
UPDATE imcreati_datam.personas SET nombres = 'Frankier Andres', apellidos = 'Vidal Mejia' WHERE id_personas = 373 AND nombres = 'FRANKIER ANDRES' AND apellidos = 'VIDAL MEJIA';
-- FRANYELI CAROLINA SUAREZ NAVARRO -> Franyeli Carolina Suarez Navarro
UPDATE imcreati_datam.personas SET nombres = 'Franyeli Carolina', apellidos = 'Suarez Navarro' WHERE id_personas = 374 AND nombres = 'FRANYELI CAROLINA' AND apellidos = 'SUAREZ NAVARRO';
-- FREDERIC JOSUE ORTEGA VILLAREAL -> Frederic Josue Ortega Villareal
UPDATE imcreati_datam.personas SET nombres = 'Frederic Josue', apellidos = 'Ortega Villareal' WHERE id_personas = 375 AND nombres = 'FREDERIC JOSUE' AND apellidos = 'ORTEGA VILLAREAL';
-- FREDERICK FRANCOYS ILARRAZA ESTANGA -> Frederick Francoys Ilarraza Estanga
UPDATE imcreati_datam.personas SET nombres = 'Frederick Francoys', apellidos = 'Ilarraza Estanga' WHERE id_personas = 376 AND nombres = 'FREDERICK FRANCOYS' AND apellidos = 'ILARRAZA ESTANGA';
-- GABRIEL CORDOBA HERNANDEZ -> Gabriel Cordoba Hernandez
UPDATE imcreati_datam.personas SET nombres = 'Gabriel', apellidos = 'Cordoba Hernandez' WHERE id_personas = 377 AND nombres = 'GABRIEL' AND apellidos = 'CORDOBA HERNANDEZ ';
-- GABRIEL VIAFARA MEDINA -> Gabriel Viafara Medina
UPDATE imcreati_datam.personas SET nombres = 'Gabriel', apellidos = 'Viafara Medina' WHERE id_personas = 378 AND nombres = 'GABRIEL' AND apellidos = 'VIAFARA MEDINA';
-- GABRIEL ALEJANDRO ARIAS NAVARRO -> Gabriel Alejandro Arias Navarro
UPDATE imcreati_datam.personas SET nombres = 'Gabriel Alejandro', apellidos = 'Arias Navarro' WHERE id_personas = 379 AND nombres = 'GABRIEL ALEJANDRO' AND apellidos = 'ARIAS NAVARRO';
-- GABRIEL STIVEN VACA QUIGUA -> Gabriel Stiven Vaca Quigua
UPDATE imcreati_datam.personas SET nombres = 'Gabriel Stiven', apellidos = 'Vaca Quigua' WHERE id_personas = 380 AND nombres = 'GABRIEL STIVEN' AND apellidos = 'VACA QUIGUA';
-- GABRIELA BONILLA SERNA -> Gabriela Bonilla Serna
UPDATE imcreati_datam.personas SET nombres = 'Gabriela', apellidos = 'Bonilla Serna' WHERE id_personas = 388 AND nombres = 'GABRIELA' AND apellidos = 'BONILLA SERNA';
-- GABRIELA MORENO CORDOBA -> Gabriela Moreno Cordoba
UPDATE imcreati_datam.personas SET nombres = 'Gabriela', apellidos = 'Moreno Cordoba' WHERE id_personas = 389 AND nombres = 'GABRIELA' AND apellidos = 'MORENO CORDOBA';
-- GABRIELA RENGIFO CABRERA -> Gabriela Rengifo Cabrera
UPDATE imcreati_datam.personas SET nombres = 'Gabriela', apellidos = 'Rengifo Cabrera' WHERE id_personas = 381 AND nombres = 'GABRIELA' AND apellidos = 'RENGIFO CABRERA ';
-- GABRIELA GUERRA ANDRADE -> Gabriela Guerra Andrade
UPDATE imcreati_datam.personas SET nombres = 'Gabriela', apellidos = 'Guerra Andrade' WHERE id_personas = 386 AND nombres = 'GABRIELA' AND apellidos = 'GUERRA ANDRADE';
-- GABRIELA CARABALI MOSQUERA -> Gabriela Carabali Mosquera
UPDATE imcreati_datam.personas SET nombres = 'Gabriela', apellidos = 'Carabali Mosquera' WHERE id_personas = 387 AND nombres = 'GABRIELA' AND apellidos = 'CARABALI MOSQUERA';
-- GABRIELA PETREL DIAZ -> Gabriela Petrel Diaz
UPDATE imcreati_datam.personas SET nombres = 'Gabriela', apellidos = 'Petrel Diaz' WHERE id_personas = 382 AND nombres = 'GABRIELA' AND apellidos = 'PETREL DIAZ';
-- GABRIELA DIAZ ZUÃ‘IGA -> Gabriela Diaz Zuñiga
UPDATE imcreati_datam.personas SET nombres = 'Gabriela', apellidos = 'Diaz Zuñiga' WHERE id_personas = 383 AND nombres = 'GABRIELA' AND apellidos = 'DIAZ ZUÃ‘IGA';
-- GABRIELA NAZARIT ROTAVISTA -> Gabriela Nazarit Rotavista
UPDATE imcreati_datam.personas SET nombres = 'Gabriela', apellidos = 'Nazarit Rotavista' WHERE id_personas = 384 AND nombres = 'GABRIELA' AND apellidos = 'NAZARIT ROTAVISTA';
-- GABRIELA GOMEZ LLANOS -> Gabriela Gomez Llanos
UPDATE imcreati_datam.personas SET nombres = 'Gabriela', apellidos = 'Gomez Llanos' WHERE id_personas = 385 AND nombres = 'GABRIELA' AND apellidos = 'GOMEZ LLANOS';
-- GABRIELA PUERTA GALVIS -> Gabriela Puerta Galvis
UPDATE imcreati_datam.personas SET nombres = 'Gabriela', apellidos = 'Puerta Galvis' WHERE id_personas = 390 AND nombres = 'GABRIELA' AND apellidos = 'PUERTA GALVIS';
-- GABRIELA SOLIS OLIVAR -> Gabriela Solis Olivar
UPDATE imcreati_datam.personas SET nombres = 'Gabriela', apellidos = 'Solis Olivar' WHERE id_personas = 391 AND nombres = 'GABRIELA' AND apellidos = 'SOLIS OLIVAR';
-- GABRIELA LEDEZMA -> Gabriela Ledezma
UPDATE imcreati_datam.personas SET nombres = 'Gabriela', apellidos = 'Ledezma' WHERE id_personas = 392 AND nombres = 'GABRIELA' AND apellidos = 'LEDEZMA ';
-- GABRIELA CARO BONILLA -> Gabriela Caro Bonilla
UPDATE imcreati_datam.personas SET nombres = 'Gabriela', apellidos = 'Caro Bonilla' WHERE id_personas = 393 AND nombres = 'GABRIELA ' AND apellidos = 'CARO BONILLA';
-- GABRIELA ESCAMILLA ISAZA -> Gabriela Escamilla Isaza
UPDATE imcreati_datam.personas SET nombres = 'Gabriela', apellidos = 'Escamilla Isaza' WHERE id_personas = 394 AND nombres = 'GABRIELA  ' AND apellidos = 'ESCAMILLA ISAZA ';
-- GARCIA MORENO JEAN PIERRE -> Garcia Moreno Jean Pierre
UPDATE imcreati_datam.personas SET nombres = 'Garcia Moreno', apellidos = 'Jean Pierre' WHERE id_personas = 395 AND nombres = 'GARCIA MORENO' AND apellidos = 'JEAN PIERRE';
-- GEHARD SMITH OSORIO CASTRO -> Gehard Smith Osorio Castro
UPDATE imcreati_datam.personas SET nombres = 'Gehard Smith', apellidos = 'Osorio Castro' WHERE id_personas = 396 AND nombres = 'GEHARD SMITH' AND apellidos = 'OSORIO CASTRO';
-- GEILES VANESSA ALVAREZ FONTALVO -> Geiles Vanessa Alvarez Fontalvo
UPDATE imcreati_datam.personas SET nombres = 'Geiles Vanessa', apellidos = 'Alvarez Fontalvo' WHERE id_personas = 397 AND nombres = 'GEILES VANESSA' AND apellidos = 'ALVAREZ FONTALVO';
-- GERALDING TALIANA LARGO DICUE -> Geralding Taliana Largo Dicue
UPDATE imcreati_datam.personas SET nombres = 'Geralding Taliana', apellidos = 'Largo Dicue' WHERE id_personas = 398 AND nombres = 'GERALDING TALIANA' AND apellidos = 'LARGO DICUE';
-- GERARDINE FAJARDO SANCHEZ -> Gerardine Fajardo Sanchez
UPDATE imcreati_datam.personas SET nombres = 'Gerardine', apellidos = 'Fajardo Sanchez' WHERE id_personas = 399 AND nombres = 'GERARDINE' AND apellidos = 'FAJARDO SANCHEZ';
-- GERLY PAOLA HERRERA CRUZ -> Gerly Paola Herrera Cruz
UPDATE imcreati_datam.personas SET nombres = 'Gerly Paola', apellidos = 'Herrera Cruz' WHERE id_personas = 400 AND nombres = 'GERLY PAOLA' AND apellidos = 'HERRERA CRUZ';
-- GERMAN ZUÑIGA SANCHEZ -> German Zuñiga Sanchez
UPDATE imcreati_datam.personas SET nombres = 'German', apellidos = 'Zuñiga Sanchez' WHERE id_personas = 401 AND nombres = 'GERMAN' AND apellidos = 'ZUÑIGA SANCHEZ';
-- GERMAN DAVID BETANCOURT T. -> German David Betancourt T.
UPDATE imcreati_datam.personas SET nombres = 'German David', apellidos = 'Betancourt T.' WHERE id_personas = 402 AND nombres = 'GERMAN DAVID' AND apellidos = 'BETANCOURT T.';
-- GERONIMO RODRIGUEZ ROSERO -> Geronimo Rodriguez Rosero
UPDATE imcreati_datam.personas SET nombres = 'Geronimo', apellidos = 'Rodriguez Rosero' WHERE id_personas = 403 AND nombres = 'GERONIMO' AND apellidos = 'RODRIGUEZ ROSERO';
-- GERSON ANDRES HERNANDEZ CAMPO -> Gerson Andres Hernandez Campo
UPDATE imcreati_datam.personas SET nombres = 'Gerson Andres', apellidos = 'Hernandez Campo' WHERE id_personas = 404 AND nombres = 'GERSON ANDRES' AND apellidos = 'HERNANDEZ CAMPO';
-- GHILARY RODRIGUEZ MORALES -> Ghilary Rodriguez Morales
UPDATE imcreati_datam.personas SET nombres = 'Ghilary', apellidos = 'Rodriguez Morales' WHERE id_personas = 405 AND nombres = 'GHILARY' AND apellidos = 'RODRIGUEZ MORALES';
-- GINA V. PERDOMO -> Gina V. Perdomo
UPDATE imcreati_datam.personas SET nombres = 'Gina V.', apellidos = 'Perdomo' WHERE id_personas = 406 AND nombres = 'GINA V.' AND apellidos = 'PERDOMO';
-- GIOVANNI NANDAR PAZ -> Giovanni Nandar Paz
UPDATE imcreati_datam.personas SET nombres = 'Giovanni', apellidos = 'Nandar Paz' WHERE id_personas = 407 AND nombres = 'GIOVANNI' AND apellidos = 'NANDAR PAZ';
-- GOMEZ POVEDA MANUELA -> Gomez Poveda Manuela
UPDATE imcreati_datam.personas SET nombres = 'Gomez Poveda', apellidos = 'Manuela' WHERE id_personas = 408 AND nombres = 'GOMEZ POVEDA' AND apellidos = 'MANUELA';
-- GREIBER JOSE MOLERO TORRES -> Greiber Jose Molero Torres
UPDATE imcreati_datam.personas SET nombres = 'Greiber Jose', apellidos = 'Molero Torres' WHERE id_personas = 409 AND nombres = 'GREIBER JOSE' AND apellidos = 'MOLERO TORRES';
-- GUSTAVO A. PAZ LUNA -> Gustavo A. Paz Luna
UPDATE imcreati_datam.personas SET nombres = 'Gustavo A.', apellidos = 'Paz Luna' WHERE id_personas = 410 AND nombres = 'GUSTAVO A.' AND apellidos = 'PAZ LUNA';
-- GUSTAVO ADOLFO SALAZAR CAÃ‘AS -> Gustavo Adolfo Salazar Cañas
UPDATE imcreati_datam.personas SET nombres = 'Gustavo Adolfo', apellidos = 'Salazar Cañas' WHERE id_personas = 411 AND nombres = 'GUSTAVO ADOLFO' AND apellidos = 'SALAZAR CAÃ‘AS';
-- HAE LUCIANA CASTILLO CHACON -> Hae Luciana Castillo Chacon
UPDATE imcreati_datam.personas SET nombres = 'Hae Luciana', apellidos = 'Castillo Chacon' WHERE id_personas = 412 AND nombres = 'HAE LUCIANA ' AND apellidos = 'CASTILLO CHACON';
-- HANNA CHARID TORREZ ORTEGA -> Hanna Charid Torrez Ortega
UPDATE imcreati_datam.personas SET nombres = 'Hanna Charid', apellidos = 'Torrez Ortega' WHERE id_personas = 413 AND nombres = 'HANNA CHARID' AND apellidos = 'TORREZ ORTEGA';
-- HANNA CHARID TORRES ORTEGA -> Hanna Charid Torres Ortega
UPDATE imcreati_datam.personas SET nombres = 'Hanna Charid', apellidos = 'Torres Ortega' WHERE id_personas = 414 AND nombres = 'HANNA CHARID ' AND apellidos = 'TORRES ORTEGA';
-- HANNA LUCIA MONTOYA ESCUE -> Hanna Lucia Montoya Escue
UPDATE imcreati_datam.personas SET nombres = 'Hanna Lucia', apellidos = 'Montoya Escue' WHERE id_personas = 415 AND nombres = 'HANNA LUCIA' AND apellidos = 'MONTOYA ESCUE';
-- HANNAH SOFIA ORDOÃƑÂƑÃ‚Â‘EZ RUIZ -> Hannah Sofia Ordoñez Ruiz
UPDATE imcreati_datam.personas SET nombres = 'Hannah Sofia', apellidos = 'Ordoñez Ruiz' WHERE id_personas = 416 AND nombres = 'HANNAH SOFIA' AND apellidos = 'ORDOÃƑÂƑÃ‚Â‘EZ RUIZ';
-- HARLEN GIOVANY MOLINA CARABALI -> Harlen Giovany Molina Carabali
UPDATE imcreati_datam.personas SET nombres = 'Harlen Giovany', apellidos = 'Molina Carabali' WHERE id_personas = 417 AND nombres = 'HARLEN GIOVANY' AND apellidos = 'MOLINA CARABALI';
-- HAROLD DAVID PERDOMO ROJAS -> Harold David Perdomo Rojas
UPDATE imcreati_datam.personas SET nombres = 'Harold David', apellidos = 'Perdomo Rojas' WHERE id_personas = 418 AND nombres = 'HAROLD DAVID' AND apellidos = 'PERDOMO ROJAS';
-- HEIDY DAYANNA GRIJALBA VIDAL -> Heidy Dayanna Grijalba Vidal
UPDATE imcreati_datam.personas SET nombres = 'Heidy Dayanna', apellidos = 'Grijalba Vidal' WHERE id_personas = 419 AND nombres = 'HEIDY DAYANNA' AND apellidos = 'GRIJALBA VIDAL';
-- HEILYN MARIANA RIOS LIZCANO -> Heilyn Mariana Rios Lizcano
UPDATE imcreati_datam.personas SET nombres = 'Heilyn Mariana', apellidos = 'Rios Lizcano' WHERE id_personas = 420 AND nombres = 'HEILYN MARIANA' AND apellidos = 'RIOS LIZCANO';
-- HELEN DAHIANNA VILLAFAÑE MEDINA -> Helen Dahianna Villafañe Medina
UPDATE imcreati_datam.personas SET nombres = 'Helen Dahianna', apellidos = 'Villafañe Medina' WHERE id_personas = 421 AND nombres = 'HELEN DAHIANNA' AND apellidos = 'VILLAFAÑE MEDINA';
-- HELEN DAHYANA VOLVERAS ANDRADE -> Helen Dahyana Volveras Andrade
UPDATE imcreati_datam.personas SET nombres = 'Helen Dahyana', apellidos = 'Volveras Andrade' WHERE id_personas = 422 AND nombres = 'HELEN DAHYANA' AND apellidos = 'VOLVERAS ANDRADE';
-- HELEN DAYANA OBANDO ALCALDE -> Helen Dayana Obando Alcalde
UPDATE imcreati_datam.personas SET nombres = 'Helen Dayana', apellidos = 'Obando Alcalde' WHERE id_personas = 423 AND nombres = 'HELEN DAYANA ' AND apellidos = 'OBANDO ALCALDE';
-- HELEN JARITZA GEMBUEL VITONAS -> Helen Jaritza Gembuel Vitonas
UPDATE imcreati_datam.personas SET nombres = 'Helen Jaritza', apellidos = 'Gembuel Vitonas' WHERE id_personas = 424 AND nombres = 'HELEN JARITZA' AND apellidos = 'GEMBUEL VITONAS';
-- HELEN SOPHIA QUENGUAN CHICA -> Helen Sophia Quenguan Chica
UPDATE imcreati_datam.personas SET nombres = 'Helen Sophia', apellidos = 'Quenguan Chica' WHERE id_personas = 425 AND nombres = 'HELEN SOPHIA ' AND apellidos = 'QUENGUAN CHICA ';
-- HELLEN BALANTA MORALES -> Hellen Balanta Morales
UPDATE imcreati_datam.personas SET nombres = 'Hellen', apellidos = 'Balanta Morales' WHERE id_personas = 426 AND nombres = 'HELLEN' AND apellidos = 'BALANTA MORALES';
-- HEMBER PAZ -> Hember Paz
UPDATE imcreati_datam.personas SET nombres = 'Hember', apellidos = 'Paz' WHERE id_personas = 427 AND nombres = 'HEMBER' AND apellidos = 'PAZ';
-- HEYLEN DAYANNA LOPEZ GUERRERO -> Heylen Dayanna Lopez Guerrero
UPDATE imcreati_datam.personas SET nombres = 'Heylen Dayanna', apellidos = 'Lopez Guerrero' WHERE id_personas = 428 AND nombres = 'HEYLEN DAYANNA ' AND apellidos = 'LOPEZ GUERRERO';
-- HIAM JHOEL QUITUMBO LABIO -> Hiam Jhoel Quitumbo Labio
UPDATE imcreati_datam.personas SET nombres = 'Hiam Jhoel', apellidos = 'Quitumbo Labio' WHERE id_personas = 429 AND nombres = 'HIAM JHOEL' AND apellidos = 'QUITUMBO LABIO';
-- HILARY SOFIA ALMANZA VERGARA -> Hilary Sofia Almanza Vergara
UPDATE imcreati_datam.personas SET nombres = 'Hilary Sofia', apellidos = 'Almanza Vergara' WHERE id_personas = 430 AND nombres = 'HILARY SOFIA' AND apellidos = 'ALMANZA VERGARA';
-- HUBER ALEXANDER VIVEROS TRUJILLO -> Huber Alexander Viveros Trujillo
UPDATE imcreati_datam.personas SET nombres = 'Huber Alexander', apellidos = 'Viveros Trujillo' WHERE id_personas = 431 AND nombres = 'HUBER ALEXANDER' AND apellidos = 'VIVEROS TRUJILLO';
-- IAN SAMUEL GARZON URBANO -> Ian Samuel Garzon Urbano
UPDATE imcreati_datam.personas SET nombres = 'Ian Samuel', apellidos = 'Garzon Urbano' WHERE id_personas = 432 AND nombres = 'IAN SAMUEL' AND apellidos = 'GARZON URBANO';
-- IAN SANTIAGO LUCUMI OROZCO -> Ian Santiago Lucumi Orozco
UPDATE imcreati_datam.personas SET nombres = 'Ian Santiago', apellidos = 'Lucumi Orozco' WHERE id_personas = 433 AND nombres = 'IAN SANTIAGO' AND apellidos = 'LUCUMI OROZCO';
-- IAN STEVEN CHANTRI GONZALEZ -> Ian Steven Chantri Gonzalez
UPDATE imcreati_datam.personas SET nombres = 'Ian Steven', apellidos = 'Chantri Gonzalez' WHERE id_personas = 434 AND nombres = 'IAN STEVEN' AND apellidos = 'CHANTRI GONZALEZ';
-- IAN YOSUE RIOFRIO GOMEZ -> Ian Yosue Riofrio Gomez
UPDATE imcreati_datam.personas SET nombres = 'Ian Yosue', apellidos = 'Riofrio Gomez' WHERE id_personas = 435 AND nombres = 'IAN YOSUE' AND apellidos = 'RIOFRIO GOMEZ';
-- IKER MARTINES GONZALES -> Iker Martines Gonzales
UPDATE imcreati_datam.personas SET nombres = 'Iker', apellidos = 'Martines Gonzales' WHERE id_personas = 436 AND nombres = 'IKER' AND apellidos = 'MARTINES GONZALES';
-- IKER SAMUEL ENRIQUEZ G. -> Iker Samuel Enriquez G.
UPDATE imcreati_datam.personas SET nombres = 'Iker Samuel', apellidos = 'Enriquez G.' WHERE id_personas = 437 AND nombres = 'IKER SAMUEL' AND apellidos = 'ENRIQUEZ G.';
-- IKER SAMUEL ENRIQUEZ GARCIA -> Iker Samuel Enriquez Garcia
UPDATE imcreati_datam.personas SET nombres = 'Iker Samuel', apellidos = 'Enriquez Garcia' WHERE id_personas = 438 AND nombres = 'IKER SAMUEL' AND apellidos = 'ENRIQUEZ GARCIA';
-- INGRID  NATALIA GONZALES ABONIA -> Ingrid Natalia Gonzales Abonia
UPDATE imcreati_datam.personas SET nombres = 'Ingrid Natalia', apellidos = 'Gonzales Abonia' WHERE id_personas = 439 AND nombres = 'INGRID  NATALIA ' AND apellidos = 'GONZALES ABONIA';
-- IRIS JHARY VASQUEZ QUIGUANAS -> Iris Jhary Vasquez Quiguanas
UPDATE imcreati_datam.personas SET nombres = 'Iris Jhary', apellidos = 'Vasquez Quiguanas' WHERE id_personas = 440 AND nombres = 'IRIS JHARY' AND apellidos = 'VASQUEZ QUIGUANAS';
-- IRIS MARIANA REYES OCHOA -> Iris Mariana Reyes Ochoa
UPDATE imcreati_datam.personas SET nombres = 'Iris Mariana', apellidos = 'Reyes Ochoa' WHERE id_personas = 441 AND nombres = 'IRIS MARIANA' AND apellidos = 'REYES OCHOA ';
-- ISAAC YESID VARGAS -> Isaac Yesid Vargas
UPDATE imcreati_datam.personas SET nombres = 'Isaac Yesid', apellidos = 'Vargas' WHERE id_personas = 442 AND nombres = 'ISAAC YESID ' AND apellidos = 'VARGAS ';
-- ISABEL CRISTINA ARIAS FERNANDEZ -> Isabel Cristina Arias Fernandez
UPDATE imcreati_datam.personas SET nombres = 'Isabel Cristina', apellidos = 'Arias Fernandez' WHERE id_personas = 443 AND nombres = 'ISABEL CRISTINA ' AND apellidos = 'ARIAS FERNANDEZ ';
-- ISABEL SOFIA MUÑOZ CRUZ -> Isabel Sofia Muñoz Cruz
UPDATE imcreati_datam.personas SET nombres = 'Isabel Sofia', apellidos = 'Muñoz Cruz' WHERE id_personas = 444 AND nombres = 'ISABEL SOFIA ' AND apellidos = 'MUÑOZ CRUZ ';
-- ISABEL SOPHIA HOLGUIN OROZCO -> Isabel Sophia Holguin Orozco
UPDATE imcreati_datam.personas SET nombres = 'Isabel Sophia', apellidos = 'Holguin Orozco' WHERE id_personas = 445 AND nombres = 'ISABEL SOPHIA' AND apellidos = 'HOLGUIN OROZCO';
-- ISABELA GOMEZ JIMENES -> Isabela Gomez Jimenes
UPDATE imcreati_datam.personas SET nombres = 'Isabela', apellidos = 'Gomez Jimenes' WHERE id_personas = 450 AND nombres = 'ISABELA' AND apellidos = 'GOMEZ JIMENES';
-- ISABELA CARABALI TUQUERRES -> Isabela Carabali Tuquerres
UPDATE imcreati_datam.personas SET nombres = 'Isabela', apellidos = 'Carabali Tuquerres' WHERE id_personas = 447 AND nombres = 'ISABELA' AND apellidos = 'CARABALI TUQUERRES';
-- ISABELA CRUZ CAMAYO -> Isabela Cruz Camayo
UPDATE imcreati_datam.personas SET nombres = 'Isabela', apellidos = 'Cruz Camayo' WHERE id_personas = 446 AND nombres = 'ISABELA' AND apellidos = 'CRUZ CAMAYO';
-- ISABELA SOTELO -> Isabela Sotelo
UPDATE imcreati_datam.personas SET nombres = 'Isabela', apellidos = 'Sotelo' WHERE id_personas = 448 AND nombres = 'ISABELA' AND apellidos = 'SOTELO';
-- ISABELA BRAN CHARA -> Isabela Bran Chara
UPDATE imcreati_datam.personas SET nombres = 'Isabela', apellidos = 'Bran Chara' WHERE id_personas = 449 AND nombres = 'ISABELA' AND apellidos = 'BRAN CHARA';
-- ISABELA RUIZ AGUDELO -> Isabela Ruiz Agudelo
UPDATE imcreati_datam.personas SET nombres = 'Isabela', apellidos = 'Ruiz Agudelo' WHERE id_personas = 451 AND nombres = 'ISABELA' AND apellidos = 'RUIZ AGUDELO';
-- ISABELA GOMEZ JIMENEZ -> Isabela Gomez Jimenez
UPDATE imcreati_datam.personas SET nombres = 'Isabela', apellidos = 'Gomez Jimenez' WHERE id_personas = 452 AND nombres = 'ISABELA ' AND apellidos = 'GOMEZ JIMENEZ ';
-- ISABELLA CAMACHO ESCOBAR -> Isabella Camacho Escobar
UPDATE imcreati_datam.personas SET nombres = 'Isabella', apellidos = 'Camacho Escobar' WHERE id_personas = 455 AND nombres = 'ISABELLA' AND apellidos = 'CAMACHO ESCOBAR';
-- ISABELLA ARARAT -> Isabella Ararat
UPDATE imcreati_datam.personas SET nombres = 'Isabella', apellidos = 'Ararat' WHERE id_personas = 456 AND nombres = 'ISABELLA' AND apellidos = 'ARARAT';
-- ISABELLA BERMUDEZ BOLAÃ‘OS -> Isabella Bermudez Bolaños
UPDATE imcreati_datam.personas SET nombres = 'Isabella', apellidos = 'Bermudez Bolaños' WHERE id_personas = 453 AND nombres = 'ISABELLA' AND apellidos = 'BERMUDEZ BOLAÃ‘OS';
-- ISABELLA BONILLA NIEVA -> Isabella Bonilla Nieva
UPDATE imcreati_datam.personas SET nombres = 'Isabella', apellidos = 'Bonilla Nieva' WHERE id_personas = 454 AND nombres = 'ISABELLA' AND apellidos = 'BONILLA NIEVA';
-- ISABELLA DIAZ PALACIOS -> Isabella Diaz Palacios
UPDATE imcreati_datam.personas SET nombres = 'Isabella', apellidos = 'Diaz Palacios' WHERE id_personas = 457 AND nombres = 'ISABELLA' AND apellidos = 'DIAZ PALACIOS';
-- ISABELLA GARCIA ORDOÃ‘EZ -> Isabella Garcia Ordoñez
UPDATE imcreati_datam.personas SET nombres = 'Isabella', apellidos = 'Garcia Ordoñez' WHERE id_personas = 458 AND nombres = 'ISABELLA ' AND apellidos = 'GARCIA ORDOÃ‘EZ ';
-- ISIS MARITZA GUERRERO PASCAL -> Isis Maritza Guerrero Pascal
UPDATE imcreati_datam.personas SET nombres = 'Isis Maritza', apellidos = 'Guerrero Pascal' WHERE id_personas = 459 AND nombres = 'ISIS MARITZA' AND apellidos = 'GUERRERO PASCAL';
-- ITZAIANNE LUCIANA GRIMALDOS DIAZ -> Itzaianne Luciana Grimaldos Diaz
UPDATE imcreati_datam.personas SET nombres = 'Itzaianne Luciana', apellidos = 'Grimaldos Diaz' WHERE id_personas = 460 AND nombres = 'ITZAIANNE LUCIANA ' AND apellidos = 'GRIMALDOS DIAZ ';
-- IVANA SOFIA ABONIA LOPERA -> Ivana Sofia Abonia Lopera
UPDATE imcreati_datam.personas SET nombres = 'Ivana Sofia', apellidos = 'Abonia Lopera' WHERE id_personas = 461 AND nombres = 'IVANA SOFIA' AND apellidos = 'ABONIA LOPERA';
-- IVANNA GOMEZ MOSQUERA -> Ivanna Gomez Mosquera
UPDATE imcreati_datam.personas SET nombres = 'Ivanna', apellidos = 'Gomez Mosquera' WHERE id_personas = 463 AND nombres = 'IVANNA' AND apellidos = 'GOMEZ MOSQUERA ';
-- IVANNA BALANTA RIASCOS -> Ivanna Balanta Riascos
UPDATE imcreati_datam.personas SET nombres = 'Ivanna', apellidos = 'Balanta Riascos' WHERE id_personas = 462 AND nombres = 'IVANNA' AND apellidos = 'BALANTA RIASCOS';
-- IVANNA GUERRERO RIVERA -> Ivanna Guerrero Rivera
UPDATE imcreati_datam.personas SET nombres = 'Ivanna', apellidos = 'Guerrero Rivera' WHERE id_personas = 464 AND nombres = 'IVANNA ' AND apellidos = 'GUERRERO RIVERA ';
-- IVANNA ISABEL ROMERO CIFUENTES -> Ivanna Isabel Romero Cifuentes
UPDATE imcreati_datam.personas SET nombres = 'Ivanna Isabel', apellidos = 'Romero Cifuentes' WHERE id_personas = 465 AND nombres = 'IVANNA ISABEL' AND apellidos = 'ROMERO CIFUENTES';
-- IVONNE YISELL LARRAHONDO SOLANO -> Ivonne Yisell Larrahondo Solano
UPDATE imcreati_datam.personas SET nombres = 'Ivonne Yisell', apellidos = 'Larrahondo Solano' WHERE id_personas = 466 AND nombres = 'IVONNE YISELL' AND apellidos = 'LARRAHONDO SOLANO ';
-- JAAN ESTEBAN ARCILA RIVERA -> Jaan Esteban Arcila Rivera
UPDATE imcreati_datam.personas SET nombres = 'Jaan Esteban', apellidos = 'Arcila Rivera' WHERE id_personas = 467 AND nombres = 'JAAN ESTEBAN' AND apellidos = 'ARCILA RIVERA';
-- JABER DUVAN COLLAZOS ARTURI -> Jaber Duvan Collazos Arturi
UPDATE imcreati_datam.personas SET nombres = 'Jaber Duvan', apellidos = 'Collazos Arturi' WHERE id_personas = 468 AND nombres = 'JABER DUVAN' AND apellidos = 'COLLAZOS ARTURI';
-- JACINTO ALEJANDRO GARCIA GALINDO -> Jacinto Alejandro Garcia Galindo
UPDATE imcreati_datam.personas SET nombres = 'Jacinto Alejandro', apellidos = 'Garcia Galindo' WHERE id_personas = 469 AND nombres = 'JACINTO ALEJANDRO' AND apellidos = 'GARCIA GALINDO';
-- JACKELINE CARABALI -> Jackeline Carabali
UPDATE imcreati_datam.personas SET nombres = 'Jackeline', apellidos = 'Carabali' WHERE id_personas = 470 AND nombres = 'JACKELINE' AND apellidos = 'CARABALI ';
-- JACOB ENAO BONILLA -> Jacob Enao Bonilla
UPDATE imcreati_datam.personas SET nombres = 'Jacob', apellidos = 'Enao Bonilla' WHERE id_personas = 471 AND nombres = 'JACOB' AND apellidos = 'ENAO BONILLA ';
-- JACOBO VELASCO VARGAS -> Jacobo Velasco Vargas
UPDATE imcreati_datam.personas SET nombres = 'Jacobo', apellidos = 'Velasco Vargas' WHERE id_personas = 472 AND nombres = 'JACOBO' AND apellidos = 'VELASCO VARGAS';
-- JACOBO CHILO BAENZ -> Jacobo Chilo Baenz
UPDATE imcreati_datam.personas SET nombres = 'Jacobo', apellidos = 'Chilo Baenz' WHERE id_personas = 473 AND nombres = 'JACOBO' AND apellidos = 'CHILO BAENZ';
-- JAEL CAMILO ORREGO GONZALES -> Jael Camilo Orrego Gonzales
UPDATE imcreati_datam.personas SET nombres = 'Jael Camilo', apellidos = 'Orrego Gonzales' WHERE id_personas = 474 AND nombres = 'JAEL CAMILO' AND apellidos = 'ORREGO GONZALES';
-- JAIRO ALEJANDRO CADENA GUERRERO -> Jairo Alejandro Cadena Guerrero
UPDATE imcreati_datam.personas SET nombres = 'Jairo Alejandro', apellidos = 'Cadena Guerrero' WHERE id_personas = 475 AND nombres = 'JAIRO ALEJANDRO' AND apellidos = 'CADENA GUERRERO';
-- JAIRO ANDRES GARCIA MARTINEZ -> Jairo Andres Garcia Martinez
UPDATE imcreati_datam.personas SET nombres = 'Jairo Andres', apellidos = 'Garcia Martinez' WHERE id_personas = 476 AND nombres = 'JAIRO ANDRES' AND apellidos = 'GARCIA MARTINEZ';
-- JANELLE SHARON NARVAEZ GARZON -> Janelle Sharon Narvaez Garzon
UPDATE imcreati_datam.personas SET nombres = 'Janelle Sharon', apellidos = 'Narvaez Garzon' WHERE id_personas = 477 AND nombres = 'JANELLE SHARON' AND apellidos = 'NARVAEZ GARZON';
-- JARTH NICOLEE BOTINA IMBACHI -> Jarth Nicolee Botina Imbachi
UPDATE imcreati_datam.personas SET nombres = 'Jarth Nicolee', apellidos = 'Botina Imbachi' WHERE id_personas = 478 AND nombres = 'JARTH NICOLEE' AND apellidos = 'BOTINA IMBACHI';
-- JAVIER BALANTA G. -> Javier Balanta G.
UPDATE imcreati_datam.personas SET nombres = 'Javier', apellidos = 'Balanta G.' WHERE id_personas = 479 AND nombres = 'JAVIER' AND apellidos = 'BALANTA G.';
-- JAVIER ANDRES MURILLO MOSQUERA -> Javier Andres Murillo Mosquera
UPDATE imcreati_datam.personas SET nombres = 'Javier Andres', apellidos = 'Murillo Mosquera' WHERE id_personas = 480 AND nombres = 'JAVIER ANDRES' AND apellidos = 'MURILLO MOSQUERA';
-- JAVIER ENRIQUE LARRAHONDO DIAZ -> Javier Enrique Larrahondo Diaz
UPDATE imcreati_datam.personas SET nombres = 'Javier Enrique', apellidos = 'Larrahondo Diaz' WHERE id_personas = 481 AND nombres = 'JAVIER ENRIQUE ' AND apellidos = 'LARRAHONDO DIAZ ';
-- JEAN CARLO VALENCIA MEDINA -> Jean Carlo Valencia Medina
UPDATE imcreati_datam.personas SET nombres = 'Jean Carlo', apellidos = 'Valencia Medina' WHERE id_personas = 482 AND nombres = 'JEAN CARLO' AND apellidos = ' VALENCIA MEDINA';
-- JEAN PAUL PADILLA VIDAL -> Jean Paul Padilla Vidal
UPDATE imcreati_datam.personas SET nombres = 'Jean Paul', apellidos = 'Padilla Vidal' WHERE id_personas = 483 AND nombres = 'JEAN PAUL' AND apellidos = 'PADILLA VIDAL';
-- JEANFRANCO MICHAEL DUCAN RICO -> Jeanfranco Michael Ducan Rico
UPDATE imcreati_datam.personas SET nombres = 'Jeanfranco Michael', apellidos = 'Ducan Rico' WHERE id_personas = 484 AND nombres = 'JEANFRANCO MICHAEL' AND apellidos = 'DUCAN RICO';
-- JEFERSON MERA MINA -> Jeferson Mera Mina
UPDATE imcreati_datam.personas SET nombres = 'Jeferson', apellidos = 'Mera Mina' WHERE id_personas = 485 AND nombres = 'JEFERSON ' AND apellidos = 'MERA MINA';
-- JEHICOB NICOLAS JACAMAMIJOY SANCHEZ -> Jehicob Nicolas Jacamamijoy Sanchez
UPDATE imcreati_datam.personas SET nombres = 'Jehicob Nicolas', apellidos = 'Jacamamijoy Sanchez' WHERE id_personas = 486 AND nombres = 'JEHICOB NICOLAS' AND apellidos = 'JACAMAMIJOY SANCHEZ';
-- JEHSSICA M. BRAND -> Jehssica M. Brand
UPDATE imcreati_datam.personas SET nombres = 'Jehssica M.', apellidos = 'Brand' WHERE id_personas = 487 AND nombres = 'JEHSSICA M. ' AND apellidos = 'BRAND';
-- JENNIFER TATIANA RODRIGUEZ -> Jennifer Tatiana Rodriguez
UPDATE imcreati_datam.personas SET nombres = 'Jennifer Tatiana', apellidos = 'Rodriguez' WHERE id_personas = 488 AND nombres = 'JENNIFER TATIANA ' AND apellidos = 'RODRIGUEZ';
-- JENNIFFER ESCOBAR -> Jenniffer Escobar
UPDATE imcreati_datam.personas SET nombres = 'Jenniffer', apellidos = 'Escobar' WHERE id_personas = 489 AND nombres = 'JENNIFFER' AND apellidos = 'ESCOBAR';
-- JENNY F. MURILLO P. -> Jenny F. Murillo P.
UPDATE imcreati_datam.personas SET nombres = 'Jenny F.', apellidos = 'Murillo P.' WHERE id_personas = 490 AND nombres = 'JENNY F.' AND apellidos = 'MURILLO P.';
-- JENYFER ADRIANA JARAMILLO TUNUBALA -> Jenyfer Adriana Jaramillo Tunubala
UPDATE imcreati_datam.personas SET nombres = 'Jenyfer Adriana', apellidos = 'Jaramillo Tunubala' WHERE id_personas = 491 AND nombres = 'JENYFER ADRIANA' AND apellidos = 'JARAMILLO TUNUBALA';
-- JEREMIAS ZABALETA RAMIREZ -> Jeremias Zabaleta Ramirez
UPDATE imcreati_datam.personas SET nombres = 'Jeremias', apellidos = 'Zabaleta Ramirez' WHERE id_personas = 492 AND nombres = 'JEREMIAS' AND apellidos = 'ZABALETA RAMIREZ ';
-- JEREMY EXHAEL ZABALETA RAMIREZ -> Jeremy Exhael Zabaleta Ramirez
UPDATE imcreati_datam.personas SET nombres = 'Jeremy Exhael', apellidos = 'Zabaleta Ramirez' WHERE id_personas = 493 AND nombres = 'JEREMY EXHAEL ' AND apellidos = 'ZABALETA RAMIREZ ';
-- JERONIMO MERA VIVEROS -> Jeronimo Mera Viveros
UPDATE imcreati_datam.personas SET nombres = 'Jeronimo', apellidos = 'Mera Viveros' WHERE id_personas = 494 AND nombres = 'JERONIMO' AND apellidos = 'MERA VIVEROS';
-- JERONIMO CASTILLO ZAPATA -> Jeronimo Castillo Zapata
UPDATE imcreati_datam.personas SET nombres = 'Jeronimo', apellidos = 'Castillo Zapata' WHERE id_personas = 495 AND nombres = 'JERONIMO' AND apellidos = 'CASTILLO ZAPATA';
-- JERONIMO TABORDA MORENO -> Jeronimo Taborda Moreno
UPDATE imcreati_datam.personas SET nombres = 'Jeronimo', apellidos = 'Taborda Moreno' WHERE id_personas = 496 AND nombres = 'JERONIMO ' AND apellidos = 'TABORDA MORENO';
-- JERSON ANDRES ARAUJO SANTANDER -> Jerson Andres Araujo Santander
UPDATE imcreati_datam.personas SET nombres = 'Jerson Andres', apellidos = 'Araujo Santander' WHERE id_personas = 497 AND nombres = 'JERSON ANDRES' AND apellidos = 'ARAUJO SANTANDER';
-- JERSON DAVID LIZCANO COLLAZOS -> Jerson David Lizcano Collazos
UPDATE imcreati_datam.personas SET nombres = 'Jerson David', apellidos = 'Lizcano Collazos' WHERE id_personas = 498 AND nombres = 'JERSON DAVID' AND apellidos = 'LIZCANO COLLAZOS';
-- JESSICA FERNANDA GARZON IBAÑEZ -> Jessica Fernanda Garzon Ibañez
UPDATE imcreati_datam.personas SET nombres = 'Jessica Fernanda', apellidos = 'Garzon Ibañez' WHERE id_personas = 499 AND nombres = 'JESSICA FERNANDA' AND apellidos = 'GARZON IBAÑEZ';
-- JESUS ADRIAN MUÑOS ANGULO -> Jesus Adrian Muños Angulo
UPDATE imcreati_datam.personas SET nombres = 'Jesus Adrian', apellidos = 'Muños Angulo' WHERE id_personas = 500 AND nombres = 'JESUS ADRIAN' AND apellidos = 'MUÑOS ANGULO';
-- JESUS ADRIAN ANGULO CHANGUENDO -> Jesus Adrian Angulo Changuendo
UPDATE imcreati_datam.personas SET nombres = 'Jesus Adrian', apellidos = 'Angulo Changuendo' WHERE id_personas = 501 AND nombres = 'JESUS ADRIAN ' AND apellidos = 'ANGULO CHANGUENDO';
-- JESUS DANIEL SANCHEZ MORALES -> Jesus Daniel Sanchez Morales
UPDATE imcreati_datam.personas SET nombres = 'Jesus Daniel', apellidos = 'Sanchez Morales' WHERE id_personas = 502 AND nombres = 'JESUS DANIEL' AND apellidos = 'SANCHEZ MORALES';
-- JESUS FELIPE CAPOTE MUÃ‘OZ -> Jesus Felipe Capote Muñoz
UPDATE imcreati_datam.personas SET nombres = 'Jesus Felipe', apellidos = 'Capote Muñoz' WHERE id_personas = 503 AND nombres = 'JESUS FELIPE' AND apellidos = 'CAPOTE MUÃ‘OZ';
-- JESUS MANUEL MOLINA FRANCO -> Jesus Manuel Molina Franco
UPDATE imcreati_datam.personas SET nombres = 'Jesus Manuel', apellidos = 'Molina Franco' WHERE id_personas = 504 AND nombres = 'JESUS MANUEL' AND apellidos = 'MOLINA FRANCO';
-- JHADE SHOPIA PAVI BETANCOURTH -> Jhade Shopia Pavi Betancourth
UPDATE imcreati_datam.personas SET nombres = 'Jhade Shopia', apellidos = 'Pavi Betancourth' WHERE id_personas = 505 AND nombres = 'JHADE SHOPIA' AND apellidos = 'PAVI BETANCOURTH';
-- JHADY MALENA BOTINA IMBACHI -> Jhady Malena Botina Imbachi
UPDATE imcreati_datam.personas SET nombres = 'Jhady Malena', apellidos = 'Botina Imbachi' WHERE id_personas = 506 AND nombres = 'JHADY MALENA' AND apellidos = 'BOTINA IMBACHI';
-- JHAN CARLOS USSA PANTOJA -> Jhan Carlos Ussa Pantoja
UPDATE imcreati_datam.personas SET nombres = 'Jhan Carlos', apellidos = 'Ussa Pantoja' WHERE id_personas = 507 AND nombres = 'JHAN CARLOS ' AND apellidos = 'USSA PANTOJA ';
-- JHAN FRANCO ACALO QUINTERO -> Jhan Franco Acalo Quintero
UPDATE imcreati_datam.personas SET nombres = 'Jhan Franco', apellidos = 'Acalo Quintero' WHERE id_personas = 508 AND nombres = 'JHAN FRANCO' AND apellidos = 'ACALO QUINTERO';
-- JHAN POOL MINA CARABALI -> Jhan Pool Mina Carabali
UPDATE imcreati_datam.personas SET nombres = 'Jhan Pool', apellidos = 'Mina Carabali' WHERE id_personas = 509 AND nombres = 'JHAN POOL' AND apellidos = 'MINA CARABALI';
-- JHANNA SOFIA COLORADO VALENCIA -> Jhanna Sofia Colorado Valencia
UPDATE imcreati_datam.personas SET nombres = 'Jhanna Sofia', apellidos = 'Colorado Valencia' WHERE id_personas = 510 AND nombres = 'JHANNA SOFIA' AND apellidos = 'COLORADO VALENCIA';
-- JHANPOOL MINA CARABALI -> Jhanpool Mina Carabali
UPDATE imcreati_datam.personas SET nombres = 'Jhanpool', apellidos = 'Mina Carabali' WHERE id_personas = 511 AND nombres = 'JHANPOOL' AND apellidos = 'MINA CARABALI';
-- JHERSON ARLEY CERON RODRIGUEZ -> Jherson Arley Ceron Rodriguez
UPDATE imcreati_datam.personas SET nombres = 'Jherson Arley', apellidos = 'Ceron Rodriguez' WHERE id_personas = 512 AND nombres = 'JHERSON ARLEY' AND apellidos = 'CERON RODRIGUEZ';
-- JHEYCOP RONALDO DELGADO -> Jheycop Ronaldo Delgado
UPDATE imcreati_datam.personas SET nombres = 'Jheycop Ronaldo', apellidos = 'Delgado' WHERE id_personas = 513 AND nombres = 'JHEYCOP RONALDO ' AND apellidos = 'DELGADO';
-- JHINANDRY PAOLA LABIO CHATE -> Jhinandry Paola Labio Chate
UPDATE imcreati_datam.personas SET nombres = 'Jhinandry Paola', apellidos = 'Labio Chate' WHERE id_personas = 514 AND nombres = 'JHINANDRY PAOLA' AND apellidos = 'LABIO CHATE';
-- JHOAN EMMANUEL ERAZO DIAZ -> Jhoan Emmanuel Erazo Diaz
UPDATE imcreati_datam.personas SET nombres = 'Jhoan Emmanuel', apellidos = 'Erazo Diaz' WHERE id_personas = 515 AND nombres = 'JHOAN EMMANUEL ' AND apellidos = 'ERAZO DIAZ';
-- JHOAN FERNANDO VIDAL CARABALI -> Jhoan Fernando Vidal Carabali
UPDATE imcreati_datam.personas SET nombres = 'Jhoan Fernando', apellidos = 'Vidal Carabali' WHERE id_personas = 516 AND nombres = 'JHOAN FERNANDO' AND apellidos = 'VIDAL CARABALI';
-- JHOAN SAANTIAGO CARABALI OREJUELA -> Jhoan Saantiago Carabali Orejuela
UPDATE imcreati_datam.personas SET nombres = 'Jhoan Saantiago', apellidos = 'Carabali Orejuela' WHERE id_personas = 517 AND nombres = 'JHOAN SAANTIAGO' AND apellidos = 'CARABALI OREJUELA';
-- JHOAN SEBASTIAN CORREA ARROYO -> Jhoan Sebastian Correa Arroyo
UPDATE imcreati_datam.personas SET nombres = 'Jhoan Sebastian', apellidos = 'Correa Arroyo' WHERE id_personas = 518 AND nombres = 'JHOAN SEBASTIAN' AND apellidos = 'CORREA ARROYO';
-- JHOJAN LOPEZ ERAZO -> Jhojan Lopez Erazo
UPDATE imcreati_datam.personas SET nombres = 'Jhojan', apellidos = 'Lopez Erazo' WHERE id_personas = 519 AND nombres = 'JHOJAN' AND apellidos = 'LOPEZ ERAZO';
-- JHOJAN ALBERTO QUINTERO CORDOBA -> Jhojan Alberto Quintero Cordoba
UPDATE imcreati_datam.personas SET nombres = 'Jhojan Alberto', apellidos = 'Quintero Cordoba' WHERE id_personas = 520 AND nombres = 'JHOJAN ALBERTO' AND apellidos = 'QUINTERO CORDOBA';
-- JHOJAN ALEXANDER PEÑA GUEJIA -> Jhojan Alexander Peña Guejia
UPDATE imcreati_datam.personas SET nombres = 'Jhojan Alexander', apellidos = 'Peña Guejia' WHERE id_personas = 521 AND nombres = 'JHOJAN ALEXANDER' AND apellidos = 'PEÑA GUEJIA';
-- JHOJAN ALEXIS CASTILLO VIVEROS -> Jhojan Alexis Castillo Viveros
UPDATE imcreati_datam.personas SET nombres = 'Jhojan Alexis', apellidos = 'Castillo Viveros' WHERE id_personas = 522 AND nombres = 'JHOJAN ALEXIS ' AND apellidos = 'CASTILLO VIVEROS ';
-- JHOJAN STIVEN LOPEZ CUETIA -> Jhojan Stiven Lopez Cuetia
UPDATE imcreati_datam.personas SET nombres = 'Jhojan Stiven', apellidos = 'Lopez Cuetia' WHERE id_personas = 523 AND nombres = 'JHOJAN STIVEN' AND apellidos = 'LOPEZ CUETIA';
-- JHON ANDRES BARRIOS -> Jhon Andres Barrios
UPDATE imcreati_datam.personas SET nombres = 'Jhon Andres', apellidos = 'Barrios' WHERE id_personas = 524 AND nombres = 'JHON ANDRES' AND apellidos = 'BARRIOS';
-- JHON DAIRO RIASCOS FIGUEROA -> Jhon Dairo Riascos Figueroa
UPDATE imcreati_datam.personas SET nombres = 'Jhon Dairo', apellidos = 'Riascos Figueroa' WHERE id_personas = 525 AND nombres = 'JHON DAIRO' AND apellidos = 'RIASCOS FIGUEROA';
-- JHON ELIAS CRUZ PAJA -> Jhon Elias Cruz Paja
UPDATE imcreati_datam.personas SET nombres = 'Jhon Elias', apellidos = 'Cruz Paja' WHERE id_personas = 526 AND nombres = 'JHON ELIAS' AND apellidos = 'CRUZ PAJA';
-- JHON FERNANDO PARRA TORO -> Jhon Fernando Parra Toro
UPDATE imcreati_datam.personas SET nombres = 'Jhon Fernando', apellidos = 'Parra Toro' WHERE id_personas = 527 AND nombres = 'JHON FERNANDO' AND apellidos = 'PARRA TORO';
-- JHON JAIRO MOSQUERA HERNANDEZ -> Jhon Jairo Mosquera Hernandez
UPDATE imcreati_datam.personas SET nombres = 'Jhon Jairo', apellidos = 'Mosquera Hernandez' WHERE id_personas = 528 AND nombres = 'JHON JAIRO' AND apellidos = 'MOSQUERA HERNANDEZ';
-- JHON JAIRO MOSQUERA H. -> Jhon Jairo Mosquera H.
UPDATE imcreati_datam.personas SET nombres = 'Jhon Jairo', apellidos = 'Mosquera H.' WHERE id_personas = 529 AND nombres = 'JHON JAIRO' AND apellidos = 'MOSQUERA H.';
-- JHON JAIRO GOMEZ ALVEAR -> Jhon Jairo Gomez Alvear
UPDATE imcreati_datam.personas SET nombres = 'Jhon Jairo', apellidos = 'Gomez Alvear' WHERE id_personas = 530 AND nombres = 'JHON JAIRO ' AND apellidos = 'GOMEZ ALVEAR';
-- JHON SEBASTIAN CARDONA -> Jhon Sebastian Cardona
UPDATE imcreati_datam.personas SET nombres = 'Jhon Sebastian', apellidos = 'Cardona' WHERE id_personas = 531 AND nombres = 'JHON SEBASTIAN' AND apellidos = 'CARDONA';
-- JHON STIVEN ZAPATA VIVEROS -> Jhon Stiven Zapata Viveros
UPDATE imcreati_datam.personas SET nombres = 'Jhon Stiven', apellidos = 'Zapata Viveros' WHERE id_personas = 532 AND nombres = 'JHON STIVEN' AND apellidos = 'ZAPATA VIVEROS';
-- JHONATAN ANDRES NARVAES SILVA -> Jhonatan Andres Narvaes Silva
UPDATE imcreati_datam.personas SET nombres = 'Jhonatan Andres', apellidos = 'Narvaes Silva' WHERE id_personas = 533 AND nombres = 'JHONATAN ANDRES' AND apellidos = 'NARVAES SILVA';
-- JHONNATAN GIRALDO BARRERA -> Jhonnatan Giraldo Barrera
UPDATE imcreati_datam.personas SET nombres = 'Jhonnatan', apellidos = 'Giraldo Barrera' WHERE id_personas = 534 AND nombres = 'JHONNATAN' AND apellidos = 'GIRALDO BARRERA';
-- JHONNIER FELIPE MOSQUERA QUINTO -> Jhonnier Felipe Mosquera Quinto
UPDATE imcreati_datam.personas SET nombres = 'Jhonnier Felipe', apellidos = 'Mosquera Quinto' WHERE id_personas = 535 AND nombres = 'JHONNIER FELIPE' AND apellidos = 'MOSQUERA QUINTO';
-- JHONY ANDRES SANCHEZ -> Jhony Andres Sanchez
UPDATE imcreati_datam.personas SET nombres = 'Jhony Andres', apellidos = 'Sanchez' WHERE id_personas = 536 AND nombres = 'JHONY ANDRES ' AND apellidos = 'SANCHEZ';
-- JHORDYN STIVEN LOPEZ DIAZ -> Jhordyn Stiven Lopez Diaz
UPDATE imcreati_datam.personas SET nombres = 'Jhordyn Stiven', apellidos = 'Lopez Diaz' WHERE id_personas = 537 AND nombres = 'JHORDYN STIVEN' AND apellidos = 'LOPEZ DIAZ';
-- JHOSEHT SANTIAGO MARTINEZ -> Jhoseht Santiago Martinez
UPDATE imcreati_datam.personas SET nombres = 'Jhoseht Santiago', apellidos = 'Martinez' WHERE id_personas = 538 AND nombres = 'JHOSEHT SANTIAGO' AND apellidos = 'MARTINEZ';
-- JHOSMAN RICARDO MEZU SARASTI -> Jhosman Ricardo Mezu Sarasti
UPDATE imcreati_datam.personas SET nombres = 'Jhosman Ricardo', apellidos = 'Mezu Sarasti' WHERE id_personas = 539 AND nombres = 'JHOSMAN RICARDO' AND apellidos = 'MEZU SARASTI';
-- JHOSTON ALEXIS LOPEZ GUERRERO -> Jhoston Alexis Lopez Guerrero
UPDATE imcreati_datam.personas SET nombres = 'Jhoston Alexis', apellidos = 'Lopez Guerrero' WHERE id_personas = 540 AND nombres = 'JHOSTON ALEXIS' AND apellidos = ' LOPEZ GUERRERO';
-- JOAQUIN GUAZA -> Joaquin Guaza
UPDATE imcreati_datam.personas SET nombres = 'Joaquin', apellidos = 'Guaza' WHERE id_personas = 541 AND nombres = 'JOAQUIN' AND apellidos = 'GUAZA';
-- JOB EMANUEL NIEVES ENCARNACION -> Job Emanuel Nieves Encarnacion
UPDATE imcreati_datam.personas SET nombres = 'Job Emanuel', apellidos = 'Nieves Encarnacion' WHERE id_personas = 542 AND nombres = 'JOB EMANUEL' AND apellidos = 'NIEVES ENCARNACION';
-- JOCELYN DAYANA MEJIA ORDOÃ‘EZ -> Jocelyn Dayana Mejia Ordoñez
UPDATE imcreati_datam.personas SET nombres = 'Jocelyn Dayana', apellidos = 'Mejia Ordoñez' WHERE id_personas = 543 AND nombres = 'JOCELYN DAYANA' AND apellidos = 'MEJIA ORDOÃ‘EZ';
-- JOCOBO VELASCO VARGAS -> Jocobo Velasco Vargas
UPDATE imcreati_datam.personas SET nombres = 'Jocobo', apellidos = 'Velasco Vargas' WHERE id_personas = 544 AND nombres = 'JOCOBO' AND apellidos = 'VELASCO VARGAS';
-- JOEL DAVID CASTRO CHARA -> Joel David Castro Chara
UPDATE imcreati_datam.personas SET nombres = 'Joel David', apellidos = 'Castro Chara' WHERE id_personas = 545 AND nombres = 'JOEL DAVID' AND apellidos = 'CASTRO CHARA';
-- JOHAN  JACOB ALFARO MONTENEGRO -> Johan Jacob Alfaro Montenegro
UPDATE imcreati_datam.personas SET nombres = 'Johan Jacob', apellidos = 'Alfaro Montenegro' WHERE id_personas = 546 AND nombres = 'JOHAN  JACOB' AND apellidos = 'ALFARO MONTENEGRO';
-- JOHAN ALEJANDRO LOPEZ ERAZO -> Johan Alejandro Lopez Erazo
UPDATE imcreati_datam.personas SET nombres = 'Johan Alejandro', apellidos = 'Lopez Erazo' WHERE id_personas = 547 AND nombres = 'JOHAN ALEJANDRO' AND apellidos = 'LOPEZ ERAZO';
-- JOHAN ANDRES SANCHEZ MELO -> Johan Andres Sanchez Melo
UPDATE imcreati_datam.personas SET nombres = 'Johan Andres', apellidos = 'Sanchez Melo' WHERE id_personas = 548 AND nombres = 'JOHAN ANDRES' AND apellidos = 'SANCHEZ MELO';
-- JOHAN ANDRES DIZU SOLARTE -> Johan Andres Dizu Solarte
UPDATE imcreati_datam.personas SET nombres = 'Johan Andres', apellidos = 'Dizu Solarte' WHERE id_personas = 549 AND nombres = 'JOHAN ANDRES' AND apellidos = 'DIZU SOLARTE';
-- JOHAN ANDRES DIAZ BALANTA -> Johan Andres Diaz Balanta
UPDATE imcreati_datam.personas SET nombres = 'Johan Andres', apellidos = 'Diaz Balanta' WHERE id_personas = 550 AND nombres = 'JOHAN ANDRES ' AND apellidos = 'DIAZ BALANTA';
-- JOHAN DAVID VELASQUEZ CHAVEZ -> Johan David Velasquez Chavez
UPDATE imcreati_datam.personas SET nombres = 'Johan David', apellidos = 'Velasquez Chavez' WHERE id_personas = 551 AND nombres = 'JOHAN DAVID' AND apellidos = 'VELASQUEZ CHAVEZ';
-- JOHAN DAVID PADILLA VIDAL -> Johan David Padilla Vidal
UPDATE imcreati_datam.personas SET nombres = 'Johan David', apellidos = 'Padilla Vidal' WHERE id_personas = 552 AND nombres = 'JOHAN DAVID' AND apellidos = 'PADILLA VIDAL';
-- JOHAN ESTEBAN CASTILLO IMBACHI -> Johan Esteban Castillo Imbachi
UPDATE imcreati_datam.personas SET nombres = 'Johan Esteban', apellidos = 'Castillo Imbachi' WHERE id_personas = 553 AND nombres = 'JOHAN ESTEBAN ' AND apellidos = 'CASTILLO IMBACHI';
-- JOHAN ESTIVEN GUTIERREZ ARROLLO -> Johan Estiven Gutierrez Arrollo
UPDATE imcreati_datam.personas SET nombres = 'Johan Estiven', apellidos = 'Gutierrez Arrollo' WHERE id_personas = 554 AND nombres = 'JOHAN ESTIVEN' AND apellidos = 'GUTIERREZ ARROLLO';
-- JOHAN JACOB ALFARO MONTENEGRO -> Johan Jacob Alfaro Montenegro
UPDATE imcreati_datam.personas SET nombres = 'Johan Jacob', apellidos = 'Alfaro Montenegro' WHERE id_personas = 555 AND nombres = 'JOHAN JACOB' AND apellidos = 'ALFARO MONTENEGRO';
-- JOHAN JOSE SANCHEZ MELO -> Johan Jose Sanchez Melo
UPDATE imcreati_datam.personas SET nombres = 'Johan Jose', apellidos = 'Sanchez Melo' WHERE id_personas = 556 AND nombres = 'JOHAN JOSE' AND apellidos = 'SANCHEZ MELO';
-- JOHAN MANUEL LOPEZ VALENCIA -> Johan Manuel Lopez Valencia
UPDATE imcreati_datam.personas SET nombres = 'Johan Manuel', apellidos = 'Lopez Valencia' WHERE id_personas = 557 AND nombres = 'JOHAN MANUEL' AND apellidos = 'LOPEZ VALENCIA';
-- JOHAN SEBASTIAN RODRIGUEZ AREVALO -> Johan Sebastian Rodriguez Arevalo
UPDATE imcreati_datam.personas SET nombres = 'Johan Sebastian', apellidos = 'Rodriguez Arevalo' WHERE id_personas = 558 AND nombres = 'JOHAN SEBASTIAN ' AND apellidos = 'RODRIGUEZ AREVALO';
-- JOHAN SEBASTIAN CUADROS FLOREZ -> Johan Sebastian Cuadros Florez
UPDATE imcreati_datam.personas SET nombres = 'Johan Sebastian', apellidos = 'Cuadros Florez' WHERE id_personas = 559 AND nombres = 'JOHAN SEBASTIAN ' AND apellidos = 'CUADROS FLOREZ';
-- JOHN ALEXIS ZAMBRANO ARISALA -> John Alexis Zambrano Arisala
UPDATE imcreati_datam.personas SET nombres = 'John Alexis', apellidos = 'Zambrano Arisala' WHERE id_personas = 560 AND nombres = 'JOHN ALEXIS ' AND apellidos = 'ZAMBRANO ARISALA';
-- JORGE ANDRES MEDINA POLINDARA -> Jorge Andres Medina Polindara
UPDATE imcreati_datam.personas SET nombres = 'Jorge Andres', apellidos = 'Medina Polindara' WHERE id_personas = 561 AND nombres = 'JORGE ANDRES' AND apellidos = 'MEDINA POLINDARA';
-- JORGE DANIEL MONTENEGRO FLOREZ -> Jorge Daniel Montenegro Florez
UPDATE imcreati_datam.personas SET nombres = 'Jorge Daniel', apellidos = 'Montenegro Florez' WHERE id_personas = 562 AND nombres = 'JORGE DANIEL' AND apellidos = 'MONTENEGRO FLOREZ';
-- JORGE ESTEBAN QUINCHOA R. -> Jorge Esteban Quinchoa R.
UPDATE imcreati_datam.personas SET nombres = 'Jorge Esteban', apellidos = 'Quinchoa R.' WHERE id_personas = 563 AND nombres = 'JORGE ESTEBAN' AND apellidos = 'QUINCHOA R.';
-- JOSE ALEJANDRO CHAGUENDO CARDENAS -> Jose Alejandro Chaguendo Cardenas
UPDATE imcreati_datam.personas SET nombres = 'Jose Alejandro', apellidos = 'Chaguendo Cardenas' WHERE id_personas = 564 AND nombres = 'JOSE ALEJANDRO' AND apellidos = 'CHAGUENDO CARDENAS';
-- JOSE ARMANDO GUAZA MLOLINA -> Jose Armando Guaza Mlolina
UPDATE imcreati_datam.personas SET nombres = 'Jose Armando', apellidos = 'Guaza Mlolina' WHERE id_personas = 565 AND nombres = 'JOSE ARMANDO ' AND apellidos = 'GUAZA MLOLINA ';
-- JOSE DANIEL CALDON TROCHEZ -> Jose Daniel Caldon Trochez
UPDATE imcreati_datam.personas SET nombres = 'Jose Daniel', apellidos = 'Caldon Trochez' WHERE id_personas = 566 AND nombres = 'JOSE DANIEL' AND apellidos = 'CALDON TROCHEZ';
-- JOSE DANIEL LERMA OBREGON -> Jose Daniel Lerma Obregon
UPDATE imcreati_datam.personas SET nombres = 'Jose Daniel', apellidos = 'Lerma Obregon' WHERE id_personas = 567 AND nombres = 'JOSE DANIEL' AND apellidos = 'LERMA OBREGON';
-- JOSE DAVID JULICUE SALAZAR -> Jose David Julicue Salazar
UPDATE imcreati_datam.personas SET nombres = 'Jose David', apellidos = 'Julicue Salazar' WHERE id_personas = 568 AND nombres = 'JOSE DAVID ' AND apellidos = 'JULICUE SALAZAR ';
-- JOSE DAVID ARIAS FERNANDEZ -> Jose David Arias Fernandez
UPDATE imcreati_datam.personas SET nombres = 'Jose David', apellidos = 'Arias Fernandez' WHERE id_personas = 569 AND nombres = 'JOSE DAVID ' AND apellidos = 'ARIAS FERNANDEZ';
-- JOSE EDUARDO LAME GUETIO -> Jose Eduardo Lame Guetio
UPDATE imcreati_datam.personas SET nombres = 'Jose Eduardo', apellidos = 'Lame Guetio' WHERE id_personas = 570 AND nombres = 'JOSE EDUARDO' AND apellidos = 'LAME GUETIO ';
-- JOSE JULIAN QUIJANO BANGUERO -> Jose Julian Quijano Banguero
UPDATE imcreati_datam.personas SET nombres = 'Jose Julian', apellidos = 'Quijano Banguero' WHERE id_personas = 571 AND nombres = 'JOSE JULIAN' AND apellidos = 'QUIJANO BANGUERO';
-- JOSE LUIS VIVEROS GONZALES -> Jose Luis Viveros Gonzales
UPDATE imcreati_datam.personas SET nombres = 'Jose Luis', apellidos = 'Viveros Gonzales' WHERE id_personas = 572 AND nombres = 'JOSE LUIS' AND apellidos = 'VIVEROS GONZALES';
-- JOSE MANUEL CONCHA OLAVE -> Jose Manuel Concha Olave
UPDATE imcreati_datam.personas SET nombres = 'Jose Manuel', apellidos = 'Concha Olave' WHERE id_personas = 573 AND nombres = 'JOSE MANUEL' AND apellidos = 'CONCHA OLAVE';
-- JOSE MIGUEL BONILLA MENDEZ -> Jose Miguel Bonilla Mendez
UPDATE imcreati_datam.personas SET nombres = 'Jose Miguel', apellidos = 'Bonilla Mendez' WHERE id_personas = 574 AND nombres = 'JOSE MIGUEL ' AND apellidos = 'BONILLA MENDEZ ';
-- JOSE SANTIAGO GUASAQUILLO C. -> Jose Santiago Guasaquillo C.
UPDATE imcreati_datam.personas SET nombres = 'Jose Santiago', apellidos = 'Guasaquillo C.' WHERE id_personas = 575 AND nombres = 'JOSE SANTIAGO' AND apellidos = 'GUASAQUILLO C.';
-- JOSELYN ALMARIS BORREGAL MONTALVO -> Joselyn Almaris Borregal Montalvo
UPDATE imcreati_datam.personas SET nombres = 'Joselyn Almaris', apellidos = 'Borregal Montalvo' WHERE id_personas = 576 AND nombres = 'JOSELYN ALMARIS' AND apellidos = 'BORREGAL MONTALVO';
-- JOSEPH GALLEGO VIVEROS -> Joseph Gallego Viveros
UPDATE imcreati_datam.personas SET nombres = 'Joseph', apellidos = 'Gallego Viveros' WHERE id_personas = 577 AND nombres = 'JOSEPH ' AND apellidos = 'GALLEGO VIVEROS';
-- JOSEPH ALEJANDRO NANDAR PAZ -> Joseph Alejandro Nandar Paz
UPDATE imcreati_datam.personas SET nombres = 'Joseph Alejandro', apellidos = 'Nandar Paz' WHERE id_personas = 578 AND nombres = 'JOSEPH ALEJANDRO' AND apellidos = 'NANDAR PAZ';
-- JOSEPH GABRIEL MINA PALACIOS -> Joseph Gabriel Mina Palacios
UPDATE imcreati_datam.personas SET nombres = 'Joseph Gabriel', apellidos = 'Mina Palacios' WHERE id_personas = 579 AND nombres = 'JOSEPH GABRIEL ' AND apellidos = 'MINA PALACIOS';
-- JOSHUA ESTEBAN RENGIFO GUEVARA -> Joshua Esteban Rengifo Guevara
UPDATE imcreati_datam.personas SET nombres = 'Joshua Esteban', apellidos = 'Rengifo Guevara' WHERE id_personas = 580 AND nombres = 'JOSHUA ESTEBAN' AND apellidos = 'RENGIFO GUEVARA';
-- JOSTHIN ARRECHEA MOLINA -> Josthin Arrechea Molina
UPDATE imcreati_datam.personas SET nombres = 'Josthin', apellidos = 'Arrechea Molina' WHERE id_personas = 581 AND nombres = 'JOSTHIN' AND apellidos = 'ARRECHEA MOLINA';
-- JOSUE TOBAR QUIGUANAS -> Josue Tobar Quiguanas
UPDATE imcreati_datam.personas SET nombres = 'Josue', apellidos = 'Tobar Quiguanas' WHERE id_personas = 582 AND nombres = 'JOSUE' AND apellidos = 'TOBAR QUIGUANAS';
-- JUAN PRUEBA -> Juan Prueba
UPDATE imcreati_datam.personas SET nombres = 'Juan', apellidos = 'Prueba' WHERE id_personas = 583 AND nombres = 'JUAN' AND apellidos = 'PRUEBA';
-- JUAN RAMOS VIVEROS -> Juan Ramos Viveros
UPDATE imcreati_datam.personas SET nombres = 'Juan', apellidos = 'Ramos Viveros' WHERE id_personas = 584 AND nombres = 'JUAN ' AND apellidos = 'RAMOS VIVEROS';
-- JUAN  SEBASTIAN ROJAS VASQUEZ -> Juan Sebastian Rojas Vasquez
UPDATE imcreati_datam.personas SET nombres = 'Juan Sebastian', apellidos = 'Rojas Vasquez' WHERE id_personas = 585 AND nombres = 'JUAN  SEBASTIAN' AND apellidos = 'ROJAS VASQUEZ';
-- JUAN ALEJANDRO VELASCO REYES -> Juan Alejandro Velasco Reyes
UPDATE imcreati_datam.personas SET nombres = 'Juan Alejandro', apellidos = 'Velasco Reyes' WHERE id_personas = 586 AND nombres = 'JUAN ALEJANDRO' AND apellidos = 'VELASCO REYES';
-- JUAN ANDRES VALERO -> Juan Andres Valero
UPDATE imcreati_datam.personas SET nombres = 'Juan Andres', apellidos = 'Valero' WHERE id_personas = 587 AND nombres = 'JUAN ANDRES' AND apellidos = 'VALERO';
-- JUAN ANGEL RAMIREZ ZUÑIGA -> Juan Angel Ramirez Zuñiga
UPDATE imcreati_datam.personas SET nombres = 'Juan Angel', apellidos = 'Ramirez Zuñiga' WHERE id_personas = 589 AND nombres = 'JUAN ANGEL' AND apellidos = 'RAMIREZ ZUÑIGA';
-- JUAN ANGEL MONTOYA SECUE -> Juan Angel Montoya Secue
UPDATE imcreati_datam.personas SET nombres = 'Juan Angel', apellidos = 'Montoya Secue' WHERE id_personas = 588 AND nombres = 'JUAN ANGEL' AND apellidos = 'MONTOYA SECUE';
-- JUAN CAMILO ROJAS IPIA -> Juan Camilo Rojas Ipia
UPDATE imcreati_datam.personas SET nombres = 'Juan Camilo', apellidos = 'Rojas Ipia' WHERE id_personas = 591 AND nombres = 'JUAN CAMILO' AND apellidos = 'ROJAS IPIA';
-- JUAN CAMILO CHAVES ORTEGA -> Juan Camilo Chaves Ortega
UPDATE imcreati_datam.personas SET nombres = 'Juan Camilo', apellidos = 'Chaves Ortega' WHERE id_personas = 592 AND nombres = 'JUAN CAMILO' AND apellidos = 'CHAVES ORTEGA';
-- JUAN CAMILO BANGERO GOMEZ -> Juan Camilo Bangero Gomez
UPDATE imcreati_datam.personas SET nombres = 'Juan Camilo', apellidos = 'Bangero Gomez' WHERE id_personas = 590 AND nombres = 'JUAN CAMILO' AND apellidos = ' BANGERO GOMEZ';
-- JUAN CAMILO MERA ZAPATA -> Juan Camilo Mera Zapata
UPDATE imcreati_datam.personas SET nombres = 'Juan Camilo', apellidos = 'Mera Zapata' WHERE id_personas = 593 AND nombres = 'JUAN CAMILO' AND apellidos = 'MERA ZAPATA';
-- JUAN CAMILO SANDOVAL RAMOS -> Juan Camilo Sandoval Ramos
UPDATE imcreati_datam.personas SET nombres = 'Juan Camilo', apellidos = 'Sandoval Ramos' WHERE id_personas = 594 AND nombres = 'JUAN CAMILO' AND apellidos = 'SANDOVAL RAMOS';
-- JUAN CAMILO TORRES BELARCAZAR -> Juan Camilo Torres Belarcazar
UPDATE imcreati_datam.personas SET nombres = 'Juan Camilo', apellidos = 'Torres Belarcazar' WHERE id_personas = 595 AND nombres = 'JUAN CAMILO' AND apellidos = 'TORRES BELARCAZAR';
-- JUAN CAMILO TORO -> Juan Camilo Toro
UPDATE imcreati_datam.personas SET nombres = 'Juan Camilo', apellidos = 'Toro' WHERE id_personas = 596 AND nombres = 'JUAN CAMILO' AND apellidos = 'TORO ';
-- JUAN CAMILO PAVI VALENCIA -> Juan Camilo Pavi Valencia
UPDATE imcreati_datam.personas SET nombres = 'Juan Camilo', apellidos = 'Pavi Valencia' WHERE id_personas = 597 AND nombres = 'JUAN CAMILO' AND apellidos = 'PAVI VALENCIA';
-- JUAN CAMILO MEDINA SALAZAR -> Juan Camilo Medina Salazar
UPDATE imcreati_datam.personas SET nombres = 'Juan Camilo', apellidos = 'Medina Salazar' WHERE id_personas = 598 AND nombres = 'JUAN CAMILO ' AND apellidos = 'MEDINA SALAZAR ';
-- JUAN CAMILO ORDOÑEZ SALAZAR -> Juan Camilo Ordoñez Salazar
UPDATE imcreati_datam.personas SET nombres = 'Juan Camilo', apellidos = 'Ordoñez Salazar' WHERE id_personas = 599 AND nombres = 'JUAN CAMILO ' AND apellidos = 'ORDOÑEZ SALAZAR';
-- JUAN DAVID RAMIREZ PAZ -> Juan David Ramirez Paz
UPDATE imcreati_datam.personas SET nombres = 'Juan David', apellidos = 'Ramirez Paz' WHERE id_personas = 605 AND nombres = 'JUAN DAVID' AND apellidos = 'RAMIREZ PAZ';
-- JUAN DAVID CRUZ BALTA -> Juan David Cruz Balta
UPDATE imcreati_datam.personas SET nombres = 'Juan David', apellidos = 'Cruz Balta' WHERE id_personas = 600 AND nombres = 'JUAN DAVID' AND apellidos = 'CRUZ BALTA';
-- JUAN DAVID RIVERA PAZ -> Juan David Rivera Paz
UPDATE imcreati_datam.personas SET nombres = 'Juan David', apellidos = 'Rivera Paz' WHERE id_personas = 606 AND nombres = 'JUAN DAVID' AND apellidos = 'RIVERA PAZ';
-- JUAN DAVID RIVERA CAMPO -> Juan David Rivera Campo
UPDATE imcreati_datam.personas SET nombres = 'Juan David', apellidos = 'Rivera Campo' WHERE id_personas = 607 AND nombres = 'JUAN DAVID' AND apellidos = 'RIVERA CAMPO';
-- JUAN DAVID CONEJO RINCON -> Juan David Conejo Rincon
UPDATE imcreati_datam.personas SET nombres = 'Juan David', apellidos = 'Conejo Rincon' WHERE id_personas = 608 AND nombres = 'JUAN DAVID' AND apellidos = 'CONEJO RINCON';
-- JUAN DAVID MESTIZO LEITON -> Juan David Mestizo Leiton
UPDATE imcreati_datam.personas SET nombres = 'Juan David', apellidos = 'Mestizo Leiton' WHERE id_personas = 601 AND nombres = 'JUAN DAVID' AND apellidos = 'MESTIZO LEITON';
-- JUAN DAVID JORDAN ROMERO -> Juan David Jordan Romero
UPDATE imcreati_datam.personas SET nombres = 'Juan David', apellidos = 'Jordan Romero' WHERE id_personas = 602 AND nombres = 'JUAN DAVID' AND apellidos = 'JORDAN ROMERO';
-- JUAN DAVID COBO VALDERRAMA -> Juan David Cobo Valderrama
UPDATE imcreati_datam.personas SET nombres = 'Juan David', apellidos = 'Cobo Valderrama' WHERE id_personas = 603 AND nombres = 'JUAN DAVID' AND apellidos = 'COBO VALDERRAMA';
-- JUAN DAVID QUIGUANAS MONTAÃ‘O -> Juan David Quiguanas Montaño
UPDATE imcreati_datam.personas SET nombres = 'Juan David', apellidos = 'Quiguanas Montaño' WHERE id_personas = 604 AND nombres = 'JUAN DAVID' AND apellidos = 'QUIGUANAS MONTAÃ‘O';
-- JUAN DAVID PANTOJA PORTILLO -> Juan David Pantoja Portillo
UPDATE imcreati_datam.personas SET nombres = 'Juan David', apellidos = 'Pantoja Portillo' WHERE id_personas = 611 AND nombres = 'JUAN DAVID ' AND apellidos = 'PANTOJA PORTILLO';
-- JUAN DAVID VELASCO TRIVIÃ‘O -> Juan David Velasco Triviño
UPDATE imcreati_datam.personas SET nombres = 'Juan David', apellidos = 'Velasco Triviño' WHERE id_personas = 609 AND nombres = 'JUAN DAVID ' AND apellidos = 'VELASCO TRIVIÃ‘O';
-- JUAN DAVID CORTES -> Juan David Cortes
UPDATE imcreati_datam.personas SET nombres = 'Juan David', apellidos = 'Cortes' WHERE id_personas = 610 AND nombres = 'JUAN DAVID ' AND apellidos = 'CORTES';
-- JUAN DAVID NAZARIT IBARGUEN -> Juan David Nazarit Ibarguen
UPDATE imcreati_datam.personas SET nombres = 'Juan David', apellidos = 'Nazarit Ibarguen' WHERE id_personas = 612 AND nombres = 'JUAN DAVID ' AND apellidos = 'NAZARIT IBARGUEN';
-- JUAN DAVID SUAREZ MANCILLA -> Juan David Suarez Mancilla
UPDATE imcreati_datam.personas SET nombres = 'Juan David', apellidos = 'Suarez Mancilla' WHERE id_personas = 613 AND nombres = 'JUAN DAVID ' AND apellidos = 'SUAREZ MANCILLA ';
-- JUAN DIEGO ERAZO MELO -> Juan Diego Erazo Melo
UPDATE imcreati_datam.personas SET nombres = 'Juan Diego', apellidos = 'Erazo Melo' WHERE id_personas = 620 AND nombres = 'JUAN DIEGO' AND apellidos = 'ERAZO MELO';
-- JUAN DIEGO ECHEVERRY MOSQUERA -> Juan Diego Echeverry Mosquera
UPDATE imcreati_datam.personas SET nombres = 'Juan Diego', apellidos = 'Echeverry Mosquera' WHERE id_personas = 621 AND nombres = 'JUAN DIEGO' AND apellidos = 'ECHEVERRY MOSQUERA';
-- JUAN DIEGO FORY GARCIA -> Juan Diego Fory Garcia
UPDATE imcreati_datam.personas SET nombres = 'Juan Diego', apellidos = 'Fory Garcia' WHERE id_personas = 617 AND nombres = 'JUAN DIEGO' AND apellidos = 'FORY GARCIA';
-- JUAN DIEGO RODRIGUEZ MARTINEZ -> Juan Diego Rodriguez Martinez
UPDATE imcreati_datam.personas SET nombres = 'Juan Diego', apellidos = 'Rodriguez Martinez' WHERE id_personas = 614 AND nombres = 'JUAN DIEGO' AND apellidos = 'RODRIGUEZ MARTINEZ ';
-- JUAN DIEGO AMADOR AMU -> Juan Diego Amador Amu
UPDATE imcreati_datam.personas SET nombres = 'Juan Diego', apellidos = 'Amador Amu' WHERE id_personas = 615 AND nombres = 'JUAN DIEGO' AND apellidos = 'AMADOR AMU';
-- JUAN DIEGO HERNANDEZ SOLARTE -> Juan Diego Hernandez Solarte
UPDATE imcreati_datam.personas SET nombres = 'Juan Diego', apellidos = 'Hernandez Solarte' WHERE id_personas = 622 AND nombres = 'JUAN DIEGO' AND apellidos = 'HERNANDEZ SOLARTE';
-- JUAN DIEGO ROJAS VARGAS -> Juan Diego Rojas Vargas
UPDATE imcreati_datam.personas SET nombres = 'Juan Diego', apellidos = 'Rojas Vargas' WHERE id_personas = 623 AND nombres = 'JUAN DIEGO' AND apellidos = 'ROJAS VARGAS';
-- JUAN DIEGO MESTRA DICUE -> Juan Diego Mestra Dicue
UPDATE imcreati_datam.personas SET nombres = 'Juan Diego', apellidos = 'Mestra Dicue' WHERE id_personas = 616 AND nombres = 'JUAN DIEGO' AND apellidos = 'MESTRA DICUE';
-- JUAN DIEGO PEÑA MERA -> Juan Diego Peña Mera
UPDATE imcreati_datam.personas SET nombres = 'Juan Diego', apellidos = 'Peña Mera' WHERE id_personas = 618 AND nombres = 'JUAN DIEGO' AND apellidos = 'PEÑA MERA';
-- JUAN DIEGO VELAZCO GARCIA -> Juan Diego Velazco Garcia
UPDATE imcreati_datam.personas SET nombres = 'Juan Diego', apellidos = 'Velazco Garcia' WHERE id_personas = 619 AND nombres = 'JUAN DIEGO' AND apellidos = 'VELAZCO GARCIA';
-- JUAN DIEGO MUÑOZ B. -> Juan Diego Muñoz B.
UPDATE imcreati_datam.personas SET nombres = 'Juan Diego', apellidos = 'Muñoz B.' WHERE id_personas = 624 AND nombres = 'JUAN DIEGO' AND apellidos = 'MUÑOZ B.';
-- JUAN DIEGO VERGARA CAVICHE -> Juan Diego Vergara Caviche
UPDATE imcreati_datam.personas SET nombres = 'Juan Diego', apellidos = 'Vergara Caviche' WHERE id_personas = 625 AND nombres = 'JUAN DIEGO' AND apellidos = 'VERGARA CAVICHE';
-- JUAN DIEGO CUELLAR -> Juan Diego Cuellar
UPDATE imcreati_datam.personas SET nombres = 'Juan Diego', apellidos = 'Cuellar' WHERE id_personas = 626 AND nombres = 'JUAN DIEGO' AND apellidos = 'CUELLAR ';
-- JUAN ESTEBAN ACOSTA GONZALEZ -> Juan Esteban Acosta Gonzalez
UPDATE imcreati_datam.personas SET nombres = 'Juan Esteban', apellidos = 'Acosta Gonzalez' WHERE id_personas = 629 AND nombres = 'JUAN ESTEBAN' AND apellidos = 'ACOSTA GONZALEZ';
-- JUAN ESTEBAN DELGADO DURAN -> Juan Esteban Delgado Duran
UPDATE imcreati_datam.personas SET nombres = 'Juan Esteban', apellidos = 'Delgado Duran' WHERE id_personas = 633 AND nombres = 'JUAN ESTEBAN' AND apellidos = 'DELGADO DURAN';
-- JUAN ESTEBAN ABONIA RODRIGUEZ -> Juan Esteban Abonia Rodriguez
UPDATE imcreati_datam.personas SET nombres = 'Juan Esteban', apellidos = 'Abonia Rodriguez' WHERE id_personas = 627 AND nombres = 'JUAN ESTEBAN' AND apellidos = 'ABONIA RODRIGUEZ ';
-- JUAN ESTEBAN SARRIA LARA -> Juan Esteban Sarria Lara
UPDATE imcreati_datam.personas SET nombres = 'Juan Esteban', apellidos = 'Sarria Lara' WHERE id_personas = 634 AND nombres = 'JUAN ESTEBAN' AND apellidos = 'SARRIA LARA';
-- JUAN ESTEBAN OSORIO BETANCOUTH -> Juan Esteban Osorio Betancouth
UPDATE imcreati_datam.personas SET nombres = 'Juan Esteban', apellidos = 'Osorio Betancouth' WHERE id_personas = 628 AND nombres = 'JUAN ESTEBAN' AND apellidos = 'OSORIO BETANCOUTH';
-- JUAN ESTEBAN BANGUERO LOURIDO -> Juan Esteban Banguero Lourido
UPDATE imcreati_datam.personas SET nombres = 'Juan Esteban', apellidos = 'Banguero Lourido' WHERE id_personas = 630 AND nombres = 'JUAN ESTEBAN' AND apellidos = 'BANGUERO LOURIDO';
-- JUAN ESTEBAN OZORIO BETANCOUTH -> Juan Esteban Ozorio Betancouth
UPDATE imcreati_datam.personas SET nombres = 'Juan Esteban', apellidos = 'Ozorio Betancouth' WHERE id_personas = 631 AND nombres = 'JUAN ESTEBAN' AND apellidos = 'OZORIO BETANCOUTH';
-- JUAN ESTEBAN ACOSTA H. -> Juan Esteban Acosta H.
UPDATE imcreati_datam.personas SET nombres = 'Juan Esteban', apellidos = 'Acosta H.' WHERE id_personas = 632 AND nombres = 'JUAN ESTEBAN' AND apellidos = 'ACOSTA H.';
-- JUAN ESTEBAN OCAMPO T. -> Juan Esteban Ocampo T.
UPDATE imcreati_datam.personas SET nombres = 'Juan Esteban', apellidos = 'Ocampo T.' WHERE id_personas = 635 AND nombres = 'JUAN ESTEBAN' AND apellidos = 'OCAMPO T.';
-- JUAN ESTEBAN FIGUEROA AMBUILA -> Juan Esteban Figueroa Ambuila
UPDATE imcreati_datam.personas SET nombres = 'Juan Esteban', apellidos = 'Figueroa Ambuila' WHERE id_personas = 636 AND nombres = 'JUAN ESTEBAN' AND apellidos = 'FIGUEROA AMBUILA';
-- JUAN ESTEBAN OCAMPO ZULUAGA -> Juan Esteban Ocampo Zuluaga
UPDATE imcreati_datam.personas SET nombres = 'Juan Esteban', apellidos = 'Ocampo Zuluaga' WHERE id_personas = 637 AND nombres = 'JUAN ESTEBAN ' AND apellidos = 'OCAMPO ZULUAGA';
-- JUAN ESTEBAN BANGUERO FIGUEROA -> Juan Esteban Banguero Figueroa
UPDATE imcreati_datam.personas SET nombres = 'Juan Esteban', apellidos = 'Banguero Figueroa' WHERE id_personas = 638 AND nombres = 'JUAN ESTEBAN ' AND apellidos = 'BANGUERO FIGUEROA';
-- JUAN ESTEVAN CAMPOS -> Juan Estevan Campos
UPDATE imcreati_datam.personas SET nombres = 'Juan Estevan', apellidos = 'Campos' WHERE id_personas = 639 AND nombres = 'JUAN ESTEVAN' AND apellidos = 'CAMPOS';
-- JUAN FELIPE ACEVEDO LOPEZ -> Juan Felipe Acevedo Lopez
UPDATE imcreati_datam.personas SET nombres = 'Juan Felipe', apellidos = 'Acevedo Lopez' WHERE id_personas = 641 AND nombres = 'JUAN FELIPE' AND apellidos = 'ACEVEDO LOPEZ';
-- JUAN FELIPE HEWITT ZAPATA -> Juan Felipe Hewitt Zapata
UPDATE imcreati_datam.personas SET nombres = 'Juan Felipe', apellidos = 'Hewitt Zapata' WHERE id_personas = 640 AND nombres = 'JUAN FELIPE' AND apellidos = 'HEWITT ZAPATA';
-- JUAN FELIPE PALACIOS MINOTA -> Juan Felipe Palacios Minota
UPDATE imcreati_datam.personas SET nombres = 'Juan Felipe', apellidos = 'Palacios Minota' WHERE id_personas = 642 AND nombres = 'JUAN FELIPE' AND apellidos = 'PALACIOS MINOTA';
-- JUAN FELIPE BARRENTOS COLLAZOS -> Juan Felipe Barrentos Collazos
UPDATE imcreati_datam.personas SET nombres = 'Juan Felipe', apellidos = 'Barrentos Collazos' WHERE id_personas = 643 AND nombres = 'JUAN FELIPE' AND apellidos = 'BARRENTOS COLLAZOS';
-- JUAN FERNANDO PALACIOS OREJUELA -> Juan Fernando Palacios Orejuela
UPDATE imcreati_datam.personas SET nombres = 'Juan Fernando', apellidos = 'Palacios Orejuela' WHERE id_personas = 646 AND nombres = 'JUAN FERNANDO' AND apellidos = 'PALACIOS OREJUELA';
-- JUAN FERNANDO LIZCANO POPO -> Juan Fernando Lizcano Popo
UPDATE imcreati_datam.personas SET nombres = 'Juan Fernando', apellidos = 'Lizcano Popo' WHERE id_personas = 644 AND nombres = 'JUAN FERNANDO' AND apellidos = 'LIZCANO POPO';
-- JUAN FERNANDO ULCUE BARBOSA -> Juan Fernando Ulcue Barbosa
UPDATE imcreati_datam.personas SET nombres = 'Juan Fernando', apellidos = 'Ulcue Barbosa' WHERE id_personas = 645 AND nombres = 'JUAN FERNANDO' AND apellidos = 'ULCUE BARBOSA';
-- JUAN FERNANDO HERNANDEZ LUCUMI -> Juan Fernando Hernandez Lucumi
UPDATE imcreati_datam.personas SET nombres = 'Juan Fernando', apellidos = 'Hernandez Lucumi' WHERE id_personas = 647 AND nombres = 'JUAN FERNANDO' AND apellidos = 'HERNANDEZ LUCUMI';
-- JUAN FERNANDO VALENCIA -> Juan Fernando Valencia
UPDATE imcreati_datam.personas SET nombres = 'Juan Fernando', apellidos = 'Valencia' WHERE id_personas = 649 AND nombres = 'JUAN FERNANDO ' AND apellidos = 'VALENCIA ';
-- JUAN FERNANDO FERNANDEZ HERNANDEZ -> Juan Fernando Fernandez Hernandez
UPDATE imcreati_datam.personas SET nombres = 'Juan Fernando', apellidos = 'Fernandez Hernandez' WHERE id_personas = 648 AND nombres = 'JUAN FERNANDO ' AND apellidos = 'FERNANDEZ HERNANDEZ ';
-- JUAN IGNACIO BONILLA MENDEZ -> Juan Ignacio Bonilla Mendez
UPDATE imcreati_datam.personas SET nombres = 'Juan Ignacio', apellidos = 'Bonilla Mendez' WHERE id_personas = 650 AND nombres = 'JUAN IGNACIO ' AND apellidos = 'BONILLA MENDEZ';
-- JUAN JACOB RAMOS VIVEROS -> Juan Jacob Ramos Viveros
UPDATE imcreati_datam.personas SET nombres = 'Juan Jacob', apellidos = 'Ramos Viveros' WHERE id_personas = 651 AND nombres = 'JUAN JACOB' AND apellidos = 'RAMOS VIVEROS ';
-- JUAN JACOB AGUILAR DIAZ -> Juan Jacob Aguilar Diaz
UPDATE imcreati_datam.personas SET nombres = 'Juan Jacob', apellidos = 'Aguilar Diaz' WHERE id_personas = 652 AND nombres = 'JUAN JACOB' AND apellidos = 'AGUILAR DIAZ';
-- JUAN JACOBO PEREZ LINCE -> Juan Jacobo Perez Lince
UPDATE imcreati_datam.personas SET nombres = 'Juan Jacobo', apellidos = 'Perez Lince' WHERE id_personas = 653 AND nombres = 'JUAN JACOBO' AND apellidos = 'PEREZ LINCE';
-- JUAN JACOBO LOZADA -> Juan Jacobo Lozada
UPDATE imcreati_datam.personas SET nombres = 'Juan Jacobo', apellidos = 'Lozada' WHERE id_personas = 654 AND nombres = 'JUAN JACOBO ' AND apellidos = 'LOZADA ';
-- JUAN JOSE SAAVEDRA MERA -> Juan Jose Saavedra Mera
UPDATE imcreati_datam.personas SET nombres = 'Juan Jose', apellidos = 'Saavedra Mera' WHERE id_personas = 662 AND nombres = 'JUAN JOSE' AND apellidos = 'SAAVEDRA MERA';
-- JUAN JOSE CORTEZ BELARCAZAR -> Juan Jose Cortez Belarcazar
UPDATE imcreati_datam.personas SET nombres = 'Juan Jose', apellidos = 'Cortez Belarcazar' WHERE id_personas = 660 AND nombres = 'JUAN JOSE' AND apellidos = 'CORTEZ BELARCAZAR';
-- JUAN JOSE GONZALES SANDOVAL -> Juan Jose Gonzales Sandoval
UPDATE imcreati_datam.personas SET nombres = 'Juan Jose', apellidos = 'Gonzales Sandoval' WHERE id_personas = 663 AND nombres = 'JUAN JOSE' AND apellidos = 'GONZALES SANDOVAL';
-- JUAN JOSE CONCHA AMAYA -> Juan Jose Concha Amaya
UPDATE imcreati_datam.personas SET nombres = 'Juan Jose', apellidos = 'Concha Amaya' WHERE id_personas = 664 AND nombres = 'JUAN JOSE' AND apellidos = 'CONCHA AMAYA';
-- JUAN JOSE RIVAS VALENCIA -> Juan Jose Rivas Valencia
UPDATE imcreati_datam.personas SET nombres = 'Juan Jose', apellidos = 'Rivas Valencia' WHERE id_personas = 655 AND nombres = 'JUAN JOSE' AND apellidos = 'RIVAS VALENCIA';
-- JUAN JOSE BOLAÃ‘OS LASSO -> Juan Jose Bolaños Lasso
UPDATE imcreati_datam.personas SET nombres = 'Juan Jose', apellidos = 'Bolaños Lasso' WHERE id_personas = 656 AND nombres = 'JUAN JOSE' AND apellidos = 'BOLAÃ‘OS LASSO';
-- JUAN JOSE ZAMBRANO OROZCO -> Juan Jose Zambrano Orozco
UPDATE imcreati_datam.personas SET nombres = 'Juan Jose', apellidos = 'Zambrano Orozco' WHERE id_personas = 657 AND nombres = 'JUAN JOSE' AND apellidos = 'ZAMBRANO OROZCO';
-- JUAN JOSE HERNANDEZ SANTANA -> Juan Jose Hernandez Santana
UPDATE imcreati_datam.personas SET nombres = 'Juan Jose', apellidos = 'Hernandez Santana' WHERE id_personas = 658 AND nombres = 'JUAN JOSE' AND apellidos = 'HERNANDEZ SANTANA';
-- JUAN JOSE CASTILLO PEÃ‘A -> Juan Jose Castillo Peña
UPDATE imcreati_datam.personas SET nombres = 'Juan Jose', apellidos = 'Castillo Peña' WHERE id_personas = 659 AND nombres = 'JUAN JOSE' AND apellidos = 'CASTILLO PEÃ‘A';
-- JUAN JOSE CANCHON AMAYA -> Juan Jose Canchon Amaya
UPDATE imcreati_datam.personas SET nombres = 'Juan Jose', apellidos = 'Canchon Amaya' WHERE id_personas = 661 AND nombres = 'JUAN JOSE' AND apellidos = 'CANCHON AMAYA';
-- JUAN JOSE LOPEZ MORENO -> Juan Jose Lopez Moreno
UPDATE imcreati_datam.personas SET nombres = 'Juan Jose', apellidos = 'Lopez Moreno' WHERE id_personas = 665 AND nombres = 'JUAN JOSE' AND apellidos = 'LOPEZ MORENO';
-- JUAN JOSE POPO G. -> Juan Jose Popo G.
UPDATE imcreati_datam.personas SET nombres = 'Juan Jose', apellidos = 'Popo G.' WHERE id_personas = 666 AND nombres = 'JUAN JOSE' AND apellidos = 'POPO G.';
-- JUAN JOSE TINTINANGO ROQUE -> Juan Jose Tintinango Roque
UPDATE imcreati_datam.personas SET nombres = 'Juan Jose', apellidos = 'Tintinango Roque' WHERE id_personas = 667 AND nombres = 'JUAN JOSE' AND apellidos = 'TINTINANGO ROQUE';
-- JUAN JOSE MAZUERA GOMEZ -> Juan Jose Mazuera Gomez
UPDATE imcreati_datam.personas SET nombres = 'Juan Jose', apellidos = 'Mazuera Gomez' WHERE id_personas = 668 AND nombres = 'JUAN JOSE ' AND apellidos = 'MAZUERA GOMEZ';
-- JUAN JOSE PALACIOS CHACON -> Juan Jose Palacios Chacon
UPDATE imcreati_datam.personas SET nombres = 'Juan Jose', apellidos = 'Palacios Chacon' WHERE id_personas = 669 AND nombres = 'JUAN JOSE ' AND apellidos = 'PALACIOS CHACON ';
-- JUAN JOSE ROSSO DURANDO -> Juan Jose Rosso Durando
UPDATE imcreati_datam.personas SET nombres = 'Juan Jose', apellidos = 'Rosso Durando' WHERE id_personas = 670 AND nombres = 'JUAN JOSE ' AND apellidos = 'ROSSO DURANDO';
-- JUAN JOSE HENAO BONILLA -> Juan Jose Henao Bonilla
UPDATE imcreati_datam.personas SET nombres = 'Juan Jose', apellidos = 'Henao Bonilla' WHERE id_personas = 671 AND nombres = 'JUAN JOSE ' AND apellidos = 'HENAO BONILLA ';
-- JUAN JOSE MINA CARABALI -> Juan Jose Mina Carabali
UPDATE imcreati_datam.personas SET nombres = 'Juan Jose', apellidos = 'Mina Carabali' WHERE id_personas = 672 AND nombres = 'JUAN JOSE ' AND apellidos = 'MINA CARABALI';
-- JUAN KAMILO RAMON DIAZ -> Juan Kamilo Ramon Diaz
UPDATE imcreati_datam.personas SET nombres = 'Juan Kamilo', apellidos = 'Ramon Diaz' WHERE id_personas = 673 AND nombres = 'JUAN KAMILO' AND apellidos = 'RAMON DIAZ';
-- JUAN MANUEL JURADO FACUNDO -> Juan Manuel Jurado Facundo
UPDATE imcreati_datam.personas SET nombres = 'Juan Manuel', apellidos = 'Jurado Facundo' WHERE id_personas = 675 AND nombres = 'JUAN MANUEL' AND apellidos = 'JURADO FACUNDO';
-- JUAN MANUEL PAREDES MERA -> Juan Manuel Paredes Mera
UPDATE imcreati_datam.personas SET nombres = 'Juan Manuel', apellidos = 'Paredes Mera' WHERE id_personas = 674 AND nombres = 'JUAN MANUEL' AND apellidos = 'PAREDES MERA';
-- JUAN MANUEL ULCUE MORANO -> Juan Manuel Ulcue Morano
UPDATE imcreati_datam.personas SET nombres = 'Juan Manuel', apellidos = 'Ulcue Morano' WHERE id_personas = 676 AND nombres = 'JUAN MANUEL' AND apellidos = 'ULCUE MORANO';
-- JUAN MANUEL MEZU CARABALI -> Juan Manuel Mezu Carabali
UPDATE imcreati_datam.personas SET nombres = 'Juan Manuel', apellidos = 'Mezu Carabali' WHERE id_personas = 677 AND nombres = 'JUAN MANUEL' AND apellidos = 'MEZU CARABALI';
-- JUAN MANUEL AGUIRRE MORENO -> Juan Manuel Aguirre Moreno
UPDATE imcreati_datam.personas SET nombres = 'Juan Manuel', apellidos = 'Aguirre Moreno' WHERE id_personas = 678 AND nombres = 'JUAN MANUEL' AND apellidos = 'AGUIRRE MORENO';
-- JUAN MANUEL CAICEDO MARROQUIN -> Juan Manuel Caicedo Marroquin
UPDATE imcreati_datam.personas SET nombres = 'Juan Manuel', apellidos = 'Caicedo Marroquin' WHERE id_personas = 679 AND nombres = 'JUAN MANUEL ' AND apellidos = 'CAICEDO MARROQUIN';
-- JUAN MARTIN ARAGON MENECES -> Juan Martin Aragon Meneces
UPDATE imcreati_datam.personas SET nombres = 'Juan Martin', apellidos = 'Aragon Meneces' WHERE id_personas = 682 AND nombres = 'JUAN MARTIN' AND apellidos = 'ARAGON MENECES';
-- JUAN MARTIN SANTACRUZ CRISTANCHO -> Juan Martin Santacruz Cristancho
UPDATE imcreati_datam.personas SET nombres = 'Juan Martin', apellidos = 'Santacruz Cristancho' WHERE id_personas = 681 AND nombres = 'JUAN MARTIN' AND apellidos = 'SANTACRUZ CRISTANCHO';
-- JUAN MARTIN CHAMORRO L. -> Juan Martin Chamorro L.
UPDATE imcreati_datam.personas SET nombres = 'Juan Martin', apellidos = 'Chamorro L.' WHERE id_personas = 684 AND nombres = 'JUAN MARTIN' AND apellidos = 'CHAMORRO L.';
-- JUAN MARTIN TABORDA OROZCO -> Juan Martin Taborda Orozco
UPDATE imcreati_datam.personas SET nombres = 'Juan Martin', apellidos = 'Taborda Orozco' WHERE id_personas = 680 AND nombres = 'JUAN MARTIN' AND apellidos = 'TABORDA OROZCO';
-- JUAN MARTIN CHAMORRO LEGUIZAMON -> Juan Martin Chamorro Leguizamon
UPDATE imcreati_datam.personas SET nombres = 'Juan Martin', apellidos = 'Chamorro Leguizamon' WHERE id_personas = 683 AND nombres = 'JUAN MARTIN' AND apellidos = 'CHAMORRO LEGUIZAMON';
-- JUAN MATIAS NARVAEZ URBANO -> Juan Matias Narvaez Urbano
UPDATE imcreati_datam.personas SET nombres = 'Juan Matias', apellidos = 'Narvaez Urbano' WHERE id_personas = 685 AND nombres = 'JUAN MATIAS' AND apellidos = 'NARVAEZ URBANO';
-- JUAN MIGUEL VELASQUEZ Q. -> Juan Miguel Velasquez Q.
UPDATE imcreati_datam.personas SET nombres = 'Juan Miguel', apellidos = 'Velasquez Q.' WHERE id_personas = 686 AND nombres = 'JUAN MIGUEL' AND apellidos = 'VELASQUEZ Q.';
-- JUAN MIGUEL VELASQUEZ QUINTERO -> Juan Miguel Velasquez Quintero
UPDATE imcreati_datam.personas SET nombres = 'Juan Miguel', apellidos = 'Velasquez Quintero' WHERE id_personas = 687 AND nombres = 'JUAN MIGUEL' AND apellidos = 'VELASQUEZ QUINTERO';
-- JUAN PABLO MONTENEGRO MINA -> Juan Pablo Montenegro Mina
UPDATE imcreati_datam.personas SET nombres = 'Juan Pablo', apellidos = 'Montenegro Mina' WHERE id_personas = 688 AND nombres = 'JUAN PABLO' AND apellidos = 'MONTENEGRO MINA';
-- JUAN PABLO HERNANDEZ OLAYA -> Juan Pablo Hernandez Olaya
UPDATE imcreati_datam.personas SET nombres = 'Juan Pablo', apellidos = 'Hernandez Olaya' WHERE id_personas = 690 AND nombres = 'JUAN PABLO' AND apellidos = 'HERNANDEZ OLAYA';
-- JUAN PABLO BRAVO MELO -> Juan Pablo Bravo Melo
UPDATE imcreati_datam.personas SET nombres = 'Juan Pablo', apellidos = 'Bravo Melo' WHERE id_personas = 689 AND nombres = 'JUAN PABLO' AND apellidos = 'BRAVO MELO';
-- JUAN PABLO LUGO AMU -> Juan Pablo Lugo Amu
UPDATE imcreati_datam.personas SET nombres = 'Juan Pablo', apellidos = 'Lugo Amu' WHERE id_personas = 691 AND nombres = 'JUAN PABLO' AND apellidos = 'LUGO AMU';
-- JUAN PABLO OLAYA HERNANDEZ -> Juan Pablo Olaya Hernandez
UPDATE imcreati_datam.personas SET nombres = 'Juan Pablo', apellidos = 'Olaya Hernandez' WHERE id_personas = 693 AND nombres = 'JUAN PABLO ' AND apellidos = 'OLAYA HERNANDEZ';
-- JUAN PABLO HURTADO VERA -> Juan Pablo Hurtado Vera
UPDATE imcreati_datam.personas SET nombres = 'Juan Pablo', apellidos = 'Hurtado Vera' WHERE id_personas = 692 AND nombres = 'JUAN PABLO ' AND apellidos = 'HURTADO VERA ';
-- JUAN SEBASTIAN ZAPATA MONTILLA -> Juan Sebastian Zapata Montilla
UPDATE imcreati_datam.personas SET nombres = 'Juan Sebastian', apellidos = 'Zapata Montilla' WHERE id_personas = 700 AND nombres = 'JUAN SEBASTIAN' AND apellidos = 'ZAPATA MONTILLA';
-- JUAN SEBASTIAN CUCUÃ‘AME OBANDO -> Juan Sebastian Cucuñame Obando
UPDATE imcreati_datam.personas SET nombres = 'Juan Sebastian', apellidos = 'Cucuñame Obando' WHERE id_personas = 701 AND nombres = 'JUAN SEBASTIAN' AND apellidos = 'CUCUÃ‘AME OBANDO';
-- JUAN SEBASTIAN MARTIN GUEVARA -> Juan Sebastian Martin Guevara
UPDATE imcreati_datam.personas SET nombres = 'Juan Sebastian', apellidos = 'Martin Guevara' WHERE id_personas = 694 AND nombres = 'JUAN SEBASTIAN' AND apellidos = 'MARTIN GUEVARA';
-- JUAN SEBASTIAN MONCADA ORTIZ -> Juan Sebastian Moncada Ortiz
UPDATE imcreati_datam.personas SET nombres = 'Juan Sebastian', apellidos = 'Moncada Ortiz' WHERE id_personas = 699 AND nombres = 'JUAN SEBASTIAN' AND apellidos = 'MONCADA ORTIZ';
-- JUAN SEBASTIAN BASTIDAS CHECA -> Juan Sebastian Bastidas Checa
UPDATE imcreati_datam.personas SET nombres = 'Juan Sebastian', apellidos = 'Bastidas Checa' WHERE id_personas = 695 AND nombres = 'JUAN SEBASTIAN' AND apellidos = 'BASTIDAS CHECA';
-- JUAN SEBASTIAN JIMENEZ GARCIA -> Juan Sebastian Jimenez Garcia
UPDATE imcreati_datam.personas SET nombres = 'Juan Sebastian', apellidos = 'Jimenez Garcia' WHERE id_personas = 696 AND nombres = 'JUAN SEBASTIAN' AND apellidos = 'JIMENEZ GARCIA';
-- JUAN SEBASTIAN GONZALES ANDRADE -> Juan Sebastian Gonzales Andrade
UPDATE imcreati_datam.personas SET nombres = 'Juan Sebastian', apellidos = 'Gonzales Andrade' WHERE id_personas = 697 AND nombres = 'JUAN SEBASTIAN' AND apellidos = 'GONZALES ANDRADE';
-- JUAN SEBASTIAN DAGUA CONDA -> Juan Sebastian Dagua Conda
UPDATE imcreati_datam.personas SET nombres = 'Juan Sebastian', apellidos = 'Dagua Conda' WHERE id_personas = 698 AND nombres = 'JUAN SEBASTIAN' AND apellidos = 'DAGUA CONDA';
-- JUAN SEBASTIAN JIMENEZ ASTAISA -> Juan Sebastian Jimenez Astaisa
UPDATE imcreati_datam.personas SET nombres = 'Juan Sebastian', apellidos = 'Jimenez Astaisa' WHERE id_personas = 702 AND nombres = 'JUAN SEBASTIAN' AND apellidos = 'JIMENEZ ASTAISA';
-- JUAN SEBASTIAN QUINTO MINA -> Juan Sebastian Quinto Mina
UPDATE imcreati_datam.personas SET nombres = 'Juan Sebastian', apellidos = 'Quinto Mina' WHERE id_personas = 703 AND nombres = 'JUAN SEBASTIAN' AND apellidos = 'QUINTO MINA';
-- JUAN SEBASTIAN YONDA BOLAÃƑÂ±OS -> Juan Sebastian Yonda Bolaños
UPDATE imcreati_datam.personas SET nombres = 'Juan Sebastian', apellidos = 'Yonda Bolaños' WHERE id_personas = 704 AND nombres = 'JUAN SEBASTIAN ' AND apellidos = 'YONDA BOLAÃƑÂ±OS';
-- JUAN SEBASTIAN VALENCIA GOMEZ -> Juan Sebastian Valencia Gomez
UPDATE imcreati_datam.personas SET nombres = 'Juan Sebastian', apellidos = 'Valencia Gomez' WHERE id_personas = 705 AND nombres = 'JUAN SEBASTIAN ' AND apellidos = 'VALENCIA GOMEZ ';
-- JUAN STEBAN CARDENAS DUQUE -> Juan Steban Cardenas Duque
UPDATE imcreati_datam.personas SET nombres = 'Juan Steban', apellidos = 'Cardenas Duque' WHERE id_personas = 706 AND nombres = 'JUAN STEBAN' AND apellidos = 'CARDENAS DUQUE';
-- JUAN STVAN VARGAS BOTERO -> Juan Stvan Vargas Botero
UPDATE imcreati_datam.personas SET nombres = 'Juan Stvan', apellidos = 'Vargas Botero' WHERE id_personas = 707 AND nombres = 'JUAN STVAN ' AND apellidos = 'VARGAS BOTERO';
-- JUANA VALENTINA ROMERO SANCHEZ -> Juana Valentina Romero Sanchez
UPDATE imcreati_datam.personas SET nombres = 'Juana Valentina', apellidos = 'Romero Sanchez' WHERE id_personas = 708 AND nombres = 'JUANA VALENTINA ' AND apellidos = 'ROMERO SANCHEZ';
-- JULIAN BETANCOURT ANTE -> Julian Betancourt Ante
UPDATE imcreati_datam.personas SET nombres = 'Julian', apellidos = 'Betancourt Ante' WHERE id_personas = 709 AND nombres = 'JULIAN ' AND apellidos = 'BETANCOURT ANTE';
-- JULIAN ALEJANDRO GRANDE CUADROS -> Julian Alejandro Grande Cuadros
UPDATE imcreati_datam.personas SET nombres = 'Julian Alejandro', apellidos = 'Grande Cuadros' WHERE id_personas = 710 AND nombres = 'JULIAN ALEJANDRO' AND apellidos = 'GRANDE CUADROS';
-- JULIAN ANDRES FIGUEROA SANCHEZ -> Julian Andres Figueroa Sanchez
UPDATE imcreati_datam.personas SET nombres = 'Julian Andres', apellidos = 'Figueroa Sanchez' WHERE id_personas = 711 AND nombres = 'JULIAN ANDRES' AND apellidos = 'FIGUEROA SANCHEZ';
-- JULIAN ANDRES CHOCO DINAS -> Julian Andres Choco Dinas
UPDATE imcreati_datam.personas SET nombres = 'Julian Andres', apellidos = 'Choco Dinas' WHERE id_personas = 712 AND nombres = 'JULIAN ANDRES ' AND apellidos = 'CHOCO DINAS ';
-- JULIAN CAMILO DEANS GEVARA -> Julian Camilo Deans Gevara
UPDATE imcreati_datam.personas SET nombres = 'Julian Camilo', apellidos = 'Deans Gevara' WHERE id_personas = 713 AND nombres = 'JULIAN CAMILO' AND apellidos = 'DEANS GEVARA';
-- JULIAN DAVID BETANCOURT ANTE -> Julian David Betancourt Ante
UPDATE imcreati_datam.personas SET nombres = 'Julian David', apellidos = 'Betancourt Ante' WHERE id_personas = 714 AND nombres = 'JULIAN DAVID' AND apellidos = 'BETANCOURT ANTE';
-- JULIAN DAVID GRUESO HURTADO -> Julian David Grueso Hurtado
UPDATE imcreati_datam.personas SET nombres = 'Julian David', apellidos = 'Grueso Hurtado' WHERE id_personas = 715 AND nombres = 'JULIAN DAVID ' AND apellidos = 'GRUESO HURTADO';
-- JULIAN FELIPE MORENO RENGIFO -> Julian Felipe Moreno Rengifo
UPDATE imcreati_datam.personas SET nombres = 'Julian Felipe', apellidos = 'Moreno Rengifo' WHERE id_personas = 716 AND nombres = 'JULIAN FELIPE' AND apellidos = 'MORENO RENGIFO';
-- JULIAN FELIPE ZAPATA CASTRO -> Julian Felipe Zapata Castro
UPDATE imcreati_datam.personas SET nombres = 'Julian Felipe', apellidos = 'Zapata Castro' WHERE id_personas = 717 AND nombres = 'JULIAN FELIPE' AND apellidos = 'ZAPATA CASTRO';
-- JULIAN YADIER ANTE CERQUERA -> Julian Yadier Ante Cerquera
UPDATE imcreati_datam.personas SET nombres = 'Julian Yadier', apellidos = 'Ante Cerquera' WHERE id_personas = 718 AND nombres = 'JULIAN YADIER' AND apellidos = 'ANTE CERQUERA';
-- JULIANA FIGUEROA LEGUIZAMON -> Juliana Figueroa Leguizamon
UPDATE imcreati_datam.personas SET nombres = 'Juliana', apellidos = 'Figueroa Leguizamon' WHERE id_personas = 719 AND nombres = 'JULIANA' AND apellidos = 'FIGUEROA LEGUIZAMON';
-- JULIANA ARAGON MENECES -> Juliana Aragon Meneces
UPDATE imcreati_datam.personas SET nombres = 'Juliana', apellidos = 'Aragon Meneces' WHERE id_personas = 720 AND nombres = 'JULIANA' AND apellidos = 'ARAGON MENECES';
-- JULIANA ZAMBRANO ALZATE -> Juliana Zambrano Alzate
UPDATE imcreati_datam.personas SET nombres = 'Juliana', apellidos = 'Zambrano Alzate' WHERE id_personas = 721 AND nombres = 'JULIANA' AND apellidos = 'ZAMBRANO ALZATE';
-- JULIO CESAR DIAZ P. -> Julio Cesar Diaz P.
UPDATE imcreati_datam.personas SET nombres = 'Julio Cesar', apellidos = 'Diaz P.' WHERE id_personas = 722 AND nombres = 'JULIO CESAR' AND apellidos = 'DIAZ P.';
-- JULIO CESAR MERA -> Julio Cesar Mera
UPDATE imcreati_datam.personas SET nombres = 'Julio Cesar', apellidos = 'Mera' WHERE id_personas = 723 AND nombres = 'JULIO CESAR' AND apellidos = 'MERA';
-- JUSEFF SAMIR ORTEGA TAQUEZ -> Juseff Samir Ortega Taquez
UPDATE imcreati_datam.personas SET nombres = 'Juseff Samir', apellidos = 'Ortega Taquez' WHERE id_personas = 724 AND nombres = 'JUSEFF SAMIR' AND apellidos = 'ORTEGA TAQUEZ ';
-- JUSSEF SAMIR ORTEGA TAQUEZ -> Jussef Samir Ortega Taquez
UPDATE imcreati_datam.personas SET nombres = 'Jussef Samir', apellidos = 'Ortega Taquez' WHERE id_personas = 725 AND nombres = 'JUSSEF SAMIR ' AND apellidos = 'ORTEGA TAQUEZ ';
-- KAREN BRILLID LASSO  ZAPATA -> Karen Brillid Lasso Zapata
UPDATE imcreati_datam.personas SET nombres = 'Karen Brillid', apellidos = 'Lasso Zapata' WHERE id_personas = 726 AND nombres = 'KAREN BRILLID' AND apellidos = 'LASSO  ZAPATA';
-- KAREN DANIELA CARABALI SANCHEZ -> Karen Daniela Carabali Sanchez
UPDATE imcreati_datam.personas SET nombres = 'Karen Daniela', apellidos = 'Carabali Sanchez' WHERE id_personas = 727 AND nombres = 'KAREN DANIELA ' AND apellidos = 'CARABALI SANCHEZ ';
-- KAREN ELIANA DIZU GIRALDO -> Karen Eliana Dizu Giraldo
UPDATE imcreati_datam.personas SET nombres = 'Karen Eliana', apellidos = 'Dizu Giraldo' WHERE id_personas = 728 AND nombres = 'KAREN ELIANA' AND apellidos = 'DIZU GIRALDO';
-- KAREN JASIBE NARVAEZ GARZON -> Karen Jasibe Narvaez Garzon
UPDATE imcreati_datam.personas SET nombres = 'Karen Jasibe', apellidos = 'Narvaez Garzon' WHERE id_personas = 729 AND nombres = 'KAREN JASIBE' AND apellidos = 'NARVAEZ GARZON';
-- KAREN LIZETH LOPEZ ROSALES -> Karen Lizeth Lopez Rosales
UPDATE imcreati_datam.personas SET nombres = 'Karen Lizeth', apellidos = 'Lopez Rosales' WHERE id_personas = 730 AND nombres = 'KAREN LIZETH ' AND apellidos = 'LOPEZ ROSALES ';
-- KAREN NATALIA ORTIZ M. -> Karen Natalia Ortiz M.
UPDATE imcreati_datam.personas SET nombres = 'Karen Natalia', apellidos = 'Ortiz M.' WHERE id_personas = 731 AND nombres = 'KAREN NATALIA' AND apellidos = 'ORTIZ M.';
-- KAREN SOFIA SCARPETA SUAREZ -> Karen Sofia Scarpeta Suarez
UPDATE imcreati_datam.personas SET nombres = 'Karen Sofia', apellidos = 'Scarpeta Suarez' WHERE id_personas = 732 AND nombres = 'KAREN SOFIA' AND apellidos = 'SCARPETA SUAREZ';
-- KAREN VALENTINA BENITEZ CASTILLO -> Karen Valentina Benitez Castillo
UPDATE imcreati_datam.personas SET nombres = 'Karen Valentina', apellidos = 'Benitez Castillo' WHERE id_personas = 734 AND nombres = 'KAREN VALENTINA' AND apellidos = 'BENITEZ CASTILLO';
-- KAREN VALENTINA CORDOBA MUÃ‘OZ -> Karen Valentina Cordoba Muñoz
UPDATE imcreati_datam.personas SET nombres = 'Karen Valentina', apellidos = 'Cordoba Muñoz' WHERE id_personas = 733 AND nombres = 'KAREN VALENTINA' AND apellidos = 'CORDOBA MUÃ‘OZ';
-- KAREN VIVIANA BANGUERO MINA -> Karen Viviana Banguero Mina
UPDATE imcreati_datam.personas SET nombres = 'Karen Viviana', apellidos = 'Banguero Mina' WHERE id_personas = 735 AND nombres = 'KAREN VIVIANA' AND apellidos = 'BANGUERO MINA';
-- KAREN YURIANA RUBIO -> Karen Yuriana Rubio
UPDATE imcreati_datam.personas SET nombres = 'Karen Yuriana', apellidos = 'Rubio' WHERE id_personas = 736 AND nombres = 'KAREN YURIANA' AND apellidos = 'RUBIO';
-- KAROL ANDREA ULCUE BARBOSA -> Karol Andrea Ulcue Barbosa
UPDATE imcreati_datam.personas SET nombres = 'Karol Andrea', apellidos = 'Ulcue Barbosa' WHERE id_personas = 737 AND nombres = 'KAROL ANDREA' AND apellidos = 'ULCUE BARBOSA';
-- KAROL DAHIANA HERNANDEZ CASTILLO -> Karol Dahiana Hernandez Castillo
UPDATE imcreati_datam.personas SET nombres = 'Karol Dahiana', apellidos = 'Hernandez Castillo' WHERE id_personas = 738 AND nombres = 'KAROL DAHIANA' AND apellidos = 'HERNANDEZ CASTILLO';
-- KAROL DAYANA YULE LOPEZ -> Karol Dayana Yule Lopez
UPDATE imcreati_datam.personas SET nombres = 'Karol Dayana', apellidos = 'Yule Lopez' WHERE id_personas = 739 AND nombres = 'KAROL DAYANA' AND apellidos = 'YULE LOPEZ';
-- KAROL MELISSA ROMERO SANCHEZ -> Karol Melissa Romero Sanchez
UPDATE imcreati_datam.personas SET nombres = 'Karol Melissa', apellidos = 'Romero Sanchez' WHERE id_personas = 740 AND nombres = 'KAROL MELISSA' AND apellidos = 'ROMERO SANCHEZ';
-- KAROL NICOL SARRIA CAMAYO -> Karol Nicol Sarria Camayo
UPDATE imcreati_datam.personas SET nombres = 'Karol Nicol', apellidos = 'Sarria Camayo' WHERE id_personas = 741 AND nombres = 'KAROL NICOL' AND apellidos = 'SARRIA CAMAYO';
-- KAROL SOFIA MENESES -> Karol Sofia Meneses
UPDATE imcreati_datam.personas SET nombres = 'Karol Sofia', apellidos = 'Meneses' WHERE id_personas = 742 AND nombres = 'KAROL SOFIA ' AND apellidos = 'MENESES ';
-- KAROL TATIANA RIASCOS SANTACRUZ -> Karol Tatiana Riascos Santacruz
UPDATE imcreati_datam.personas SET nombres = 'Karol Tatiana', apellidos = 'Riascos Santacruz' WHERE id_personas = 744 AND nombres = 'KAROL TATIANA' AND apellidos = 'RIASCOS SANTACRUZ';
-- KAROL TATIANA LIZCANO -> Karol Tatiana Lizcano
UPDATE imcreati_datam.personas SET nombres = 'Karol Tatiana', apellidos = 'Lizcano' WHERE id_personas = 743 AND nombres = 'KAROL TATIANA' AND apellidos = 'LIZCANO ';
-- KAROL TATIANA LOPEZ -> Karol Tatiana Lopez
UPDATE imcreati_datam.personas SET nombres = 'Karol Tatiana', apellidos = 'Lopez' WHERE id_personas = 745 AND nombres = 'KAROL TATIANA' AND apellidos = 'LOPEZ';
-- KAROL VANESA LOPEZ PAZ -> Karol Vanesa Lopez Paz
UPDATE imcreati_datam.personas SET nombres = 'Karol Vanesa', apellidos = 'Lopez Paz' WHERE id_personas = 746 AND nombres = 'KAROL VANESA' AND apellidos = 'LOPEZ PAZ';
-- KAROLL DAYANA YULE LOPEZ -> Karoll Dayana Yule Lopez
UPDATE imcreati_datam.personas SET nombres = 'Karoll Dayana', apellidos = 'Yule Lopez' WHERE id_personas = 747 AND nombres = 'KAROLL DAYANA' AND apellidos = 'YULE LOPEZ';
-- KATERIN ARIAS VELASCO -> Katerin Arias Velasco
UPDATE imcreati_datam.personas SET nombres = 'Katerin', apellidos = 'Arias Velasco' WHERE id_personas = 748 AND nombres = 'KATERIN' AND apellidos = 'ARIAS VELASCO';
-- KATERIN DAYANA SANDOVAL ORTEGA -> Katerin Dayana Sandoval Ortega
UPDATE imcreati_datam.personas SET nombres = 'Katerin Dayana', apellidos = 'Sandoval Ortega' WHERE id_personas = 749 AND nombres = 'KATERIN DAYANA' AND apellidos = 'SANDOVAL ORTEGA';
-- KATERINE DAZA -> Katerine Daza
UPDATE imcreati_datam.personas SET nombres = 'Katerine', apellidos = 'Daza' WHERE id_personas = 750 AND nombres = 'KATERINE' AND apellidos = 'DAZA';
-- KATHERIN ARIAS VELSCO -> Katherin Arias Velsco
UPDATE imcreati_datam.personas SET nombres = 'Katherin', apellidos = 'Arias Velsco' WHERE id_personas = 751 AND nombres = 'KATHERIN' AND apellidos = 'ARIAS VELSCO';
-- KATHERYN ALEXA MADRID OLAVE -> Katheryn Alexa Madrid Olave
UPDATE imcreati_datam.personas SET nombres = 'Katheryn Alexa', apellidos = 'Madrid Olave' WHERE id_personas = 752 AND nombres = 'KATHERYN ALEXA' AND apellidos = 'MADRID OLAVE';
-- KEILLY TATIANA PATINO SOLARTE -> Keilly Tatiana Patino Solarte
UPDATE imcreati_datam.personas SET nombres = 'Keilly Tatiana', apellidos = 'Patino Solarte' WHERE id_personas = 753 AND nombres = 'KEILLY TATIANA' AND apellidos = 'PATINO SOLARTE';
-- KEIRY ALEJANDRA GUAPI VIAFARA -> Keiry Alejandra Guapi Viafara
UPDATE imcreati_datam.personas SET nombres = 'Keiry Alejandra', apellidos = 'Guapi Viafara' WHERE id_personas = 754 AND nombres = 'KEIRY ALEJANDRA' AND apellidos = 'GUAPI VIAFARA';
-- KELLY NAVARRETE -> Kelly Navarrete
UPDATE imcreati_datam.personas SET nombres = 'Kelly', apellidos = 'Navarrete' WHERE id_personas = 755 AND nombres = 'KELLY' AND apellidos = 'NAVARRETE';
-- KELLY OBREGON -> Kelly Obregon
UPDATE imcreati_datam.personas SET nombres = 'Kelly', apellidos = 'Obregon' WHERE id_personas = 756 AND nombres = 'KELLY' AND apellidos = 'OBREGON';
-- KELLY V. TENORIO -> Kelly V. Tenorio
UPDATE imcreati_datam.personas SET nombres = 'Kelly V.', apellidos = 'Tenorio' WHERE id_personas = 757 AND nombres = 'KELLY V.' AND apellidos = 'TENORIO ';
-- KELSY LUCUMI ANTE -> Kelsy Lucumi Ante
UPDATE imcreati_datam.personas SET nombres = 'Kelsy', apellidos = 'Lucumi Ante' WHERE id_personas = 758 AND nombres = 'KELSY' AND apellidos = 'LUCUMI ANTE';
-- KENIA NICOL PINEDA RIOS -> Kenia Nicol Pineda Rios
UPDATE imcreati_datam.personas SET nombres = 'Kenia Nicol', apellidos = 'Pineda Rios' WHERE id_personas = 759 AND nombres = 'KENIA NICOL' AND apellidos = 'PINEDA RIOS';
-- KENYEIN SOFIA RODRIGUEZ GONZALES -> Kenyein Sofia Rodriguez Gonzales
UPDATE imcreati_datam.personas SET nombres = 'Kenyein Sofia', apellidos = 'Rodriguez Gonzales' WHERE id_personas = 760 AND nombres = 'KENYEIN SOFIA' AND apellidos = 'RODRIGUEZ GONZALES';
-- KEVIN ADRIAN RODRIGUEZ QUINTERO -> Kevin Adrian Rodriguez Quintero
UPDATE imcreati_datam.personas SET nombres = 'Kevin Adrian', apellidos = 'Rodriguez Quintero' WHERE id_personas = 761 AND nombres = 'KEVIN ADRIAN' AND apellidos = 'RODRIGUEZ QUINTERO';
-- KEVIN ALEJANDRO CASTAÃ‘O RUIZ -> Kevin Alejandro Castaño Ruiz
UPDATE imcreati_datam.personas SET nombres = 'Kevin Alejandro', apellidos = 'Castaño Ruiz' WHERE id_personas = 762 AND nombres = 'KEVIN ALEJANDRO' AND apellidos = 'CASTAÃ‘O RUIZ';
-- KEVIN ALEJANDRO VALENCIA BANDERAS -> Kevin Alejandro Valencia Banderas
UPDATE imcreati_datam.personas SET nombres = 'Kevin Alejandro', apellidos = 'Valencia Banderas' WHERE id_personas = 763 AND nombres = 'KEVIN ALEJANDRO' AND apellidos = 'VALENCIA BANDERAS';
-- KEVIN ALEJANDRO ORTIZ TOBAR -> Kevin Alejandro Ortiz Tobar
UPDATE imcreati_datam.personas SET nombres = 'Kevin Alejandro', apellidos = 'Ortiz Tobar' WHERE id_personas = 764 AND nombres = 'KEVIN ALEJANDRO' AND apellidos = 'ORTIZ TOBAR';
-- KEVIN ANDRES MOSQUERA GARCIA -> Kevin Andres Mosquera Garcia
UPDATE imcreati_datam.personas SET nombres = 'Kevin Andres', apellidos = 'Mosquera Garcia' WHERE id_personas = 765 AND nombres = 'KEVIN ANDRES' AND apellidos = 'MOSQUERA GARCIA';
-- KEVIN ANDRES LOPEZ AMAYA -> Kevin Andres Lopez Amaya
UPDATE imcreati_datam.personas SET nombres = 'Kevin Andres', apellidos = 'Lopez Amaya' WHERE id_personas = 766 AND nombres = 'KEVIN ANDRES' AND apellidos = 'LOPEZ AMAYA';
-- KEVIN ANDRES RAMIREZ DIAZ -> Kevin Andres Ramirez Diaz
UPDATE imcreati_datam.personas SET nombres = 'Kevin Andres', apellidos = 'Ramirez Diaz' WHERE id_personas = 767 AND nombres = 'KEVIN ANDRES' AND apellidos = 'RAMIREZ DIAZ';
-- KEVIN DAIAN MOSQUERA VILLEGAS -> Kevin Daian Mosquera Villegas
UPDATE imcreati_datam.personas SET nombres = 'Kevin Daian', apellidos = 'Mosquera Villegas' WHERE id_personas = 768 AND nombres = 'KEVIN DAIAN' AND apellidos = 'MOSQUERA VILLEGAS';
-- KEVIN FERNANDO PEÑAFIEL VARGAS -> Kevin Fernando Peñafiel Vargas
UPDATE imcreati_datam.personas SET nombres = 'Kevin Fernando', apellidos = 'Peñafiel Vargas' WHERE id_personas = 769 AND nombres = 'KEVIN FERNANDO' AND apellidos = 'PEÑAFIEL VARGAS';
-- KEVIN FERNANDO PEÑFIEL VARGAS -> Kevin Fernando Peñfiel Vargas
UPDATE imcreati_datam.personas SET nombres = 'Kevin Fernando', apellidos = 'Peñfiel Vargas' WHERE id_personas = 770 AND nombres = 'KEVIN FERNANDO' AND apellidos = 'PEÑFIEL VARGAS';
-- KEVIN S. DIAZ PALACIOS -> Kevin S. Diaz Palacios
UPDATE imcreati_datam.personas SET nombres = 'Kevin S.', apellidos = 'Diaz Palacios' WHERE id_personas = 771 AND nombres = 'KEVIN S.' AND apellidos = 'DIAZ PALACIOS';
-- KEVIN SANTIAGO HOIGUIN DIAZ -> Kevin Santiago Hoiguin Diaz
UPDATE imcreati_datam.personas SET nombres = 'Kevin Santiago', apellidos = 'Hoiguin Diaz' WHERE id_personas = 772 AND nombres = 'KEVIN SANTIAGO' AND apellidos = 'HOIGUIN DIAZ';
-- KEYLER ANDRES CORTES CHAVERRA -> Keyler Andres Cortes Chaverra
UPDATE imcreati_datam.personas SET nombres = 'Keyler Andres', apellidos = 'Cortes Chaverra' WHERE id_personas = 773 AND nombres = 'KEYLER ANDRES' AND apellidos = 'CORTES CHAVERRA';
-- KOFI JUSTIN BANGUERO D. -> Kofi Justin Banguero D.
UPDATE imcreati_datam.personas SET nombres = 'Kofi Justin', apellidos = 'Banguero D.' WHERE id_personas = 774 AND nombres = 'KOFI JUSTIN' AND apellidos = 'BANGUERO D.';
-- KONNY MARIANGEL RENTERIA CERON -> Konny Mariangel Renteria Ceron
UPDATE imcreati_datam.personas SET nombres = 'Konny Mariangel', apellidos = 'Renteria Ceron' WHERE id_personas = 775 AND nombres = 'KONNY MARIANGEL' AND apellidos = 'RENTERIA CERON';
-- KRSNA GUTIRRREZ -> Krsna Gutirrrez
UPDATE imcreati_datam.personas SET nombres = 'Krsna', apellidos = 'Gutirrrez' WHERE id_personas = 776 AND nombres = 'KRSNA' AND apellidos = 'GUTIRRREZ';
-- LADY TATIANA DAGUA RIVERA -> Lady Tatiana Dagua Rivera
UPDATE imcreati_datam.personas SET nombres = 'Lady Tatiana', apellidos = 'Dagua Rivera' WHERE id_personas = 777 AND nombres = 'LADY TATIANA ' AND apellidos = 'DAGUA RIVERA';
-- LANCE GABRIEL CORDOBA -> Lance Gabriel Cordoba
UPDATE imcreati_datam.personas SET nombres = 'Lance Gabriel', apellidos = 'Cordoba' WHERE id_personas = 778 AND nombres = 'LANCE GABRIEL' AND apellidos = 'CORDOBA';
-- LAURA  XIMENA GUERRERO MARTINEZ -> Laura Ximena Guerrero Martinez
UPDATE imcreati_datam.personas SET nombres = 'Laura Ximena', apellidos = 'Guerrero Martinez' WHERE id_personas = 779 AND nombres = 'LAURA  XIMENA ' AND apellidos = 'GUERRERO MARTINEZ';
-- LAURA CAMILA CUCUÃ‘AME OBANDO -> Laura Camila Cucuñame Obando
UPDATE imcreati_datam.personas SET nombres = 'Laura Camila', apellidos = 'Cucuñame Obando' WHERE id_personas = 780 AND nombres = 'LAURA CAMILA' AND apellidos = 'CUCUÃ‘AME OBANDO';
-- LAURA ISABELA LUCUMI ZUÑIGA -> Laura Isabela Lucumi Zuñiga
UPDATE imcreati_datam.personas SET nombres = 'Laura Isabela', apellidos = 'Lucumi Zuñiga' WHERE id_personas = 781 AND nombres = 'LAURA ISABELA' AND apellidos = 'LUCUMI ZUÑIGA';
-- LAURA LIZETH RIOS LOPEZ -> Laura Lizeth Rios Lopez
UPDATE imcreati_datam.personas SET nombres = 'Laura Lizeth', apellidos = 'Rios Lopez' WHERE id_personas = 782 AND nombres = 'LAURA LIZETH' AND apellidos = 'RIOS LOPEZ';
-- LAURA LORENA BETANCOURT ANTE -> Laura Lorena Betancourt Ante
UPDATE imcreati_datam.personas SET nombres = 'Laura Lorena', apellidos = 'Betancourt Ante' WHERE id_personas = 783 AND nombres = 'LAURA LORENA' AND apellidos = 'BETANCOURT ANTE';
-- LAURA M. PALACIOS C. -> Laura M. Palacios C.
UPDATE imcreati_datam.personas SET nombres = 'Laura M.', apellidos = 'Palacios C.' WHERE id_personas = 784 AND nombres = 'LAURA M.' AND apellidos = 'PALACIOS C.';
-- LAURA MANUELA GUERRERO SOLIS -> Laura Manuela Guerrero Solis
UPDATE imcreati_datam.personas SET nombres = 'Laura Manuela', apellidos = 'Guerrero Solis' WHERE id_personas = 785 AND nombres = 'LAURA MANUELA' AND apellidos = 'GUERRERO SOLIS';
-- LAURA MELISSA CAMPO MONTANO -> Laura Melissa Campo Montano
UPDATE imcreati_datam.personas SET nombres = 'Laura Melissa', apellidos = 'Campo Montano' WHERE id_personas = 786 AND nombres = 'LAURA MELISSA' AND apellidos = 'CAMPO MONTANO';
-- LAURA NOHEMY CAMPO ROQUE -> Laura Nohemy Campo Roque
UPDATE imcreati_datam.personas SET nombres = 'Laura Nohemy', apellidos = 'Campo Roque' WHERE id_personas = 787 AND nombres = 'LAURA NOHEMY ' AND apellidos = 'CAMPO ROQUE ';
-- LAURA PATRICIA CALAMBAS MEDINA -> Laura Patricia Calambas Medina
UPDATE imcreati_datam.personas SET nombres = 'Laura Patricia', apellidos = 'Calambas Medina' WHERE id_personas = 788 AND nombres = 'LAURA PATRICIA ' AND apellidos = 'CALAMBAS MEDINA ';
-- LAURA SOFIA SANDOVAL PINZON -> Laura Sofia Sandoval Pinzon
UPDATE imcreati_datam.personas SET nombres = 'Laura Sofia', apellidos = 'Sandoval Pinzon' WHERE id_personas = 792 AND nombres = 'LAURA SOFIA' AND apellidos = 'SANDOVAL PINZON';
-- LAURA SOFIA PINTO ANDRADE -> Laura Sofia Pinto Andrade
UPDATE imcreati_datam.personas SET nombres = 'Laura Sofia', apellidos = 'Pinto Andrade' WHERE id_personas = 794 AND nombres = 'LAURA SOFIA' AND apellidos = 'PINTO ANDRADE';
-- LAURA SOFIA OROZCO PIEHRAHITA -> Laura Sofia Orozco Piehrahita
UPDATE imcreati_datam.personas SET nombres = 'Laura Sofia', apellidos = 'Orozco Piehrahita' WHERE id_personas = 791 AND nombres = 'LAURA SOFIA' AND apellidos = 'OROZCO PIEHRAHITA';
-- LAURA SOFIA GARCIA ESCOBAR -> Laura Sofia Garcia Escobar
UPDATE imcreati_datam.personas SET nombres = 'Laura Sofia', apellidos = 'Garcia Escobar' WHERE id_personas = 790 AND nombres = 'LAURA SOFIA' AND apellidos = 'GARCIA ESCOBAR';
-- LAURA SOFIA BENITEZ RAMIREZ -> Laura Sofia Benitez Ramirez
UPDATE imcreati_datam.personas SET nombres = 'Laura Sofia', apellidos = 'Benitez Ramirez' WHERE id_personas = 793 AND nombres = 'LAURA SOFIA' AND apellidos = 'BENITEZ RAMIREZ';
-- LAURA SOFIA HERNANDEZ TOMBE -> Laura Sofia Hernandez Tombe
UPDATE imcreati_datam.personas SET nombres = 'Laura Sofia', apellidos = 'Hernandez Tombe' WHERE id_personas = 789 AND nombres = 'LAURA SOFIA' AND apellidos = 'HERNANDEZ TOMBE';
-- LAURA SOFIA CABRERA -> Laura Sofia Cabrera
UPDATE imcreati_datam.personas SET nombres = 'Laura Sofia', apellidos = 'Cabrera' WHERE id_personas = 795 AND nombres = 'LAURA SOFIA' AND apellidos = 'CABRERA';
-- LAURA SOFÍA CHALA MEDINA -> Laura Sofía Chala Medina
UPDATE imcreati_datam.personas SET nombres = 'Laura Sofía', apellidos = 'Chala Medina' WHERE id_personas = 796 AND nombres = 'LAURA SOFÍA' AND apellidos = ' CHALA MEDINA';
-- LAURA SOFÍA CORTES ARBOLEDA -> Laura Sofía Cortes Arboleda
UPDATE imcreati_datam.personas SET nombres = 'Laura Sofía', apellidos = 'Cortes Arboleda' WHERE id_personas = 797 AND nombres = 'LAURA SOFÍA' AND apellidos = 'CORTES ARBOLEDA';
-- LAURA SOFIA CORTES ARBOLEDA  -> Laura Sofia Cortes Arboleda 
UPDATE imcreati_datam.personas SET nombres = 'Laura Sofia Cortes Arboleda', apellidos = '' WHERE id_personas = 798 AND nombres = 'LAURA SOFIA CORTES ARBOLEDA' AND apellidos = '';
-- LAURA VALENTINA Mera Olascuaga -> Laura Valentina Mera Olascuaga
UPDATE imcreati_datam.personas SET nombres = 'Laura Valentina', apellidos = 'Mera Olascuaga' WHERE id_personas = 801 AND nombres = 'LAURA VALENTINA' AND apellidos = 'Mera Olascuaga';
-- LAURA VALENTINA ORREGO GONZALES -> Laura Valentina Orrego Gonzales
UPDATE imcreati_datam.personas SET nombres = 'Laura Valentina', apellidos = 'Orrego Gonzales' WHERE id_personas = 800 AND nombres = 'LAURA VALENTINA' AND apellidos = 'ORREGO GONZALES';
-- LAURA VALENTINA MERA OLASCOAGA -> Laura Valentina Mera Olascoaga
UPDATE imcreati_datam.personas SET nombres = 'Laura Valentina', apellidos = 'Mera Olascoaga' WHERE id_personas = 802 AND nombres = 'LAURA VALENTINA' AND apellidos = 'MERA OLASCOAGA';
-- LAURA VALENTINA PINO JIMENEZ -> Laura Valentina Pino Jimenez
UPDATE imcreati_datam.personas SET nombres = 'Laura Valentina', apellidos = 'Pino Jimenez' WHERE id_personas = 799 AND nombres = 'LAURA VALENTINA' AND apellidos = 'PINO JIMENEZ';
-- LAUREN SALOME ROJAS ESCOBEDO -> Lauren Salome Rojas Escobedo
UPDATE imcreati_datam.personas SET nombres = 'Lauren Salome', apellidos = 'Rojas Escobedo' WHERE id_personas = 803 AND nombres = 'LAUREN SALOME ' AND apellidos = 'ROJAS ESCOBEDO';
-- LAUREN SAMARA SANTACRUZ OROZCO -> Lauren Samara Santacruz Orozco
UPDATE imcreati_datam.personas SET nombres = 'Lauren Samara', apellidos = 'Santacruz Orozco' WHERE id_personas = 804 AND nombres = 'LAUREN SAMARA' AND apellidos = 'SANTACRUZ OROZCO';
-- LAUREN SOFIA Mendez Muñoz -> Lauren Sofia Mendez Muñoz
UPDATE imcreati_datam.personas SET nombres = 'Lauren Sofia', apellidos = 'Mendez Muñoz' WHERE id_personas = 805 AND nombres = 'LAUREN SOFIA' AND apellidos = 'Mendez Muñoz ';
-- LAUREN SOFIA MENDEZ MUÃ‘OZ -> Lauren Sofia Mendez Muñoz
UPDATE imcreati_datam.personas SET nombres = 'Lauren Sofia', apellidos = 'Mendez Muñoz' WHERE id_personas = 806 AND nombres = 'LAUREN SOFIA' AND apellidos = 'MENDEZ MUÃ‘OZ';
-- LEIDY CAMILA ALVEAR TRUJILLO -> Leidy Camila Alvear Trujillo
UPDATE imcreati_datam.personas SET nombres = 'Leidy Camila', apellidos = 'Alvear Trujillo' WHERE id_personas = 807 AND nombres = 'LEIDY CAMILA ' AND apellidos = 'ALVEAR TRUJILLO';
-- LEIDY CAROLINA PARRA TORO -> Leidy Carolina Parra Toro
UPDATE imcreati_datam.personas SET nombres = 'Leidy Carolina', apellidos = 'Parra Toro' WHERE id_personas = 808 AND nombres = 'LEIDY CAROLINA' AND apellidos = 'PARRA TORO';
-- LEIDY D. VIAFARA -> Leidy D. Viafara
UPDATE imcreati_datam.personas SET nombres = 'Leidy D.', apellidos = 'Viafara' WHERE id_personas = 809 AND nombres = 'LEIDY D. ' AND apellidos = 'VIAFARA ';
-- LEIDY MARIANA GRANOBLES CALAMBAS -> Leidy Mariana Granobles Calambas
UPDATE imcreati_datam.personas SET nombres = 'Leidy Mariana', apellidos = 'Granobles Calambas' WHERE id_personas = 810 AND nombres = 'LEIDY MARIANA ' AND apellidos = 'GRANOBLES CALAMBAS ';
-- LEIDY V. JUANILLO A. -> Leidy V. Juanillo A.
UPDATE imcreati_datam.personas SET nombres = 'Leidy V.', apellidos = 'Juanillo A.' WHERE id_personas = 812 AND nombres = 'LEIDY V.' AND apellidos = 'JUANILLO A.';
-- LEIDY V. MEDINA -> Leidy V. Medina
UPDATE imcreati_datam.personas SET nombres = 'Leidy V.', apellidos = 'Medina' WHERE id_personas = 811 AND nombres = 'LEIDY V.' AND apellidos = 'MEDINA';
-- LEONARDO TRESPALACIOS VALENCIA -> Leonardo Trespalacios Valencia
UPDATE imcreati_datam.personas SET nombres = 'Leonardo', apellidos = 'Trespalacios Valencia' WHERE id_personas = 813 AND nombres = 'LEONARDO' AND apellidos = 'TRESPALACIOS VALENCIA';
-- LEONARDO REYES -> Leonardo Reyes
UPDATE imcreati_datam.personas SET nombres = 'Leonardo', apellidos = 'Reyes' WHERE id_personas = 814 AND nombres = 'LEONARDO' AND apellidos = 'REYES';
-- LESLY JHOANA QUINTERO GUARNIZO -> Lesly Jhoana Quintero Guarnizo
UPDATE imcreati_datam.personas SET nombres = 'Lesly Jhoana', apellidos = 'Quintero Guarnizo' WHERE id_personas = 815 AND nombres = 'LESLY JHOANA' AND apellidos = 'QUINTERO GUARNIZO';
-- LEYDY DAYANA NARVAEZ CORTES -> Leydy Dayana Narvaez Cortes
UPDATE imcreati_datam.personas SET nombres = 'Leydy Dayana', apellidos = 'Narvaez Cortes' WHERE id_personas = 816 AND nombres = 'LEYDY DAYANA' AND apellidos = 'NARVAEZ CORTES';
-- LEYTON DAVID ROJAS ALZATE -> Leyton David Rojas Alzate
UPDATE imcreati_datam.personas SET nombres = 'Leyton David', apellidos = 'Rojas Alzate' WHERE id_personas = 817 AND nombres = 'LEYTON DAVID' AND apellidos = 'ROJAS ALZATE';
-- LEZLY SARAY NARVAEZ BANDERAS -> Lezly Saray Narvaez Banderas
UPDATE imcreati_datam.personas SET nombres = 'Lezly Saray', apellidos = 'Narvaez Banderas' WHERE id_personas = 818 AND nombres = 'LEZLY SARAY' AND apellidos = 'NARVAEZ BANDERAS';
-- LIAM DIDIER CARRASCO DIAZ -> Liam Didier Carrasco Diaz
UPDATE imcreati_datam.personas SET nombres = 'Liam Didier', apellidos = 'Carrasco Diaz' WHERE id_personas = 819 AND nombres = 'LIAM DIDIER' AND apellidos = 'CARRASCO DIAZ';
-- LIAM GAEL SOTO TERAN -> Liam Gael Soto Teran
UPDATE imcreati_datam.personas SET nombres = 'Liam Gael', apellidos = 'Soto Teran' WHERE id_personas = 820 AND nombres = 'LIAM GAEL' AND apellidos = 'SOTO TERAN';
-- LIAM SANTIAGO ORTIZ TENORIO -> Liam Santiago Ortiz Tenorio
UPDATE imcreati_datam.personas SET nombres = 'Liam Santiago', apellidos = 'Ortiz Tenorio' WHERE id_personas = 821 AND nombres = 'LIAM SANTIAGO' AND apellidos = 'ORTIZ TENORIO';
-- LIAM YAEL NARVAEZ URBANO -> Liam Yael Narvaez Urbano
UPDATE imcreati_datam.personas SET nombres = 'Liam Yael', apellidos = 'Narvaez Urbano' WHERE id_personas = 822 AND nombres = 'LIAM YAEL' AND apellidos = 'NARVAEZ URBANO';
-- LIAM YOWAN MAQUILON G -> Liam Yowan Maquilon G
UPDATE imcreati_datam.personas SET nombres = 'Liam Yowan', apellidos = 'Maquilon G' WHERE id_personas = 823 AND nombres = 'LIAM YOWAN ' AND apellidos = 'MAQUILON G';
-- LIAN RIOS VIAFARA -> Lian Rios Viafara
UPDATE imcreati_datam.personas SET nombres = 'Lian', apellidos = 'Rios Viafara' WHERE id_personas = 824 AND nombres = 'LIAN ' AND apellidos = 'RIOS VIAFARA ';
-- LIAN DANIEL SOLIS CAMPUZANO -> Lian Daniel Solis Campuzano
UPDATE imcreati_datam.personas SET nombres = 'Lian Daniel', apellidos = 'Solis Campuzano' WHERE id_personas = 825 AND nombres = 'LIAN DANIEL' AND apellidos = 'SOLIS CAMPUZANO';
-- LIAN DANIEL RUIZ ZAPATA -> Lian Daniel Ruiz Zapata
UPDATE imcreati_datam.personas SET nombres = 'Lian Daniel', apellidos = 'Ruiz Zapata' WHERE id_personas = 826 AND nombres = 'LIAN DANIEL ' AND apellidos = 'RUIZ ZAPATA ';
-- LIAN FERNADO RIVERA -> Lian Fernado Rivera
UPDATE imcreati_datam.personas SET nombres = 'Lian Fernado', apellidos = 'Rivera' WHERE id_personas = 827 AND nombres = 'LIAN FERNADO' AND apellidos = 'RIVERA';
-- LIAN GAEL PEINADO RIVERA -> Lian Gael Peinado Rivera
UPDATE imcreati_datam.personas SET nombres = 'Lian Gael', apellidos = 'Peinado Rivera' WHERE id_personas = 828 AND nombres = 'LIAN GAEL' AND apellidos = 'PEINADO RIVERA';
-- LIAN JARED CADENA RUIZ -> Lian Jared Cadena Ruiz
UPDATE imcreati_datam.personas SET nombres = 'Lian Jared', apellidos = 'Cadena Ruiz' WHERE id_personas = 829 AND nombres = 'LIAN JARED' AND apellidos = 'CADENA RUIZ';
-- LIAN MARTIN Romero Gomez -> Lian Martin Romero Gomez
UPDATE imcreati_datam.personas SET nombres = 'Lian Martin', apellidos = 'Romero Gomez' WHERE id_personas = 830 AND nombres = 'LIAN MARTIN' AND apellidos = 'Romero Gomez';
-- LIAN MARTIN MORENO GOMEZ -> Lian Martin Moreno Gomez
UPDATE imcreati_datam.personas SET nombres = 'Lian Martin', apellidos = 'Moreno Gomez' WHERE id_personas = 831 AND nombres = 'LIAN MARTIN' AND apellidos = 'MORENO GOMEZ ';
-- LILI GISSEFT CARABALI MINA -> Lili Gisseft Carabali Mina
UPDATE imcreati_datam.personas SET nombres = 'Lili Gisseft', apellidos = 'Carabali Mina' WHERE id_personas = 832 AND nombres = 'LILI GISSEFT' AND apellidos = 'CARABALI MINA';
-- LILI ZARAY CASTILLO ULCUE -> Lili Zaray Castillo Ulcue
UPDATE imcreati_datam.personas SET nombres = 'Lili Zaray', apellidos = 'Castillo Ulcue' WHERE id_personas = 833 AND nombres = 'LILI ZARAY' AND apellidos = 'CASTILLO ULCUE';
-- LILIANA M. MONCADA -> Liliana M. Moncada
UPDATE imcreati_datam.personas SET nombres = 'Liliana M.', apellidos = 'Moncada' WHERE id_personas = 834 AND nombres = 'LILIANA M.' AND apellidos = 'MONCADA';
-- LINA M. TASCON -> Lina M. Tascon
UPDATE imcreati_datam.personas SET nombres = 'Lina M.', apellidos = 'Tascon' WHERE id_personas = 835 AND nombres = 'LINA M.' AND apellidos = 'TASCON';
-- LINA M. GARCIA -> Lina M. Garcia
UPDATE imcreati_datam.personas SET nombres = 'Lina M.', apellidos = 'Garcia' WHERE id_personas = 836 AND nombres = 'LINA M.' AND apellidos = 'GARCIA';
-- LINDA GABRIELA RAMOS GOMEZ -> Linda Gabriela Ramos Gomez
UPDATE imcreati_datam.personas SET nombres = 'Linda Gabriela', apellidos = 'Ramos Gomez' WHERE id_personas = 837 AND nombres = 'LINDA GABRIELA' AND apellidos = 'RAMOS GOMEZ';
-- LINDSEY NATHALIA Mina OrdoÃƒÂ±ez -> Lindsey Nathalia Mina Ordoñez
UPDATE imcreati_datam.personas SET nombres = 'Lindsey Nathalia', apellidos = 'Mina Ordoñez' WHERE id_personas = 838 AND nombres = 'LINDSEY NATHALIA' AND apellidos = 'Mina OrdoÃƒÂ±ez';
-- LISBETH THALIANA CAMPO MONTANO -> Lisbeth Thaliana Campo Montano
UPDATE imcreati_datam.personas SET nombres = 'Lisbeth Thaliana', apellidos = 'Campo Montano' WHERE id_personas = 839 AND nombres = 'LISBETH THALIANA' AND apellidos = 'CAMPO MONTANO ';
-- LISETH ALEXANDRA OIME ARAUJO -> Liseth Alexandra Oime Araujo
UPDATE imcreati_datam.personas SET nombres = 'Liseth Alexandra', apellidos = 'Oime Araujo' WHERE id_personas = 840 AND nombres = 'LISETH ALEXANDRA' AND apellidos = 'OIME ARAUJO';
-- LISNEY CAMILA PADILLA FERNANDEZ -> Lisney Camila Padilla Fernandez
UPDATE imcreati_datam.personas SET nombres = 'Lisney Camila', apellidos = 'Padilla Fernandez' WHERE id_personas = 841 AND nombres = 'LISNEY CAMILA' AND apellidos = 'PADILLA FERNANDEZ';
-- LIZETH G. CONEJO R. -> Lizeth G. Conejo R.
UPDATE imcreati_datam.personas SET nombres = 'Lizeth G.', apellidos = 'Conejo R.' WHERE id_personas = 842 AND nombres = 'LIZETH G.' AND apellidos = 'CONEJO R.';
-- LIZETH GABRIELA CONEJO RINCON -> Lizeth Gabriela Conejo Rincon
UPDATE imcreati_datam.personas SET nombres = 'Lizeth Gabriela', apellidos = 'Conejo Rincon' WHERE id_personas = 843 AND nombres = 'LIZETH GABRIELA' AND apellidos = 'CONEJO RINCON';
-- LOREN CECILIA VIAFARA -> Loren Cecilia Viafara
UPDATE imcreati_datam.personas SET nombres = 'Loren Cecilia', apellidos = 'Viafara' WHERE id_personas = 844 AND nombres = 'LOREN CECILIA' AND apellidos = 'VIAFARA';
-- LOREN XIMENA YULE ORTIZ -> Loren Ximena Yule Ortiz
UPDATE imcreati_datam.personas SET nombres = 'Loren Ximena', apellidos = 'Yule Ortiz' WHERE id_personas = 845 AND nombres = 'LOREN XIMENA ' AND apellidos = 'YULE ORTIZ';
-- LORENA CASTRO P. -> Lorena Castro P.
UPDATE imcreati_datam.personas SET nombres = 'Lorena', apellidos = 'Castro P.' WHERE id_personas = 846 AND nombres = 'LORENA' AND apellidos = 'CASTRO P.';
-- LUCIANA CAICEDO TELLEZ -> Luciana Caicedo Tellez
UPDATE imcreati_datam.personas SET nombres = 'Luciana', apellidos = 'Caicedo Tellez' WHERE id_personas = 847 AND nombres = 'LUCIANA' AND apellidos = 'CAICEDO TELLEZ';
-- LUCIANA PALACIOS DIAZ -> Luciana Palacios Diaz
UPDATE imcreati_datam.personas SET nombres = 'Luciana', apellidos = 'Palacios Diaz' WHERE id_personas = 848 AND nombres = 'LUCIANA' AND apellidos = 'PALACIOS DIAZ';
-- LUCIANA ROMERO GOMEZ -> Luciana Romero Gomez
UPDATE imcreati_datam.personas SET nombres = 'Luciana', apellidos = 'Romero Gomez' WHERE id_personas = 849 AND nombres = 'LUCIANA' AND apellidos = 'ROMERO GOMEZ';
-- LUCIANA BUITRON AGUILAR -> Luciana Buitron Aguilar
UPDATE imcreati_datam.personas SET nombres = 'Luciana', apellidos = 'Buitron Aguilar' WHERE id_personas = 850 AND nombres = 'LUCIANA' AND apellidos = 'BUITRON AGUILAR';
-- LUCIANA LARRAHONDO PEÑA -> Luciana Larrahondo Peña
UPDATE imcreati_datam.personas SET nombres = 'Luciana', apellidos = 'Larrahondo Peña' WHERE id_personas = 851 AND nombres = 'LUCIANA' AND apellidos = 'LARRAHONDO PEÑA';
-- LUCIANA PATIÃ‘O GIRALDO -> Luciana Patiño Giraldo
UPDATE imcreati_datam.personas SET nombres = 'Luciana', apellidos = 'Patiño Giraldo' WHERE id_personas = 852 AND nombres = 'LUCIANA ' AND apellidos = 'PATIÃ‘O GIRALDO';
-- LUCIANA GAUDALUPE CORDOBA ENRIQUEZ -> Luciana Gaudalupe Cordoba Enriquez
UPDATE imcreati_datam.personas SET nombres = 'Luciana Gaudalupe', apellidos = 'Cordoba Enriquez' WHERE id_personas = 853 AND nombres = 'LUCIANA GAUDALUPE' AND apellidos = 'CORDOBA ENRIQUEZ ';
-- LUCIANA GUADALUPE ENRIQUEZ CORDOBA -> Luciana Guadalupe Enriquez Cordoba
UPDATE imcreati_datam.personas SET nombres = 'Luciana Guadalupe', apellidos = 'Enriquez Cordoba' WHERE id_personas = 854 AND nombres = 'LUCIANA GUADALUPE' AND apellidos = 'ENRIQUEZ CORDOBA';
-- LUIS A. BALANTA -> Luis A. Balanta
UPDATE imcreati_datam.personas SET nombres = 'Luis A.', apellidos = 'Balanta' WHERE id_personas = 855 AND nombres = 'LUIS A.' AND apellidos = 'BALANTA';
-- LUIS ALEJANDRO TOBON SALAZAR -> Luis Alejandro Tobon Salazar
UPDATE imcreati_datam.personas SET nombres = 'Luis Alejandro', apellidos = 'Tobon Salazar' WHERE id_personas = 856 AND nombres = 'LUIS ALEJANDRO' AND apellidos = 'TOBON SALAZAR';
-- LUIS ALEJANDRO QUIROZ ANAYA -> Luis Alejandro Quiroz Anaya
UPDATE imcreati_datam.personas SET nombres = 'Luis Alejandro', apellidos = 'Quiroz Anaya' WHERE id_personas = 857 AND nombres = 'LUIS ALEJANDRO' AND apellidos = 'QUIROZ ANAYA';
-- LUIS ANGEL CHAVEZ VALENCIA -> Luis Angel Chavez Valencia
UPDATE imcreati_datam.personas SET nombres = 'Luis Angel', apellidos = 'Chavez Valencia' WHERE id_personas = 858 AND nombres = 'LUIS ANGEL' AND apellidos = 'CHAVEZ VALENCIA';
-- LUIS ANGEL YONDA BOLAÃ‘OS -> Luis Angel Yonda Bolaños
UPDATE imcreati_datam.personas SET nombres = 'Luis Angel', apellidos = 'Yonda Bolaños' WHERE id_personas = 859 AND nombres = 'LUIS ANGEL' AND apellidos = 'YONDA BOLAÃ‘OS';
-- LUIS FELIPE Claros Lopez -> Luis Felipe Claros Lopez
UPDATE imcreati_datam.personas SET nombres = 'Luis Felipe', apellidos = 'Claros Lopez' WHERE id_personas = 860 AND nombres = 'LUIS FELIPE' AND apellidos = 'Claros Lopez';
-- LUIS FELIPE HOYOS BRAVO -> Luis Felipe Hoyos Bravo
UPDATE imcreati_datam.personas SET nombres = 'Luis Felipe', apellidos = 'Hoyos Bravo' WHERE id_personas = 861 AND nombres = 'LUIS FELIPE ' AND apellidos = 'HOYOS BRAVO';
-- LUIS FERNANDO Lizcano -> Luis Fernando Lizcano
UPDATE imcreati_datam.personas SET nombres = 'Luis Fernando', apellidos = 'Lizcano' WHERE id_personas = 862 AND nombres = 'LUIS FERNANDO' AND apellidos = 'Lizcano';
-- LUIS MIGUEL AMBUILA ESCOBAR -> Luis Miguel Ambuila Escobar
UPDATE imcreati_datam.personas SET nombres = 'Luis Miguel', apellidos = 'Ambuila Escobar' WHERE id_personas = 863 AND nombres = 'LUIS MIGUEL' AND apellidos = 'AMBUILA ESCOBAR';
-- LUIS MIGUEL DIAZ LOPEZ -> Luis Miguel Diaz Lopez
UPDATE imcreati_datam.personas SET nombres = 'Luis Miguel', apellidos = 'Diaz Lopez' WHERE id_personas = 864 AND nombres = 'LUIS MIGUEL ' AND apellidos = 'DIAZ LOPEZ ';
-- LUIS SANTIAGO GOLU GRUESO -> Luis Santiago Golu Grueso
UPDATE imcreati_datam.personas SET nombres = 'Luis Santiago', apellidos = 'Golu Grueso' WHERE id_personas = 866 AND nombres = 'LUIS SANTIAGO' AND apellidos = 'GOLU GRUESO';
-- LUIS SANTIAGO ALVARADO ZUÃ‘IGA -> Luis Santiago Alvarado Zuñiga
UPDATE imcreati_datam.personas SET nombres = 'Luis Santiago', apellidos = 'Alvarado Zuñiga' WHERE id_personas = 865 AND nombres = 'LUIS SANTIAGO' AND apellidos = 'ALVARADO ZUÃ‘IGA';
-- LUIS SANTIAGO DIAZ  GUERRERO -> Luis Santiago Diaz Guerrero
UPDATE imcreati_datam.personas SET nombres = 'Luis Santiago', apellidos = 'Diaz Guerrero' WHERE id_personas = 867 AND nombres = 'LUIS SANTIAGO' AND apellidos = 'DIAZ  GUERRERO';
-- LUIS SANTIAGO PAREDES OLIVEROS -> Luis Santiago Paredes Oliveros
UPDATE imcreati_datam.personas SET nombres = 'Luis Santiago', apellidos = 'Paredes Oliveros' WHERE id_personas = 868 AND nombres = 'LUIS SANTIAGO ' AND apellidos = 'PAREDES OLIVEROS ';
-- LUIS YAMPIER Monroy Delgado -> Luis Yampier Monroy Delgado
UPDATE imcreati_datam.personas SET nombres = 'Luis Yampier', apellidos = 'Monroy Delgado' WHERE id_personas = 869 AND nombres = 'LUIS YAMPIER' AND apellidos = 'Monroy Delgado';
-- LUIS YAMPIER MONRROY DELGADO -> Luis Yampier Monrroy Delgado
UPDATE imcreati_datam.personas SET nombres = 'Luis Yampier', apellidos = 'Monrroy Delgado' WHERE id_personas = 870 AND nombres = 'LUIS YAMPIER' AND apellidos = 'MONRROY DELGADO ';
-- LUISA DALIANA MONRROY ZULUAGA -> Luisa Daliana Monrroy Zuluaga
UPDATE imcreati_datam.personas SET nombres = 'Luisa Daliana', apellidos = 'Monrroy Zuluaga' WHERE id_personas = 871 AND nombres = 'LUISA DALIANA' AND apellidos = 'MONRROY ZULUAGA';
-- LUISA FERNANDA VALENCIA MORALES -> Luisa Fernanda Valencia Morales
UPDATE imcreati_datam.personas SET nombres = 'Luisa Fernanda', apellidos = 'Valencia Morales' WHERE id_personas = 872 AND nombres = 'LUISA FERNANDA' AND apellidos = 'VALENCIA MORALES';
-- LUISA FERNANDA SALAZAR MONCADA -> Luisa Fernanda Salazar Moncada
UPDATE imcreati_datam.personas SET nombres = 'Luisa Fernanda', apellidos = 'Salazar Moncada' WHERE id_personas = 873 AND nombres = 'LUISA FERNANDA ' AND apellidos = 'SALAZAR MONCADA ';
-- LUISA MARIA GONZALES TEGUE -> Luisa Maria Gonzales Tegue
UPDATE imcreati_datam.personas SET nombres = 'Luisa Maria', apellidos = 'Gonzales Tegue' WHERE id_personas = 874 AND nombres = 'LUISA MARIA' AND apellidos = 'GONZALES TEGUE';
-- LUISA MARIA ZABALA -> Luisa Maria Zabala
UPDATE imcreati_datam.personas SET nombres = 'Luisa Maria', apellidos = 'Zabala' WHERE id_personas = 875 AND nombres = 'LUISA MARIA' AND apellidos = 'ZABALA ';
-- LUISA MARIANA GONZALES TEGUE -> Luisa Mariana Gonzales Tegue
UPDATE imcreati_datam.personas SET nombres = 'Luisa Mariana', apellidos = 'Gonzales Tegue' WHERE id_personas = 876 AND nombres = 'LUISA MARIANA' AND apellidos = 'GONZALES TEGUE';
-- LUISA TATIANA MORENO -> Luisa Tatiana Moreno
UPDATE imcreati_datam.personas SET nombres = 'Luisa Tatiana', apellidos = 'Moreno' WHERE id_personas = 877 AND nombres = 'LUISA TATIANA' AND apellidos = 'MORENO ';
-- LUZ A. MENA M. -> Luz A. Mena M.
UPDATE imcreati_datam.personas SET nombres = 'Luz A.', apellidos = 'Mena M.' WHERE id_personas = 878 AND nombres = 'LUZ A.' AND apellidos = 'MENA M.';
-- LUZ M. HOYOS G. -> Luz M. Hoyos G.
UPDATE imcreati_datam.personas SET nombres = 'Luz M.', apellidos = 'Hoyos G.' WHERE id_personas = 879 AND nombres = 'LUZ M.' AND apellidos = 'HOYOS G.';
-- MABEL LIZETH MUÑOZ RIVERA -> Mabel Lizeth Muñoz Rivera
UPDATE imcreati_datam.personas SET nombres = 'Mabel Lizeth', apellidos = 'Muñoz Rivera' WHERE id_personas = 880 AND nombres = 'MABEL LIZETH' AND apellidos = 'MUÑOZ RIVERA';
-- MABEL SOFIA AUSECHA -> Mabel Sofia Ausecha
UPDATE imcreati_datam.personas SET nombres = 'Mabel Sofia', apellidos = 'Ausecha' WHERE id_personas = 881 AND nombres = 'MABEL SOFIA ' AND apellidos = 'AUSECHA';
-- MADELYN Cifuentes Muñoz -> Madelyn Cifuentes Muñoz
UPDATE imcreati_datam.personas SET nombres = 'Madelyn', apellidos = 'Cifuentes Muñoz' WHERE id_personas = 882 AND nombres = 'MADELYN ' AND apellidos = 'Cifuentes Muñoz';
-- MADELYN JULIANA Zambrano Alzate -> Madelyn Juliana Zambrano Alzate
UPDATE imcreati_datam.personas SET nombres = 'Madelyn Juliana', apellidos = 'Zambrano Alzate' WHERE id_personas = 883 AND nombres = 'MADELYN JULIANA' AND apellidos = 'Zambrano Alzate ';
-- MAEL GABRIEL TOMBE RINCON -> Mael Gabriel Tombe Rincon
UPDATE imcreati_datam.personas SET nombres = 'Mael Gabriel', apellidos = 'Tombe Rincon' WHERE id_personas = 884 AND nombres = 'MAEL GABRIEL' AND apellidos = 'TOMBE RINCON';
-- MAIA ALEJANDRA SANCHEZ RUALES -> Maia Alejandra Sanchez Ruales
UPDATE imcreati_datam.personas SET nombres = 'Maia Alejandra', apellidos = 'Sanchez Ruales' WHERE id_personas = 885 AND nombres = 'MAIA ALEJANDRA' AND apellidos = 'SANCHEZ RUALES';
-- MAIA JOSE MORENO CORDOBA -> Maia Jose Moreno Cordoba
UPDATE imcreati_datam.personas SET nombres = 'Maia Jose', apellidos = 'Moreno Cordoba' WHERE id_personas = 886 AND nombres = 'MAIA JOSE' AND apellidos = 'MORENO CORDOBA';
-- MAICOL ESTITH ZORRILLA MINA -> Maicol Estith Zorrilla Mina
UPDATE imcreati_datam.personas SET nombres = 'Maicol Estith', apellidos = 'Zorrilla Mina' WHERE id_personas = 887 AND nombres = 'MAICOL ESTITH' AND apellidos = 'ZORRILLA MINA';
-- MAICOL SEBASTIAN RIVERA BURBANO -> Maicol Sebastian Rivera Burbano
UPDATE imcreati_datam.personas SET nombres = 'Maicol Sebastian', apellidos = 'Rivera Burbano' WHERE id_personas = 888 AND nombres = 'MAICOL SEBASTIAN' AND apellidos = 'RIVERA BURBANO';
-- MAICOL STIVEN CALAMBAS CUENE -> Maicol Stiven Calambas Cuene
UPDATE imcreati_datam.personas SET nombres = 'Maicol Stiven', apellidos = 'Calambas Cuene' WHERE id_personas = 889 AND nombres = 'MAICOL STIVEN ' AND apellidos = 'CALAMBAS CUENE ';
-- MAIKEL PONCE MINA -> Maikel Ponce Mina
UPDATE imcreati_datam.personas SET nombres = 'Maikel', apellidos = 'Ponce Mina' WHERE id_personas = 890 AND nombres = 'MAIKEL' AND apellidos = 'PONCE MINA';
-- MAILY GABRIELA VASQUEZ PILLIMUE -> Maily Gabriela Vasquez Pillimue
UPDATE imcreati_datam.personas SET nombres = 'Maily Gabriela', apellidos = 'Vasquez Pillimue' WHERE id_personas = 891 AND nombres = 'MAILY GABRIELA' AND apellidos = 'VASQUEZ PILLIMUE';
-- MAILY SOFIA VIAFARA OSORIO -> Maily Sofia Viafara Osorio
UPDATE imcreati_datam.personas SET nombres = 'Maily Sofia', apellidos = 'Viafara Osorio' WHERE id_personas = 892 AND nombres = 'MAILY SOFIA' AND apellidos = 'VIAFARA OSORIO';
-- MAIRA ALEJANDRA CABRERA -> Maira Alejandra Cabrera
UPDATE imcreati_datam.personas SET nombres = 'Maira Alejandra', apellidos = 'Cabrera' WHERE id_personas = 893 AND nombres = 'MAIRA ALEJANDRA' AND apellidos = 'CABRERA';
-- MAITHE CARO CORREA -> Maithe Caro Correa
UPDATE imcreati_datam.personas SET nombres = 'Maithe', apellidos = 'Caro Correa' WHERE id_personas = 894 AND nombres = 'MAITHE' AND apellidos = 'CARO CORREA';
-- MANUEL ALEJANDRO POSADA GONZALEZ -> Manuel Alejandro Posada Gonzalez
UPDATE imcreati_datam.personas SET nombres = 'Manuel Alejandro', apellidos = 'Posada Gonzalez' WHERE id_personas = 895 AND nombres = 'MANUEL ALEJANDRO' AND apellidos = 'POSADA GONZALEZ';
-- MANUEL ALEJANDRO BUITRAGO BOLANOS -> Manuel Alejandro Buitrago Bolanos
UPDATE imcreati_datam.personas SET nombres = 'Manuel Alejandro', apellidos = 'Buitrago Bolanos' WHERE id_personas = 896 AND nombres = 'MANUEL ALEJANDRO' AND apellidos = 'BUITRAGO BOLANOS';
-- MANUELA RAMIREZ MENDEZ -> Manuela Ramirez Mendez
UPDATE imcreati_datam.personas SET nombres = 'Manuela', apellidos = 'Ramirez Mendez' WHERE id_personas = 897 AND nombres = 'MANUELA' AND apellidos = 'RAMIREZ MENDEZ';
-- MARCELA BUITRAGO MONTOYA -> Marcela Buitrago Montoya
UPDATE imcreati_datam.personas SET nombres = 'Marcela', apellidos = 'Buitrago Montoya' WHERE id_personas = 898 AND nombres = 'MARCELA' AND apellidos = 'BUITRAGO MONTOYA';
-- MARCO EMILIO ESPAÃ‘A CUCHALA -> Marco Emilio España Cuchala
UPDATE imcreati_datam.personas SET nombres = 'Marco Emilio', apellidos = 'España Cuchala' WHERE id_personas = 899 AND nombres = 'MARCO EMILIO' AND apellidos = 'ESPAÃ‘A CUCHALA';
-- MARI PAZ GEMBUEL CAMPO -> Mari Paz Gembuel Campo
UPDATE imcreati_datam.personas SET nombres = 'Mari Paz', apellidos = 'Gembuel Campo' WHERE id_personas = 900 AND nombres = 'MARI PAZ' AND apellidos = 'GEMBUEL CAMPO';
-- MARIA Campuzano -> Maria Campuzano
UPDATE imcreati_datam.personas SET nombres = 'Maria', apellidos = 'Campuzano' WHERE id_personas = 902 AND nombres = 'MARIA' AND apellidos = 'Campuzano';
-- MARIA Andrade -> Maria Andrade
UPDATE imcreati_datam.personas SET nombres = 'Maria', apellidos = 'Andrade' WHERE id_personas = 901 AND nombres = 'MARIA' AND apellidos = 'Andrade ';
-- MARIA PERDOMO -> Maria Perdomo
UPDATE imcreati_datam.personas SET nombres = 'Maria', apellidos = 'Perdomo' WHERE id_personas = 903 AND nombres = 'MARIA' AND apellidos = 'PERDOMO';
-- MARIA Sanchez Melo -> Maria Sanchez Melo
UPDATE imcreati_datam.personas SET nombres = 'Maria', apellidos = 'Sanchez Melo' WHERE id_personas = 904 AND nombres = 'MARIA ' AND apellidos = 'Sanchez Melo';
-- MARIA ALEJANDRA BEDOYA HERNANDEZ -> Maria Alejandra Bedoya Hernandez
UPDATE imcreati_datam.personas SET nombres = 'Maria Alejandra', apellidos = 'Bedoya Hernandez' WHERE id_personas = 905 AND nombres = 'MARIA ALEJANDRA' AND apellidos = 'BEDOYA HERNANDEZ';
-- MARIA ALEJANDRA RAMOS ROMERO -> Maria Alejandra Ramos Romero
UPDATE imcreati_datam.personas SET nombres = 'Maria Alejandra', apellidos = 'Ramos Romero' WHERE id_personas = 907 AND nombres = 'MARIA ALEJANDRA' AND apellidos = 'RAMOS ROMERO';
-- MARIA ALEJANDRA SANTANDER ZAMBRANO -> Maria Alejandra Santander Zambrano
UPDATE imcreati_datam.personas SET nombres = 'Maria Alejandra', apellidos = 'Santander Zambrano' WHERE id_personas = 906 AND nombres = 'MARIA ALEJANDRA' AND apellidos = 'SANTANDER ZAMBRANO';
-- MARIA ANGEL VARGAS MARIN -> Maria Angel Vargas Marin
UPDATE imcreati_datam.personas SET nombres = 'Maria Angel', apellidos = 'Vargas Marin' WHERE id_personas = 908 AND nombres = 'MARIA ANGEL' AND apellidos = 'VARGAS MARIN';
-- MARIA ANTONIA Insasaty Solarte -> Maria Antonia Insasaty Solarte
UPDATE imcreati_datam.personas SET nombres = 'Maria Antonia', apellidos = 'Insasaty Solarte' WHERE id_personas = 909 AND nombres = 'MARIA ANTONIA' AND apellidos = 'Insasaty Solarte';
-- MARIA C. SANCHEZ -> Maria C. Sanchez
UPDATE imcreati_datam.personas SET nombres = 'Maria C.', apellidos = 'Sanchez' WHERE id_personas = 910 AND nombres = 'MARIA C.' AND apellidos = 'SANCHEZ';
-- MARIA CAMILA SIMBAQUERA ESCOBAR -> Maria Camila Simbaquera Escobar
UPDATE imcreati_datam.personas SET nombres = 'Maria Camila', apellidos = 'Simbaquera Escobar' WHERE id_personas = 913 AND nombres = 'MARIA CAMILA' AND apellidos = 'SIMBAQUERA ESCOBAR';
-- MARIA CAMILA Rincon Mejia -> Maria Camila Rincon Mejia
UPDATE imcreati_datam.personas SET nombres = 'Maria Camila', apellidos = 'Rincon Mejia' WHERE id_personas = 917 AND nombres = 'MARIA CAMILA' AND apellidos = 'Rincon Mejia';
-- MARIA CAMILA QUICENO BALLADALES -> Maria Camila Quiceno Balladales
UPDATE imcreati_datam.personas SET nombres = 'Maria Camila', apellidos = 'Quiceno Balladales' WHERE id_personas = 920 AND nombres = 'MARIA CAMILA' AND apellidos = 'QUICENO BALLADALES';
-- MARIA CAMILA Jojoa Pino -> Maria Camila Jojoa Pino
UPDATE imcreati_datam.personas SET nombres = 'Maria Camila', apellidos = 'Jojoa Pino' WHERE id_personas = 918 AND nombres = 'MARIA CAMILA' AND apellidos = 'Jojoa Pino';
-- MARIA CAMILA ANDRADE VIVEROS -> Maria Camila Andrade Viveros
UPDATE imcreati_datam.personas SET nombres = 'Maria Camila', apellidos = 'Andrade Viveros' WHERE id_personas = 914 AND nombres = 'MARIA CAMILA' AND apellidos = 'ANDRADE VIVEROS';
-- MARIA CAMILA BURBANO RAMIREZ -> Maria Camila Burbano Ramirez
UPDATE imcreati_datam.personas SET nombres = 'Maria Camila', apellidos = 'Burbano Ramirez' WHERE id_personas = 915 AND nombres = 'MARIA CAMILA' AND apellidos = 'BURBANO RAMIREZ';
-- MARIA CAMILA LALINDE DELGADO -> Maria Camila Lalinde Delgado
UPDATE imcreati_datam.personas SET nombres = 'Maria Camila', apellidos = 'Lalinde Delgado' WHERE id_personas = 919 AND nombres = 'MARIA CAMILA' AND apellidos = 'LALINDE DELGADO';
-- MARIA CAMILA OBANDO BANGUERO -> Maria Camila Obando Banguero
UPDATE imcreati_datam.personas SET nombres = 'Maria Camila', apellidos = 'Obando Banguero' WHERE id_personas = 911 AND nombres = 'MARIA CAMILA' AND apellidos = 'OBANDO BANGUERO';
-- MARIA CAMILA GUETIO -> Maria Camila Guetio
UPDATE imcreati_datam.personas SET nombres = 'Maria Camila', apellidos = 'Guetio' WHERE id_personas = 912 AND nombres = 'MARIA CAMILA' AND apellidos = 'GUETIO ';
-- MARIA CAMILA GUETIO ALVAREZ -> Maria Camila Guetio Alvarez
UPDATE imcreati_datam.personas SET nombres = 'Maria Camila', apellidos = 'Guetio Alvarez' WHERE id_personas = 916 AND nombres = 'MARIA CAMILA' AND apellidos = 'GUETIO ALVAREZ';
-- MARIA CAMILA JIMENEZ MAMBUSCAY -> Maria Camila Jimenez Mambuscay
UPDATE imcreati_datam.personas SET nombres = 'Maria Camila', apellidos = 'Jimenez Mambuscay' WHERE id_personas = 921 AND nombres = 'MARIA CAMILA' AND apellidos = 'JIMENEZ MAMBUSCAY';
-- MARIA CAMILA RAMOS ALCALDE -> Maria Camila Ramos Alcalde
UPDATE imcreati_datam.personas SET nombres = 'Maria Camila', apellidos = 'Ramos Alcalde' WHERE id_personas = 922 AND nombres = 'MARIA CAMILA ' AND apellidos = 'RAMOS ALCALDE';
-- MARIA CAMILA BURBANO -> Maria Camila Burbano
UPDATE imcreati_datam.personas SET nombres = 'Maria Camila', apellidos = 'Burbano' WHERE id_personas = 923 AND nombres = 'MARIA CAMILA ' AND apellidos = 'BURBANO ';
-- MARIA CAMILA BALLADALES ABONIA -> Maria Camila Balladales Abonia
UPDATE imcreati_datam.personas SET nombres = 'Maria Camila', apellidos = 'Balladales Abonia' WHERE id_personas = 924 AND nombres = 'MARIA CAMILA ' AND apellidos = 'BALLADALES ABONIA';
-- MARIA CAMILA VELEZ MORALES -> Maria Camila Velez Morales
UPDATE imcreati_datam.personas SET nombres = 'Maria Camila', apellidos = 'Velez Morales' WHERE id_personas = 925 AND nombres = 'MARIA CAMILA ' AND apellidos = 'VELEZ MORALES ';
-- MARIA CAMILA DUQUE ZUÑIGA -> Maria Camila Duque Zuñiga
UPDATE imcreati_datam.personas SET nombres = 'Maria Camila', apellidos = 'Duque Zuñiga' WHERE id_personas = 926 AND nombres = 'MARIA CAMILA ' AND apellidos = 'DUQUE ZUÑIGA';
-- MARIA CAMILA CHARRIA CABRERA -> Maria Camila Charria Cabrera
UPDATE imcreati_datam.personas SET nombres = 'Maria Camila', apellidos = 'Charria Cabrera' WHERE id_personas = 927 AND nombres = 'MARIA CAMILA ' AND apellidos = 'CHARRIA CABRERA';
-- MARIA CAMILIA gicelo valladales -> Maria Camilia Gicelo Valladales
UPDATE imcreati_datam.personas SET nombres = 'Maria Camilia', apellidos = 'Gicelo Valladales' WHERE id_personas = 928 AND nombres = 'MARIA CAMILIA' AND apellidos = ' gicelo valladales';
-- MARIA CECILIA CAMPUZANO -> Maria Cecilia Campuzano
UPDATE imcreati_datam.personas SET nombres = 'Maria Cecilia', apellidos = 'Campuzano' WHERE id_personas = 929 AND nombres = 'MARIA CECILIA ' AND apellidos = 'CAMPUZANO';
-- MARIA D. JIMENEZ -> Maria D. Jimenez
UPDATE imcreati_datam.personas SET nombres = 'Maria D.', apellidos = 'Jimenez' WHERE id_personas = 930 AND nombres = 'MARIA D.' AND apellidos = 'JIMENEZ';
-- MARIA DE LOS ANGELES VARON JIMENZ -> Maria de los Angeles Varon Jimenz
UPDATE imcreati_datam.personas SET nombres = 'Maria de los Angeles', apellidos = 'Varon Jimenz' WHERE id_personas = 931 AND nombres = 'MARIA DE LOS ANGELES ' AND apellidos = 'VARON JIMENZ ';
-- MARIA DE LOS ANGELES OLMOS FLOREZ -> Maria de los Angeles Olmos Florez
UPDATE imcreati_datam.personas SET nombres = 'Maria de los Angeles', apellidos = 'Olmos Florez' WHERE id_personas = 932 AND nombres = 'MARIA DE LOS ANGELES ' AND apellidos = 'OLMOS FLOREZ';
-- MARIA DEL MAR SOTO YUCO -> Maria del Mar Soto Yuco
UPDATE imcreati_datam.personas SET nombres = 'Maria del Mar', apellidos = 'Soto Yuco' WHERE id_personas = 933 AND nombres = 'MARIA DEL MAR' AND apellidos = 'SOTO YUCO';
-- MARIA DEL MAR JIMENEZ ASTAIZA -> Maria del Mar Jimenez Astaiza
UPDATE imcreati_datam.personas SET nombres = 'Maria del Mar', apellidos = 'Jimenez Astaiza' WHERE id_personas = 934 AND nombres = 'MARIA DEL MAR' AND apellidos = 'JIMENEZ ASTAIZA';
-- MARIA FERNANDA GARCIA LUCUMI -> Maria Fernanda Garcia Lucumi
UPDATE imcreati_datam.personas SET nombres = 'Maria Fernanda', apellidos = 'Garcia Lucumi' WHERE id_personas = 935 AND nombres = 'MARIA FERNANDA' AND apellidos = 'GARCIA LUCUMI';
-- MARIA FERNANDA HERNANDEZ S. -> Maria Fernanda Hernandez S.
UPDATE imcreati_datam.personas SET nombres = 'Maria Fernanda', apellidos = 'Hernandez S.' WHERE id_personas = 936 AND nombres = 'MARIA FERNANDA' AND apellidos = 'HERNANDEZ S.';
-- MARÍA FERNANDA LóPEZ LUCUMI -> María Fernanda López Lucumi
UPDATE imcreati_datam.personas SET nombres = 'María Fernanda', apellidos = 'López Lucumi' WHERE id_personas = 937 AND nombres = 'MARÍA FERNANDA' AND apellidos = 'LóPEZ LUCUMI';
-- MARIA ISABEL CARVAJAL BONILLA -> Maria Isabel Carvajal Bonilla
UPDATE imcreati_datam.personas SET nombres = 'Maria Isabel', apellidos = 'Carvajal Bonilla' WHERE id_personas = 938 AND nombres = 'MARIA ISABEL' AND apellidos = 'CARVAJAL BONILLA';
-- MARIA JAREISY LOPEZ CARMONA -> Maria Jareisy Lopez Carmona
UPDATE imcreati_datam.personas SET nombres = 'Maria Jareisy', apellidos = 'Lopez Carmona' WHERE id_personas = 939 AND nombres = 'MARIA JAREISY' AND apellidos = 'LOPEZ CARMONA';
-- MARIA JARENSY Lopez Carmona -> Maria Jarensy Lopez Carmona
UPDATE imcreati_datam.personas SET nombres = 'Maria Jarensy', apellidos = 'Lopez Carmona' WHERE id_personas = 940 AND nombres = 'MARIA JARENSY' AND apellidos = 'Lopez Carmona';
-- MARIA JOSE OSSA ANDRADE -> Maria Jose Ossa Andrade
UPDATE imcreati_datam.personas SET nombres = 'Maria Jose', apellidos = 'Ossa Andrade' WHERE id_personas = 946 AND nombres = 'MARIA JOSE' AND apellidos = 'OSSA ANDRADE';
-- MARIA JOSE SARRIA AGUDELO -> Maria Jose Sarria Agudelo
UPDATE imcreati_datam.personas SET nombres = 'Maria Jose', apellidos = 'Sarria Agudelo' WHERE id_personas = 953 AND nombres = 'MARIA JOSE' AND apellidos = 'SARRIA AGUDELO';
-- MARIA JOSE Carabali Candelo -> Maria Jose Carabali Candelo
UPDATE imcreati_datam.personas SET nombres = 'Maria Jose', apellidos = 'Carabali Candelo' WHERE id_personas = 949 AND nombres = 'MARIA JOSE' AND apellidos = 'Carabali Candelo';
-- MARIA JOSE Viveros Celada -> Maria Jose Viveros Celada
UPDATE imcreati_datam.personas SET nombres = 'Maria Jose', apellidos = 'Viveros Celada' WHERE id_personas = 948 AND nombres = 'MARIA JOSE' AND apellidos = 'Viveros Celada';
-- MARIA JOSE BASTIDAS GOYES -> Maria Jose Bastidas Goyes
UPDATE imcreati_datam.personas SET nombres = 'Maria Jose', apellidos = 'Bastidas Goyes' WHERE id_personas = 942 AND nombres = 'MARIA JOSE' AND apellidos = 'BASTIDAS GOYES';
-- MARIA JOSE Marin Moncada -> Maria Jose Marin Moncada
UPDATE imcreati_datam.personas SET nombres = 'Maria Jose', apellidos = 'Marin Moncada' WHERE id_personas = 947 AND nombres = 'MARIA JOSE' AND apellidos = 'Marin Moncada';
-- MARIA JOSE HUERTAS OREJUELA -> Maria Jose Huertas Orejuela
UPDATE imcreati_datam.personas SET nombres = 'Maria Jose', apellidos = 'Huertas Orejuela' WHERE id_personas = 945 AND nombres = 'MARIA JOSE' AND apellidos = 'HUERTAS OREJUELA';
-- MARIA JOSE BENITEZ CASTILLO -> Maria Jose Benitez Castillo
UPDATE imcreati_datam.personas SET nombres = 'Maria Jose', apellidos = 'Benitez Castillo' WHERE id_personas = 950 AND nombres = 'MARIA JOSE' AND apellidos = 'BENITEZ CASTILLO';
-- MARIA JOSE PANTOJA BUITRON -> Maria Jose Pantoja Buitron
UPDATE imcreati_datam.personas SET nombres = 'Maria Jose', apellidos = 'Pantoja Buitron' WHERE id_personas = 951 AND nombres = 'MARIA JOSE' AND apellidos = 'PANTOJA BUITRON';
-- MARIA JOSE VIVEROS SOLARTE -> Maria Jose Viveros Solarte
UPDATE imcreati_datam.personas SET nombres = 'Maria Jose', apellidos = 'Viveros Solarte' WHERE id_personas = 952 AND nombres = 'MARIA JOSE' AND apellidos = 'VIVEROS SOLARTE';
-- MARIA JOSE RAMON DIAZ -> Maria Jose Ramon Diaz
UPDATE imcreati_datam.personas SET nombres = 'Maria Jose', apellidos = 'Ramon Diaz' WHERE id_personas = 941 AND nombres = 'MARIA JOSE' AND apellidos = 'RAMON DIAZ';
-- MARIA JOSE QUIÃ‘ONES RAMIREZ -> Maria Jose Quiñones Ramirez
UPDATE imcreati_datam.personas SET nombres = 'Maria Jose', apellidos = 'Quiñones Ramirez' WHERE id_personas = 943 AND nombres = 'MARIA JOSE' AND apellidos = 'QUIÃ‘ONES RAMIREZ';
-- MARIA JOSE GRAJALES PORRAS -> Maria Jose Grajales Porras
UPDATE imcreati_datam.personas SET nombres = 'Maria Jose', apellidos = 'Grajales Porras' WHERE id_personas = 944 AND nombres = 'MARIA JOSE' AND apellidos = 'GRAJALES PORRAS';
-- MARIA JOSE GOMEZ RODRIGUEZ -> Maria Jose Gomez Rodriguez
UPDATE imcreati_datam.personas SET nombres = 'Maria Jose', apellidos = 'Gomez Rodriguez' WHERE id_personas = 954 AND nombres = 'MARIA JOSE' AND apellidos = 'GOMEZ RODRIGUEZ';
-- MARIA JOSE FIGUEROA LUCUMI -> Maria Jose Figueroa Lucumi
UPDATE imcreati_datam.personas SET nombres = 'Maria Jose', apellidos = 'Figueroa Lucumi' WHERE id_personas = 955 AND nombres = 'MARIA JOSE' AND apellidos = 'FIGUEROA LUCUMI';
-- MARIA JOSE CASTILLO GARCIA -> Maria Jose Castillo Garcia
UPDATE imcreati_datam.personas SET nombres = 'Maria Jose', apellidos = 'Castillo Garcia' WHERE id_personas = 956 AND nombres = 'MARIA JOSE ' AND apellidos = 'CASTILLO GARCIA';
-- MARIA JOSE QUIGUANAS ARIAS -> Maria Jose Quiguanas Arias
UPDATE imcreati_datam.personas SET nombres = 'Maria Jose', apellidos = 'Quiguanas Arias' WHERE id_personas = 957 AND nombres = 'MARIA JOSE ' AND apellidos = 'QUIGUANAS ARIAS ';
-- MARIA JOSE BERNATE CARABALI -> Maria Jose Bernate Carabali
UPDATE imcreati_datam.personas SET nombres = 'Maria Jose', apellidos = 'Bernate Carabali' WHERE id_personas = 958 AND nombres = 'MARIA JOSE ' AND apellidos = 'BERNATE CARABALI ';
-- MARIA LUISA SERNA RICO -> Maria Luisa Serna Rico
UPDATE imcreati_datam.personas SET nombres = 'Maria Luisa', apellidos = 'Serna Rico' WHERE id_personas = 959 AND nombres = 'MARIA LUISA' AND apellidos = 'SERNA RICO';
-- MARIA PAULA Mera Zapata -> Maria Paula Mera Zapata
UPDATE imcreati_datam.personas SET nombres = 'Maria Paula', apellidos = 'Mera Zapata' WHERE id_personas = 960 AND nombres = 'MARIA PAULA' AND apellidos = 'Mera Zapata';
-- MARIA PAULA SERRANO LASSO -> Maria Paula Serrano Lasso
UPDATE imcreati_datam.personas SET nombres = 'Maria Paula', apellidos = 'Serrano Lasso' WHERE id_personas = 961 AND nombres = 'MARIA PAULA' AND apellidos = 'SERRANO LASSO';
-- MARIA PAULA CARABALI AMU -> Maria Paula Carabali Amu
UPDATE imcreati_datam.personas SET nombres = 'Maria Paula', apellidos = 'Carabali Amu' WHERE id_personas = 962 AND nombres = 'MARIA PAULA' AND apellidos = 'CARABALI AMU';
-- MARIA PAULINA FERNANDEZ ORTEGA -> Maria Paulina Fernandez Ortega
UPDATE imcreati_datam.personas SET nombres = 'Maria Paulina', apellidos = 'Fernandez Ortega' WHERE id_personas = 963 AND nombres = 'MARIA PAULINA' AND apellidos = 'FERNANDEZ ORTEGA';
-- MARIA PAZ MOSQUERA M. -> Maria Paz Mosquera M.
UPDATE imcreati_datam.personas SET nombres = 'Maria Paz', apellidos = 'Mosquera M.' WHERE id_personas = 964 AND nombres = 'MARIA PAZ' AND apellidos = 'MOSQUERA M.';
-- MARIA SALOME LARRAHONDO VALENCIA -> Maria Salome Larrahondo Valencia
UPDATE imcreati_datam.personas SET nombres = 'Maria Salome', apellidos = 'Larrahondo Valencia' WHERE id_personas = 965 AND nombres = 'MARIA SALOME' AND apellidos = 'LARRAHONDO VALENCIA';
-- MARIA YESENIA BALANTA -> Maria Yesenia Balanta
UPDATE imcreati_datam.personas SET nombres = 'Maria Yesenia', apellidos = 'Balanta' WHERE id_personas = 966 AND nombres = 'MARIA YESENIA' AND apellidos = 'BALANTA';
-- MARIAM YANELA FORY GUAZA -> Mariam Yanela Fory Guaza
UPDATE imcreati_datam.personas SET nombres = 'Mariam Yanela', apellidos = 'Fory Guaza' WHERE id_personas = 967 AND nombres = 'MARIAM YANELA' AND apellidos = 'FORY GUAZA';
-- MARIANA MOSQUERA ZUÃ‘IGA -> Mariana Mosquera Zuñiga
UPDATE imcreati_datam.personas SET nombres = 'Mariana', apellidos = 'Mosquera Zuñiga' WHERE id_personas = 979 AND nombres = 'MARIANA' AND apellidos = 'MOSQUERA ZUÃ‘IGA';
-- MARIANA GARCIA CARABALI -> Mariana Garcia Carabali
UPDATE imcreati_datam.personas SET nombres = 'Mariana', apellidos = 'Garcia Carabali' WHERE id_personas = 968 AND nombres = 'MARIANA' AND apellidos = 'GARCIA CARABALI ';
-- MARIANA CARABALI -> Mariana Carabali
UPDATE imcreati_datam.personas SET nombres = 'Mariana', apellidos = 'Carabali' WHERE id_personas = 969 AND nombres = 'MARIANA' AND apellidos = 'CARABALI';
-- MARIANA GUTIERREZ REALPE -> Mariana Gutierrez Realpe
UPDATE imcreati_datam.personas SET nombres = 'Mariana', apellidos = 'Gutierrez Realpe' WHERE id_personas = 975 AND nombres = 'MARIANA' AND apellidos = 'GUTIERREZ REALPE';
-- MARIANA MEZU  RENGIFO -> Mariana Mezu Rengifo
UPDATE imcreati_datam.personas SET nombres = 'Mariana', apellidos = 'Mezu Rengifo' WHERE id_personas = 970 AND nombres = 'MARIANA' AND apellidos = 'MEZU  RENGIFO ';
-- MARIANA PAREDES OLIVEROS -> Mariana Paredes Oliveros
UPDATE imcreati_datam.personas SET nombres = 'Mariana', apellidos = 'Paredes Oliveros' WHERE id_personas = 971 AND nombres = 'MARIANA' AND apellidos = 'PAREDES OLIVEROS';
-- MARIANA VANEGAS VILLAMARIN -> Mariana Vanegas Villamarin
UPDATE imcreati_datam.personas SET nombres = 'Mariana', apellidos = 'Vanegas Villamarin' WHERE id_personas = 972 AND nombres = 'MARIANA' AND apellidos = 'VANEGAS VILLAMARIN';
-- MARIANA MEZU RENGIFO -> Mariana Mezu Rengifo
UPDATE imcreati_datam.personas SET nombres = 'Mariana', apellidos = 'Mezu Rengifo' WHERE id_personas = 973 AND nombres = 'MARIANA' AND apellidos = 'MEZU RENGIFO';
-- MARIANA AUSIQUE GARZON -> Mariana Ausique Garzon
UPDATE imcreati_datam.personas SET nombres = 'Mariana', apellidos = 'Ausique Garzon' WHERE id_personas = 974 AND nombres = 'MARIANA' AND apellidos = 'AUSIQUE GARZON';
-- MARIANA BERNATE CARVAJAL -> Mariana Bernate Carvajal
UPDATE imcreati_datam.personas SET nombres = 'Mariana', apellidos = 'Bernate Carvajal' WHERE id_personas = 976 AND nombres = 'MARIANA' AND apellidos = 'BERNATE CARVAJAL';
-- MARIANA BERNATE CARABALI -> Mariana Bernate Carabali
UPDATE imcreati_datam.personas SET nombres = 'Mariana', apellidos = 'Bernate Carabali' WHERE id_personas = 977 AND nombres = 'MARIANA' AND apellidos = 'BERNATE CARABALI';
-- MARIANA MORENO COLLAZOS -> Mariana Moreno Collazos
UPDATE imcreati_datam.personas SET nombres = 'Mariana', apellidos = 'Moreno Collazos' WHERE id_personas = 978 AND nombres = 'MARIANA' AND apellidos = 'MORENO COLLAZOS';
-- MARIANA VILLEGAS P. -> Mariana Villegas P.
UPDATE imcreati_datam.personas SET nombres = 'Mariana', apellidos = 'Villegas P.' WHERE id_personas = 980 AND nombres = 'MARIANA' AND apellidos = 'VILLEGAS P.';
-- MARIANA JARAMILLO -> Mariana Jaramillo
UPDATE imcreati_datam.personas SET nombres = 'Mariana', apellidos = 'Jaramillo' WHERE id_personas = 981 AND nombres = 'MARIANA' AND apellidos = 'JARAMILLO ';
-- MARIANA QUINTERO BOLAÑOS -> Mariana Quintero Bolaños
UPDATE imcreati_datam.personas SET nombres = 'Mariana', apellidos = 'Quintero Bolaños' WHERE id_personas = 982 AND nombres = 'MARIANA ' AND apellidos = 'QUINTERO BOLAÑOS ';
-- MARIANA GARCIA DURNGO -> Mariana Garcia Durngo
UPDATE imcreati_datam.personas SET nombres = 'Mariana', apellidos = 'Garcia Durngo' WHERE id_personas = 983 AND nombres = 'MARIANA ' AND apellidos = 'GARCIA DURNGO';
-- MARIANA A. VICHUE H. -> Mariana A. Vichue H.
UPDATE imcreati_datam.personas SET nombres = 'Mariana A.', apellidos = 'Vichue H.' WHERE id_personas = 984 AND nombres = 'MARIANA A.' AND apellidos = 'VICHUE H.';
-- MARIANGEL LEDEZMA CARABALI -> Mariangel Ledezma Carabali
UPDATE imcreati_datam.personas SET nombres = 'Mariangel', apellidos = 'Ledezma Carabali' WHERE id_personas = 987 AND nombres = 'MARIANGEL' AND apellidos = 'LEDEZMA CARABALI';
-- MARIANGEL RUIZ LEON -> Mariangel Ruiz Leon
UPDATE imcreati_datam.personas SET nombres = 'Mariangel', apellidos = 'Ruiz Leon' WHERE id_personas = 985 AND nombres = 'MARIANGEL' AND apellidos = 'RUIZ LEON';
-- MARIANGEL SANCHEZ MELO -> Mariangel Sanchez Melo
UPDATE imcreati_datam.personas SET nombres = 'Mariangel', apellidos = 'Sanchez Melo' WHERE id_personas = 986 AND nombres = 'MARIANGEL' AND apellidos = 'SANCHEZ MELO';
-- MARIANGEL CHARA ORDOÑEZ -> Mariangel Chara Ordoñez
UPDATE imcreati_datam.personas SET nombres = 'Mariangel', apellidos = 'Chara Ordoñez' WHERE id_personas = 988 AND nombres = 'MARIANGEL' AND apellidos = 'CHARA ORDOÑEZ';
-- MARIBEL DIAZ LOPEZ -> Maribel Diaz Lopez
UPDATE imcreati_datam.personas SET nombres = 'Maribel', apellidos = 'Diaz Lopez' WHERE id_personas = 989 AND nombres = 'MARIBEL' AND apellidos = 'DIAZ LOPEZ';
-- MARICEL GONZALEZ B. -> Maricel Gonzalez B.
UPDATE imcreati_datam.personas SET nombres = 'Maricel', apellidos = 'Gonzalez B.' WHERE id_personas = 990 AND nombres = 'MARICEL' AND apellidos = 'GONZALEZ B.';
-- MARICELA MIRANDA B. -> Maricela Miranda B.
UPDATE imcreati_datam.personas SET nombres = 'Maricela', apellidos = 'Miranda B.' WHERE id_personas = 991 AND nombres = 'MARICELA' AND apellidos = 'MIRANDA B.';
-- MARIEN ESTRELLA SANCHEZ AVENDANO -> Marien Estrella Sanchez Avendano
UPDATE imcreati_datam.personas SET nombres = 'Marien Estrella', apellidos = 'Sanchez Avendano' WHERE id_personas = 992 AND nombres = 'MARIEN ESTRELLA' AND apellidos = 'SANCHEZ AVENDANO';
-- MARIPAZ Gembuel Campo -> Maripaz Gembuel Campo
UPDATE imcreati_datam.personas SET nombres = 'Maripaz', apellidos = 'Gembuel Campo' WHERE id_personas = 993 AND nombres = 'MARIPAZ' AND apellidos = 'Gembuel Campo';
-- MARISOL BALANTA VIAFARA -> Marisol Balanta Viafara
UPDATE imcreati_datam.personas SET nombres = 'Marisol', apellidos = 'Balanta Viafara' WHERE id_personas = 994 AND nombres = 'MARISOL' AND apellidos = 'BALANTA VIAFARA';
-- MARLON STEBAN MORALES REALPE -> Marlon Steban Morales Realpe
UPDATE imcreati_datam.personas SET nombres = 'Marlon Steban', apellidos = 'Morales Realpe' WHERE id_personas = 995 AND nombres = 'MARLON STEBAN' AND apellidos = 'MORALES REALPE';
-- MARTHA CECILIA Ortega Valencia -> Martha Cecilia Ortega Valencia
UPDATE imcreati_datam.personas SET nombres = 'Martha Cecilia', apellidos = 'Ortega Valencia' WHERE id_personas = 996 AND nombres = 'MARTHA CECILIA' AND apellidos = 'Ortega Valencia';
-- MARTIN Posso Rivera -> Martin Posso Rivera
UPDATE imcreati_datam.personas SET nombres = 'Martin', apellidos = 'Posso Rivera' WHERE id_personas = 999 AND nombres = 'MARTIN' AND apellidos = ' Posso Rivera';
-- MARTIN ALVAREZ MOLINA -> Martin Alvarez Molina
UPDATE imcreati_datam.personas SET nombres = 'Martin', apellidos = 'Alvarez Molina' WHERE id_personas = 997 AND nombres = 'MARTIN' AND apellidos = 'ALVAREZ MOLINA';
-- MARTIN BRAVO DIAZ -> Martin Bravo Diaz
UPDATE imcreati_datam.personas SET nombres = 'Martin', apellidos = 'Bravo Diaz' WHERE id_personas = 998 AND nombres = 'MARTIN' AND apellidos = 'BRAVO DIAZ';
-- MARTIN SAMBONI TABARES -> Martin Samboni Tabares
UPDATE imcreati_datam.personas SET nombres = 'Martin', apellidos = 'Samboni Tabares' WHERE id_personas = 1000 AND nombres = 'MARTIN ' AND apellidos = 'SAMBONI TABARES ';
-- MARTIN QUINTO VIAFARA -> Martin Quinto Viafara
UPDATE imcreati_datam.personas SET nombres = 'Martin', apellidos = 'Quinto Viafara' WHERE id_personas = 1001 AND nombres = 'MARTIN ' AND apellidos = 'QUINTO VIAFARA';
-- MARTIN SANTIAGO MONTILLA DELGADO -> Martin Santiago Montilla Delgado
UPDATE imcreati_datam.personas SET nombres = 'Martin Santiago', apellidos = 'Montilla Delgado' WHERE id_personas = 1002 AND nombres = 'MARTIN SANTIAGO' AND apellidos = 'MONTILLA DELGADO';
-- MARTIN SEBASTIAN ANSASOY BENITEZ -> Martin Sebastian Ansasoy Benitez
UPDATE imcreati_datam.personas SET nombres = 'Martin Sebastian', apellidos = 'Ansasoy Benitez' WHERE id_personas = 1003 AND nombres = 'MARTIN SEBASTIAN' AND apellidos = 'ANSASOY BENITEZ';
-- MARTINA RECOMAN FERNANDEZ -> Martina Recoman Fernandez
UPDATE imcreati_datam.personas SET nombres = 'Martina', apellidos = 'Recoman Fernandez' WHERE id_personas = 1004 AND nombres = 'MARTINA' AND apellidos = 'RECOMAN FERNANDEZ';
-- MARVIN ANDRES RACINES VASQUEZ -> Marvin Andres Racines Vasquez
UPDATE imcreati_datam.personas SET nombres = 'Marvin Andres', apellidos = 'Racines Vasquez' WHERE id_personas = 1005 AND nombres = 'MARVIN ANDRES' AND apellidos = 'RACINES VASQUEZ';
-- MARYURI GARCES VELAZCO -> Maryuri Garces Velazco
UPDATE imcreati_datam.personas SET nombres = 'Maryuri', apellidos = 'Garces Velazco' WHERE id_personas = 1006 AND nombres = 'MARYURI' AND apellidos = 'GARCES VELAZCO';
-- MATEO GOMEZ CORDOBA -> Mateo Gomez Cordoba
UPDATE imcreati_datam.personas SET nombres = 'Mateo', apellidos = 'Gomez Cordoba' WHERE id_personas = 1007 AND nombres = 'MATEO' AND apellidos = 'GOMEZ CORDOBA';
-- MATEO PINEDA PINEDA -> Mateo Pineda Pineda
UPDATE imcreati_datam.personas SET nombres = 'Mateo', apellidos = 'Pineda Pineda' WHERE id_personas = 1008 AND nombres = 'MATEO' AND apellidos = 'PINEDA PINEDA';
-- MATHIAS RUBIO MUÃ‘OZ -> Mathias Rubio Muñoz
UPDATE imcreati_datam.personas SET nombres = 'Mathias', apellidos = 'Rubio Muñoz' WHERE id_personas = 1009 AND nombres = 'MATHIAS' AND apellidos = 'RUBIO MUÃ‘OZ';
-- MATHIAS MOSQUERA SALAZAR -> Mathias Mosquera Salazar
UPDATE imcreati_datam.personas SET nombres = 'Mathias', apellidos = 'Mosquera Salazar' WHERE id_personas = 1010 AND nombres = 'MATHIAS' AND apellidos = 'MOSQUERA SALAZAR';
-- MATHIAS CARABALI CARABALI -> Mathias Carabali Carabali
UPDATE imcreati_datam.personas SET nombres = 'Mathias', apellidos = 'Carabali Carabali' WHERE id_personas = 1011 AND nombres = 'MATHIAS' AND apellidos = 'CARABALI CARABALI';
-- MATHIAS ZAMBRANO ERAZO -> Mathias Zambrano Erazo
UPDATE imcreati_datam.personas SET nombres = 'Mathias', apellidos = 'Zambrano Erazo' WHERE id_personas = 1012 AND nombres = 'MATHIAS ' AND apellidos = 'ZAMBRANO ERAZO';
-- MATHIAS ANDRES ORDOÃ‘EZ TABAREZ -> Mathias Andres Ordoñez Tabarez
UPDATE imcreati_datam.personas SET nombres = 'Mathias Andres', apellidos = 'Ordoñez Tabarez' WHERE id_personas = 1013 AND nombres = 'MATHIAS ANDRES' AND apellidos = 'ORDOÃ‘EZ TABAREZ';
-- MATHIAS BENZEMA JOJOA POTILLA -> Mathias Benzema Jojoa Potilla
UPDATE imcreati_datam.personas SET nombres = 'Mathias Benzema', apellidos = 'Jojoa Potilla' WHERE id_personas = 1014 AND nombres = 'MATHIAS BENZEMA' AND apellidos = 'JOJOA POTILLA';
-- MATIAS Garron Mera -> Matias Garron Mera
UPDATE imcreati_datam.personas SET nombres = 'Matias', apellidos = 'Garron Mera' WHERE id_personas = 1015 AND nombres = 'MATIAS' AND apellidos = 'Garron Mera ';
-- MATIAS LOPEZ NAVIA -> Matias Lopez Navia
UPDATE imcreati_datam.personas SET nombres = 'Matias', apellidos = 'Lopez Navia' WHERE id_personas = 1016 AND nombres = 'MATIAS' AND apellidos = 'LOPEZ NAVIA';
-- MATIAS NAZARIT ROTAVISTA -> Matias Nazarit Rotavista
UPDATE imcreati_datam.personas SET nombres = 'Matias', apellidos = 'Nazarit Rotavista' WHERE id_personas = 1017 AND nombres = 'MATIAS' AND apellidos = 'NAZARIT ROTAVISTA';
-- MATIAS JORDAN ROMERO -> Matias Jordan Romero
UPDATE imcreati_datam.personas SET nombres = 'Matias', apellidos = 'Jordan Romero' WHERE id_personas = 1018 AND nombres = 'MATIAS' AND apellidos = 'JORDAN ROMERO';
-- MATIAS ANAYA GUALTERO -> Matias Anaya Gualtero
UPDATE imcreati_datam.personas SET nombres = 'Matias', apellidos = 'Anaya Gualtero' WHERE id_personas = 1019 AND nombres = 'MATIAS' AND apellidos = 'ANAYA GUALTERO';
-- MATIAS BENITES ALVARES -> Matias Benites Alvares
UPDATE imcreati_datam.personas SET nombres = 'Matias', apellidos = 'Benites Alvares' WHERE id_personas = 1020 AND nombres = 'MATIAS' AND apellidos = 'BENITES ALVARES';
-- MATIAS DAGUA AMAYA -> Matias Dagua Amaya
UPDATE imcreati_datam.personas SET nombres = 'Matias', apellidos = 'Dagua Amaya' WHERE id_personas = 1021 AND nombres = 'MATIAS' AND apellidos = 'DAGUA AMAYA';
-- MATIAS RODRIGUEZ VIVEROS -> Matias Rodriguez Viveros
UPDATE imcreati_datam.personas SET nombres = 'Matias', apellidos = 'Rodriguez Viveros' WHERE id_personas = 1022 AND nombres = 'MATIAS ' AND apellidos = 'RODRIGUEZ VIVEROS';
-- MATIAS FERNANDEZ MINA -> Matias Fernandez Mina
UPDATE imcreati_datam.personas SET nombres = 'Matias', apellidos = 'Fernandez Mina' WHERE id_personas = 1023 AND nombres = 'MATIAS ' AND apellidos = 'FERNANDEZ MINA';
-- MATIAS GARZON MERA -> Matias Garzon Mera
UPDATE imcreati_datam.personas SET nombres = 'Matias', apellidos = 'Garzon Mera' WHERE id_personas = 1025 AND nombres = 'MATIAS ' AND apellidos = 'GARZON MERA ';
-- MATIAS AGULAR  RIVERA -> Matias Agular Rivera
UPDATE imcreati_datam.personas SET nombres = 'Matias', apellidos = 'Agular Rivera' WHERE id_personas = 1024 AND nombres = 'MATIAS ' AND apellidos = 'AGULAR  RIVERA ';
-- MATTHEW GIL GARCIA -> Matthew Gil Garcia
UPDATE imcreati_datam.personas SET nombres = 'Matthew', apellidos = 'Gil Garcia' WHERE id_personas = 1026 AND nombres = 'MATTHEW' AND apellidos = 'GIL GARCIA';
-- MAUREN ZOHEMY CAMPAÑA HERNANDEZ -> Mauren Zohemy Campaña Hernandez
UPDATE imcreati_datam.personas SET nombres = 'Mauren Zohemy', apellidos = 'Campaña Hernandez' WHERE id_personas = 1027 AND nombres = 'MAUREN ZOHEMY' AND apellidos = 'CAMPAÑA HERNANDEZ';
-- MAURICIO CATACOLI JORDAN -> Mauricio Catacoli Jordan
UPDATE imcreati_datam.personas SET nombres = 'Mauricio', apellidos = 'Catacoli Jordan' WHERE id_personas = 1028 AND nombres = 'MAURICIO' AND apellidos = 'CATACOLI JORDAN';
-- MAX ALEJANDRO LOPEZ URTATIS -> Max Alejandro Lopez Urtatis
UPDATE imcreati_datam.personas SET nombres = 'Max Alejandro', apellidos = 'Lopez Urtatis' WHERE id_personas = 1029 AND nombres = 'MAX ALEJANDRO' AND apellidos = 'LOPEZ URTATIS';
-- MAXIMO ANSASOY BENITEZ -> Maximo Ansasoy Benitez
UPDATE imcreati_datam.personas SET nombres = 'Maximo', apellidos = 'Ansasoy Benitez' WHERE id_personas = 1030 AND nombres = 'MAXIMO ' AND apellidos = 'ANSASOY BENITEZ ';
-- MAYENSI RAMOS -> Mayensi Ramos
UPDATE imcreati_datam.personas SET nombres = 'Mayensi', apellidos = 'Ramos' WHERE id_personas = 1031 AND nombres = 'MAYENSI ' AND apellidos = 'RAMOS';
-- MEGHAN CELESTE VARGAS CAMAYO -> Meghan Celeste Vargas Camayo
UPDATE imcreati_datam.personas SET nombres = 'Meghan Celeste', apellidos = 'Vargas Camayo' WHERE id_personas = 1032 AND nombres = 'MEGHAN CELESTE' AND apellidos = 'VARGAS CAMAYO';
-- MELANI DANIELA RODRIGUEZ GONZALES -> Melani Daniela Rodriguez Gonzales
UPDATE imcreati_datam.personas SET nombres = 'Melani Daniela', apellidos = 'Rodriguez Gonzales' WHERE id_personas = 1033 AND nombres = 'MELANI DANIELA ' AND apellidos = 'RODRIGUEZ GONZALES';
-- MELANIE VALENTINA CRUZ GONZALEZ -> Melanie Valentina Cruz Gonzalez
UPDATE imcreati_datam.personas SET nombres = 'Melanie Valentina', apellidos = 'Cruz Gonzalez' WHERE id_personas = 1034 AND nombres = 'MELANIE VALENTINA' AND apellidos = 'CRUZ GONZALEZ';
-- MELANY NIÃ‘O FIGUEROA -> Melany Niño Figueroa
UPDATE imcreati_datam.personas SET nombres = 'Melany', apellidos = 'Niño Figueroa' WHERE id_personas = 1035 AND nombres = 'MELANY' AND apellidos = 'NIÃ‘O FIGUEROA';
-- MELANY KAMILA CRUZ CERON -> Melany Kamila Cruz Ceron
UPDATE imcreati_datam.personas SET nombres = 'Melany Kamila', apellidos = 'Cruz Ceron' WHERE id_personas = 1036 AND nombres = 'MELANY KAMILA ' AND apellidos = 'CRUZ CERON';
-- MELISSA TENORIO CASTILLO -> Melissa Tenorio Castillo
UPDATE imcreati_datam.personas SET nombres = 'Melissa', apellidos = 'Tenorio Castillo' WHERE id_personas = 1037 AND nombres = 'MELISSA' AND apellidos = 'TENORIO CASTILLO';
-- MELLYTZA DIAZ S. -> Mellytza Diaz S.
UPDATE imcreati_datam.personas SET nombres = 'Mellytza', apellidos = 'Diaz S.' WHERE id_personas = 1038 AND nombres = 'MELLYTZA' AND apellidos = 'DIAZ S.';
-- MERARI SANCHEZ PEÑA -> Merari Sanchez Peña
UPDATE imcreati_datam.personas SET nombres = 'Merari', apellidos = 'Sanchez Peña' WHERE id_personas = 1039 AND nombres = 'MERARI ' AND apellidos = 'SANCHEZ PEÑA';
-- MERILYM FERNANDA VALLEJO REBOLLEDO -> Merilym Fernanda Vallejo Rebolledo
UPDATE imcreati_datam.personas SET nombres = 'Merilym Fernanda', apellidos = 'Vallejo Rebolledo' WHERE id_personas = 1040 AND nombres = 'MERILYM FERNANDA' AND apellidos = 'VALLEJO REBOLLEDO';
-- MESTRA DICUE JUAN DIEGO -> Mestra Dicue Juan Diego
UPDATE imcreati_datam.personas SET nombres = 'Mestra Dicue', apellidos = 'Juan Diego' WHERE id_personas = 1041 AND nombres = 'MESTRA DICUE' AND apellidos = 'JUAN DIEGO';
-- MEYLEN  SOFIA AVELLANEDA FLOREZ -> Meylen Sofia Avellaneda Florez
UPDATE imcreati_datam.personas SET nombres = 'Meylen Sofia', apellidos = 'Avellaneda Florez' WHERE id_personas = 1042 AND nombres = 'MEYLEN  SOFIA ' AND apellidos = 'AVELLANEDA FLOREZ';
-- MIA SALOME MOYA GOMEZ -> Mia Salome Moya Gomez
UPDATE imcreati_datam.personas SET nombres = 'Mia Salome', apellidos = 'Moya Gomez' WHERE id_personas = 1043 AND nombres = 'MIA SALOME' AND apellidos = 'MOYA GOMEZ';
-- MIA SARAHY CASTELLANO PERDOMO -> Mia Sarahy Castellano Perdomo
UPDATE imcreati_datam.personas SET nombres = 'Mia Sarahy', apellidos = 'Castellano Perdomo' WHERE id_personas = 1044 AND nombres = 'MIA SARAHY' AND apellidos = 'CASTELLANO PERDOMO';
-- MICHAEL DANIEL POQUIGUEGUE PEÃ‘A -> Michael Daniel Poquiguegue Peña
UPDATE imcreati_datam.personas SET nombres = 'Michael Daniel', apellidos = 'Poquiguegue Peña' WHERE id_personas = 1045 AND nombres = 'MICHAEL DANIEL' AND apellidos = 'POQUIGUEGUE PEÃ‘A';
-- MICHAEL DAVID SOTO LOPEZ -> Michael David Soto Lopez
UPDATE imcreati_datam.personas SET nombres = 'Michael David', apellidos = 'Soto Lopez' WHERE id_personas = 1046 AND nombres = 'MICHAEL DAVID' AND apellidos = 'SOTO LOPEZ';
-- MICHAEL JAIR Rivas Narvaez -> Michael Jair Rivas Narvaez
UPDATE imcreati_datam.personas SET nombres = 'Michael Jair', apellidos = 'Rivas Narvaez' WHERE id_personas = 1047 AND nombres = 'MICHAEL JAIR' AND apellidos = 'Rivas Narvaez';
-- MICHAEL STEVEN MOSQUERA GARCIA -> Michael Steven Mosquera Garcia
UPDATE imcreati_datam.personas SET nombres = 'Michael Steven', apellidos = 'Mosquera Garcia' WHERE id_personas = 1048 AND nombres = 'MICHAEL STEVEN' AND apellidos = 'MOSQUERA GARCIA';
-- MICHEL A. RODRIGUEZ MINA -> Michel A. Rodriguez Mina
UPDATE imcreati_datam.personas SET nombres = 'Michel A.', apellidos = 'Rodriguez Mina' WHERE id_personas = 1049 AND nombres = 'MICHEL A.' AND apellidos = 'RODRIGUEZ MINA';
-- MICHELL ALEXANDRA CUELLAR ORTIZ -> Michell Alexandra Cuellar Ortiz
UPDATE imcreati_datam.personas SET nombres = 'Michell Alexandra', apellidos = 'Cuellar Ortiz' WHERE id_personas = 1050 AND nombres = 'MICHELL ALEXANDRA' AND apellidos = 'CUELLAR ORTIZ';
-- MICHELL FERNANDA ROSERO CORTES -> Michell Fernanda Rosero Cortes
UPDATE imcreati_datam.personas SET nombres = 'Michell Fernanda', apellidos = 'Rosero Cortes' WHERE id_personas = 1051 AND nombres = 'MICHELL FERNANDA' AND apellidos = 'ROSERO CORTES';
-- MICHELLE  TAMARA ALVARADO NANCLAREZ -> Michelle Tamara Alvarado Nanclarez
UPDATE imcreati_datam.personas SET nombres = 'Michelle Tamara', apellidos = 'Alvarado Nanclarez' WHERE id_personas = 1052 AND nombres = 'MICHELLE  TAMARA' AND apellidos = 'ALVARADO NANCLAREZ ';
-- MICHELLE TAMARA Alvaro Nanclares -> Michelle Tamara Alvaro Nanclares
UPDATE imcreati_datam.personas SET nombres = 'Michelle Tamara', apellidos = 'Alvaro Nanclares' WHERE id_personas = 1053 AND nombres = 'MICHELLE TAMARA' AND apellidos = 'Alvaro Nanclares';
-- MIGUEL ANGEL VERGARA TAMAYO -> Miguel Angel Vergara Tamayo
UPDATE imcreati_datam.personas SET nombres = 'Miguel Angel', apellidos = 'Vergara Tamayo' WHERE id_personas = 1058 AND nombres = 'MIGUEL ANGEL' AND apellidos = 'VERGARA TAMAYO';
-- MIGUEL ANGEL VALLEJO BURBANO -> Miguel Angel Vallejo Burbano
UPDATE imcreati_datam.personas SET nombres = 'Miguel Angel', apellidos = 'Vallejo Burbano' WHERE id_personas = 1060 AND nombres = 'MIGUEL ANGEL' AND apellidos = 'VALLEJO BURBANO';
-- MIGUEL ANGEL ALVAREZ PECHENE -> Miguel Angel Alvarez Pechene
UPDATE imcreati_datam.personas SET nombres = 'Miguel Angel', apellidos = 'Alvarez Pechene' WHERE id_personas = 1066 AND nombres = 'MIGUEL ANGEL' AND apellidos = 'ALVAREZ PECHENE';
-- MIGUEL ANGEL CAICEDO NERY -> Miguel Angel Caicedo Nery
UPDATE imcreati_datam.personas SET nombres = 'Miguel Angel', apellidos = 'Caicedo Nery' WHERE id_personas = 1059 AND nombres = 'MIGUEL ANGEL' AND apellidos = 'CAICEDO NERY';
-- MIGUEL ANGEL ARBOLEDA M. -> Miguel Angel Arboleda M.
UPDATE imcreati_datam.personas SET nombres = 'Miguel Angel', apellidos = 'Arboleda M.' WHERE id_personas = 1061 AND nombres = 'MIGUEL ANGEL' AND apellidos = 'ARBOLEDA M.';
-- MIGUEL ANGEL ORTIZ TOBAR -> Miguel Angel Ortiz Tobar
UPDATE imcreati_datam.personas SET nombres = 'Miguel Angel', apellidos = 'Ortiz Tobar' WHERE id_personas = 1062 AND nombres = 'MIGUEL ANGEL' AND apellidos = 'ORTIZ TOBAR';
-- MIGUEL ANGEL FORY GUAZA -> Miguel Angel Fory Guaza
UPDATE imcreati_datam.personas SET nombres = 'Miguel Angel', apellidos = 'Fory Guaza' WHERE id_personas = 1063 AND nombres = 'MIGUEL ANGEL' AND apellidos = 'FORY GUAZA';
-- MIGUEL ANGEL RUBIO MUÃƒÂ‘OZ -> Miguel Angel Rubio Muñoz
UPDATE imcreati_datam.personas SET nombres = 'Miguel Angel', apellidos = 'Rubio Muñoz' WHERE id_personas = 1054 AND nombres = 'MIGUEL ANGEL' AND apellidos = 'RUBIO MUÃƒÂ‘OZ';
-- MIGUEL ANGEL LASSO BEDOYA -> Miguel Angel Lasso Bedoya
UPDATE imcreati_datam.personas SET nombres = 'Miguel Angel', apellidos = 'Lasso Bedoya' WHERE id_personas = 1055 AND nombres = 'MIGUEL ANGEL' AND apellidos = 'LASSO BEDOYA';
-- MIGUEL ANGEL ORTIZ SUAREZ -> Miguel Angel Ortiz Suarez
UPDATE imcreati_datam.personas SET nombres = 'Miguel Angel', apellidos = 'Ortiz Suarez' WHERE id_personas = 1056 AND nombres = 'MIGUEL ANGEL' AND apellidos = 'ORTIZ SUAREZ';
-- MIGUEL ANGEL GUTIERREZ MEDINA -> Miguel Angel Gutierrez Medina
UPDATE imcreati_datam.personas SET nombres = 'Miguel Angel', apellidos = 'Gutierrez Medina' WHERE id_personas = 1057 AND nombres = 'MIGUEL ANGEL' AND apellidos = 'GUTIERREZ MEDINA';
-- MIGUEL ANGEL LOPEZ PAZ -> Miguel Angel Lopez Paz
UPDATE imcreati_datam.personas SET nombres = 'Miguel Angel', apellidos = 'Lopez Paz' WHERE id_personas = 1064 AND nombres = 'MIGUEL ANGEL' AND apellidos = 'LOPEZ PAZ';
-- MIGUEL ANGEL ARIAS MONCADA -> Miguel Angel Arias Moncada
UPDATE imcreati_datam.personas SET nombres = 'Miguel Angel', apellidos = 'Arias Moncada' WHERE id_personas = 1065 AND nombres = 'MIGUEL ANGEL' AND apellidos = 'ARIAS MONCADA';
-- MIGUEL ANGEL Arboleda Montenegro -> Miguel Angel Arboleda Montenegro
UPDATE imcreati_datam.personas SET nombres = 'Miguel Angel', apellidos = 'Arboleda Montenegro' WHERE id_personas = 1069 AND nombres = 'MIGUEL ANGEL ' AND apellidos = 'Arboleda Montenegro';
-- MIGUEL ANGEL Larrahondo Adarve -> Miguel Angel Larrahondo Adarve
UPDATE imcreati_datam.personas SET nombres = 'Miguel Angel', apellidos = 'Larrahondo Adarve' WHERE id_personas = 1068 AND nombres = 'MIGUEL ANGEL ' AND apellidos = 'Larrahondo Adarve';
-- MIGUEL ANGEL Sanchez Villanueva -> Miguel Angel Sanchez Villanueva
UPDATE imcreati_datam.personas SET nombres = 'Miguel Angel', apellidos = 'Sanchez Villanueva' WHERE id_personas = 1067 AND nombres = 'MIGUEL ANGEL ' AND apellidos = 'Sanchez Villanueva';
-- MIGUEL ANGEL LARRAHONDO A. -> Miguel Angel Larrahondo A.
UPDATE imcreati_datam.personas SET nombres = 'Miguel Angel', apellidos = 'Larrahondo A.' WHERE id_personas = 1070 AND nombres = 'MIGUEL ANGEL ' AND apellidos = 'LARRAHONDO A.';
-- MIGUEL ANGEL FINSCUE RODALLEGA -> Miguel Angel Finscue Rodallega
UPDATE imcreati_datam.personas SET nombres = 'Miguel Angel', apellidos = 'Finscue Rodallega' WHERE id_personas = 1071 AND nombres = 'MIGUEL ANGEL ' AND apellidos = 'FINSCUE RODALLEGA ';
-- MIGUEL MATIAS MORALES PEÃ‘A -> Miguel Matias Morales Peña
UPDATE imcreati_datam.personas SET nombres = 'Miguel Matias', apellidos = 'Morales Peña' WHERE id_personas = 1072 AND nombres = 'MIGUEL MATIAS' AND apellidos = 'MORALES PEÃ‘A';
-- MIGUEL SANTIAGO ACOSTA ARENAS -> Miguel Santiago Acosta Arenas
UPDATE imcreati_datam.personas SET nombres = 'Miguel Santiago', apellidos = 'Acosta Arenas' WHERE id_personas = 1073 AND nombres = 'MIGUEL SANTIAGO' AND apellidos = 'ACOSTA ARENAS';
-- MIKER DAVID RUIS POPAYAN -> Miker David Ruis Popayan
UPDATE imcreati_datam.personas SET nombres = 'Miker David', apellidos = 'Ruis Popayan' WHERE id_personas = 1074 AND nombres = 'MIKER DAVID' AND apellidos = 'RUIS POPAYAN';
-- MILAN ALEJANDRO Ansasoy Benitez -> Milan Alejandro Ansasoy Benitez
UPDATE imcreati_datam.personas SET nombres = 'Milan Alejandro', apellidos = 'Ansasoy Benitez' WHERE id_personas = 1075 AND nombres = 'MILAN ALEJANDRO' AND apellidos = 'Ansasoy Benitez';
-- MISHELL ARANA CASTELLANO VILLAMIL -> Mishell Arana Castellano Villamil
UPDATE imcreati_datam.personas SET nombres = 'Mishell Arana', apellidos = 'Castellano Villamil' WHERE id_personas = 1076 AND nombres = 'MISHELL ARANA ' AND apellidos = 'CASTELLANO VILLAMIL';
-- MITCHELL ESCOBAR C. -> Mitchell Escobar C.
UPDATE imcreati_datam.personas SET nombres = 'Mitchell', apellidos = 'Escobar C.' WHERE id_personas = 1077 AND nombres = 'MITCHELL' AND apellidos = 'ESCOBAR C. ';
-- NAIA MARTINA MORA DIAZ -> Naia Martina Mora Diaz
UPDATE imcreati_datam.personas SET nombres = 'Naia Martina', apellidos = 'Mora Diaz' WHERE id_personas = 1078 AND nombres = 'NAIA MARTINA' AND apellidos = 'MORA DIAZ';
-- NAIANY Sanchez Segura -> Naiany Sanchez Segura
UPDATE imcreati_datam.personas SET nombres = 'Naiany', apellidos = 'Sanchez Segura' WHERE id_personas = 1079 AND nombres = 'NAIANY' AND apellidos = 'Sanchez Segura';
-- NAINY SANCHEZ SEGURA -> Nainy Sanchez Segura
UPDATE imcreati_datam.personas SET nombres = 'Nainy', apellidos = 'Sanchez Segura' WHERE id_personas = 1080 AND nombres = 'NAINY' AND apellidos = 'SANCHEZ SEGURA';
-- NASLI JULIANA VALENCIA MEJIA -> Nasli Juliana Valencia Mejia
UPDATE imcreati_datam.personas SET nombres = 'Nasli Juliana', apellidos = 'Valencia Mejia' WHERE id_personas = 1081 AND nombres = 'NASLI JULIANA' AND apellidos = 'VALENCIA MEJIA';
-- NATALIA MOSQUERA VELEZ -> Natalia Mosquera Velez
UPDATE imcreati_datam.personas SET nombres = 'Natalia', apellidos = 'Mosquera Velez' WHERE id_personas = 1083 AND nombres = 'NATALIA' AND apellidos = 'MOSQUERA VELEZ';
-- NATALIA JORDAN CASTRO -> Natalia Jordan Castro
UPDATE imcreati_datam.personas SET nombres = 'Natalia', apellidos = 'Jordan Castro' WHERE id_personas = 1084 AND nombres = 'NATALIA' AND apellidos = 'JORDAN CASTRO';
-- NATALIA APARICIO BUITRAGO -> Natalia Aparicio Buitrago
UPDATE imcreati_datam.personas SET nombres = 'Natalia', apellidos = 'Aparicio Buitrago' WHERE id_personas = 1082 AND nombres = 'NATALIA' AND apellidos = 'APARICIO BUITRAGO';
-- NATALIA RAMIREZ HOLGUIN -> Natalia Ramirez Holguin
UPDATE imcreati_datam.personas SET nombres = 'Natalia', apellidos = 'Ramirez Holguin' WHERE id_personas = 1085 AND nombres = 'NATALIA ' AND apellidos = 'RAMIREZ HOLGUIN ';
-- NATALY ALEJANDRA SANCHEZ DIAZ -> Nataly Alejandra Sanchez Diaz
UPDATE imcreati_datam.personas SET nombres = 'Nataly Alejandra', apellidos = 'Sanchez Diaz' WHERE id_personas = 1086 AND nombres = 'NATALY ALEJANDRA' AND apellidos = 'SANCHEZ DIAZ';
-- NATHALIA SANDOVAL VITONAS -> Nathalia Sandoval Vitonas
UPDATE imcreati_datam.personas SET nombres = 'Nathalia', apellidos = 'Sandoval Vitonas' WHERE id_personas = 1087 AND nombres = 'NATHALIA ' AND apellidos = 'SANDOVAL VITONAS ';
-- NATHALIA ZEL VALENCIA GARZON -> Nathalia Zel Valencia Garzon
UPDATE imcreati_datam.personas SET nombres = 'Nathalia Zel', apellidos = 'Valencia Garzon' WHERE id_personas = 1088 AND nombres = 'NATHALIA ZEL' AND apellidos = 'VALENCIA GARZON';
-- NEILY CAMILA ASTAIZA BALANTA -> Neily Camila Astaiza Balanta
UPDATE imcreati_datam.personas SET nombres = 'Neily Camila', apellidos = 'Astaiza Balanta' WHERE id_personas = 1089 AND nombres = 'NEILY CAMILA' AND apellidos = 'ASTAIZA BALANTA';
-- NEIVER SANTIAGO Valencia Diaz -> Neiver Santiago Valencia Diaz
UPDATE imcreati_datam.personas SET nombres = 'Neiver Santiago', apellidos = 'Valencia Diaz' WHERE id_personas = 1090 AND nombres = 'NEIVER SANTIAGO ' AND apellidos = 'Valencia Diaz';
-- NESTOR ADRIAN MENDEZ PACHU -> Nestor Adrian Mendez Pachu
UPDATE imcreati_datam.personas SET nombres = 'Nestor Adrian', apellidos = 'Mendez Pachu' WHERE id_personas = 1091 AND nombres = 'NESTOR ADRIAN' AND apellidos = 'MENDEZ PACHU';
-- NESTOR ALEXANDER AMU SALAZAR -> Nestor Alexander Amu Salazar
UPDATE imcreati_datam.personas SET nombres = 'Nestor Alexander', apellidos = 'Amu Salazar' WHERE id_personas = 1092 AND nombres = 'NESTOR ALEXANDER ' AND apellidos = 'AMU SALAZAR';
-- NEYMAR JOEL RAMIREZ MERA -> Neymar Joel Ramirez Mera
UPDATE imcreati_datam.personas SET nombres = 'Neymar Joel', apellidos = 'Ramirez Mera' WHERE id_personas = 1093 AND nombres = 'NEYMAR JOEL' AND apellidos = 'RAMIREZ MERA';
-- NICOL DANIELA RODRIGUEZ QUINTERO -> Nicol Daniela Rodriguez Quintero
UPDATE imcreati_datam.personas SET nombres = 'Nicol Daniela', apellidos = 'Rodriguez Quintero' WHERE id_personas = 1094 AND nombres = 'NICOL DANIELA' AND apellidos = 'RODRIGUEZ QUINTERO';
-- NICOL DAYANA ZAMBRANO CASTILLO -> Nicol Dayana Zambrano Castillo
UPDATE imcreati_datam.personas SET nombres = 'Nicol Dayana', apellidos = 'Zambrano Castillo' WHERE id_personas = 1095 AND nombres = 'NICOL DAYANA' AND apellidos = 'ZAMBRANO CASTILLO';
-- NICOLAS HURTADO BARRAGAN -> Nicolas Hurtado Barragan
UPDATE imcreati_datam.personas SET nombres = 'Nicolas', apellidos = 'Hurtado Barragan' WHERE id_personas = 1102 AND nombres = 'NICOLAS' AND apellidos = 'HURTADO BARRAGAN';
-- NICOLAS LOBOA BARREIRO -> Nicolas Loboa Barreiro
UPDATE imcreati_datam.personas SET nombres = 'Nicolas', apellidos = 'Loboa Barreiro' WHERE id_personas = 1096 AND nombres = 'NICOLAS' AND apellidos = 'LOBOA BARREIRO';
-- NICOLAS SALINAS ANGOLA -> Nicolas Salinas Angola
UPDATE imcreati_datam.personas SET nombres = 'Nicolas', apellidos = 'Salinas Angola' WHERE id_personas = 1097 AND nombres = 'NICOLAS' AND apellidos = 'SALINAS ANGOLA';
-- NICOLAS LONDOÃ‘O SATIZABAL -> Nicolas Londoño Satizabal
UPDATE imcreati_datam.personas SET nombres = 'Nicolas', apellidos = 'Londoño Satizabal' WHERE id_personas = 1098 AND nombres = 'NICOLAS' AND apellidos = 'LONDOÃ‘O SATIZABAL';
-- NICOLAS IMBACHI GUEVARA -> Nicolas Imbachi Guevara
UPDATE imcreati_datam.personas SET nombres = 'Nicolas', apellidos = 'Imbachi Guevara' WHERE id_personas = 1099 AND nombres = 'NICOLAS' AND apellidos = 'IMBACHI GUEVARA';
-- NICOLAS BALANTA MOSQUERA -> Nicolas Balanta Mosquera
UPDATE imcreati_datam.personas SET nombres = 'Nicolas', apellidos = 'Balanta Mosquera' WHERE id_personas = 1100 AND nombres = 'NICOLAS' AND apellidos = 'BALANTA MOSQUERA ';
-- NICOLAS TOBAR SILVA -> Nicolas Tobar Silva
UPDATE imcreati_datam.personas SET nombres = 'Nicolas', apellidos = 'Tobar Silva' WHERE id_personas = 1101 AND nombres = 'NICOLAS' AND apellidos = 'TOBAR SILVA';
-- NICOLAS OSORIO RAMIREZ -> Nicolas Osorio Ramirez
UPDATE imcreati_datam.personas SET nombres = 'Nicolas', apellidos = 'Osorio Ramirez' WHERE id_personas = 1103 AND nombres = 'NICOLAS ' AND apellidos = 'OSORIO RAMIREZ';
-- NICOLAS ALBERTO MOSQUERA ZUÑIGA -> Nicolas Alberto Mosquera Zuñiga
UPDATE imcreati_datam.personas SET nombres = 'Nicolas Alberto', apellidos = 'Mosquera Zuñiga' WHERE id_personas = 1104 AND nombres = 'NICOLAS ALBERTO' AND apellidos = 'MOSQUERA ZUÑIGA';
-- NICOLAS ANDRES LONDOÃ‘O -> Nicolas Andres Londoño
UPDATE imcreati_datam.personas SET nombres = 'Nicolas Andres', apellidos = 'Londoño' WHERE id_personas = 1105 AND nombres = 'NICOLAS ANDRES ' AND apellidos = 'LONDOÃ‘O';
-- NICOLAS DAVID GUERRERO RIVERA -> Nicolas David Guerrero Rivera
UPDATE imcreati_datam.personas SET nombres = 'Nicolas David', apellidos = 'Guerrero Rivera' WHERE id_personas = 1106 AND nombres = 'NICOLAS DAVID ' AND apellidos = 'GUERRERO RIVERA ';
-- NICOLAS FERNANDO MURILLO VALENCIA -> Nicolas Fernando Murillo Valencia
UPDATE imcreati_datam.personas SET nombres = 'Nicolas Fernando', apellidos = 'Murillo Valencia' WHERE id_personas = 1107 AND nombres = 'NICOLAS FERNANDO' AND apellidos = 'MURILLO VALENCIA';
-- NICOLL CERQUERA MANCILLA -> Nicoll Cerquera Mancilla
UPDATE imcreati_datam.personas SET nombres = 'Nicoll', apellidos = 'Cerquera Mancilla' WHERE id_personas = 1108 AND nombres = 'NICOLL' AND apellidos = 'CERQUERA MANCILLA';
-- NICOLLE DELGADO RODRIGUEZ -> Nicolle Delgado Rodriguez
UPDATE imcreati_datam.personas SET nombres = 'Nicolle', apellidos = 'Delgado Rodriguez' WHERE id_personas = 1109 AND nombres = 'NICOLLE ' AND apellidos = 'DELGADO RODRIGUEZ';
-- NICOLLE DAIHANA LOPEZ DIAZ -> Nicolle Daihana Lopez Diaz
UPDATE imcreati_datam.personas SET nombres = 'Nicolle Daihana', apellidos = 'Lopez Diaz' WHERE id_personas = 1110 AND nombres = 'NICOLLE DAIHANA' AND apellidos = 'LOPEZ DIAZ';
-- NICOLLE DAYANA RODRIGUEZ -> Nicolle Dayana Rodriguez
UPDATE imcreati_datam.personas SET nombres = 'Nicolle Dayana', apellidos = 'Rodriguez' WHERE id_personas = 1111 AND nombres = 'NICOLLE DAYANA' AND apellidos = 'RODRIGUEZ';
-- NICOLLE DAYANNA RODRIGUEZ M. -> Nicolle Dayanna Rodriguez M.
UPDATE imcreati_datam.personas SET nombres = 'Nicolle Dayanna', apellidos = 'Rodriguez M.' WHERE id_personas = 1112 AND nombres = 'NICOLLE DAYANNA' AND apellidos = 'RODRIGUEZ M.';
-- NIKOLAS PERDOMO PEREZ -> Nikolas Perdomo Perez
UPDATE imcreati_datam.personas SET nombres = 'Nikolas', apellidos = 'Perdomo Perez' WHERE id_personas = 1113 AND nombres = 'NIKOLAS' AND apellidos = 'PERDOMO PEREZ';
-- NIKOLAS ORTEGA TAQUEZ -> Nikolas Ortega Taquez
UPDATE imcreati_datam.personas SET nombres = 'Nikolas', apellidos = 'Ortega Taquez' WHERE id_personas = 1114 AND nombres = 'NIKOLAS' AND apellidos = 'ORTEGA TAQUEZ';
-- NIKOLAS DAVID VIVEROS NAVARRETE -> Nikolas David Viveros Navarrete
UPDATE imcreati_datam.personas SET nombres = 'Nikolas David', apellidos = 'Viveros Navarrete' WHERE id_personas = 1115 AND nombres = 'NIKOLAS DAVID' AND apellidos = 'VIVEROS NAVARRETE';
-- OBED EMMANUEL VILUCHE CAMPO -> Obed Emmanuel Viluche Campo
UPDATE imcreati_datam.personas SET nombres = 'Obed Emmanuel', apellidos = 'Viluche Campo' WHERE id_personas = 1116 AND nombres = 'OBED EMMANUEL ' AND apellidos = 'VILUCHE CAMPO ';
-- OMAR MAURICIO CARABALI FIGUEROA -> Omar Mauricio Carabali Figueroa
UPDATE imcreati_datam.personas SET nombres = 'Omar Mauricio', apellidos = 'Carabali Figueroa' WHERE id_personas = 1117 AND nombres = 'OMAR MAURICIO ' AND apellidos = 'CARABALI FIGUEROA ';
-- ORIANA BEDOYA GARCIA -> Oriana Bedoya Garcia
UPDATE imcreati_datam.personas SET nombres = 'Oriana', apellidos = 'Bedoya Garcia' WHERE id_personas = 1118 AND nombres = 'ORIANA' AND apellidos = 'BEDOYA GARCIA';
-- ORIANA MICHELL VILLANO ZAPATA -> Oriana Michell Villano Zapata
UPDATE imcreati_datam.personas SET nombres = 'Oriana Michell', apellidos = 'Villano Zapata' WHERE id_personas = 1119 AND nombres = 'ORIANA MICHELL' AND apellidos = 'VILLANO ZAPATA';
-- ORIANNA DAZA CIFUENTES -> Orianna Daza Cifuentes
UPDATE imcreati_datam.personas SET nombres = 'Orianna', apellidos = 'Daza Cifuentes' WHERE id_personas = 1120 AND nombres = 'ORIANNA' AND apellidos = 'DAZA CIFUENTES';
-- ORTIZ NATALIA -> Ortiz Natalia
UPDATE imcreati_datam.personas SET nombres = 'Ortiz', apellidos = 'Natalia' WHERE id_personas = 1121 AND nombres = 'ORTIZ' AND apellidos = 'NATALIA';
-- ORYANA Daza Cifuentes -> Oryana Daza Cifuentes
UPDATE imcreati_datam.personas SET nombres = 'Oryana', apellidos = 'Daza Cifuentes' WHERE id_personas = 1122 AND nombres = 'ORYANA' AND apellidos = 'Daza Cifuentes';
-- OSCAR IVAN FINSCUE 0SPINA -> Oscar Ivan Finscue Ospina
UPDATE imcreati_datam.personas SET nombres = 'Oscar Ivan', apellidos = 'Finscue Ospina' WHERE id_personas = 1123 AND nombres = 'OSCAR IVAN' AND apellidos = 'FINSCUE 0SPINA';
-- OSCAR JOSUE CORTES PAREDES -> Oscar Josue Cortes Paredes
UPDATE imcreati_datam.personas SET nombres = 'Oscar Josue', apellidos = 'Cortes Paredes' WHERE id_personas = 1124 AND nombres = 'OSCAR JOSUE' AND apellidos = 'CORTES PAREDES ';
-- OSKAR CHILITO MOLINA -> Oskar Chilito Molina
UPDATE imcreati_datam.personas SET nombres = 'Oskar', apellidos = 'Chilito Molina' WHERE id_personas = 1125 AND nombres = 'OSKAR' AND apellidos = 'CHILITO MOLINA';
-- OSKAR CHILITO MINA -> Oskar Chilito Mina
UPDATE imcreati_datam.personas SET nombres = 'Oskar', apellidos = 'Chilito Mina' WHERE id_personas = 1126 AND nombres = 'OSKAR' AND apellidos = 'CHILITO MINA';
-- OTERO PORTILLO DANIEL ALEJANDRO -> Otero Portillo Daniel Alejandro
UPDATE imcreati_datam.personas SET nombres = 'Otero Portillo', apellidos = 'Daniel Alejandro' WHERE id_personas = 1127 AND nombres = 'OTERO PORTILLO' AND apellidos = 'DANIEL ALEJANDRO';
-- OWEN DAVID CUERO QUINCHAO -> Owen David Cuero Quinchao
UPDATE imcreati_datam.personas SET nombres = 'Owen David', apellidos = 'Cuero Quinchao' WHERE id_personas = 1128 AND nombres = 'OWEN DAVID' AND apellidos = 'CUERO QUINCHAO';
-- PALOMA MONTENEGRO FLOREZ -> Paloma Montenegro Florez
UPDATE imcreati_datam.personas SET nombres = 'Paloma', apellidos = 'Montenegro Florez' WHERE id_personas = 1129 AND nombres = 'PALOMA' AND apellidos = 'MONTENEGRO FLOREZ';
-- PAOLA A RAMIREZ -> Paola A Ramirez
UPDATE imcreati_datam.personas SET nombres = 'Paola A', apellidos = 'Ramirez' WHERE id_personas = 1130 AND nombres = 'PAOLA A' AND apellidos = 'RAMIREZ';
-- PAOLA ANDREA BENITEZ -> Paola Andrea Benitez
UPDATE imcreati_datam.personas SET nombres = 'Paola Andrea', apellidos = 'Benitez' WHERE id_personas = 1132 AND nombres = 'PAOLA ANDREA' AND apellidos = 'BENITEZ';
-- PAOLA ANDREA CARABALÃ­ ANDRADE -> Paola Andrea Carabalí Andrade
UPDATE imcreati_datam.personas SET nombres = 'Paola Andrea', apellidos = 'Carabalí Andrade' WHERE id_personas = 1131 AND nombres = 'PAOLA ANDREA' AND apellidos = 'CARABALÃ­ ANDRADE';
-- PAOLA ANDREA BETANCOUTH F. -> Paola Andrea Betancouth F.
UPDATE imcreati_datam.personas SET nombres = 'Paola Andrea', apellidos = 'Betancouth F.' WHERE id_personas = 1133 AND nombres = 'PAOLA ANDREA ' AND apellidos = 'BETANCOUTH F.';
-- PAULA A VILLAQUIRÁN -> Paula A Villaquirán
UPDATE imcreati_datam.personas SET nombres = 'Paula A', apellidos = 'Villaquirán' WHERE id_personas = 1134 AND nombres = 'PAULA A' AND apellidos = 'VILLAQUIRÁN';
-- PAULA ANDREA TRUJILLO BELARCAZAR -> Paula Andrea Trujillo Belarcazar
UPDATE imcreati_datam.personas SET nombres = 'Paula Andrea', apellidos = 'Trujillo Belarcazar' WHERE id_personas = 1135 AND nombres = 'PAULA ANDREA' AND apellidos = 'TRUJILLO BELARCAZAR';
-- PAULA ANDREA MONTENEGRO Q. -> Paula Andrea Montenegro Q.
UPDATE imcreati_datam.personas SET nombres = 'Paula Andrea', apellidos = 'Montenegro Q.' WHERE id_personas = 1137 AND nombres = 'PAULA ANDREA' AND apellidos = 'MONTENEGRO Q.';
-- PAULA ANDREA OSPINA GRAJALES -> Paula Andrea Ospina Grajales
UPDATE imcreati_datam.personas SET nombres = 'Paula Andrea', apellidos = 'Ospina Grajales' WHERE id_personas = 1138 AND nombres = 'PAULA ANDREA' AND apellidos = 'OSPINA GRAJALES';
-- PAULA ANDREA COBO VALDERRAMA -> Paula Andrea Cobo Valderrama
UPDATE imcreati_datam.personas SET nombres = 'Paula Andrea', apellidos = 'Cobo Valderrama' WHERE id_personas = 1136 AND nombres = 'PAULA ANDREA' AND apellidos = 'COBO VALDERRAMA';
-- PAULA SARAY RIVAS DUCAN -> Paula Saray Rivas Ducan
UPDATE imcreati_datam.personas SET nombres = 'Paula Saray', apellidos = 'Rivas Ducan' WHERE id_personas = 1139 AND nombres = 'PAULA SARAY' AND apellidos = 'RIVAS DUCAN';
-- PEPITA ortiz -> Pepita Ortiz
UPDATE imcreati_datam.personas SET nombres = 'Pepita', apellidos = 'Ortiz' WHERE id_personas = 1142 AND nombres = 'PEPITA' AND apellidos = 'ortiz';
-- PEPITA martinez -> Pepita Martinez
UPDATE imcreati_datam.personas SET nombres = 'Pepita', apellidos = 'Martinez' WHERE id_personas = 1141 AND nombres = 'PEPITA' AND apellidos = 'martinez';
-- PEPITA tamayo -> Pepita Tamayo
UPDATE imcreati_datam.personas SET nombres = 'Pepita', apellidos = 'Tamayo' WHERE id_personas = 1140 AND nombres = 'PEPITA' AND apellidos = 'tamayo';
-- PEPITO ortiz -> Pepito Ortiz
UPDATE imcreati_datam.personas SET nombres = 'Pepito', apellidos = 'Ortiz' WHERE id_personas = 1143 AND nombres = 'PEPITO' AND apellidos = 'ortiz';
-- PEPITO perez -> Pepito Perez
UPDATE imcreati_datam.personas SET nombres = 'Pepito', apellidos = 'Perez' WHERE id_personas = 1145 AND nombres = 'PEPITO' AND apellidos = 'perez';
-- PEPITO pere -> Pepito Pere
UPDATE imcreati_datam.personas SET nombres = 'Pepito', apellidos = 'Pere' WHERE id_personas = 1144 AND nombres = 'PEPITO' AND apellidos = 'pere';
-- POVEDA SAAVEDRA DANIEL FELEPE -> Poveda Saavedra Daniel Felepe
UPDATE imcreati_datam.personas SET nombres = 'Poveda Saavedra', apellidos = 'Daniel Felepe' WHERE id_personas = 1146 AND nombres = 'POVEDA SAAVEDRA ' AND apellidos = 'DANIEL FELEPE';
-- RALPH GIOVANNI PIEDRAHITA RODALLEGA -> Ralph Giovanni Piedrahita Rodallega
UPDATE imcreati_datam.personas SET nombres = 'Ralph Giovanni', apellidos = 'Piedrahita Rodallega' WHERE id_personas = 1147 AND nombres = 'RALPH GIOVANNI' AND apellidos = 'PIEDRAHITA RODALLEGA ';
-- RAUL SANTIAGO VARGAS G. -> Raul Santiago Vargas G.
UPDATE imcreati_datam.personas SET nombres = 'Raul Santiago', apellidos = 'Vargas G.' WHERE id_personas = 1148 AND nombres = 'RAUL SANTIAGO' AND apellidos = 'VARGAS G.';
-- RAYAN MATIAS VARGAS CAMAYO -> Rayan Matias Vargas Camayo
UPDATE imcreati_datam.personas SET nombres = 'Rayan Matias', apellidos = 'Vargas Camayo' WHERE id_personas = 1149 AND nombres = 'RAYAN MATIAS' AND apellidos = 'VARGAS CAMAYO';
-- RENATA MOSQUERA VILLAFAÃ‘E -> Renata Mosquera Villafañe
UPDATE imcreati_datam.personas SET nombres = 'Renata', apellidos = 'Mosquera Villafañe' WHERE id_personas = 1150 AND nombres = 'RENATA ' AND apellidos = 'MOSQUERA VILLAFAÃ‘E';
-- RICARDO ZAPATA MENESES -> Ricardo Zapata Meneses
UPDATE imcreati_datam.personas SET nombres = 'Ricardo', apellidos = 'Zapata Meneses' WHERE id_personas = 1151 AND nombres = 'RICARDO' AND apellidos = 'ZAPATA MENESES';
-- RIHANNA CELESTE SOLARTE HIGIDO -> Rihanna Celeste Solarte Higido
UPDATE imcreati_datam.personas SET nombres = 'Rihanna Celeste', apellidos = 'Solarte Higido' WHERE id_personas = 1152 AND nombres = 'RIHANNA CELESTE ' AND apellidos = 'SOLARTE HIGIDO ';
-- ROBERTH Labio Mestizo -> Roberth Labio Mestizo
UPDATE imcreati_datam.personas SET nombres = 'Roberth', apellidos = 'Labio Mestizo' WHERE id_personas = 1153 AND nombres = 'ROBERTH' AND apellidos = 'Labio Mestizo';
-- ROBERTO CONEJO -> Roberto Conejo
UPDATE imcreati_datam.personas SET nombres = 'Roberto', apellidos = 'Conejo' WHERE id_personas = 1154 AND nombres = 'ROBERTO' AND apellidos = 'CONEJO';
-- RONY VALENTIN ALVEAR RUALES -> Rony Valentin Alvear Ruales
UPDATE imcreati_datam.personas SET nombres = 'Rony Valentin', apellidos = 'Alvear Ruales' WHERE id_personas = 1155 AND nombres = 'RONY VALENTIN' AND apellidos = 'ALVEAR RUALES';
-- ROSA CATALINA Conda Viveros -> Rosa Catalina Conda Viveros
UPDATE imcreati_datam.personas SET nombres = 'Rosa Catalina', apellidos = 'Conda Viveros' WHERE id_personas = 1156 AND nombres = 'ROSA CATALINA' AND apellidos = 'Conda Viveros';
-- ROSA MARIA RAMIREZ TORRES -> Rosa Maria Ramirez Torres
UPDATE imcreati_datam.personas SET nombres = 'Rosa Maria', apellidos = 'Ramirez Torres' WHERE id_personas = 1157 AND nombres = 'ROSA MARIA' AND apellidos = 'RAMIREZ TORRES';
-- ROSELYN DAYANA Ulcue Perea -> Roselyn Dayana Ulcue Perea
UPDATE imcreati_datam.personas SET nombres = 'Roselyn Dayana', apellidos = 'Ulcue Perea' WHERE id_personas = 1158 AND nombres = 'ROSELYN DAYANA' AND apellidos = 'Ulcue Perea';
-- RUBEN DARIO RESTREPO GONZALEZ -> Ruben Dario Restrepo Gonzalez
UPDATE imcreati_datam.personas SET nombres = 'Ruben Dario', apellidos = 'Restrepo Gonzalez' WHERE id_personas = 1159 AND nombres = 'RUBEN DARIO' AND apellidos = 'RESTREPO GONZALEZ';
-- RUBENLIS NAIZ VILORIA FERNANDEZ -> Rubenlis Naiz Viloria Fernandez
UPDATE imcreati_datam.personas SET nombres = 'Rubenlis Naiz', apellidos = 'Viloria Fernandez' WHERE id_personas = 1160 AND nombres = 'RUBENLIS NAIZ' AND apellidos = 'VILORIA FERNANDEZ';
-- RUDY S. DIAZ -> Rudy S. Diaz
UPDATE imcreati_datam.personas SET nombres = 'Rudy S.', apellidos = 'Diaz' WHERE id_personas = 1161 AND nombres = 'RUDY S.' AND apellidos = 'DIAZ';
-- SAAID Quintero Camacho -> Saaid Quintero Camacho
UPDATE imcreati_datam.personas SET nombres = 'Saaid', apellidos = 'Quintero Camacho' WHERE id_personas = 1162 AND nombres = 'SAAID' AND apellidos = 'Quintero Camacho';
-- SALOME MARMOLEJO CORDOBA -> Salome Marmolejo Cordoba
UPDATE imcreati_datam.personas SET nombres = 'Salome', apellidos = 'Marmolejo Cordoba' WHERE id_personas = 1168 AND nombres = 'SALOME' AND apellidos = 'MARMOLEJO CORDOBA';
-- SALOME DELGADO RODRIGUEZ -> Salome Delgado Rodriguez
UPDATE imcreati_datam.personas SET nombres = 'Salome', apellidos = 'Delgado Rodriguez' WHERE id_personas = 1163 AND nombres = 'SALOME' AND apellidos = 'DELGADO RODRIGUEZ ';
-- SALOME CARDONA SOTO -> Salome Cardona Soto
UPDATE imcreati_datam.personas SET nombres = 'Salome', apellidos = 'Cardona Soto' WHERE id_personas = 1172 AND nombres = 'SALOME' AND apellidos = 'CARDONA SOTO';
-- SALOME PERALTA CASTALLEDA -> Salome Peralta Castalleda
UPDATE imcreati_datam.personas SET nombres = 'Salome', apellidos = 'Peralta Castalleda' WHERE id_personas = 1164 AND nombres = 'SALOME' AND apellidos = 'PERALTA CASTALLEDA';
-- SALOME ZAPE MORA -> Salome Zape Mora
UPDATE imcreati_datam.personas SET nombres = 'Salome', apellidos = 'Zape Mora' WHERE id_personas = 1165 AND nombres = 'SALOME' AND apellidos = 'ZAPE MORA';
-- SALOME NAZARIT CARABALI -> Salome Nazarit Carabali
UPDATE imcreati_datam.personas SET nombres = 'Salome', apellidos = 'Nazarit Carabali' WHERE id_personas = 1166 AND nombres = 'SALOME' AND apellidos = 'NAZARIT CARABALI';
-- SALOME ANDRADE GONZALES -> Salome Andrade Gonzales
UPDATE imcreati_datam.personas SET nombres = 'Salome', apellidos = 'Andrade Gonzales' WHERE id_personas = 1167 AND nombres = 'SALOME' AND apellidos = 'ANDRADE GONZALES';
-- SALOME AGUIRRE GUZMAN -> Salome Aguirre Guzman
UPDATE imcreati_datam.personas SET nombres = 'Salome', apellidos = 'Aguirre Guzman' WHERE id_personas = 1169 AND nombres = 'SALOME' AND apellidos = 'AGUIRRE GUZMAN';
-- SALOME PINILLA CAVICHE -> Salome Pinilla Caviche
UPDATE imcreati_datam.personas SET nombres = 'Salome', apellidos = 'Pinilla Caviche' WHERE id_personas = 1170 AND nombres = 'SALOME' AND apellidos = 'PINILLA CAVICHE';
-- SALOME IPIA ORDOÃ‘EZ -> Salome Ipia Ordoñez
UPDATE imcreati_datam.personas SET nombres = 'Salome', apellidos = 'Ipia Ordoñez' WHERE id_personas = 1171 AND nombres = 'SALOME' AND apellidos = 'IPIA ORDOÃ‘EZ';
-- SALOME LARRAHONDO PEÃ‘A -> Salome Larrahondo Peña
UPDATE imcreati_datam.personas SET nombres = 'Salome', apellidos = 'Larrahondo Peña' WHERE id_personas = 1173 AND nombres = 'SALOME ' AND apellidos = 'LARRAHONDO PEÃ‘A ';
-- SALOME IBARGUE CAMILO -> Salome Ibargue Camilo
UPDATE imcreati_datam.personas SET nombres = 'Salome', apellidos = 'Ibargue Camilo' WHERE id_personas = 1174 AND nombres = 'SALOME ' AND apellidos = 'IBARGUE CAMILO';
-- SALOME LOSADA BEDOYA -> Salome Losada Bedoya
UPDATE imcreati_datam.personas SET nombres = 'Salome', apellidos = 'Losada Bedoya' WHERE id_personas = 1175 AND nombres = 'SALOME ' AND apellidos = 'LOSADA BEDOYA ';
-- SALOME GUTIERREZ RODRIGUEZ -> Salome Gutierrez Rodriguez
UPDATE imcreati_datam.personas SET nombres = 'Salome', apellidos = 'Gutierrez Rodriguez' WHERE id_personas = 1176 AND nombres = 'SALOME ' AND apellidos = 'GUTIERREZ RODRIGUEZ ';
-- SALOME VELEZ CASTILLO -> Salome Velez Castillo
UPDATE imcreati_datam.personas SET nombres = 'Salome', apellidos = 'Velez Castillo' WHERE id_personas = 1177 AND nombres = 'SALOME ' AND apellidos = 'VELEZ CASTILLO';
-- SAMANTA MUÃ‘OZ OCHOA -> Samanta Muñoz Ochoa
UPDATE imcreati_datam.personas SET nombres = 'Samanta', apellidos = 'Muñoz Ochoa' WHERE id_personas = 1178 AND nombres = 'SAMANTA ' AND apellidos = 'MUÃ‘OZ OCHOA ';
-- SAMANTHA BARBOSA RAMIREZ -> Samantha Barbosa Ramirez
UPDATE imcreati_datam.personas SET nombres = 'Samantha', apellidos = 'Barbosa Ramirez' WHERE id_personas = 1179 AND nombres = 'SAMANTHA ' AND apellidos = 'BARBOSA RAMIREZ';
-- SAMARA MONTERO MINA -> Samara Montero Mina
UPDATE imcreati_datam.personas SET nombres = 'Samara', apellidos = 'Montero Mina' WHERE id_personas = 1180 AND nombres = 'SAMARA' AND apellidos = 'MONTERO MINA';
-- SAMARA PAZ CASTRO -> Samara Paz Castro
UPDATE imcreati_datam.personas SET nombres = 'Samara', apellidos = 'Paz Castro' WHERE id_personas = 1181 AND nombres = 'SAMARA' AND apellidos = 'PAZ CASTRO';
-- SAMARA IPIA ORDOÑEZ -> Samara Ipia Ordoñez
UPDATE imcreati_datam.personas SET nombres = 'Samara', apellidos = 'Ipia Ordoñez' WHERE id_personas = 1182 AND nombres = 'SAMARA' AND apellidos = 'IPIA ORDOÑEZ';
-- SAMAY VIAFARA OSORIO -> Samay Viafara Osorio
UPDATE imcreati_datam.personas SET nombres = 'Samay', apellidos = 'Viafara Osorio' WHERE id_personas = 1183 AND nombres = 'SAMAY' AND apellidos = 'VIAFARA OSORIO';
-- SAMEL DAVID PERDOMO VISCUE -> Samel David Perdomo Viscue
UPDATE imcreati_datam.personas SET nombres = 'Samel David', apellidos = 'Perdomo Viscue' WHERE id_personas = 1184 AND nombres = 'SAMEL DAVID ' AND apellidos = 'PERDOMO VISCUE ';
-- SAMUEL Palacio Molina -> Samuel Palacio Molina
UPDATE imcreati_datam.personas SET nombres = 'Samuel', apellidos = 'Palacio Molina' WHERE id_personas = 1197 AND nombres = 'SAMUEL' AND apellidos = 'Palacio Molina';
-- SAMUEL Astaiza Gonzales -> Samuel Astaiza Gonzales
UPDATE imcreati_datam.personas SET nombres = 'Samuel', apellidos = 'Astaiza Gonzales' WHERE id_personas = 1198 AND nombres = 'SAMUEL' AND apellidos = ' Astaiza Gonzales';
-- SAMUEL RIOS BALANTA -> Samuel Rios Balanta
UPDATE imcreati_datam.personas SET nombres = 'Samuel', apellidos = 'Rios Balanta' WHERE id_personas = 1186 AND nombres = 'SAMUEL' AND apellidos = 'RIOS BALANTA';
-- SAMUEL SIMBAQUEVA ESCOBAR -> Samuel Simbaqueva Escobar
UPDATE imcreati_datam.personas SET nombres = 'Samuel', apellidos = 'Simbaqueva Escobar' WHERE id_personas = 1190 AND nombres = 'SAMUEL' AND apellidos = 'SIMBAQUEVA ESCOBAR';
-- SAMUEL DUARTE ANDRADE -> Samuel Duarte Andrade
UPDATE imcreati_datam.personas SET nombres = 'Samuel', apellidos = 'Duarte Andrade' WHERE id_personas = 1199 AND nombres = 'SAMUEL' AND apellidos = 'DUARTE ANDRADE';
-- SAMUEL ARARAT POLINDARA -> Samuel Ararat Polindara
UPDATE imcreati_datam.personas SET nombres = 'Samuel', apellidos = 'Ararat Polindara' WHERE id_personas = 1200 AND nombres = 'SAMUEL' AND apellidos = 'ARARAT POLINDARA ';
-- SAMUEL PULGARIN GUTIERREZ -> Samuel Pulgarin Gutierrez
UPDATE imcreati_datam.personas SET nombres = 'Samuel', apellidos = 'Pulgarin Gutierrez' WHERE id_personas = 1185 AND nombres = 'SAMUEL' AND apellidos = 'PULGARIN GUTIERREZ';
-- SAMUEL QUIÃ‘ONEZ VELEZ -> Samuel Quiñonez Velez
UPDATE imcreati_datam.personas SET nombres = 'Samuel', apellidos = 'Quiñonez Velez' WHERE id_personas = 1187 AND nombres = 'SAMUEL' AND apellidos = 'QUIÃ‘ONEZ VELEZ';
-- SAMUEL DAZA HERRERA -> Samuel Daza Herrera
UPDATE imcreati_datam.personas SET nombres = 'Samuel', apellidos = 'Daza Herrera' WHERE id_personas = 1188 AND nombres = 'SAMUEL' AND apellidos = 'DAZA HERRERA';
-- SAMUEL HERNANDEZ CAMPO -> Samuel Hernandez Campo
UPDATE imcreati_datam.personas SET nombres = 'Samuel', apellidos = 'Hernandez Campo' WHERE id_personas = 1189 AND nombres = 'SAMUEL' AND apellidos = 'HERNANDEZ CAMPO';
-- SAMUEL SOLARTE REVELO -> Samuel Solarte Revelo
UPDATE imcreati_datam.personas SET nombres = 'Samuel', apellidos = 'Solarte Revelo' WHERE id_personas = 1191 AND nombres = 'SAMUEL' AND apellidos = 'SOLARTE REVELO';
-- SAMUEL DELGADO MACIAS -> Samuel Delgado Macias
UPDATE imcreati_datam.personas SET nombres = 'Samuel', apellidos = 'Delgado Macias' WHERE id_personas = 1192 AND nombres = 'SAMUEL' AND apellidos = 'DELGADO MACIAS';
-- SAMUEL DELGADO MASIAS -> Samuel Delgado Masias
UPDATE imcreati_datam.personas SET nombres = 'Samuel', apellidos = 'Delgado Masias' WHERE id_personas = 1193 AND nombres = 'SAMUEL' AND apellidos = 'DELGADO MASIAS';
-- SAMUEL VELAZCO ALVAREZ -> Samuel Velazco Alvarez
UPDATE imcreati_datam.personas SET nombres = 'Samuel', apellidos = 'Velazco Alvarez' WHERE id_personas = 1194 AND nombres = 'SAMUEL' AND apellidos = 'VELAZCO ALVAREZ';
-- SAMUEL NIETO MANTILLA -> Samuel Nieto Mantilla
UPDATE imcreati_datam.personas SET nombres = 'Samuel', apellidos = 'Nieto Mantilla' WHERE id_personas = 1195 AND nombres = 'SAMUEL' AND apellidos = 'NIETO MANTILLA';
-- SAMUEL MEJIA HERNANDEZ -> Samuel Mejia Hernandez
UPDATE imcreati_datam.personas SET nombres = 'Samuel', apellidos = 'Mejia Hernandez' WHERE id_personas = 1196 AND nombres = 'SAMUEL' AND apellidos = 'MEJIA HERNANDEZ';
-- SAMUEL RENGIFO CASTILLO -> Samuel Rengifo Castillo
UPDATE imcreati_datam.personas SET nombres = 'Samuel', apellidos = 'Rengifo Castillo' WHERE id_personas = 1201 AND nombres = 'SAMUEL' AND apellidos = 'RENGIFO CASTILLO';
-- SAMUEL GARCIA CHACON -> Samuel Garcia Chacon
UPDATE imcreati_datam.personas SET nombres = 'Samuel', apellidos = 'Garcia Chacon' WHERE id_personas = 1202 AND nombres = 'SAMUEL' AND apellidos = 'GARCIA CHACON';
-- SAMUEL GABALAN O. -> Samuel Gabalan O.
UPDATE imcreati_datam.personas SET nombres = 'Samuel', apellidos = 'Gabalan O.' WHERE id_personas = 1203 AND nombres = 'SAMUEL' AND apellidos = 'GABALAN O.';
-- SAMUEL villano lopez -> Samuel Villano Lopez
UPDATE imcreati_datam.personas SET nombres = 'Samuel', apellidos = 'Villano Lopez' WHERE id_personas = 1205 AND nombres = 'SAMUEL ' AND apellidos = 'villano lopez ';
-- SAMUEL QUIÃ‘ONES VELEZ -> Samuel Quiñones Velez
UPDATE imcreati_datam.personas SET nombres = 'Samuel', apellidos = 'Quiñones Velez' WHERE id_personas = 1204 AND nombres = 'SAMUEL ' AND apellidos = 'QUIÃ‘ONES VELEZ';
-- SAMUEL LOPEZ VILLANO -> Samuel Lopez Villano
UPDATE imcreati_datam.personas SET nombres = 'Samuel', apellidos = 'Lopez Villano' WHERE id_personas = 1206 AND nombres = 'SAMUEL ' AND apellidos = 'LOPEZ VILLANO';
-- SAMUEL UZURIAGA MEZU -> Samuel Uzuriaga Mezu
UPDATE imcreati_datam.personas SET nombres = 'Samuel', apellidos = 'Uzuriaga Mezu' WHERE id_personas = 1207 AND nombres = 'SAMUEL ' AND apellidos = 'UZURIAGA MEZU';
-- SAMUEL CARABALI SALAZAR -> Samuel Carabali Salazar
UPDATE imcreati_datam.personas SET nombres = 'Samuel', apellidos = 'Carabali Salazar' WHERE id_personas = 1208 AND nombres = 'SAMUEL ' AND apellidos = 'CARABALI SALAZAR';
-- SAMUEL ALEJANDRO Romero Blanco -> Samuel Alejandro Romero Blanco
UPDATE imcreati_datam.personas SET nombres = 'Samuel Alejandro', apellidos = 'Romero Blanco' WHERE id_personas = 1209 AND nombres = 'SAMUEL ALEJANDRO' AND apellidos = 'Romero Blanco';
-- SAMUEL ANDRES GALINDO MINA -> Samuel Andres Galindo Mina
UPDATE imcreati_datam.personas SET nombres = 'Samuel Andres', apellidos = 'Galindo Mina' WHERE id_personas = 1210 AND nombres = 'SAMUEL ANDRES' AND apellidos = 'GALINDO MINA';
-- SAMUEL ANDRES HUETIO SALAZAR -> Samuel Andres Huetio Salazar
UPDATE imcreati_datam.personas SET nombres = 'Samuel Andres', apellidos = 'Huetio Salazar' WHERE id_personas = 1211 AND nombres = 'SAMUEL ANDRES ' AND apellidos = 'HUETIO SALAZAR ';
-- SAMUEL DAVID ARTUNDUAGA AZOS -> Samuel David Artunduaga Azos
UPDATE imcreati_datam.personas SET nombres = 'Samuel David', apellidos = 'Artunduaga Azos' WHERE id_personas = 1212 AND nombres = 'SAMUEL DAVID' AND apellidos = 'ARTUNDUAGA AZOS';
-- SAMUEL DAVID VASQUEZ DIAZ -> Samuel David Vasquez Diaz
UPDATE imcreati_datam.personas SET nombres = 'Samuel David', apellidos = 'Vasquez Diaz' WHERE id_personas = 1213 AND nombres = 'SAMUEL DAVID' AND apellidos = 'VASQUEZ DIAZ';
-- SAMUEL DAVID ZABALA ARTEAGA -> Samuel David Zabala Arteaga
UPDATE imcreati_datam.personas SET nombres = 'Samuel David', apellidos = 'Zabala Arteaga' WHERE id_personas = 1214 AND nombres = 'SAMUEL DAVID ' AND apellidos = 'ZABALA ARTEAGA';
-- SAMUEL DAVID VALENCIA AMU -> Samuel David Valencia Amu
UPDATE imcreati_datam.personas SET nombres = 'Samuel David', apellidos = 'Valencia Amu' WHERE id_personas = 1215 AND nombres = 'SAMUEL DAVID ' AND apellidos = 'VALENCIA AMU ';
-- SAMUEL FELIPE DUEÃ‘AS MONTERO -> Samuel Felipe Dueñas Montero
UPDATE imcreati_datam.personas SET nombres = 'Samuel Felipe', apellidos = 'Dueñas Montero' WHERE id_personas = 1216 AND nombres = 'SAMUEL FELIPE' AND apellidos = 'DUEÃ‘AS MONTERO';
-- SAMUEL MATHIAS ORTIZ SUAREZ -> Samuel Mathias Ortiz Suarez
UPDATE imcreati_datam.personas SET nombres = 'Samuel Mathias', apellidos = 'Ortiz Suarez' WHERE id_personas = 1217 AND nombres = 'SAMUEL MATHIAS' AND apellidos = 'ORTIZ SUAREZ';
-- SANCHEZ JHONY ANDRES -> Sanchez Jhony Andres
UPDATE imcreati_datam.personas SET nombres = 'Sanchez', apellidos = 'Jhony Andres' WHERE id_personas = 1218 AND nombres = 'SANCHEZ' AND apellidos = 'JHONY ANDRES';
-- SANDRA G. VASQUEZ -> Sandra G. Vasquez
UPDATE imcreati_datam.personas SET nombres = 'Sandra G.', apellidos = 'Vasquez' WHERE id_personas = 1219 AND nombres = 'SANDRA G.' AND apellidos = 'VASQUEZ';
-- SANDRA M. RIASCOS -> Sandra M. Riascos
UPDATE imcreati_datam.personas SET nombres = 'Sandra M.', apellidos = 'Riascos' WHERE id_personas = 1220 AND nombres = 'SANDRA M.' AND apellidos = 'RIASCOS';
-- SANTIAGO MESA MEZU -> Santiago Mesa Mezu
UPDATE imcreati_datam.personas SET nombres = 'Santiago', apellidos = 'Mesa Mezu' WHERE id_personas = 1237 AND nombres = 'SANTIAGO' AND apellidos = 'MESA MEZU';
-- SANTIAGO PEÑA CANAL -> Santiago Peña Canal
UPDATE imcreati_datam.personas SET nombres = 'Santiago', apellidos = 'Peña Canal' WHERE id_personas = 1231 AND nombres = 'SANTIAGO' AND apellidos = 'PEÑA CANAL';
-- SANTIAGO CUELLAR LARGO -> Santiago Cuellar Largo
UPDATE imcreati_datam.personas SET nombres = 'Santiago', apellidos = 'Cuellar Largo' WHERE id_personas = 1221 AND nombres = 'SANTIAGO' AND apellidos = 'CUELLAR LARGO';
-- SANTIAGO TOBAR QUIGUANAS -> Santiago Tobar Quiguanas
UPDATE imcreati_datam.personas SET nombres = 'Santiago', apellidos = 'Tobar Quiguanas' WHERE id_personas = 1227 AND nombres = 'SANTIAGO' AND apellidos = 'TOBAR QUIGUANAS';
-- SANTIAGO MOLINA CEBALLOS -> Santiago Molina Ceballos
UPDATE imcreati_datam.personas SET nombres = 'Santiago', apellidos = 'Molina Ceballos' WHERE id_personas = 1230 AND nombres = 'SANTIAGO' AND apellidos = 'MOLINA CEBALLOS';
-- SANTIAGO HERMAN ORTIZ -> Santiago Herman Ortiz
UPDATE imcreati_datam.personas SET nombres = 'Santiago', apellidos = 'Herman Ortiz' WHERE id_personas = 1232 AND nombres = 'SANTIAGO' AND apellidos = 'HERMAN ORTIZ';
-- SANTIAGO SERNA ESCOBAR -> Santiago Serna Escobar
UPDATE imcreati_datam.personas SET nombres = 'Santiago', apellidos = 'Serna Escobar' WHERE id_personas = 1233 AND nombres = 'SANTIAGO' AND apellidos = 'SERNA ESCOBAR';
-- SANTIAGO MOSQUERA ZUÃ‘IGA -> Santiago Mosquera Zuñiga
UPDATE imcreati_datam.personas SET nombres = 'Santiago', apellidos = 'Mosquera Zuñiga' WHERE id_personas = 1234 AND nombres = 'SANTIAGO' AND apellidos = 'MOSQUERA ZUÃ‘IGA';
-- SANTIAGO MULATO ULCUE -> Santiago Mulato Ulcue
UPDATE imcreati_datam.personas SET nombres = 'Santiago', apellidos = 'Mulato Ulcue' WHERE id_personas = 1235 AND nombres = 'SANTIAGO' AND apellidos = 'MULATO ULCUE';
-- SANTIAGO MEZU MESA -> Santiago Mezu Mesa
UPDATE imcreati_datam.personas SET nombres = 'Santiago', apellidos = 'Mezu Mesa' WHERE id_personas = 1236 AND nombres = 'SANTIAGO' AND apellidos = 'MEZU MESA';
-- SANTIAGO CORAL GOMEZ -> Santiago Coral Gomez
UPDATE imcreati_datam.personas SET nombres = 'Santiago', apellidos = 'Coral Gomez' WHERE id_personas = 1222 AND nombres = 'SANTIAGO' AND apellidos = 'CORAL GOMEZ';
-- SANTIAGO VALERO TOMBE -> Santiago Valero Tombe
UPDATE imcreati_datam.personas SET nombres = 'Santiago', apellidos = 'Valero Tombe' WHERE id_personas = 1223 AND nombres = 'SANTIAGO' AND apellidos = 'VALERO TOMBE';
-- SANTIAGO ORDOÑEZ CASTILLO -> Santiago Ordoñez Castillo
UPDATE imcreati_datam.personas SET nombres = 'Santiago', apellidos = 'Ordoñez Castillo' WHERE id_personas = 1224 AND nombres = 'SANTIAGO' AND apellidos = 'ORDOÑEZ CASTILLO';
-- SANTIAGO POSSO LARRAHONDO -> Santiago Posso Larrahondo
UPDATE imcreati_datam.personas SET nombres = 'Santiago', apellidos = 'Posso Larrahondo' WHERE id_personas = 1225 AND nombres = 'SANTIAGO' AND apellidos = 'POSSO LARRAHONDO';
-- SANTIAGO FIGUEROA PALACIOS -> Santiago Figueroa Palacios
UPDATE imcreati_datam.personas SET nombres = 'Santiago', apellidos = 'Figueroa Palacios' WHERE id_personas = 1226 AND nombres = 'SANTIAGO' AND apellidos = 'FIGUEROA PALACIOS';
-- SANTIAGO MERA BALLESTEROS -> Santiago Mera Ballesteros
UPDATE imcreati_datam.personas SET nombres = 'Santiago', apellidos = 'Mera Ballesteros' WHERE id_personas = 1228 AND nombres = 'SANTIAGO' AND apellidos = 'MERA BALLESTEROS';
-- SANTIAGO VIVAS GAMBOA -> Santiago Vivas Gamboa
UPDATE imcreati_datam.personas SET nombres = 'Santiago', apellidos = 'Vivas Gamboa' WHERE id_personas = 1229 AND nombres = 'SANTIAGO' AND apellidos = 'VIVAS GAMBOA';
-- SANTIAGO BALANTA SANDOVAL -> Santiago Balanta Sandoval
UPDATE imcreati_datam.personas SET nombres = 'Santiago', apellidos = 'Balanta Sandoval' WHERE id_personas = 1238 AND nombres = 'SANTIAGO' AND apellidos = 'BALANTA SANDOVAL';
-- SANTIAGO HERNANDEZ VELAZCO -> Santiago Hernandez Velazco
UPDATE imcreati_datam.personas SET nombres = 'Santiago', apellidos = 'Hernandez Velazco' WHERE id_personas = 1239 AND nombres = 'SANTIAGO' AND apellidos = 'HERNANDEZ VELAZCO';
-- SANTIAGO UZURIAGA MEZU -> Santiago Uzuriaga Mezu
UPDATE imcreati_datam.personas SET nombres = 'Santiago', apellidos = 'Uzuriaga Mezu' WHERE id_personas = 1240 AND nombres = 'SANTIAGO' AND apellidos = 'UZURIAGA MEZU';
-- SANTIAGO MORENO PALACIOS -> Santiago Moreno Palacios
UPDATE imcreati_datam.personas SET nombres = 'Santiago', apellidos = 'Moreno Palacios' WHERE id_personas = 1241 AND nombres = 'SANTIAGO' AND apellidos = 'MORENO PALACIOS';
-- SANTIAGO SICHEL DORADO -> Santiago Sichel Dorado
UPDATE imcreati_datam.personas SET nombres = 'Santiago', apellidos = 'Sichel Dorado' WHERE id_personas = 1242 AND nombres = 'SANTIAGO' AND apellidos = 'SICHEL DORADO';
-- SANTIAGO RAMIREZ VALENCIA -> Santiago Ramirez Valencia
UPDATE imcreati_datam.personas SET nombres = 'Santiago', apellidos = 'Ramirez Valencia' WHERE id_personas = 1243 AND nombres = 'SANTIAGO' AND apellidos = 'RAMIREZ VALENCIA ';
-- SANTIAGO SOTELO VALENCIA -> Santiago Sotelo Valencia
UPDATE imcreati_datam.personas SET nombres = 'Santiago', apellidos = 'Sotelo Valencia' WHERE id_personas = 1244 AND nombres = 'SANTIAGO ' AND apellidos = 'SOTELO VALENCIA ';
-- SANTIAGO SARRIA LARRAHONDO -> Santiago Sarria Larrahondo
UPDATE imcreati_datam.personas SET nombres = 'Santiago', apellidos = 'Sarria Larrahondo' WHERE id_personas = 1245 AND nombres = 'SANTIAGO ' AND apellidos = 'SARRIA LARRAHONDO';
-- SANTIAGO ZAMBRANO FLOREZ -> Santiago Zambrano Florez
UPDATE imcreati_datam.personas SET nombres = 'Santiago', apellidos = 'Zambrano Florez' WHERE id_personas = 1246 AND nombres = 'SANTIAGO ' AND apellidos = 'ZAMBRANO FLOREZ';
-- SANTIAGO A. BERNAL VERGARA -> Santiago A. Bernal Vergara
UPDATE imcreati_datam.personas SET nombres = 'Santiago A.', apellidos = 'Bernal Vergara' WHERE id_personas = 1247 AND nombres = 'SANTIAGO A.' AND apellidos = 'BERNAL VERGARA';
-- SANTIAGO ALEXANDER ORTIZ  VANEGAS -> Santiago Alexander Ortiz Vanegas
UPDATE imcreati_datam.personas SET nombres = 'Santiago Alexander', apellidos = 'Ortiz Vanegas' WHERE id_personas = 1248 AND nombres = 'SANTIAGO ALEXANDER' AND apellidos = 'ORTIZ  VANEGAS';
-- SANTIAGO ALEXANDER ORTIZ VANEGAS -> Santiago Alexander Ortiz Vanegas
UPDATE imcreati_datam.personas SET nombres = 'Santiago Alexander', apellidos = 'Ortiz Vanegas' WHERE id_personas = 1249 AND nombres = 'SANTIAGO ALEXANDER ' AND apellidos = 'ORTIZ VANEGAS';
-- SARA GONZALES SANCLEMENTE -> Sara Gonzales Sanclemente
UPDATE imcreati_datam.personas SET nombres = 'Sara', apellidos = 'Gonzales Sanclemente' WHERE id_personas = 1251 AND nombres = 'SARA' AND apellidos = 'GONZALES SANCLEMENTE';
-- SARA HEWITT ZAPATA -> Sara Hewitt Zapata
UPDATE imcreati_datam.personas SET nombres = 'Sara', apellidos = 'Hewitt Zapata' WHERE id_personas = 1252 AND nombres = 'SARA' AND apellidos = 'HEWITT ZAPATA';
-- SARA LOAIZA GARCIA -> Sara Loaiza Garcia
UPDATE imcreati_datam.personas SET nombres = 'Sara', apellidos = 'Loaiza Garcia' WHERE id_personas = 1250 AND nombres = 'SARA' AND apellidos = 'LOAIZA GARCIA';
-- SARA ERAZO ENRRIQUE -> Sara Erazo Enrrique
UPDATE imcreati_datam.personas SET nombres = 'Sara', apellidos = 'Erazo Enrrique' WHERE id_personas = 1253 AND nombres = 'SARA ' AND apellidos = 'ERAZO ENRRIQUE ';
-- SARA ALEXANDRA CARABALI MONTOYA -> Sara Alexandra Carabali Montoya
UPDATE imcreati_datam.personas SET nombres = 'Sara Alexandra', apellidos = 'Carabali Montoya' WHERE id_personas = 1254 AND nombres = 'SARA ALEXANDRA' AND apellidos = 'CARABALI MONTOYA';
-- SARA EMELY ROMERO RODRIGUEZ -> Sara Emely Romero Rodriguez
UPDATE imcreati_datam.personas SET nombres = 'Sara Emely', apellidos = 'Romero Rodriguez' WHERE id_personas = 1255 AND nombres = 'SARA EMELY' AND apellidos = 'ROMERO RODRIGUEZ';
-- SARA EMELY Romero Rodiguez -> Sara Emely Romero Rodiguez
UPDATE imcreati_datam.personas SET nombres = 'Sara Emely', apellidos = 'Romero Rodiguez' WHERE id_personas = 1256 AND nombres = 'SARA EMELY ' AND apellidos = 'Romero Rodiguez ';
-- SARA GISELLE Escalante Garcia -> Sara Giselle Escalante Garcia
UPDATE imcreati_datam.personas SET nombres = 'Sara Giselle', apellidos = 'Escalante Garcia' WHERE id_personas = 1257 AND nombres = 'SARA GISELLE' AND apellidos = 'Escalante Garcia';
-- SARA ISABELLA REALPE CERON -> Sara Isabella Realpe Ceron
UPDATE imcreati_datam.personas SET nombres = 'Sara Isabella', apellidos = 'Realpe Ceron' WHERE id_personas = 1258 AND nombres = 'SARA ISABELLA' AND apellidos = 'REALPE CERON';
-- SARA ISABELLA MEDINA MARULANDA -> Sara Isabella Medina Marulanda
UPDATE imcreati_datam.personas SET nombres = 'Sara Isabella', apellidos = 'Medina Marulanda' WHERE id_personas = 1259 AND nombres = 'SARA ISABELLA ' AND apellidos = 'MEDINA MARULANDA ';
-- SARA JULIET ORDOÑEZ RAMOS -> Sara Juliet Ordoñez Ramos
UPDATE imcreati_datam.personas SET nombres = 'Sara Juliet', apellidos = 'Ordoñez Ramos' WHERE id_personas = 1260 AND nombres = 'SARA JULIET' AND apellidos = 'ORDOÑEZ RAMOS';
-- SARA LUCIA PORRAS BARBOSA -> Sara Lucia Porras Barbosa
UPDATE imcreati_datam.personas SET nombres = 'Sara Lucia', apellidos = 'Porras Barbosa' WHERE id_personas = 1261 AND nombres = 'SARA LUCIA' AND apellidos = 'PORRAS BARBOSA';
-- SARA LUCIA GOMEZ REBOLLEDO -> Sara Lucia Gomez Rebolledo
UPDATE imcreati_datam.personas SET nombres = 'Sara Lucia', apellidos = 'Gomez Rebolledo' WHERE id_personas = 1262 AND nombres = 'SARA LUCIA' AND apellidos = 'GOMEZ REBOLLEDO';
-- SARA MAITE RODRIGUEZ GONZALEZ -> Sara Maite Rodriguez Gonzalez
UPDATE imcreati_datam.personas SET nombres = 'Sara Maite', apellidos = 'Rodriguez Gonzalez' WHERE id_personas = 1263 AND nombres = 'SARA MAITE' AND apellidos = 'RODRIGUEZ GONZALEZ';
-- SARA NICOLE RIVERA CICLOS -> Sara Nicole Rivera Ciclos
UPDATE imcreati_datam.personas SET nombres = 'Sara Nicole', apellidos = 'Rivera Ciclos' WHERE id_personas = 1264 AND nombres = 'SARA NICOLE' AND apellidos = 'RIVERA CICLOS';
-- SARA NICOLE ERAZO ENRIQUEZ -> Sara Nicole Erazo Enriquez
UPDATE imcreati_datam.personas SET nombres = 'Sara Nicole', apellidos = 'Erazo Enriquez' WHERE id_personas = 1265 AND nombres = 'SARA NICOLE' AND apellidos = 'ERAZO ENRIQUEZ';
-- SARA NICOLL REYES RIASCOS -> Sara Nicoll Reyes Riascos
UPDATE imcreati_datam.personas SET nombres = 'Sara Nicoll', apellidos = 'Reyes Riascos' WHERE id_personas = 1266 AND nombres = 'SARA NICOLL' AND apellidos = 'REYES RIASCOS';
-- SARA SOFIA CARABALI CASTILLA -> Sara Sofia Carabali Castilla
UPDATE imcreati_datam.personas SET nombres = 'Sara Sofia', apellidos = 'Carabali Castilla' WHERE id_personas = 1269 AND nombres = 'SARA SOFIA' AND apellidos = 'CARABALI CASTILLA';
-- SARA SOFIA RAMOS CANTOÑI -> Sara Sofia Ramos Cantoñi
UPDATE imcreati_datam.personas SET nombres = 'Sara Sofia', apellidos = 'Ramos Cantoñi' WHERE id_personas = 1267 AND nombres = 'SARA SOFIA' AND apellidos = 'RAMOS CANTOÑI';
-- SARA SOFIA LOPEZ YUCO -> Sara Sofia Lopez Yuco
UPDATE imcreati_datam.personas SET nombres = 'Sara Sofia', apellidos = 'Lopez Yuco' WHERE id_personas = 1268 AND nombres = 'SARA SOFIA' AND apellidos = 'LOPEZ YUCO';
-- SARA SOFIA VASQUEZ CHAMORRO -> Sara Sofia Vasquez Chamorro
UPDATE imcreati_datam.personas SET nombres = 'Sara Sofia', apellidos = 'Vasquez Chamorro' WHERE id_personas = 1270 AND nombres = 'SARA SOFIA' AND apellidos = 'VASQUEZ CHAMORRO';
-- SARA SOFIA LARA -> Sara Sofia Lara
UPDATE imcreati_datam.personas SET nombres = 'Sara Sofia', apellidos = 'Lara' WHERE id_personas = 1271 AND nombres = 'SARA SOFIA ' AND apellidos = 'LARA ';
-- SARA V. CANO SOLARTE -> Sara V. Cano Solarte
UPDATE imcreati_datam.personas SET nombres = 'Sara V.', apellidos = 'Cano Solarte' WHERE id_personas = 1272 AND nombres = 'SARA V. ' AND apellidos = 'CANO SOLARTE';
-- SARA VALENTINA RENGIFO MUÑOZ -> Sara Valentina Rengifo Muñoz
UPDATE imcreati_datam.personas SET nombres = 'Sara Valentina', apellidos = 'Rengifo Muñoz' WHERE id_personas = 1275 AND nombres = 'SARA VALENTINA' AND apellidos = 'RENGIFO MUÑOZ';
-- SARA VALENTINA Rengifo -> Sara Valentina Rengifo
UPDATE imcreati_datam.personas SET nombres = 'Sara Valentina', apellidos = 'Rengifo' WHERE id_personas = 1274 AND nombres = 'SARA VALENTINA' AND apellidos = 'Rengifo';
-- SARA VALENTINA GRUESO HURTADO -> Sara Valentina Grueso Hurtado
UPDATE imcreati_datam.personas SET nombres = 'Sara Valentina', apellidos = 'Grueso Hurtado' WHERE id_personas = 1276 AND nombres = 'SARA VALENTINA' AND apellidos = 'GRUESO HURTADO';
-- SARA VALENTINA GUAZA BALANTA -> Sara Valentina Guaza Balanta
UPDATE imcreati_datam.personas SET nombres = 'Sara Valentina', apellidos = 'Guaza Balanta' WHERE id_personas = 1273 AND nombres = 'SARA VALENTINA' AND apellidos = 'GUAZA BALANTA';
-- SARA VALENTINA NAZARIT FERNANDEZ -> Sara Valentina Nazarit Fernandez
UPDATE imcreati_datam.personas SET nombres = 'Sara Valentina', apellidos = 'Nazarit Fernandez' WHERE id_personas = 1277 AND nombres = 'SARA VALENTINA' AND apellidos = 'NAZARIT FERNANDEZ';
-- SARA VALENTINA GUERRERO MARTINEZ -> Sara Valentina Guerrero Martinez
UPDATE imcreati_datam.personas SET nombres = 'Sara Valentina', apellidos = 'Guerrero Martinez' WHERE id_personas = 1278 AND nombres = 'SARA VALENTINA ' AND apellidos = 'GUERRERO MARTINEZ';
-- SARA VANESSA SANCHEZ TAQUINAS -> Sara Vanessa Sanchez Taquinas
UPDATE imcreati_datam.personas SET nombres = 'Sara Vanessa', apellidos = 'Sanchez Taquinas' WHERE id_personas = 1279 AND nombres = 'SARA VANESSA ' AND apellidos = 'SANCHEZ TAQUINAS';
-- SARAH Cordoba Hernandez -> Sarah Cordoba Hernandez
UPDATE imcreati_datam.personas SET nombres = 'Sarah', apellidos = 'Cordoba Hernandez' WHERE id_personas = 1280 AND nombres = 'SARAH' AND apellidos = 'Cordoba Hernandez ';
-- SARAH IBARGUE CAMILO -> Sarah Ibargue Camilo
UPDATE imcreati_datam.personas SET nombres = 'Sarah', apellidos = 'Ibargue Camilo' WHERE id_personas = 1281 AND nombres = 'SARAH ' AND apellidos = 'IBARGUE CAMILO';
-- SARAH JESSEBETH CORDOBA H. -> Sarah Jessebeth Cordoba H.
UPDATE imcreati_datam.personas SET nombres = 'Sarah Jessebeth', apellidos = 'Cordoba H.' WHERE id_personas = 1282 AND nombres = 'SARAH JESSEBETH' AND apellidos = 'CORDOBA H.';
-- SARAH VALERIA CASTRILLON DIAZ -> Sarah Valeria Castrillon Diaz
UPDATE imcreati_datam.personas SET nombres = 'Sarah Valeria', apellidos = 'Castrillon Diaz' WHERE id_personas = 1283 AND nombres = 'SARAH VALERIA' AND apellidos = 'CASTRILLON DIAZ';
-- SARAHY SOFIA Campo Zapata -> Sarahy Sofia Campo Zapata
UPDATE imcreati_datam.personas SET nombres = 'Sarahy Sofia', apellidos = 'Campo Zapata' WHERE id_personas = 1284 AND nombres = 'SARAHY SOFIA' AND apellidos = 'Campo Zapata';
-- SARAY BEDOYA GARCIA -> Saray Bedoya Garcia
UPDATE imcreati_datam.personas SET nombres = 'Saray', apellidos = 'Bedoya Garcia' WHERE id_personas = 1285 AND nombres = 'SARAY' AND apellidos = 'BEDOYA GARCIA';
-- SARITH VALERIA DIAZ FLORES -> Sarith Valeria Diaz Flores
UPDATE imcreati_datam.personas SET nombres = 'Sarith Valeria', apellidos = 'Diaz Flores' WHERE id_personas = 1286 AND nombres = 'SARITH VALERIA' AND apellidos = 'DIAZ FLORES';
-- SCARLETH SOFIA GARCIA LEDEZMA -> Scarleth Sofia Garcia Ledezma
UPDATE imcreati_datam.personas SET nombres = 'Scarleth Sofia', apellidos = 'Garcia Ledezma' WHERE id_personas = 1287 AND nombres = 'SCARLETH SOFIA ' AND apellidos = 'GARCIA LEDEZMA ';
-- SEAN PAUL PAZ MEZA -> Sean Paul Paz Meza
UPDATE imcreati_datam.personas SET nombres = 'Sean Paul', apellidos = 'Paz Meza' WHERE id_personas = 1288 AND nombres = 'SEAN PAUL' AND apellidos = 'PAZ MEZA';
-- SEBASTIAN ROJAS BETANCOURT -> Sebastian Rojas Betancourt
UPDATE imcreati_datam.personas SET nombres = 'Sebastian', apellidos = 'Rojas Betancourt' WHERE id_personas = 1289 AND nombres = 'SEBASTIAN' AND apellidos = 'ROJAS BETANCOURT';
-- SEBASTIAN TALAGA GUEVARA -> Sebastian Talaga Guevara
UPDATE imcreati_datam.personas SET nombres = 'Sebastian', apellidos = 'Talaga Guevara' WHERE id_personas = 1292 AND nombres = 'SEBASTIAN' AND apellidos = 'TALAGA GUEVARA';
-- SEBASTIAN FLOREZ ROJO -> Sebastian Florez Rojo
UPDATE imcreati_datam.personas SET nombres = 'Sebastian', apellidos = 'Florez Rojo' WHERE id_personas = 1291 AND nombres = 'SEBASTIAN' AND apellidos = 'FLOREZ ROJO';
-- SEBASTIAN FIGUEROA PALACIOS -> Sebastian Figueroa Palacios
UPDATE imcreati_datam.personas SET nombres = 'Sebastian', apellidos = 'Figueroa Palacios' WHERE id_personas = 1290 AND nombres = 'SEBASTIAN' AND apellidos = 'FIGUEROA PALACIOS';
-- SEBASTIAN LASSO GUZMAN -> Sebastian Lasso Guzman
UPDATE imcreati_datam.personas SET nombres = 'Sebastian', apellidos = 'Lasso Guzman' WHERE id_personas = 1293 AND nombres = 'SEBASTIAN ' AND apellidos = 'LASSO GUZMAN ';
-- SEBASTIAN SICHEL DORADO -> Sebastian Sichel Dorado
UPDATE imcreati_datam.personas SET nombres = 'Sebastian', apellidos = 'Sichel Dorado' WHERE id_personas = 1294 AND nombres = 'SEBASTIAN ' AND apellidos = 'SICHEL DORADO';
-- SEBASTIAN ANDRES BALANTA CAMAYO -> Sebastian Andres Balanta Camayo
UPDATE imcreati_datam.personas SET nombres = 'Sebastian Andres', apellidos = 'Balanta Camayo' WHERE id_personas = 1295 AND nombres = 'SEBASTIAN ANDRES' AND apellidos = 'BALANTA CAMAYO';
-- SEBASTIAN DAVID CASTILLO RIVAS -> Sebastian David Castillo Rivas
UPDATE imcreati_datam.personas SET nombres = 'Sebastian David', apellidos = 'Castillo Rivas' WHERE id_personas = 1296 AND nombres = 'SEBASTIAN DAVID' AND apellidos = 'CASTILLO RIVAS';
-- SEGIO ALEJANDRO BRIÑEZ BAUTISTA -> Segio Alejandro Briñez Bautista
UPDATE imcreati_datam.personas SET nombres = 'Segio Alejandro', apellidos = 'Briñez Bautista' WHERE id_personas = 1297 AND nombres = 'SEGIO ALEJANDRO' AND apellidos = 'BRIÑEZ BAUTISTA';
-- SERGIO ALEJANDRO BRIÃ‘EZ BAUTISTA -> Sergio Alejandro Briñez Bautista
UPDATE imcreati_datam.personas SET nombres = 'Sergio Alejandro', apellidos = 'Briñez Bautista' WHERE id_personas = 1298 AND nombres = 'SERGIO ALEJANDRO' AND apellidos = 'BRIÃ‘EZ BAUTISTA ';
-- SERGIO ALEJANDRO BRIÃ‘ES BAUTISTA -> Sergio Alejandro Briñes Bautista
UPDATE imcreati_datam.personas SET nombres = 'Sergio Alejandro', apellidos = 'Briñes Bautista' WHERE id_personas = 1299 AND nombres = 'SERGIO ALEJANDRO' AND apellidos = 'BRIÃ‘ES BAUTISTA ';
-- SERGIO ALEJANDRO ROSSO DURANDO -> Sergio Alejandro Rosso Durando
UPDATE imcreati_datam.personas SET nombres = 'Sergio Alejandro', apellidos = 'Rosso Durando' WHERE id_personas = 1300 AND nombres = 'SERGIO ALEJANDRO ' AND apellidos = 'ROSSO DURANDO';
-- SHAIRA SOFIA HEWITT VIVEROS -> Shaira Sofia Hewitt Viveros
UPDATE imcreati_datam.personas SET nombres = 'Shaira Sofia', apellidos = 'Hewitt Viveros' WHERE id_personas = 1301 AND nombres = 'SHAIRA SOFIA' AND apellidos = 'HEWITT VIVEROS';
-- SHAIRA V. ESCALANTE GARCIA -> Shaira V. Escalante Garcia
UPDATE imcreati_datam.personas SET nombres = 'Shaira V.', apellidos = 'Escalante Garcia' WHERE id_personas = 1302 AND nombres = 'SHAIRA V.' AND apellidos = 'ESCALANTE GARCIA';
-- SHAIRA VALENTINA Escalante Garcia -> Shaira Valentina Escalante Garcia
UPDATE imcreati_datam.personas SET nombres = 'Shaira Valentina', apellidos = 'Escalante Garcia' WHERE id_personas = 1303 AND nombres = 'SHAIRA VALENTINA' AND apellidos = 'Escalante Garcia';
-- SHARIK SCARLETT Diaz Diaz -> Sharik Scarlett Diaz Diaz
UPDATE imcreati_datam.personas SET nombres = 'Sharik Scarlett', apellidos = 'Diaz Diaz' WHERE id_personas = 1304 AND nombres = 'SHARIK SCARLETT ' AND apellidos = 'Diaz Diaz';
-- SHAROL THALIANA QUINTERO QUINA -> Sharol Thaliana Quintero Quina
UPDATE imcreati_datam.personas SET nombres = 'Sharol Thaliana', apellidos = 'Quintero Quina' WHERE id_personas = 1305 AND nombres = 'SHAROL THALIANA' AND apellidos = 'QUINTERO QUINA';
-- SHAROLD LAURIDO BUITRON -> Sharold Laurido Buitron
UPDATE imcreati_datam.personas SET nombres = 'Sharold', apellidos = 'Laurido Buitron' WHERE id_personas = 1306 AND nombres = 'SHAROLD' AND apellidos = 'LAURIDO BUITRON';
-- SHAROM ANDREA DIAZ VIVEROS -> Sharom Andrea Diaz Viveros
UPDATE imcreati_datam.personas SET nombres = 'Sharom Andrea', apellidos = 'Diaz Viveros' WHERE id_personas = 1307 AND nombres = 'SHAROM ANDREA' AND apellidos = 'DIAZ VIVEROS';
-- SHARON SARAY DURANGO BUSTOS -> Sharon Saray Durango Bustos
UPDATE imcreati_datam.personas SET nombres = 'Sharon Saray', apellidos = 'Durango Bustos' WHERE id_personas = 1308 AND nombres = 'SHARON SARAY' AND apellidos = 'DURANGO BUSTOS';
-- SHARON VALERIA LAURIDO LUCUMI -> Sharon Valeria Laurido Lucumi
UPDATE imcreati_datam.personas SET nombres = 'Sharon Valeria', apellidos = 'Laurido Lucumi' WHERE id_personas = 1310 AND nombres = 'SHARON VALERIA' AND apellidos = 'LAURIDO LUCUMI';
-- SHARON VALERIA LOURIDO LUCUMI -> Sharon Valeria Lourido Lucumi
UPDATE imcreati_datam.personas SET nombres = 'Sharon Valeria', apellidos = 'Lourido Lucumi' WHERE id_personas = 1309 AND nombres = 'SHARON VALERIA' AND apellidos = 'LOURIDO LUCUMI';
-- SHIRLY XIOMARA FERNANDEZ GRISALES -> Shirly Xiomara Fernandez Grisales
UPDATE imcreati_datam.personas SET nombres = 'Shirly Xiomara', apellidos = 'Fernandez Grisales' WHERE id_personas = 1311 AND nombres = 'SHIRLY XIOMARA' AND apellidos = 'FERNANDEZ GRISALES';
-- SILVIA FERNANDA LOPEZ CASTAÃ‘O -> Silvia Fernanda Lopez Castaño
UPDATE imcreati_datam.personas SET nombres = 'Silvia Fernanda', apellidos = 'Lopez Castaño' WHERE id_personas = 1312 AND nombres = 'SILVIA FERNANDA ' AND apellidos = 'LOPEZ CASTAÃ‘O';
-- SILVIO FERNANDO BRAVO MELO -> Silvio Fernando Bravo Melo
UPDATE imcreati_datam.personas SET nombres = 'Silvio Fernando', apellidos = 'Bravo Melo' WHERE id_personas = 1313 AND nombres = 'SILVIO FERNANDO' AND apellidos = 'BRAVO MELO';
-- SIMEI STEVAN VIDAL GRISALES -> Simei Stevan Vidal Grisales
UPDATE imcreati_datam.personas SET nombres = 'Simei Stevan', apellidos = 'Vidal Grisales' WHERE id_personas = 1314 AND nombres = 'SIMEI STEVAN' AND apellidos = 'VIDAL GRISALES';
-- SIMON OCHOA TRISTANCHO -> Simon Ochoa Tristancho
UPDATE imcreati_datam.personas SET nombres = 'Simon', apellidos = 'Ochoa Tristancho' WHERE id_personas = 1315 AND nombres = 'SIMON ' AND apellidos = 'OCHOA TRISTANCHO';
-- SOLANYI PILLIMUE GUAZAQUILLO -> Solanyi Pillimue Guazaquillo
UPDATE imcreati_datam.personas SET nombres = 'Solanyi', apellidos = 'Pillimue Guazaquillo' WHERE id_personas = 1316 AND nombres = 'SOLANYI' AND apellidos = 'PILLIMUE GUAZAQUILLO';
-- STIVEN RONALDO QUINCHAO PAYAGUAGE -> Stiven Ronaldo Quinchao Payaguage
UPDATE imcreati_datam.personas SET nombres = 'Stiven Ronaldo', apellidos = 'Quinchao Payaguage' WHERE id_personas = 1317 AND nombres = 'STIVEN RONALDO' AND apellidos = 'QUINCHAO PAYAGUAGE';
-- STIVEN YESID GOMEZ ALVEAR -> Stiven Yesid Gomez Alvear
UPDATE imcreati_datam.personas SET nombres = 'Stiven Yesid', apellidos = 'Gomez Alvear' WHERE id_personas = 1318 AND nombres = 'STIVEN YESID ' AND apellidos = 'GOMEZ ALVEAR';
-- TALIANA HERRERA RINCON -> Taliana Herrera Rincon
UPDATE imcreati_datam.personas SET nombres = 'Taliana', apellidos = 'Herrera Rincon' WHERE id_personas = 1319 AND nombres = 'TALIANA' AND apellidos = 'HERRERA RINCON';
-- TALIANA ANDREA SANTACRUZ PAVI -> Taliana Andrea Santacruz Pavi
UPDATE imcreati_datam.personas SET nombres = 'Taliana Andrea', apellidos = 'Santacruz Pavi' WHERE id_personas = 1320 AND nombres = 'TALIANA ANDREA' AND apellidos = 'SANTACRUZ PAVI';
-- TANIA MARCELA MARULANDA -> Tania Marcela Marulanda
UPDATE imcreati_datam.personas SET nombres = 'Tania Marcela', apellidos = 'Marulanda' WHERE id_personas = 1321 AND nombres = 'TANIA MARCELA' AND apellidos = 'MARULANDA';
-- THALIANA HOLGUIN CARDONA -> Thaliana Holguin Cardona
UPDATE imcreati_datam.personas SET nombres = 'Thaliana', apellidos = 'Holguin Cardona' WHERE id_personas = 1322 AND nombres = 'THALIANA ' AND apellidos = 'HOLGUIN CARDONA ';
-- THALIANA ALVEAR ARBOLEDA -> Thaliana Alvear Arboleda
UPDATE imcreati_datam.personas SET nombres = 'Thaliana', apellidos = 'Alvear Arboleda' WHERE id_personas = 1323 AND nombres = 'THALIANA ' AND apellidos = 'ALVEAR ARBOLEDA';
-- THIAGO GARCIA LUCUMI -> Thiago Garcia Lucumi
UPDATE imcreati_datam.personas SET nombres = 'Thiago', apellidos = 'Garcia Lucumi' WHERE id_personas = 1325 AND nombres = 'THIAGO' AND apellidos = 'GARCIA LUCUMI';
-- THIAGO BALANTA QUINTERO -> Thiago Balanta Quintero
UPDATE imcreati_datam.personas SET nombres = 'Thiago', apellidos = 'Balanta Quintero' WHERE id_personas = 1324 AND nombres = 'THIAGO' AND apellidos = 'BALANTA QUINTERO ';
-- THIAGO IBARGUE CAMILO -> Thiago Ibargue Camilo
UPDATE imcreati_datam.personas SET nombres = 'Thiago', apellidos = 'Ibargue Camilo' WHERE id_personas = 1326 AND nombres = 'THIAGO ' AND apellidos = 'IBARGUE CAMILO';
-- THIAGO MEDINA MOSQUERA -> Thiago Medina Mosquera
UPDATE imcreati_datam.personas SET nombres = 'Thiago', apellidos = 'Medina Mosquera' WHERE id_personas = 1327 AND nombres = 'THIAGO ' AND apellidos = 'MEDINA MOSQUERA';
-- THIAGO GIL DAZA -> Thiago Gil Daza
UPDATE imcreati_datam.personas SET nombres = 'Thiago', apellidos = 'Gil Daza' WHERE id_personas = 1328 AND nombres = 'THIAGO ' AND apellidos = 'GIL DAZA';
-- THIAGO ANDRES PARDO MORA -> Thiago Andres Pardo Mora
UPDATE imcreati_datam.personas SET nombres = 'Thiago Andres', apellidos = 'Pardo Mora' WHERE id_personas = 1329 AND nombres = 'THIAGO ANDRES' AND apellidos = 'PARDO MORA';
-- THIAGO FERNANDO Galindo -> Thiago Fernando Galindo
UPDATE imcreati_datam.personas SET nombres = 'Thiago Fernando', apellidos = 'Galindo' WHERE id_personas = 1330 AND nombres = 'THIAGO FERNANDO' AND apellidos = 'Galindo';
-- THOMAS ZAPATA -> Thomas Zapata
UPDATE imcreati_datam.personas SET nombres = 'Thomas', apellidos = 'Zapata' WHERE id_personas = 1331 AND nombres = 'THOMAS' AND apellidos = 'ZAPATA';
-- THOMAS SANCHEZ PECHENE -> Thomas Sanchez Pechene
UPDATE imcreati_datam.personas SET nombres = 'Thomas', apellidos = 'Sanchez Pechene' WHERE id_personas = 1332 AND nombres = 'THOMAS' AND apellidos = 'SANCHEZ PECHENE';
-- TIAGO ADRIAN VELASQUEZ QUINTERO -> Tiago Adrian Velasquez Quintero
UPDATE imcreati_datam.personas SET nombres = 'Tiago Adrian', apellidos = 'Velasquez Quintero' WHERE id_personas = 1333 AND nombres = 'TIAGO ADRIAN' AND apellidos = 'VELASQUEZ QUINTERO';
-- TOMAS ALEJANDRO CANAMEJOY NARVAEZ -> Tomas Alejandro Canamejoy Narvaez
UPDATE imcreati_datam.personas SET nombres = 'Tomas Alejandro', apellidos = 'Canamejoy Narvaez' WHERE id_personas = 1334 AND nombres = 'TOMAS ALEJANDRO' AND apellidos = 'CANAMEJOY NARVAEZ';
-- TORO CAMPO ALEJANDRO -> Toro Campo Alejandro
UPDATE imcreati_datam.personas SET nombres = 'Toro Campo', apellidos = 'Alejandro' WHERE id_personas = 1335 AND nombres = 'TORO CAMPO' AND apellidos = 'ALEJANDRO';
-- TORRES VARONA MARIANA -> Torres Varona Mariana
UPDATE imcreati_datam.personas SET nombres = 'Torres Varona', apellidos = 'Mariana' WHERE id_personas = 1336 AND nombres = 'TORRES VARONA' AND apellidos = 'MARIANA';
-- UMBERTO DE LA CALLE -> Umberto de la Calle
UPDATE imcreati_datam.personas SET nombres = 'Umberto', apellidos = 'de la Calle' WHERE id_personas = 1337 AND nombres = 'UMBERTO' AND apellidos = 'DE LA CALLE';
-- UNIBE TORREZ -> Unibe Torrez
UPDATE imcreati_datam.personas SET nombres = 'Unibe', apellidos = 'Torrez' WHERE id_personas = 1338 AND nombres = 'UNIBE' AND apellidos = 'TORREZ';
-- URBANO DAIRON FERNANDO -> Urbano Dairon Fernando
UPDATE imcreati_datam.personas SET nombres = 'Urbano', apellidos = 'Dairon Fernando' WHERE id_personas = 1339 AND nombres = 'URBANO' AND apellidos = 'DAIRON FERNANDO';
-- USURIAGA MINA JOHAN FERNANDO -> Usuriaga Mina Johan Fernando
UPDATE imcreati_datam.personas SET nombres = 'Usuriaga Mina', apellidos = 'Johan Fernando' WHERE id_personas = 1340 AND nombres = 'USURIAGA MINA' AND apellidos = 'JOHAN FERNANDO';
-- VALENTINA PRIETO ORTEGA -> Valentina Prieto Ortega
UPDATE imcreati_datam.personas SET nombres = 'Valentina', apellidos = 'Prieto Ortega' WHERE id_personas = 1351 AND nombres = 'VALENTINA' AND apellidos = 'PRIETO ORTEGA';
-- VALENTINA Salazar Viafara -> Valentina Salazar Viafara
UPDATE imcreati_datam.personas SET nombres = 'Valentina', apellidos = 'Salazar Viafara' WHERE id_personas = 1346 AND nombres = 'VALENTINA' AND apellidos = 'Salazar Viafara';
-- VALENTINA Pelaez Giraldo -> Valentina Pelaez Giraldo
UPDATE imcreati_datam.personas SET nombres = 'Valentina', apellidos = 'Pelaez Giraldo' WHERE id_personas = 1349 AND nombres = 'VALENTINA' AND apellidos = 'Pelaez Giraldo';
-- VALENTINA MOSQUERA FERNANDEZ -> Valentina Mosquera Fernandez
UPDATE imcreati_datam.personas SET nombres = 'Valentina', apellidos = 'Mosquera Fernandez' WHERE id_personas = 1341 AND nombres = 'VALENTINA' AND apellidos = 'MOSQUERA FERNANDEZ';
-- VALENTINA Diaz Grajales -> Valentina Diaz Grajales
UPDATE imcreati_datam.personas SET nombres = 'Valentina', apellidos = 'Diaz Grajales' WHERE id_personas = 1348 AND nombres = 'VALENTINA' AND apellidos = 'Diaz Grajales';
-- VALENTINA Bermedo Perdono -> Valentina Bermedo Perdono
UPDATE imcreati_datam.personas SET nombres = 'Valentina', apellidos = 'Bermedo Perdono' WHERE id_personas = 1347 AND nombres = 'VALENTINA' AND apellidos = 'Bermedo Perdono ';
-- VALENTINA TORRES SANCHEZ -> Valentina Torres Sanchez
UPDATE imcreati_datam.personas SET nombres = 'Valentina', apellidos = 'Torres Sanchez' WHERE id_personas = 1343 AND nombres = 'VALENTINA' AND apellidos = 'TORRES SANCHEZ';
-- VALENTINA MUÑOZ DORADO -> Valentina Muñoz Dorado
UPDATE imcreati_datam.personas SET nombres = 'Valentina', apellidos = 'Muñoz Dorado' WHERE id_personas = 1344 AND nombres = 'VALENTINA' AND apellidos = 'MUÑOZ DORADO';
-- VALENTINA GIRALDO PELAEZ -> Valentina Giraldo Pelaez
UPDATE imcreati_datam.personas SET nombres = 'Valentina', apellidos = 'Giraldo Pelaez' WHERE id_personas = 1350 AND nombres = 'VALENTINA' AND apellidos = 'GIRALDO PELAEZ';
-- VALENTINA CARABALI LASSO -> Valentina Carabali Lasso
UPDATE imcreati_datam.personas SET nombres = 'Valentina', apellidos = 'Carabali Lasso' WHERE id_personas = 1342 AND nombres = 'VALENTINA' AND apellidos = 'CARABALI LASSO';
-- VALENTINA NARVAEZ PUERTOCARRERO -> Valentina Narvaez Puertocarrero
UPDATE imcreati_datam.personas SET nombres = 'Valentina', apellidos = 'Narvaez Puertocarrero' WHERE id_personas = 1345 AND nombres = 'VALENTINA' AND apellidos = 'NARVAEZ PUERTOCARRERO';
-- VALENTINA BUSTAMANTE RAMIREZ -> Valentina Bustamante Ramirez
UPDATE imcreati_datam.personas SET nombres = 'Valentina', apellidos = 'Bustamante Ramirez' WHERE id_personas = 1352 AND nombres = 'VALENTINA' AND apellidos = 'BUSTAMANTE RAMIREZ';
-- VALENTINA NANDAR PAZ -> Valentina Nandar Paz
UPDATE imcreati_datam.personas SET nombres = 'Valentina', apellidos = 'Nandar Paz' WHERE id_personas = 1353 AND nombres = 'VALENTINA' AND apellidos = 'NANDAR PAZ';
-- VALENTINA VILLADA FLOREZ -> Valentina Villada Florez
UPDATE imcreati_datam.personas SET nombres = 'Valentina', apellidos = 'Villada Florez' WHERE id_personas = 1354 AND nombres = 'VALENTINA' AND apellidos = 'VILLADA FLOREZ';
-- VALENTINA MENDEZ HURTADO -> Valentina Mendez Hurtado
UPDATE imcreati_datam.personas SET nombres = 'Valentina', apellidos = 'Mendez Hurtado' WHERE id_personas = 1355 AND nombres = 'VALENTINA' AND apellidos = 'MENDEZ HURTADO';
-- VALENTINA BALLESTEROS RAMIREZ -> Valentina Ballesteros Ramirez
UPDATE imcreati_datam.personas SET nombres = 'Valentina', apellidos = 'Ballesteros Ramirez' WHERE id_personas = 1356 AND nombres = 'VALENTINA ' AND apellidos = 'BALLESTEROS RAMIREZ';
-- VALENTINA BERNATE CARABALI -> Valentina Bernate Carabali
UPDATE imcreati_datam.personas SET nombres = 'Valentina', apellidos = 'Bernate Carabali' WHERE id_personas = 1357 AND nombres = 'VALENTINA ' AND apellidos = 'BERNATE CARABALI ';
-- VALERI LASSO SANDOVAL -> Valeri Lasso Sandoval
UPDATE imcreati_datam.personas SET nombres = 'Valeri', apellidos = 'Lasso Sandoval' WHERE id_personas = 1358 AND nombres = 'VALERI' AND apellidos = 'LASSO SANDOVAL';
-- VALERI NICOL OREJUELA PAZ -> Valeri Nicol Orejuela Paz
UPDATE imcreati_datam.personas SET nombres = 'Valeri Nicol', apellidos = 'Orejuela Paz' WHERE id_personas = 1359 AND nombres = 'VALERI NICOL' AND apellidos = 'OREJUELA PAZ';
-- VALERIA GRANOBLE AGUDELO -> Valeria Granoble Agudelo
UPDATE imcreati_datam.personas SET nombres = 'Valeria', apellidos = 'Granoble Agudelo' WHERE id_personas = 1364 AND nombres = 'VALERIA' AND apellidos = 'GRANOBLE AGUDELO';
-- VALERIA MARTINEZ DORADO -> Valeria Martinez Dorado
UPDATE imcreati_datam.personas SET nombres = 'Valeria', apellidos = 'Martinez Dorado' WHERE id_personas = 1360 AND nombres = 'VALERIA' AND apellidos = 'MARTINEZ DORADO';
-- VALERIA ORTIZ PAZ -> Valeria Ortiz Paz
UPDATE imcreati_datam.personas SET nombres = 'Valeria', apellidos = 'Ortiz Paz' WHERE id_personas = 1362 AND nombres = 'VALERIA' AND apellidos = 'ORTIZ PAZ';
-- VALERIA GONZALIAS MINA -> Valeria Gonzalias Mina
UPDATE imcreati_datam.personas SET nombres = 'Valeria', apellidos = 'Gonzalias Mina' WHERE id_personas = 1363 AND nombres = 'VALERIA' AND apellidos = 'GONZALIAS MINA';
-- VALERIA VELASCO TOMBE -> Valeria Velasco Tombe
UPDATE imcreati_datam.personas SET nombres = 'Valeria', apellidos = 'Velasco Tombe' WHERE id_personas = 1361 AND nombres = 'VALERIA' AND apellidos = 'VELASCO TOMBE';
-- VALERIA GONZALES MINA -> Valeria Gonzales Mina
UPDATE imcreati_datam.personas SET nombres = 'Valeria', apellidos = 'Gonzales Mina' WHERE id_personas = 1365 AND nombres = 'VALERIA' AND apellidos = 'GONZALES MINA';
-- VALERIA ORTIZ GALLEGO -> Valeria Ortiz Gallego
UPDATE imcreati_datam.personas SET nombres = 'Valeria', apellidos = 'Ortiz Gallego' WHERE id_personas = 1366 AND nombres = 'VALERIA' AND apellidos = 'ORTIZ GALLEGO';
-- VALERIE MONTOYA VASQUEZ -> Valerie Montoya Vasquez
UPDATE imcreati_datam.personas SET nombres = 'Valerie', apellidos = 'Montoya Vasquez' WHERE id_personas = 1367 AND nombres = 'VALERIE' AND apellidos = 'MONTOYA VASQUEZ';
-- VALERIE SOFIA CAICEDO ACOSTA -> Valerie Sofia Caicedo Acosta
UPDATE imcreati_datam.personas SET nombres = 'Valerie Sofia', apellidos = 'Caicedo Acosta' WHERE id_personas = 1368 AND nombres = 'VALERIE SOFIA' AND apellidos = 'CAICEDO ACOSTA';
-- VALERIE SOFIA YOUNG PINZON -> Valerie Sofia Young Pinzon
UPDATE imcreati_datam.personas SET nombres = 'Valerie Sofia', apellidos = 'Young Pinzon' WHERE id_personas = 1369 AND nombres = 'VALERIE SOFIA ' AND apellidos = 'YOUNG PINZON ';
-- VALERY Holguin Orozco -> Valery Holguin Orozco
UPDATE imcreati_datam.personas SET nombres = 'Valery', apellidos = 'Holguin Orozco' WHERE id_personas = 1370 AND nombres = 'VALERY' AND apellidos = 'Holguin Orozco';
-- VALERY RIVERA PORTILLO -> Valery Rivera Portillo
UPDATE imcreati_datam.personas SET nombres = 'Valery', apellidos = 'Rivera Portillo' WHERE id_personas = 1371 AND nombres = 'VALERY ' AND apellidos = 'RIVERA PORTILLO';
-- VALERY ALEXANDRA CERON RODRIGUEZ -> Valery Alexandra Ceron Rodriguez
UPDATE imcreati_datam.personas SET nombres = 'Valery Alexandra', apellidos = 'Ceron Rodriguez' WHERE id_personas = 1372 AND nombres = 'VALERY ALEXANDRA' AND apellidos = 'CERON RODRIGUEZ';
-- VALERY MANDIRA ERAZO PACUE -> Valery Mandira Erazo Pacue
UPDATE imcreati_datam.personas SET nombres = 'Valery Mandira', apellidos = 'Erazo Pacue' WHERE id_personas = 1373 AND nombres = 'VALERY MANDIRA' AND apellidos = 'ERAZO PACUE';
-- VALERY SHARD FERNANDEZ H. -> Valery Shard Fernandez H.
UPDATE imcreati_datam.personas SET nombres = 'Valery Shard', apellidos = 'Fernandez H.' WHERE id_personas = 1374 AND nombres = 'VALERY SHARD' AND apellidos = 'FERNANDEZ H.';
-- VALERY SOFIA RUBIO BARBOSA -> Valery Sofia Rubio Barbosa
UPDATE imcreati_datam.personas SET nombres = 'Valery Sofia', apellidos = 'Rubio Barbosa' WHERE id_personas = 1375 AND nombres = 'VALERY SOFIA' AND apellidos = 'RUBIO BARBOSA';
-- VALERY SOFIA MUÃ‘OZ FONTALVO -> Valery Sofia Muñoz Fontalvo
UPDATE imcreati_datam.personas SET nombres = 'Valery Sofia', apellidos = 'Muñoz Fontalvo' WHERE id_personas = 1376 AND nombres = 'VALERY SOFIA' AND apellidos = 'MUÃ‘OZ FONTALVO';
-- VALERY TATIANA ORTEGA CARABALI -> Valery Tatiana Ortega Carabali
UPDATE imcreati_datam.personas SET nombres = 'Valery Tatiana', apellidos = 'Ortega Carabali' WHERE id_personas = 1377 AND nombres = 'VALERY TATIANA' AND apellidos = 'ORTEGA CARABALI';
-- VALERYE NORIANA LOZADA IPIA -> Valerye Noriana Lozada Ipia
UPDATE imcreati_datam.personas SET nombres = 'Valerye Noriana', apellidos = 'Lozada Ipia' WHERE id_personas = 1378 AND nombres = 'VALERYE NORIANA' AND apellidos = 'LOZADA IPIA';
-- VALERYN SOFIA CARABALI TEGUE -> Valeryn Sofia Carabali Tegue
UPDATE imcreati_datam.personas SET nombres = 'Valeryn Sofia', apellidos = 'Carabali Tegue' WHERE id_personas = 1379 AND nombres = 'VALERYN SOFIA' AND apellidos = 'CARABALI TEGUE';
-- VIANCA ANDREA MÉNDEZ OSSA -> Vianca Andrea Méndez Ossa
UPDATE imcreati_datam.personas SET nombres = 'Vianca Andrea', apellidos = 'Méndez Ossa' WHERE id_personas = 1380 AND nombres = 'VIANCA ANDREA' AND apellidos = 'MÉNDEZ OSSA';
-- VICTOR A. MACCA C. -> Victor A. Macca C.
UPDATE imcreati_datam.personas SET nombres = 'Victor A.', apellidos = 'Macca C.' WHERE id_personas = 1381 AND nombres = 'VICTOR A.' AND apellidos = 'MACCA C.';
-- VICTOR ALEJANDRO MACA CABRERA -> Victor Alejandro Maca Cabrera
UPDATE imcreati_datam.personas SET nombres = 'Victor Alejandro', apellidos = 'Maca Cabrera' WHERE id_personas = 1382 AND nombres = 'VICTOR ALEJANDRO' AND apellidos = 'MACA CABRERA';
-- VICTOR EDUARDO HURTADO CASTILLO -> Victor Eduardo Hurtado Castillo
UPDATE imcreati_datam.personas SET nombres = 'Victor Eduardo', apellidos = 'Hurtado Castillo' WHERE id_personas = 1383 AND nombres = 'VICTOR EDUARDO' AND apellidos = 'HURTADO CASTILLO';
-- VICTOR MANUEL CHAGUENDO GOLU -> Victor Manuel Chaguendo Golu
UPDATE imcreati_datam.personas SET nombres = 'Victor Manuel', apellidos = 'Chaguendo Golu' WHERE id_personas = 1384 AND nombres = 'VICTOR MANUEL' AND apellidos = 'CHAGUENDO GOLU';
-- VICTORIA LOAIZA ESCOBAR -> Victoria Loaiza Escobar
UPDATE imcreati_datam.personas SET nombres = 'Victoria', apellidos = 'Loaiza Escobar' WHERE id_personas = 1385 AND nombres = 'VICTORIA' AND apellidos = 'LOAIZA ESCOBAR';
-- VICTORIA ISABELA PALACIOS SANCHEZ -> Victoria Isabela Palacios Sanchez
UPDATE imcreati_datam.personas SET nombres = 'Victoria Isabela', apellidos = 'Palacios Sanchez' WHERE id_personas = 1386 AND nombres = 'VICTORIA ISABELA ' AND apellidos = 'PALACIOS SANCHEZ ';
-- VICTORIA SOFIA MUÃ‘OZ FONTALVO -> Victoria Sofia Muñoz Fontalvo
UPDATE imcreati_datam.personas SET nombres = 'Victoria Sofia', apellidos = 'Muñoz Fontalvo' WHERE id_personas = 1387 AND nombres = 'VICTORIA SOFIA' AND apellidos = 'MUÃ‘OZ FONTALVO';
-- WAYNER DAVID ALMANZA ESTRADA -> Wayner David Almanza Estrada
UPDATE imcreati_datam.personas SET nombres = 'Wayner David', apellidos = 'Almanza Estrada' WHERE id_personas = 1388 AND nombres = 'WAYNER DAVID' AND apellidos = 'ALMANZA ESTRADA';
-- WENDY VANESA ALMANZA VERGARA -> Wendy Vanesa Almanza Vergara
UPDATE imcreati_datam.personas SET nombres = 'Wendy Vanesa', apellidos = 'Almanza Vergara' WHERE id_personas = 1389 AND nombres = 'WENDY VANESA' AND apellidos = 'ALMANZA VERGARA';
-- WILFREN JAVIER PEREIRA ORTIZ -> Wilfren Javier Pereira Ortiz
UPDATE imcreati_datam.personas SET nombres = 'Wilfren Javier', apellidos = 'Pereira Ortiz' WHERE id_personas = 1390 AND nombres = 'WILFREN JAVIER ' AND apellidos = 'PEREIRA ORTIZ ';
-- WILGER JAVIER SIERRA SANCHEZ -> Wilger Javier Sierra Sanchez
UPDATE imcreati_datam.personas SET nombres = 'Wilger Javier', apellidos = 'Sierra Sanchez' WHERE id_personas = 1391 AND nombres = 'WILGER JAVIER' AND apellidos = 'SIERRA SANCHEZ';
-- WILMER BASTIDAS CASTELLANO -> Wilmer Bastidas Castellano
UPDATE imcreati_datam.personas SET nombres = 'Wilmer', apellidos = 'Bastidas Castellano' WHERE id_personas = 1392 AND nombres = 'WILMER' AND apellidos = 'BASTIDAS CASTELLANO';
-- WILMER MAURICIO Bastidas Castellano -> Wilmer Mauricio Bastidas Castellano
UPDATE imcreati_datam.personas SET nombres = 'Wilmer Mauricio', apellidos = 'Bastidas Castellano' WHERE id_personas = 1393 AND nombres = 'WILMER MAURICIO' AND apellidos = 'Bastidas Castellano';
-- XIOMARA MINA CORTES -> Xiomara Mina Cortes
UPDATE imcreati_datam.personas SET nombres = 'Xiomara', apellidos = 'Mina Cortes' WHERE id_personas = 1394 AND nombres = 'XIOMARA' AND apellidos = 'MINA CORTES';
-- XIOMARA VELASCO -> Xiomara Velasco
UPDATE imcreati_datam.personas SET nombres = 'Xiomara', apellidos = 'Velasco' WHERE id_personas = 1395 AND nombres = 'XIOMARA' AND apellidos = 'VELASCO';
-- YAHEL JOSUE CADENA RUIZ -> Yahel Josue Cadena Ruiz
UPDATE imcreati_datam.personas SET nombres = 'Yahel Josue', apellidos = 'Cadena Ruiz' WHERE id_personas = 1396 AND nombres = 'YAHEL JOSUE' AND apellidos = 'CADENA RUIZ ';
-- YARLY FERNANDEZ -> Yarly Fernandez
UPDATE imcreati_datam.personas SET nombres = 'Yarly', apellidos = 'Fernandez' WHERE id_personas = 1397 AND nombres = 'YARLY' AND apellidos = 'FERNANDEZ';
-- YEIDI GUALGUAN CASTILLO -> Yeidi Gualguan Castillo
UPDATE imcreati_datam.personas SET nombres = 'Yeidi', apellidos = 'Gualguan Castillo' WHERE id_personas = 1398 AND nombres = 'YEIDI' AND apellidos = 'GUALGUAN CASTILLO';
-- YEILAN STIVI BALANTA CAICEDO -> Yeilan Stivi Balanta Caicedo
UPDATE imcreati_datam.personas SET nombres = 'Yeilan Stivi', apellidos = 'Balanta Caicedo' WHERE id_personas = 1399 AND nombres = 'YEILAN STIVI' AND apellidos = 'BALANTA CAICEDO';
-- YEILIN ORIANA RIVERA MARTINEZ -> Yeilin Oriana Rivera Martinez
UPDATE imcreati_datam.personas SET nombres = 'Yeilin Oriana', apellidos = 'Rivera Martinez' WHERE id_personas = 1400 AND nombres = 'YEILIN ORIANA ' AND apellidos = 'RIVERA MARTINEZ ';
-- YEIRSON DAVID DIAZ GARCIA -> Yeirson David Diaz Garcia
UPDATE imcreati_datam.personas SET nombres = 'Yeirson David', apellidos = 'Diaz Garcia' WHERE id_personas = 1401 AND nombres = 'YEIRSON DAVID' AND apellidos = 'DIAZ GARCIA';
-- YEISON ESTIVEN NAZARIT PATINO -> Yeison Estiven Nazarit Patino
UPDATE imcreati_datam.personas SET nombres = 'Yeison Estiven', apellidos = 'Nazarit Patino' WHERE id_personas = 1402 AND nombres = 'YEISON ESTIVEN' AND apellidos = 'NAZARIT PATINO';
-- YENSI MARCELA VELASCO OSORIO -> Yensi Marcela Velasco Osorio
UPDATE imcreati_datam.personas SET nombres = 'Yensi Marcela', apellidos = 'Velasco Osorio' WHERE id_personas = 1403 AND nombres = 'YENSI MARCELA' AND apellidos = 'VELASCO OSORIO';
-- YERSON SANTIAGO ORDOÃ‘EZ ALVAREZ -> Yerson Santiago Ordoñez Alvarez
UPDATE imcreati_datam.personas SET nombres = 'Yerson Santiago', apellidos = 'Ordoñez Alvarez' WHERE id_personas = 1404 AND nombres = 'YERSON SANTIAGO' AND apellidos = 'ORDOÃ‘EZ ALVAREZ';
-- YESENIA Ramos Viafara -> Yesenia Ramos Viafara
UPDATE imcreati_datam.personas SET nombres = 'Yesenia', apellidos = 'Ramos Viafara' WHERE id_personas = 1405 AND nombres = 'YESENIA' AND apellidos = 'Ramos Viafara';
-- YESENIA ORTIZ PALACIOS -> Yesenia Ortiz Palacios
UPDATE imcreati_datam.personas SET nombres = 'Yesenia', apellidos = 'Ortiz Palacios' WHERE id_personas = 1406 AND nombres = 'YESENIA' AND apellidos = 'ORTIZ PALACIOS ';
-- YESSENIA RAMOS VIAFARA -> Yessenia Ramos Viafara
UPDATE imcreati_datam.personas SET nombres = 'Yessenia', apellidos = 'Ramos Viafara' WHERE id_personas = 1407 AND nombres = 'YESSENIA' AND apellidos = 'RAMOS VIAFARA';
-- YESSICA PABON -> Yessica Pabon
UPDATE imcreati_datam.personas SET nombres = 'Yessica', apellidos = 'Pabon' WHERE id_personas = 1408 AND nombres = 'YESSICA' AND apellidos = 'PABON';
-- YESSICA A. PABON BERNAL -> Yessica A. Pabon Bernal
UPDATE imcreati_datam.personas SET nombres = 'Yessica A.', apellidos = 'Pabon Bernal' WHERE id_personas = 1409 AND nombres = 'YESSICA A.' AND apellidos = 'PABON BERNAL';
-- YESSICA TATIANA JIMENEZ B. -> Yessica Tatiana Jimenez B.
UPDATE imcreati_datam.personas SET nombres = 'Yessica Tatiana', apellidos = 'Jimenez B.' WHERE id_personas = 1410 AND nombres = 'YESSICA TATIANA' AND apellidos = 'JIMENEZ B.';
-- YILBER ANDRES VELASCO SANDOVAL -> Yilber Andres Velasco Sandoval
UPDATE imcreati_datam.personas SET nombres = 'Yilber Andres', apellidos = 'Velasco Sandoval' WHERE id_personas = 1411 AND nombres = 'YILBER ANDRES' AND apellidos = 'VELASCO SANDOVAL';
-- YIRLY VANESA FERNANDEZ NERY -> Yirly Vanesa Fernandez Nery
UPDATE imcreati_datam.personas SET nombres = 'Yirly Vanesa', apellidos = 'Fernandez Nery' WHERE id_personas = 1412 AND nombres = 'YIRLY VANESA' AND apellidos = 'FERNANDEZ NERY';
-- YISETH PLAZA CARABALI -> Yiseth Plaza Carabali
UPDATE imcreati_datam.personas SET nombres = 'Yiseth', apellidos = 'Plaza Carabali' WHERE id_personas = 1413 AND nombres = 'YISETH' AND apellidos = ' PLAZA CARABALI';
-- YOHAN ESTEBAN Campo Salazar -> Yohan Esteban Campo Salazar
UPDATE imcreati_datam.personas SET nombres = 'Yohan Esteban', apellidos = 'Campo Salazar' WHERE id_personas = 1414 AND nombres = 'YOHAN ESTEBAN ' AND apellidos = 'Campo Salazar';
-- YORDI ALEJANDRO OSORIO MENESES -> Yordi Alejandro Osorio Meneses
UPDATE imcreati_datam.personas SET nombres = 'Yordi Alejandro', apellidos = 'Osorio Meneses' WHERE id_personas = 1415 AND nombres = 'YORDI ALEJANDRO ' AND apellidos = 'OSORIO MENESES';
-- YOSIANI SEGURA SANCHEZ -> Yosiani Segura Sanchez
UPDATE imcreati_datam.personas SET nombres = 'Yosiani', apellidos = 'Segura Sanchez' WHERE id_personas = 1416 AND nombres = 'YOSIANI' AND apellidos = 'SEGURA SANCHEZ';
-- YULIAN ANDRES PALACIOS MINA -> Yulian Andres Palacios Mina
UPDATE imcreati_datam.personas SET nombres = 'Yulian Andres', apellidos = 'Palacios Mina' WHERE id_personas = 1417 AND nombres = 'YULIAN ANDRES' AND apellidos = 'PALACIOS MINA';
-- YULIANA CAMILA PINZON MUÑOZ -> Yuliana Camila Pinzon Muñoz
UPDATE imcreati_datam.personas SET nombres = 'Yuliana Camila', apellidos = 'Pinzon Muñoz' WHERE id_personas = 1418 AND nombres = 'YULIANA CAMILA' AND apellidos = 'PINZON MUÑOZ';
-- YULIANA KATERINE BASTIDAS CASTELLANO -> Yuliana Katerine Bastidas Castellano
UPDATE imcreati_datam.personas SET nombres = 'Yuliana Katerine', apellidos = 'Bastidas Castellano' WHERE id_personas = 1419 AND nombres = 'YULIANA KATERINE' AND apellidos = 'BASTIDAS CASTELLANO';
-- YULIANA KATHERINE bastidas castellano -> Yuliana Katherine Bastidas Castellano
UPDATE imcreati_datam.personas SET nombres = 'Yuliana Katherine', apellidos = 'Bastidas Castellano' WHERE id_personas = 1420 AND nombres = 'YULIANA KATHERINE' AND apellidos = 'bastidas castellano';
-- YULIANID M. GARCIA -> Yulianid M. Garcia
UPDATE imcreati_datam.personas SET nombres = 'Yulianid M.', apellidos = 'Garcia' WHERE id_personas = 1421 AND nombres = 'YULIANID M.' AND apellidos = 'GARCIA';
-- YULIETH ALEJANDRA LARA MERA -> Yulieth Alejandra Lara Mera
UPDATE imcreati_datam.personas SET nombres = 'Yulieth Alejandra', apellidos = 'Lara Mera' WHERE id_personas = 1422 AND nombres = 'YULIETH ALEJANDRA ' AND apellidos = 'LARA MERA ';
-- YULSI VALENTINA PALACIOS SANCHEZ -> Yulsi Valentina Palacios Sanchez
UPDATE imcreati_datam.personas SET nombres = 'Yulsi Valentina', apellidos = 'Palacios Sanchez' WHERE id_personas = 1423 AND nombres = 'YULSI VALENTINA' AND apellidos = 'PALACIOS SANCHEZ';
-- YURANI LEDEZMA -> Yurani Ledezma
UPDATE imcreati_datam.personas SET nombres = 'Yurani', apellidos = 'Ledezma' WHERE id_personas = 1424 AND nombres = 'YURANI' AND apellidos = 'LEDEZMA';
-- YUSEBY S. TEGUE CARABALI -> Yuseby S. Tegue Carabali
UPDATE imcreati_datam.personas SET nombres = 'Yuseby S.', apellidos = 'Tegue Carabali' WHERE id_personas = 1425 AND nombres = 'YUSEBY S. ' AND apellidos = 'TEGUE CARABALI';
-- ZAIRA KATHERINE PIAMBA MOPAN -> Zaira Katherine Piamba Mopan
UPDATE imcreati_datam.personas SET nombres = 'Zaira Katherine', apellidos = 'Piamba Mopan' WHERE id_personas = 1426 AND nombres = 'ZAIRA KATHERINE' AND apellidos = 'PIAMBA MOPAN';
-- ZAMIRA MORENO -> Zamira Moreno
UPDATE imcreati_datam.personas SET nombres = 'Zamira', apellidos = 'Moreno' WHERE id_personas = 1427 AND nombres = 'ZAMIRA' AND apellidos = 'MORENO';
-- ZARAY CAROLINA CAICEDO P. -> Zaray Carolina Caicedo P.
UPDATE imcreati_datam.personas SET nombres = 'Zaray Carolina', apellidos = 'Caicedo P.' WHERE id_personas = 1428 AND nombres = 'ZARAY CAROLINA' AND apellidos = 'CAICEDO P.';
-- ZHAIRA SOFIA HEWITT VIVEROS -> Zhaira Sofia Hewitt Viveros
UPDATE imcreati_datam.personas SET nombres = 'Zhaira Sofia', apellidos = 'Hewitt Viveros' WHERE id_personas = 1429 AND nombres = 'ZHAIRA SOFIA' AND apellidos = 'HEWITT VIVEROS';
-- ZHURI YINETH RIVERA VILLARREAL -> Zhuri Yineth Rivera Villarreal
UPDATE imcreati_datam.personas SET nombres = 'Zhuri Yineth', apellidos = 'Rivera Villarreal' WHERE id_personas = 1430 AND nombres = 'ZHURI YINETH' AND apellidos = 'RIVERA VILLARREAL';
-- ZOE YULITZA CENDEÃ‘O TIERRADENTRO -> Zoe Yulitza Cendeño Tierradentro
UPDATE imcreati_datam.personas SET nombres = 'Zoe Yulitza', apellidos = 'Cendeño Tierradentro' WHERE id_personas = 1431 AND nombres = 'ZOE YULITZA ' AND apellidos = 'CENDEÃ‘O TIERRADENTRO';
-- pepito medina -> Pepito Medina
UPDATE imcreati_datam.personas SET nombres = 'Pepito', apellidos = 'Medina' WHERE id_personas = 1432 AND nombres = 'pepito' AND apellidos = 'medina';
-- pepito palacios -> Pepito Palacios
UPDATE imcreati_datam.personas SET nombres = 'Pepito', apellidos = 'Palacios' WHERE id_personas = 1433 AND nombres = 'pepito' AND apellidos = 'palacios';
-- padre pepito -> Padre Pepito
UPDATE imcreati_datam.personas SET nombres = 'Padre', apellidos = 'Pepito' WHERE id_personas = 1434 AND nombres = 'padre' AND apellidos = 'pepito';
-- madre pepito -> Madre Pepito
UPDATE imcreati_datam.personas SET nombres = 'Madre', apellidos = 'Pepito' WHERE id_personas = 1435 AND nombres = 'madre' AND apellidos = 'pepito';
-- EILY YISSELY ESCOBAR ARTEAGA -> Eily Yissely Escobar Arteaga
UPDATE imcreati_datam.personas SET nombres = 'Eily Yissely', apellidos = 'Escobar Arteaga' WHERE id_personas = 1436 AND nombres = 'EILY YISSELY' AND apellidos = 'ESCOBAR ARTEAGA';
-- DANIEL ALEJANDRO CONTRERAS LASSO -> Daniel Alejandro Contreras Lasso
UPDATE imcreati_datam.personas SET nombres = 'Daniel Alejandro', apellidos = 'Contreras Lasso' WHERE id_personas = 1437 AND nombres = 'DANIEL ALEJANDRO' AND apellidos = 'CONTRERAS LASSO';
-- ashly marcela mina -> Ashly Marcela Mina
UPDATE imcreati_datam.personas SET nombres = 'Ashly Marcela', apellidos = 'Mina' WHERE id_personas = 1438 AND nombres = 'ashly marcela' AND apellidos = 'mina';
-- pepito uno -> Pepito Uno
UPDATE imcreati_datam.personas SET nombres = 'Pepito', apellidos = 'Uno' WHERE id_personas = 1439 AND nombres = 'pepito' AND apellidos = 'uno';
-- padre pepito uno -> Padre Pepito Uno
UPDATE imcreati_datam.personas SET nombres = 'Padre', apellidos = 'Pepito Uno' WHERE id_personas = 1440 AND nombres = 'padre' AND apellidos = 'pepito uno';
-- pepito uno -> Pepito Uno
UPDATE imcreati_datam.personas SET nombres = 'Pepito', apellidos = 'Uno' WHERE id_personas = 1441 AND nombres = 'pepito' AND apellidos = 'uno';
-- padre uno -> Padre Uno
UPDATE imcreati_datam.personas SET nombres = 'Padre', apellidos = 'Uno' WHERE id_personas = 1442 AND nombres = 'padre' AND apellidos = 'uno';
-- pepita uno -> Pepita Uno
UPDATE imcreati_datam.personas SET nombres = 'Pepita', apellidos = 'Uno' WHERE id_personas = 1443 AND nombres = 'pepita' AND apellidos = 'uno';
-- THAIEL SAMUEL CASTAÃ‘EDA VELASCO -> Thaiel Samuel Castañeda Velasco
UPDATE imcreati_datam.personas SET nombres = 'Thaiel Samuel', apellidos = 'Castañeda Velasco' WHERE id_personas = 1444 AND nombres = 'THAIEL SAMUEL' AND apellidos = 'CASTAÃ‘EDA VELASCO';
-- SALOME BARRIOS LARRAHONDO -> Salome Barrios Larrahondo
UPDATE imcreati_datam.personas SET nombres = 'Salome', apellidos = 'Barrios Larrahondo' WHERE id_personas = 1445 AND nombres = 'SALOME' AND apellidos = 'BARRIOS LARRAHONDO';
-- ANTHONY ANDRADE CHINOME -> Anthony Andrade Chinome
UPDATE imcreati_datam.personas SET nombres = 'Anthony', apellidos = 'Andrade Chinome' WHERE id_personas = 1446 AND nombres = 'ANTHONY' AND apellidos = 'ANDRADE CHINOME';
-- ISABELLA ISAZA YONDA -> Isabella Isaza Yonda
UPDATE imcreati_datam.personas SET nombres = 'Isabella', apellidos = 'Isaza Yonda' WHERE id_personas = 1447 AND nombres = 'ISABELLA' AND apellidos = 'ISAZA YONDA';
-- BRIANA CELESTE LOPEZ CATIA -> Briana Celeste Lopez Catia
UPDATE imcreati_datam.personas SET nombres = 'Briana Celeste', apellidos = 'Lopez Catia' WHERE id_personas = 1448 AND nombres = 'BRIANA CELESTE' AND apellidos = 'LOPEZ CATIA';
-- ELIAN SANTIAGO QUINTERO CORDOBA -> Elian Santiago Quintero Cordoba
UPDATE imcreati_datam.personas SET nombres = 'Elian Santiago', apellidos = 'Quintero Cordoba' WHERE id_personas = 1449 AND nombres = 'ELIAN SANTIAGO' AND apellidos = 'QUINTERO CORDOBA';
-- MARIANA VILLAREAL BETANCOUR -> Mariana Villareal Betancour
UPDATE imcreati_datam.personas SET nombres = 'Mariana', apellidos = 'Villareal Betancour' WHERE id_personas = 1450 AND nombres = 'MARIANA' AND apellidos = 'VILLAREAL BETANCOUR';
-- DAVID CAMILO CAMPO TROMPETA -> David Camilo Campo Trompeta
UPDATE imcreati_datam.personas SET nombres = 'David Camilo', apellidos = 'Campo Trompeta' WHERE id_personas = 1451 AND nombres = 'DAVID CAMILO' AND apellidos = 'CAMPO TROMPETA';
-- HELLEN SOFIA SANDOVAL VITONAS -> Hellen Sofia Sandoval Vitonas
UPDATE imcreati_datam.personas SET nombres = 'Hellen Sofia', apellidos = 'Sandoval Vitonas' WHERE id_personas = 1452 AND nombres = 'HELLEN SOFIA' AND apellidos = 'SANDOVAL VITONAS';
-- SANTIAGO FAJARDO ORTEGA -> Santiago Fajardo Ortega
UPDATE imcreati_datam.personas SET nombres = 'Santiago', apellidos = 'Fajardo Ortega' WHERE id_personas = 1453 AND nombres = 'SANTIAGO' AND apellidos = 'FAJARDO ORTEGA';
-- SHARIK MANUELA CHAGUENDO GOLU -> Sharik Manuela Chaguendo Golu
UPDATE imcreati_datam.personas SET nombres = 'Sharik Manuela', apellidos = 'Chaguendo Golu' WHERE id_personas = 1454 AND nombres = 'SHARIK MANUELA' AND apellidos = 'CHAGUENDO GOLU';
-- AYLIN NAOMI HERNANDEZ -> Aylin Naomi Hernandez
UPDATE imcreati_datam.personas SET nombres = 'Aylin Naomi', apellidos = 'Hernandez' WHERE id_personas = 1455 AND nombres = 'AYLIN NAOMI' AND apellidos = 'HERNANDEZ';
-- ALEJANDRA PORRAS BARBOSA -> Alejandra Porras Barbosa
UPDATE imcreati_datam.personas SET nombres = 'Alejandra', apellidos = 'Porras Barbosa' WHERE id_personas = 1456 AND nombres = 'ALEJANDRA' AND apellidos = 'PORRAS BARBOSA';
-- HERNANDO JOSE ORTEGA LAGUNA -> Hernando Jose Ortega Laguna
UPDATE imcreati_datam.personas SET nombres = 'Hernando Jose', apellidos = 'Ortega Laguna' WHERE id_personas = 1457 AND nombres = 'HERNANDO JOSE' AND apellidos = 'ORTEGA LAGUNA';
-- JHOAN STIVEN ULCUE GALINDEZ -> Jhoan Stiven Ulcue Galindez
UPDATE imcreati_datam.personas SET nombres = 'Jhoan Stiven', apellidos = 'Ulcue Galindez' WHERE id_personas = 1458 AND nombres = 'JHOAN STIVEN' AND apellidos = 'ULCUE GALINDEZ';
-- LIAN GUADALUPE ARTEAGA PARREÃ‘O -> Lian Guadalupe Arteaga Parreño
UPDATE imcreati_datam.personas SET nombres = 'Lian Guadalupe', apellidos = 'Arteaga Parreño' WHERE id_personas = 1459 AND nombres = 'LIAN GUADALUPE' AND apellidos = 'ARTEAGA PARREÃ‘O';
-- JHOAN SEBASTIAN GARCIA LEDESMA -> Jhoan Sebastian Garcia Ledesma
UPDATE imcreati_datam.personas SET nombres = 'Jhoan Sebastian', apellidos = 'Garcia Ledesma' WHERE id_personas = 1460 AND nombres = 'JHOAN SEBASTIAN' AND apellidos = 'GARCIA LEDESMA';
-- SARA MICHEL COLLAZOS RIVERA -> Sara Michel Collazos Rivera
UPDATE imcreati_datam.personas SET nombres = 'Sara Michel', apellidos = 'Collazos Rivera' WHERE id_personas = 1461 AND nombres = 'SARA MICHEL' AND apellidos = 'COLLAZOS RIVERA';
-- JEAN CARLOS GOMEZ PATIÃ‘O -> Jean Carlos Gomez Patiño
UPDATE imcreati_datam.personas SET nombres = 'Jean Carlos', apellidos = 'Gomez Patiño' WHERE id_personas = 1462 AND nombres = 'JEAN CARLOS' AND apellidos = 'GOMEZ PATIÃ‘O';
-- MATEO GONZALES MANCILLA -> Mateo Gonzales Mancilla
UPDATE imcreati_datam.personas SET nombres = 'Mateo', apellidos = 'Gonzales Mancilla' WHERE id_personas = 1463 AND nombres = 'MATEO' AND apellidos = 'GONZALES MANCILLA';
-- STEVEN GHERARD MARTINEZ BANGUERO -> Steven Gherard Martinez Banguero
UPDATE imcreati_datam.personas SET nombres = 'Steven Gherard', apellidos = 'Martinez Banguero' WHERE id_personas = 1464 AND nombres = 'STEVEN GHERARD' AND apellidos = 'MARTINEZ BANGUERO';
-- JULIAN DAVID NARVAEZ CELIS -> Julian David Narvaez Celis
UPDATE imcreati_datam.personas SET nombres = 'Julian David', apellidos = 'Narvaez Celis' WHERE id_personas = 1465 AND nombres = 'JULIAN DAVID' AND apellidos = 'NARVAEZ CELIS';
-- MELANIE SOFIA RUIZ POPAYAN -> Melanie Sofia Ruiz Popayan
UPDATE imcreati_datam.personas SET nombres = 'Melanie Sofia', apellidos = 'Ruiz Popayan' WHERE id_personas = 1466 AND nombres = 'MELANIE SOFIA' AND apellidos = 'RUIZ POPAYAN';
-- GERONIMO VIVEROS CELADA -> Geronimo Viveros Celada
UPDATE imcreati_datam.personas SET nombres = 'Geronimo', apellidos = 'Viveros Celada' WHERE id_personas = 1467 AND nombres = 'GERONIMO' AND apellidos = 'VIVEROS CELADA';
-- DANNA ISABEL ZAPATA ABONIA -> Danna Isabel Zapata Abonia
UPDATE imcreati_datam.personas SET nombres = 'Danna Isabel', apellidos = 'Zapata Abonia' WHERE id_personas = 1468 AND nombres = 'DANNA ISABEL' AND apellidos = 'ZAPATA ABONIA';
-- SALOME CARABALI LASSO -> Salome Carabali Lasso
UPDATE imcreati_datam.personas SET nombres = 'Salome', apellidos = 'Carabali Lasso' WHERE id_personas = 1469 AND nombres = 'SALOME' AND apellidos = 'CARABALI LASSO';
-- CALEB FORY GARCIA -> Caleb Fory Garcia
UPDATE imcreati_datam.personas SET nombres = 'Caleb', apellidos = 'Fory Garcia' WHERE id_personas = 1470 AND nombres = 'CALEB' AND apellidos = 'FORY GARCIA ';
-- EULY TRIVIÃ‘O VERGARA -> Euly Triviño Vergara
UPDATE imcreati_datam.personas SET nombres = 'Euly', apellidos = 'Triviño Vergara' WHERE id_personas = 1471 AND nombres = 'EULY' AND apellidos = 'TRIVIÃ‘O VERGARA';
-- SANTIAGO DANIEL SANTORO ALBURJAS -> Santiago Daniel Santoro Alburjas
UPDATE imcreati_datam.personas SET nombres = 'Santiago Daniel', apellidos = 'Santoro Alburjas' WHERE id_personas = 1472 AND nombres = 'SANTIAGO DANIEL' AND apellidos = 'SANTORO ALBURJAS ';
-- SANTIAGO SANDOVAL ROJAS -> Santiago Sandoval Rojas
UPDATE imcreati_datam.personas SET nombres = 'Santiago', apellidos = 'Sandoval Rojas' WHERE id_personas = 1473 AND nombres = 'SANTIAGO ' AND apellidos = 'SANDOVAL ROJAS';
-- DANNA CARABALI OREJUELA -> Danna Carabali Orejuela
UPDATE imcreati_datam.personas SET nombres = 'Danna', apellidos = 'Carabali Orejuela' WHERE id_personas = 1474 AND nombres = 'DANNA' AND apellidos = 'CARABALI OREJUELA ';
-- MARIA GUADALUPE VARGAS SALGERO -> Maria Guadalupe Vargas Salgero
UPDATE imcreati_datam.personas SET nombres = 'Maria Guadalupe', apellidos = 'Vargas Salgero' WHERE id_personas = 1475 AND nombres = 'MARIA GUADALUPE' AND apellidos = 'VARGAS SALGERO ';
-- ANA SOFIA ZÃšÃ‘IGA QUINTERO -> Ana Sofia Zúñiga Quintero
UPDATE imcreati_datam.personas SET nombres = 'Ana Sofia', apellidos = 'Zúñiga Quintero' WHERE id_personas = 1476 AND nombres = 'ANA SOFIA ' AND apellidos = 'ZÃšÃ‘IGA QUINTERO';
-- HILARY RODRIGUEZ ASTUDILLO -> Hilary Rodriguez Astudillo
UPDATE imcreati_datam.personas SET nombres = 'Hilary', apellidos = 'Rodriguez Astudillo' WHERE id_personas = 1477 AND nombres = 'HILARY' AND apellidos = 'RODRIGUEZ ASTUDILLO';
-- CRISTIAN ALEJANDRO QUENGUAN MERA -> Cristian Alejandro Quenguan Mera
UPDATE imcreati_datam.personas SET nombres = 'Cristian Alejandro', apellidos = 'Quenguan Mera' WHERE id_personas = 1478 AND nombres = 'CRISTIAN ALEJANDRO ' AND apellidos = 'QUENGUAN MERA';
-- SAMUEL GERARDO MELO LINARES -> Samuel Gerardo Melo Linares
UPDATE imcreati_datam.personas SET nombres = 'Samuel Gerardo', apellidos = 'Melo Linares' WHERE id_personas = 1479 AND nombres = 'SAMUEL GERARDO ' AND apellidos = 'MELO LINARES ';
-- YERSON SANTIAGO ORDOÑEZ ALVAREZ -> Yerson Santiago Ordoñez Alvarez
UPDATE imcreati_datam.personas SET nombres = 'Yerson Santiago', apellidos = 'Ordoñez Alvarez' WHERE id_personas = 1481 AND nombres = 'YERSON SANTIAGO' AND apellidos = 'ORDOÑEZ ALVAREZ';
-- KAROL LIZETH GONZALES ALVAREZ -> Karol Lizeth Gonzales Alvarez
UPDATE imcreati_datam.personas SET nombres = 'Karol Lizeth', apellidos = 'Gonzales Alvarez' WHERE id_personas = 1482 AND nombres = 'KAROL LIZETH ' AND apellidos = 'GONZALES ALVAREZ ';
-- JOHN ALEJANDRO DUARTE COY -> John Alejandro Duarte Coy
UPDATE imcreati_datam.personas SET nombres = 'John Alejandro', apellidos = 'Duarte Coy' WHERE id_personas = 1483 AND nombres = 'JOHN ALEJANDRO ' AND apellidos = 'DUARTE COY';
-- JOSE NICOLAS CORDOBA MENECES -> Jose Nicolas Cordoba Meneces
UPDATE imcreati_datam.personas SET nombres = 'Jose Nicolas', apellidos = 'Cordoba Meneces' WHERE id_personas = 1484 AND nombres = 'JOSE NICOLAS ' AND apellidos = 'CORDOBA MENECES ';
-- KEIMI DALIANA PARDA LASO -> Keimi Daliana Parda Laso
UPDATE imcreati_datam.personas SET nombres = 'Keimi Daliana', apellidos = 'Parda Laso' WHERE id_personas = 1485 AND nombres = 'KEIMI DALIANA ' AND apellidos = 'PARDA LASO';
-- ORIANA ILLO CANO -> Oriana Illo Cano
UPDATE imcreati_datam.personas SET nombres = 'Oriana', apellidos = 'Illo Cano' WHERE id_personas = 1486 AND nombres = 'ORIANA' AND apellidos = 'ILLO CANO';
-- BRIGETH SOFIA NARVAEZ PORTILLA -> Brigeth Sofia Narvaez Portilla
UPDATE imcreati_datam.personas SET nombres = 'Brigeth Sofia', apellidos = 'Narvaez Portilla' WHERE id_personas = 1487 AND nombres = 'BRIGETH SOFIA' AND apellidos = 'NARVAEZ PORTILLA';
-- MARIANA CAMILA CONDA ROBLEDO -> Mariana Camila Conda Robledo
UPDATE imcreati_datam.personas SET nombres = 'Mariana Camila', apellidos = 'Conda Robledo' WHERE id_personas = 1488 AND nombres = 'MARIANA CAMILA' AND apellidos = 'CONDA ROBLEDO';
-- YERLIN VANESSA GUETIA COMETA -> Yerlin Vanessa Guetia Cometa
UPDATE imcreati_datam.personas SET nombres = 'Yerlin Vanessa', apellidos = 'Guetia Cometa' WHERE id_personas = 1489 AND nombres = 'YERLIN VANESSA' AND apellidos = 'GUETIA COMETA';
-- JUAN DIEGO LARRAHONDO CHATE -> Juan Diego Larrahondo Chate
UPDATE imcreati_datam.personas SET nombres = 'Juan Diego', apellidos = 'Larrahondo Chate' WHERE id_personas = 1490 AND nombres = 'JUAN DIEGO' AND apellidos = 'LARRAHONDO CHATE';
-- JOHAN ANDRES LARRAHONDO MOSQUERA -> Johan Andres Larrahondo Mosquera
UPDATE imcreati_datam.personas SET nombres = 'Johan Andres', apellidos = 'Larrahondo Mosquera' WHERE id_personas = 1491 AND nombres = 'JOHAN ANDRES' AND apellidos = 'LARRAHONDO MOSQUERA';
-- LINDA SALOME LATA GUETIO -> Linda Salome Lata Guetio
UPDATE imcreati_datam.personas SET nombres = 'Linda Salome', apellidos = 'Lata Guetio' WHERE id_personas = 1492 AND nombres = 'LINDA SALOME' AND apellidos = 'LATA GUETIO';
-- MANUELA MINA MERA -> Manuela Mina Mera
UPDATE imcreati_datam.personas SET nombres = 'Manuela', apellidos = 'Mina Mera' WHERE id_personas = 1493 AND nombres = 'MANUELA' AND apellidos = 'MINA MERA';
-- ANA SOFIA MORENO VERA -> Ana Sofia Moreno Vera
UPDATE imcreati_datam.personas SET nombres = 'Ana Sofia', apellidos = 'Moreno Vera' WHERE id_personas = 1494 AND nombres = 'ANA SOFIA' AND apellidos = 'MORENO VERA';
-- SARA PEÃ‘A MOSQUERA -> Sara Peña Mosquera
UPDATE imcreati_datam.personas SET nombres = 'Sara', apellidos = 'Peña Mosquera' WHERE id_personas = 1495 AND nombres = 'SARA' AND apellidos = 'PEÃ‘A MOSQUERA';
-- CARLOS MANUEL RODRIGUEZ REYES -> Carlos Manuel Rodriguez Reyes
UPDATE imcreati_datam.personas SET nombres = 'Carlos Manuel', apellidos = 'Rodriguez Reyes' WHERE id_personas = 1496 AND nombres = 'CARLOS MANUEL' AND apellidos = 'RODRIGUEZ REYES';
-- MARTIN FRANSISCO RUCO LASPRILLA -> Martin Fransisco Ruco Lasprilla
UPDATE imcreati_datam.personas SET nombres = 'Martin Fransisco', apellidos = 'Ruco Lasprilla' WHERE id_personas = 1497 AND nombres = 'MARTIN FRANSISCO' AND apellidos = 'RUCO LASPRILLA';
-- JUAN SEBASTIAN SAMBONI SOLARTE -> Juan Sebastian Samboni Solarte
UPDATE imcreati_datam.personas SET nombres = 'Juan Sebastian', apellidos = 'Samboni Solarte' WHERE id_personas = 1498 AND nombres = 'JUAN SEBASTIAN' AND apellidos = 'SAMBONI SOLARTE';
-- LAUREN SALOME ROJAS ESCOBEDO -> Lauren Salome Rojas Escobedo
UPDATE imcreati_datam.personas SET nombres = 'Lauren Salome', apellidos = 'Rojas Escobedo' WHERE id_personas = 1499 AND nombres = 'LAUREN SALOME ' AND apellidos = 'ROJAS ESCOBEDO ';
-- SANTIAGO ZAPATA ALVAREZ -> Santiago Zapata Alvarez
UPDATE imcreati_datam.personas SET nombres = 'Santiago', apellidos = 'Zapata Alvarez' WHERE id_personas = 1500 AND nombres = 'SANTIAGO' AND apellidos = 'ZAPATA ALVAREZ';
-- MATHIAS CARABALI CARABALI -> Mathias Carabali Carabali
UPDATE imcreati_datam.personas SET nombres = 'Mathias', apellidos = 'Carabali Carabali' WHERE id_personas = 1501 AND nombres = 'MATHIAS' AND apellidos = 'CARABALI CARABALI';
-- ADRIÁN JOSE ÁNGULO DE LA HOZ -> Adrián Jose Ángulo de la Hoz
UPDATE imcreati_datam.personas SET nombres = 'Adrián Jose', apellidos = 'Ángulo de la Hoz' WHERE id_personas = 1502 AND nombres = 'ADRIÁN JOSE' AND apellidos = 'ÁNGULO DE LA HOZ';
-- RONALD RUIZ LOPEZ -> Ronald Ruiz Lopez
UPDATE imcreati_datam.personas SET nombres = 'Ronald', apellidos = 'Ruiz Lopez' WHERE id_personas = 1503 AND nombres = 'RONALD ' AND apellidos = 'RUIZ LOPEZ ';
-- CRISTIAN DAVID ESTRELLA VALENCIA -> Cristian David Estrella Valencia
UPDATE imcreati_datam.personas SET nombres = 'Cristian David', apellidos = 'Estrella Valencia' WHERE id_personas = 1504 AND nombres = 'CRISTIAN DAVID' AND apellidos = 'ESTRELLA VALENCIA';
-- KERANY PINEDA REALPE -> Kerany Pineda Realpe
UPDATE imcreati_datam.personas SET nombres = 'Kerany', apellidos = 'Pineda Realpe' WHERE id_personas = 1505 AND nombres = 'KERANY ' AND apellidos = 'PINEDA REALPE';
-- EDWIN SANTIAGO MONTOYA IPIA -> Edwin Santiago Montoya Ipia
UPDATE imcreati_datam.personas SET nombres = 'Edwin Santiago', apellidos = 'Montoya Ipia' WHERE id_personas = 1506 AND nombres = 'EDWIN SANTIAGO' AND apellidos = 'MONTOYA IPIA ';
-- SOFIA CATALINA MINA LLANES -> Sofia Catalina Mina Llanes
UPDATE imcreati_datam.personas SET nombres = 'Sofia Catalina', apellidos = 'Mina Llanes' WHERE id_personas = 1507 AND nombres = 'SOFIA CATALINA' AND apellidos = 'MINA LLANES';
-- FANOR VALENCIA CANDELO -> Fanor Valencia Candelo
UPDATE imcreati_datam.personas SET nombres = 'Fanor', apellidos = 'Valencia Candelo' WHERE id_personas = 1508 AND nombres = 'FANOR' AND apellidos = 'VALENCIA CANDELO';
-- ANNE LUCIA ESCOBAR RUIZ -> Anne Lucia Escobar Ruiz
UPDATE imcreati_datam.personas SET nombres = 'Anne Lucia', apellidos = 'Escobar Ruiz' WHERE id_personas = 1509 AND nombres = 'ANNE LUCIA' AND apellidos = 'ESCOBAR RUIZ';
-- PAULA FILIGRAMA TAFUR -> Paula Filigrama Tafur
UPDATE imcreati_datam.personas SET nombres = 'Paula', apellidos = 'Filigrama Tafur' WHERE id_personas = 1510 AND nombres = 'PAULA' AND apellidos = 'FILIGRAMA TAFUR';
-- HANNA PALOMA BELTRAN ARBOLEDA -> Hanna Paloma Beltran Arboleda
UPDATE imcreati_datam.personas SET nombres = 'Hanna Paloma', apellidos = 'Beltran Arboleda' WHERE id_personas = 1511 AND nombres = 'HANNA PALOMA' AND apellidos = 'BELTRAN ARBOLEDA';
-- WESLY EMMANUEL CARABALI VALENCIA -> Wesly Emmanuel Carabali Valencia
UPDATE imcreati_datam.personas SET nombres = 'Wesly Emmanuel', apellidos = 'Carabali Valencia' WHERE id_personas = 1512 AND nombres = 'WESLY EMMANUEL' AND apellidos = 'CARABALI VALENCIA';
-- JHONATHAN JOSEPH DIAZ CHAGUENDO -> Jhonathan Joseph Diaz Chaguendo
UPDATE imcreati_datam.personas SET nombres = 'Jhonathan Joseph', apellidos = 'Diaz Chaguendo' WHERE id_personas = 1513 AND nombres = 'JHONATHAN JOSEPH' AND apellidos = 'DIAZ CHAGUENDO';
-- JUAN DANIEL GONZALEZ SANCLEMENTE -> Juan Daniel Gonzalez Sanclemente
UPDATE imcreati_datam.personas SET nombres = 'Juan Daniel', apellidos = 'Gonzalez Sanclemente' WHERE id_personas = 1514 AND nombres = 'JUAN DANIEL' AND apellidos = 'GONZALEZ SANCLEMENTE';
-- DENZEL SANTIAGO HOLGUIN AGUILAR -> Denzel Santiago Holguin Aguilar
UPDATE imcreati_datam.personas SET nombres = 'Denzel Santiago', apellidos = 'Holguin Aguilar' WHERE id_personas = 1515 AND nombres = 'DENZEL SANTIAGO' AND apellidos = 'HOLGUIN AGUILAR';
-- EMILY ESCOBAR BALLESTEROS -> Emily Escobar Ballesteros
UPDATE imcreati_datam.personas SET nombres = 'Emily', apellidos = 'Escobar Ballesteros' WHERE id_personas = 1516 AND nombres = 'EMILY' AND apellidos = 'ESCOBAR BALLESTEROS';
-- MAILYN MARIANA MEDINA DIAZ -> Mailyn Mariana Medina Diaz
UPDATE imcreati_datam.personas SET nombres = 'Mailyn Mariana', apellidos = 'Medina Diaz' WHERE id_personas = 1517 AND nombres = 'MAILYN MARIANA' AND apellidos = 'MEDINA DIAZ';
-- GISSEL RENATA CHAVERRA CASTAÃ‘EDA -> Gissel Renata Chaverra Castañeda
UPDATE imcreati_datam.personas SET nombres = 'Gissel Renata', apellidos = 'Chaverra Castañeda' WHERE id_personas = 1518 AND nombres = 'GISSEL RENATA' AND apellidos = 'CHAVERRA CASTAÃ‘EDA';
-- JERONIMO CRUZ GONZALES -> Jeronimo Cruz Gonzales
UPDATE imcreati_datam.personas SET nombres = 'Jeronimo', apellidos = 'Cruz Gonzales' WHERE id_personas = 1519 AND nombres = 'JERONIMO' AND apellidos = 'CRUZ GONZALES';
-- MARIANGEL CUETIA SANCHEZ -> Mariangel Cuetia Sanchez
UPDATE imcreati_datam.personas SET nombres = 'Mariangel', apellidos = 'Cuetia Sanchez' WHERE id_personas = 1520 AND nombres = 'MARIANGEL' AND apellidos = 'CUETIA SANCHEZ';
-- DANNA SOFIA SALAZAR GRISALES -> Danna Sofia Salazar Grisales
UPDATE imcreati_datam.personas SET nombres = 'Danna Sofia', apellidos = 'Salazar Grisales' WHERE id_personas = 1521 AND nombres = 'DANNA SOFIA' AND apellidos = 'SALAZAR GRISALES';
-- LIBNNY DAYALI TOCONAS RAMOS -> Libnny Dayali Toconas Ramos
UPDATE imcreati_datam.personas SET nombres = 'Libnny Dayali', apellidos = 'Toconas Ramos' WHERE id_personas = 1522 AND nombres = 'LIBNNY DAYALI' AND apellidos = 'TOCONAS RAMOS';
-- JOSEPH GABRIEL MINA PALACIOS -> Joseph Gabriel Mina Palacios
UPDATE imcreati_datam.personas SET nombres = 'Joseph Gabriel', apellidos = 'Mina Palacios' WHERE id_personas = 1523 AND nombres = 'JOSEPH GABRIEL' AND apellidos = 'MINA PALACIOS';
-- MATIAS RODRIGUEZ VIVEROS -> Matias Rodriguez Viveros
UPDATE imcreati_datam.personas SET nombres = 'Matias', apellidos = 'Rodriguez Viveros' WHERE id_personas = 1524 AND nombres = 'MATIAS' AND apellidos = 'RODRIGUEZ VIVEROS';
-- JOSE DAVID MELO GOMEZ -> Jose David Melo Gomez
UPDATE imcreati_datam.personas SET nombres = 'Jose David', apellidos = 'Melo Gomez' WHERE id_personas = 1525 AND nombres = 'JOSE DAVID' AND apellidos = 'MELO GOMEZ';
-- SARA ALEXANDRA CARABALI MONTOYA -> Sara Alexandra Carabali Montoya
UPDATE imcreati_datam.personas SET nombres = 'Sara Alexandra', apellidos = 'Carabali Montoya' WHERE id_personas = 1526 AND nombres = 'SARA ALEXANDRA ' AND apellidos = 'CARABALI MONTOYA';
-- MARIA PAZ MOSQUERA MENECES -> Maria Paz Mosquera Meneces
UPDATE imcreati_datam.personas SET nombres = 'Maria Paz', apellidos = 'Mosquera Meneces' WHERE id_personas = 1527 AND nombres = 'MARIA PAZ ' AND apellidos = 'MOSQUERA MENECES ';
-- ANA LUCIA ANGULO DE LA HOZ -> Ana Lucia Angulo de la Hoz
UPDATE imcreati_datam.personas SET nombres = 'Ana Lucia', apellidos = 'Angulo de la Hoz' WHERE id_personas = 1528 AND nombres = 'ANA LUCIA' AND apellidos = 'ANGULO DE LA HOZ';
-- SARA CAMILA CASTRO ANAYA -> Sara Camila Castro Anaya
UPDATE imcreati_datam.personas SET nombres = 'Sara Camila', apellidos = 'Castro Anaya' WHERE id_personas = 1529 AND nombres = 'SARA CAMILA' AND apellidos = 'CASTRO ANAYA';
-- MARIA ISABEL MONTEALEGRE GARZON -> Maria Isabel Montealegre Garzon
UPDATE imcreati_datam.personas SET nombres = 'Maria Isabel', apellidos = 'Montealegre Garzon' WHERE id_personas = 1530 AND nombres = 'MARIA ISABEL' AND apellidos = 'MONTEALEGRE GARZON';
-- GABRIEL ALEJANDRO ARIAS NAVARRO -> Gabriel Alejandro Arias Navarro
UPDATE imcreati_datam.personas SET nombres = 'Gabriel Alejandro', apellidos = 'Arias Navarro' WHERE id_personas = 1531 AND nombres = 'GABRIEL ALEJANDRO ' AND apellidos = 'ARIAS NAVARRO';
-- KEYTLIN NAHIARA SOLIS BENITES -> Keytlin Nahiara Solis Benites
UPDATE imcreati_datam.personas SET nombres = 'Keytlin Nahiara', apellidos = 'Solis Benites' WHERE id_personas = 1532 AND nombres = 'KEYTLIN NAHIARA' AND apellidos = 'SOLIS BENITES';
-- YERLY YULIANA BENITEZ -> Yerly Yuliana Benitez
UPDATE imcreati_datam.personas SET nombres = 'Yerly Yuliana', apellidos = 'Benitez' WHERE id_personas = 1534 AND nombres = 'YERLY YULIANA' AND apellidos = 'BENITEZ';

COMMIT;

-- ===================== REVISION MANUAL =====================
-- Campos con caracteres que no se pudieron reparar automaticamente.
-- El UPDATE de arriba los deja en formato nombre propio; corrija a mano la letra afectada.
