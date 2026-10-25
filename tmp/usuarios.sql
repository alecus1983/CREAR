-- Actualiza personas.i_correo con el correo institucional de Google Workspace (tmp/usuarios.csv)
-- emparejando por nombre y apellido. Generado automaticamente: REVISAR ANTES DE EJECUTAR.
--
-- usuarios en el CSV           : 1251
-- actualizaciones seguras      : 544
-- ya tenian ese correo         : 236
-- dudosos (comentados abajo)   : 266
-- sin ninguna persona parecida : 205
--
-- Cada UPDATE indica: nombre en el CSV -> nombre en personas, similitud y correo anterior.

START TRANSACTION;

-- ===================== ACTUALIZACIONES SEGURAS =====================
-- Adrian Claros Buatista -> ADRIAN CLAROS BAUTISTA (similitud 1.02) | antes: cpc8113@gmail.com
UPDATE imcreati_datam.personas SET i_correo = 'adrian.claros@imcreativo.edu.co' WHERE id_personas = 3;
-- Adrian Pavi betancourt -> ADRIAN PAVI BETANCOURT (similitud 1.05) | antes: 0
UPDATE imcreati_datam.personas SET i_correo = 'apavibetancourt@imcreativo.edu.co' WHERE id_personas = 4;
-- Adrian José Angulo De La Hoz -> ADRIÁN JOSE ÁNGULO DE LA HOZ (similitud 1.05) | antes: vacio
UPDATE imcreati_datam.personas SET i_correo = 'adrianjose@imcreativo.edu.co' WHERE id_personas = 1502;
-- Alan Alexander Soscue Ortiz -> ALAN ALEXANDER SOSCUE ORTIZ (similitud 1.05) | antes: cpc8113@gmail.com
UPDATE imcreati_datam.personas SET i_correo = 'alan.sos@imcreativo.edu.co' WHERE id_personas = 8;
-- Alan Emmanuel Herrera Medina -> ALAN EMMANUEL HERRERA MEDINA (similitud 1.05) | antes: imcreativo@imcreativo.edu.co
UPDATE imcreati_datam.personas SET i_correo = 'aherreramedina@imcreativo.edu.co' WHERE id_personas = 11;
-- Alan gabriel Gonzalez carabali -> ALAN GABRIEL GONZALEZ CARABALI (similitud 1.05) | antes: vacio
UPDATE imcreati_datam.personas SET i_correo = 'agonzalezcarabali@imcreativo.edu.co' WHERE id_personas = 12;
-- Alejandra Porras Barbosa -> ALEJANDRA PORRAS BARBOSA (similitud 1.05) | antes: vacio
UPDATE imcreati_datam.personas SET i_correo = 'aporras@imcreativo.edu.co' WHERE id_personas = 1456;
-- Alejandra Villani guasaquillo -> ALEJANDRA VILLANI GUASAQUILLO (similitud 1.05) | antes: imcreativo@imcreativo.edu.co
UPDATE imcreati_datam.personas SET i_correo = 'avillaniguasaquillo@imcreativo.edu.co' WHERE id_personas = 16;
-- Alexa Fernanda Carabali perdomo -> ALEXA FERNANDA CARABALI PERDOMO (similitud 1.05) | antes: cpc8113@gmail.com
UPDATE imcreati_datam.personas SET i_correo = 'alexa.carabali@imcreativo.edu.co' WHERE id_personas = 22;
-- Alexca dermira Romero aviles -> ALEXCA DERMIRA ROMERO AVILES (similitud 1.05) | antes: imcreativo@imcreativo.edu.co
UPDATE imcreati_datam.personas SET i_correo = 'aromeroaviles@imcreativo.edu.co' WHERE id_personas = 24;
-- Alhan Santiago Tenorio Ramos -> ALHAN SANTIAGO TENORIO RAMOS (similitud 1.05) | antes: vacio
UPDATE imcreati_datam.personas SET i_correo = 'atenorioramos@imcreativo.edu.co' WHERE id_personas = 25;
-- Alice valeria Cuetia lopez -> ALICE VALERIA CUETIA LOPEZ (similitud 1.05) | antes: cpc8113@gmail.com
UPDATE imcreati_datam.personas SET i_correo = 'acuetialopez@imcreativo.edu.co' WHERE id_personas = 27;
-- Alison Ramírez Arango -> ALISON RAMIREZ ARANGO (similitud 1.05) | antes: cpc8113@gmail.com
UPDATE imcreati_datam.personas SET i_correo = 'alisonramirez@imcreativo.edu.co' WHERE id_personas = 29;
-- Allan david Cubides largo -> ALLAN DAVID CUBIDES LARGO (similitud 1.05) | antes: imcreativo@imcreativo.edu.co
UPDATE imcreati_datam.personas SET i_correo = 'acubideslargo@imcreativo.edu.co' WHERE id_personas = 32;
-- ANA CRISTINA BOLAÑOS PALACIOS -> ANA CRISTINA BOLAÑOS PALACIOS (similitud 1.05) | antes: vacio
UPDATE imcreati_datam.personas SET i_correo = 'cristinabolanos@imcreativo.edu.co' WHERE id_personas = 36;
-- Ana Isabel Leira -> ANA ISABEL LEIRA ONEDA (similitud 1.04) | antes: imcreativo@hotmail,com
UPDATE imcreati_datam.personas SET i_correo = 'analeira@imcreativo.edu.co' WHERE id_personas = 37;
-- Ana Lucia Angulo De La Hoz -> ANA LUCIA ANGULO DE LA HOZ (similitud 1.05) | antes: vacio
UPDATE imcreati_datam.personas SET i_correo = 'anaangulo@imcreativo.edu.co' WHERE id_personas = 1528;
-- Ana Maria Ledezma Larrohondo -> ANA MARIA LEDEZMA LARRAHONDO (similitud 1.02) | antes: vacio
UPDATE imcreati_datam.personas SET i_correo = 'analedezma@imcreativo.edu.co' WHERE id_personas = 39;
-- Ana Salome Vanegas  Arango -> ANA SALOME VANEGAS ARANGO (similitud 1.05) | antes: cpc8113@gmail.com
UPDATE imcreati_datam.personas SET i_correo = 'ana.salome@imcreativo.edu.co' WHERE id_personas = 40;
-- ANA SOFIA GOMEZ REBOLLEDO -> ANA SOFIA GOMEZ REBOLLEDO (similitud 1.05) | antes: cpc8113@gmail.com
UPDATE imcreati_datam.personas SET i_correo = 'ana.gomez@imcreativo.edu.co' WHERE id_personas = 44;
-- ANA SOFIA RIVERA CICLOS -> ANA SOFIA RIVERA CICLOS (similitud 1.05) | antes: imcreativo@hotmail.com
UPDATE imcreati_datam.personas SET i_correo = 'ana.rivera@imcreativo.edu.co' WHERE id_personas = 47;
-- Ana Sofía Zuñiga Quintero -> ANA SOFIA ZÚÑIGA QUINTERO (similitud 1.05) | antes: vacio
UPDATE imcreati_datam.personas SET i_correo = 'anaquintero@imcreativo.edu.co' WHERE id_personas = 1476;
-- Andres Alejandro Arteaga -> ANDRES ALEJANDRO ARTEAGA TRUJILLO (similitud 1.04) | antes: imcreativo@hotmail.com
UPDATE imcreati_datam.personas SET i_correo = 'andresarteaga@imcreativo.edu.co' WHERE id_personas = 53;
-- Andrés Gerónimo Daza Montilla -> ANDRES GERONIMO DAZA MONTILLA (similitud 1.05) | antes: vacio
UPDATE imcreati_datam.personas SET i_correo = 'ageronimodaza@imcreativo.edu.co' WHERE id_personas = 63;
-- Andry Palta Collazos -> ANDRY PALTA COLLAZOS (similitud 1.05) | antes: imcreativo@gmail.com
UPDATE imcreati_datam.personas SET i_correo = 'andrypalta@imcreativo.edu.co' WHERE id_personas = 67;
-- Angel andres Fory gomez -> ANGEL ANDRES FORY GOMEZ (similitud 1.05) | antes: imcreativo@imcreativo.edu.co
UPDATE imcreati_datam.personas SET i_correo = 'aforygomez@imcreativo.edu.co' WHERE id_personas = 68;
-- ANGELICA JULIANA ZUÑIGA MORANO -> ANGELICA JULIANA ZUÑIGA MORANO (similitud 1.05) | antes: imcreativo@gmail.com
UPDATE imcreati_datam.personas SET i_correo = 'angelica.zuniga@imcreativo.edu.co' WHERE id_personas = 75;
-- ANGELY DANIELA MERA CASTILLO -> ANGELY ANIELA MERA CASTILLO (similitud 1.03) | antes: imcreativo@imcreativo.edu.co
UPDATE imcreati_datam.personas SET i_correo = 'angelymeracastillo@imcreativo.edu.co' WHERE id_personas = 77;
-- Angie Mishell Ospina Leguisamon -> ANGIE MISHELL OSPINA LEGUIZAMON (similitud 1.02) | antes: 0
UPDATE imcreati_datam.personas SET i_correo = 'angieospina@imcreativo.edu.co' WHERE id_personas = 80;
-- Angie Tatiana Vera Alvares -> ANGIE TATIANA VERA ALVAREZ (similitud 1.01) | antes: vacio
UPDATE imcreati_datam.personas SET i_correo = 'angievera@imcreativo.edu.co' WHERE id_personas = 81;
-- ANNI LUCIANA MORA ALVEAR -> ANNI LUCIANA MORA ALVEAR (similitud 1.05) | antes: vacio
UPDATE imcreati_datam.personas SET i_correo = 'anni.mora@imcreativo.edu.co' WHERE id_personas = 84;
-- Annie naomi Osorio lopez -> ANNIE NAOMI OSORIO LOPEZ (similitud 1.05) | antes: 0
UPDATE imcreati_datam.personas SET i_correo = 'aosoriolopez@imcreativo.edu.co' WHERE id_personas = 87;
-- Anthony Andrade Chinome -> ANTHONY ANDRADE CHINOME (similitud 1.05) | antes: vacio
UPDATE imcreati_datam.personas SET i_correo = 'achinome@imcreativo.edu.co' WHERE id_personas = 1446;
-- ANTHONY DIAZ PEREZ -> ANTHONY DIAZ PEREZ (similitud 1.05) | antes: vacio
UPDATE imcreati_datam.personas SET i_correo = 'anthony.diaz@imcreativo.edu.co' WHERE id_personas = 88;
-- Antonella Gómez Riascos -> ANTONELLA GOMEZ RIAZCOS (similitud 1.01) | antes: imcreativo@imcreativo.edu.co
UPDATE imcreati_datam.personas SET i_correo = 'agomezriascos@imcreativo.edu.co' WHERE id_personas = 90;
-- Ariana Valentina Guzman Arias -> ARIANA VALENTINA GUZMAN ARIAS (similitud 1.05) | antes: imcreativo@hotmail.com
UPDATE imcreati_datam.personas SET i_correo = 'ariana.guzman@imcreativo.edu.co' WHERE id_personas = 96;
-- Ashley gineth Saenz guerra -> ASHLEY GINETH SAENZ GUERRA (similitud 1.05) | antes: vacio
UPDATE imcreati_datam.personas SET i_correo = 'asaenzguerra@imcreativo.edu.co' WHERE id_personas = 97;
-- Axel Vazquez Gonsalez -> AXEL VASQUEZ GONZALEZ (similitud 0.98) | antes: cpc8113@gmail.com
UPDATE imcreati_datam.personas SET i_correo = 'axel.vazquez@imcreativo.edu.co' WHERE id_personas = 103;
-- Ayleen Nicolk Cifuentes -> AYLEEN NICOLK CIFUENTES (similitud 1.05) | antes: vacio
UPDATE imcreati_datam.personas SET i_correo = 'ayleencifuentes@imcreativo.edu.co' WHERE id_personas = 105;
-- Ayleen Taliana Chamizo  Gonzalez -> AYLEEN TALIANA CHAMIZO GONZALES (similitud 1.02) | antes: cpc8113@gmail.com
UPDATE imcreati_datam.personas SET i_correo = 'aylenn.chamizo@imcreativo.edu.co' WHERE id_personas = 106;
-- AYLIN  MICHAEL HERNANDEZ CAMPO -> AYLIN MICHAEL HERNANDEZ CAMPO (similitud 1.05) | antes: 345667
UPDATE imcreati_datam.personas SET i_correo = 'aylin.hernandez@imcreativo.edu.co' WHERE id_personas = 107;
-- Aylin Naomi Hernández -> AYLIN NAOMI HERNANDEZ (similitud 1.05) | antes: vacio
UPDATE imcreati_datam.personas SET i_correo = 'ahernandez@imcreativo.edu.co' WHERE id_personas = 1455;
-- Aylin samantha Barrera mora -> AYLIN SAMANTHA BARRERA MORA (similitud 1.05) | antes: vacio
UPDATE imcreati_datam.personas SET i_correo = 'abarreramora@imcreativo.edu.co' WHERE id_personas = 108;
-- Baker Daniel Perez -> BAKER DANIEL ADRIAN PEREZ CORDOBA (similitud 1.03) | antes: cpc8113@gmail.com
UPDATE imcreati_datam.personas SET i_correo = 'baker@imcreativo.edu.co' WHERE id_personas = 109;
-- ALISON SOFIA BOHORQUEZ  SANTANA -> BOHORQUEZ SANTANA ALISON SOFIA (similitud 1.00) | antes: 2
UPDATE imcreati_datam.personas SET i_correo = 'alison.bohorquez@imcreativo.edu.co' WHERE id_personas = 112;
-- EDINSON YESID BOHORGUEZ SANTANA -> BOHORQUEZ SANTANA EDINSON YESID (similitud 0.97) | antes: 2
UPDATE imcreati_datam.personas SET i_correo = 'edinson.bohorguez@imcreativo.edu.co' WHERE id_personas = 113;
-- Bowie joel Rosero presiado -> BOWIE JOEL ROSERO PRECIADO (similitud 1.02) | antes: vacio
UPDATE imcreati_datam.personas SET i_correo = 'broseropresiado@imcreativo.edu.co' WHERE id_personas = 115;
-- BREHYNNER JOSE MONTALVO SALAS -> BREHYNNER JOSE MONTALVO SALAS (similitud 1.05) | antes: cpc8113@gmail.com
UPDATE imcreati_datam.personas SET i_correo = 'brehynner@imcreativo.edu.co' WHERE id_personas = 120;
-- Briana Celeste Lopez Catia -> BRIANA CELESTE LOPEZ CATIA (similitud 1.05) | antes: vacio
UPDATE imcreati_datam.personas SET i_correo = 'blopezcatia@imcreativo.edu.co' WHERE id_personas = 1448;
-- Brigeth Sofia Narváez Portilla -> BRIGETH SOFIA NARVAEZ PORTILLA (similitud 1.05) | antes: vacio
UPDATE imcreati_datam.personas SET i_correo = 'sofianarvaez@imcreativo.edu.co' WHERE id_personas = 1487;
-- Brihanna del mar Suns torres -> BRIHANNA DEL MAR SUNS TORRES (similitud 1.05) | antes: imcreativo@imcreativo.edu.co
UPDATE imcreati_datam.personas SET i_correo = 'bsunstorres@imcreativo.edu.co' WHERE id_personas = 121;
-- Briyette Jhoana Valencia -> BRIYETTE JHOANA VALENCIA BOLAÑOS (similitud 1.04) | antes: vacio
UPDATE imcreati_datam.personas SET i_correo = 'briyettevalencia@imcreativo.edu.co' WHERE id_personas = 123;
-- Brayan Javier Ortiz Garcia -> BRYAN JAVIER ORTIZ GARCIA (similitud 1.03) | antes: vacio
UPDATE imcreati_datam.personas SET i_correo = 'brayanortiz@imcreativo.edu.co' WHERE id_personas = 124;
-- Caleb Bueno cardona -> CALEB BUENO CARDONA (similitud 1.05) | antes: 0
UPDATE imcreati_datam.personas SET i_correo = 'cbuenocardona@imcreativo.edu.co' WHERE id_personas = 125;
-- Caleb Fory García -> CALEB FORY GARCIA (similitud 1.05) | antes: vacio
UPDATE imcreati_datam.personas SET i_correo = 'calebfory@imcreativo.edu.co' WHERE id_personas = 1470;
-- Camila andreina Alvarez sanchez -> CAMILA ANDREINA ALVAREZ SANCHEZ (similitud 1.05) | antes: imcreativo@gmail.com
UPDATE imcreati_datam.personas SET i_correo = 'calvarezsanchez@imcreativo.edu.co' WHERE id_personas = 129;
-- Camilo Stik Melo -> CAMILO STIK MELO CARVAJAL (similitud 1.04) | antes: 0
UPDATE imcreati_datam.personas SET i_correo = 'camilo.stik@imcreativo.edu.co' WHERE id_personas = 132;
-- CARLOS  ANDRES FISCAL  ROJAS -> CARLOS ANDRES FISCAL ROJAS (similitud 1.05) | antes: 345667
UPDATE imcreati_datam.personas SET i_correo = 'carlos.fiscal@imcreativo.edu.co' WHERE id_personas = 136;
-- Carlos esteban Torres -> CARLOS ESTEBAN TORRES PINEDA (similitud 1.04) | antes: imcreativo@imcreativo.edu.co
UPDATE imcreati_datam.personas SET i_correo = 'ctorres@imcreativo.edu.co' WHERE id_personas = 139;
-- Carlos Manuel Rodriguez Reyes -> CARLOS MANUEL RODRIGUEZ REYES (similitud 1.05) | antes: vacio
UPDATE imcreati_datam.personas SET i_correo = 'carlosreyes@imcreativo.edu.co' WHERE id_personas = 1496;
-- Catalina Hernandez Arevalo -> CATALINA HERNANDEZ AREVALO (similitud 1.05) | antes: imcreativo@hotmail.com
UPDATE imcreati_datam.personas SET i_correo = 'catalinahernandez@imcreativo.edu.co' WHERE id_personas = 148;
-- Celeste Lopez medina -> CELESTE LOPEZ MEDINA (similitud 1.05) | antes: vacio
UPDATE imcreati_datam.personas SET i_correo = 'clopezmedina@imcreativo.edu.co' WHERE id_personas = 153;
-- CESAR ANDRES AMU MARTINEZ -> CESAR ANDRES AMU MARTINEZ (similitud 1.05) | antes: cpc8113@gmail.com
UPDATE imcreati_datam.personas SET i_correo = 'cesar.amu@imcreativo.edu.co' WHERE id_personas = 154;
-- Christian Andres Bermudez -> CHRISTIAN ANDRES BERMUDEZ CARABALI (similitud 1.04) | antes: cpc8113@gmail.com
UPDATE imcreati_datam.personas SET i_correo = 'cbermudez@imcreativo.edu.co' WHERE id_personas = 156;
-- Christian Davind Bolanos Escobar -> CHRISTIAN DAVID BOLAÑOS ESCOBAR (similitud 1.03) | antes: vacio
UPDATE imcreati_datam.personas SET i_correo = 'christian.bolanos@imcreativo.edu.co' WHERE id_personas = 157;
-- Christian Fernando Campo Casanova -> CHRISTIAN FERNANDO CAMPO CASANOVA (similitud 1.05) | antes: 0
UPDATE imcreati_datam.personas SET i_correo = 'christiancampo@imcreativo.edu.co' WHERE id_personas = 159;
-- Claudia Lorena Trullo -> CLAUDIA LORENA TRULLO (similitud 1.05) | antes: vacio
UPDATE imcreati_datam.personas SET i_correo = 'claudialorena@imcreativo.edu.co' WHERE id_personas = 160;
-- Cristian Alejandro Quenguan Mera -> CRISTIAN ALEJANDRO QUENGUAN MERA (similitud 1.05) | antes: vacio
UPDATE imcreati_datam.personas SET i_correo = 'cristianquenguan@imcreativo.edu.co' WHERE id_personas = 1478;
-- Cristian David Estrella Valencia -> CRISTIAN DAVID ESTRELLA VALENCIA (similitud 1.05) | antes: vacio
UPDATE imcreati_datam.personas SET i_correo = 'cristianestrella@imcreativo.edu.co' WHERE id_personas = 1504;
-- Cristian fabian Orozco guaza -> CRISTIAN FABIAN OROZCO GUAZA (similitud 1.05) | antes: vacio
UPDATE imcreati_datam.personas SET i_correo = 'corozcoguaza@imcreativo.edu.co' WHERE id_personas = 171;
-- Cristian sebastisan Osorio sanchez -> CRISTIAN SEBASTISAN OSORIO SANCHEZ (similitud 1.05) | antes: vacio
UPDATE imcreati_datam.personas SET i_correo = 'cosoriosanchez@imcreativo.edu.co' WHERE id_personas = 173;
-- Dahiana Ortiz rodas -> DAHIANA ORTIZ RODAS (similitud 1.05) | antes: imcreativo@gmail.com
UPDATE imcreati_datam.personas SET i_correo = 'dortizrodas@imcreativo.edu.co' WHERE id_personas = 176;
-- Dalay Nahiara Cabezas Velasco -> DALAY NAHIARA CABEZAS VELASCO (similitud 1.05) | antes: vacio
UPDATE imcreati_datam.personas SET i_correo = 'dcabezasvelasco@imcreativo.edu.co' WHERE id_personas = 179;
-- DIANA ALEJANDRA LUCUMI LUCUMI -> DANA ALEJANDRA LUCUMI LUCUMI (similitud 1.02) | antes: IMCREA@HOTMAIL.COM
UPDATE imcreati_datam.personas SET i_correo = 'diana.lucumi@imcreativo.edu.co' WHERE id_personas = 180;
-- Dana camila Aguirre lucumi -> DANA CAMILA AGUIRRE LUCUMI (similitud 1.05) | antes: imcreativo@imcreativo.edu.co
UPDATE imcreati_datam.personas SET i_correo = 'daguirrelucumi@imcreativo.edu.co' WHERE id_personas = 181;
-- Daniel Alejandro Contreras Lasso -> DANIEL ALEJANDRO CONTRERAS LASSO (similitud 1.05) | antes: vacio
UPDATE imcreati_datam.personas SET i_correo = 'danielcontreras@imcreativo.edu.co' WHERE id_personas = 1437;
-- Daniel Andres Peña Rodriquez -> DANIEL ANDRES PEÑA RODRIGUEZ (similitud 1.02) | antes: vacio
UPDATE imcreati_datam.personas SET i_correo = 'danielpena@imcreativo.edu.co' WHERE id_personas = 197;
-- Daniel Esteban Rodriguez -> DANIEL ESTEBAN RODRÍGUEZ HURTADO (similitud 1.04) | antes: vacio
UPDATE imcreati_datam.personas SET i_correo = 'danielrodriguez@imcreativo.edu.co' WHERE id_personas = 198;
-- DANIEL FELIPE VILLAMIZAR PEREZ -> DANIEL FELIPE VILLAMIZAR PEREZ (similitud 1.05) | antes: imcreatico@gmail.com
UPDATE imcreati_datam.personas SET i_correo = 'daniel.villamizar@imcreativo.edu.co' WHERE id_personas = 199;
-- DANIEL STIVEN PINCHAO ARAUJO -> DANIEL STIVEN PINCHAO ARAUJO (similitud 1.05) | antes: cpc8113@gmail.com
UPDATE imcreati_datam.personas SET i_correo = 'daniel.pinchao@imcreativo.edu.co' WHERE id_personas = 203;
-- Daniela Aguilar Diaz -> DANIELA AGUILAR DIAZ (similitud 1.05) | antes: vacio
UPDATE imcreati_datam.personas SET i_correo = 'danielaaguilar@imcreativo.edu.co' WHERE id_personas = 204;
-- DANIELA BUCURU CHARA -> DANIELA BUCURU CHARA (similitud 1.05) | antes: cpc8113@gmail.com
UPDATE imcreati_datam.personas SET i_correo = 'daniela.bucuru@imcreativo.edu.co' WHERE id_personas = 205;
-- Daniela Vanessa Zuñiga Guetio -> DANIELA VANNESA ZUÑIGA GUETIO (similitud 1.01) | antes: imcreativo@gmail.com
UPDATE imcreati_datam.personas SET i_correo = 'danielazuniga@imcreativo.edu.co' WHERE id_personas = 209;
-- Danna Camila Tangarife Ruiz -> DANNA CAMILA TANGARIFE RUIZ (similitud 1.05) | antes: imcreativo@gmail.com
UPDATE imcreati_datam.personas SET i_correo = 'danna.tangarife@imcreativo.edu.co' WHERE id_personas = 211;
-- Danna Carabali Orejuela -> DANNA CARABALI OREJUELA (similitud 1.05) | antes: vacio
UPDATE imcreati_datam.personas SET i_correo = 'dcarabali@imcreativo.edu.co' WHERE id_personas = 1474;
-- Danna Isabel Zapata Abonia -> DANNA ISABEL ZAPATA ABONIA (similitud 1.05) | antes: vacio
UPDATE imcreati_datam.personas SET i_correo = 'dzapata@imcreativo.edu.co' WHERE id_personas = 1468;
-- Danna Isabela Sánchez Reinoso -> DANNA ISABELA SANCHEZ REINOSO (similitud 1.05) | antes: vacio
UPDATE imcreati_datam.personas SET i_correo = 'dannasanchez@imcreativo.edu.co' WHERE id_personas = 216;
-- Danna Sofia Salazar Grisales -> DANNA SOFIA SALAZAR GRISALES (similitud 1.05) | antes: vacio
UPDATE imcreati_datam.personas SET i_correo = 'dsalazargrisales@imcreativo.edu.co' WHERE id_personas = 1521;
-- Dara sofia Camacho zúñiga -> DARA SOFIA CAMACHO ZUÑIGA (similitud 1.05) | antes: imcreativo@imcreativo.edu.co
UPDATE imcreati_datam.personas SET i_correo = 'dcamachozuniga@imcreativo.edu.co' WHERE id_personas = 225;
-- Dario Montilla Narvaez -> DARIO MONTILLA NARVAEZ (similitud 1.05) | antes: vacio
UPDATE imcreati_datam.personas SET i_correo = 'dariomontilla@imcreativo.edu.co' WHERE id_personas = 228;
-- Darwin jesus Balanta mina -> DARWIN JESUS BALANTA MINA (similitud 1.05) | antes: imcreativo@imcreativo.edu.co
UPDATE imcreati_datam.personas SET i_correo = 'dbalantamina@imcreativo.edu.co' WHERE id_personas = 231;
-- Darwin Palacios Zuñiga -> DARWIN PALACIOS ZUÑIGA (similitud 1.05) | antes: cpc8113@gmail.com
UPDATE imcreati_datam.personas SET i_correo = 'darwinpalacios@imcreativo.edu.co' WHERE id_personas = 230;
-- Davids Estefan Balanta Caicedo -> DAVIDS ESTEFAN BALANTA CAICEDO (similitud 1.05) | antes: imcreativo@imcreativo.edu.co
UPDATE imcreati_datam.personas SET i_correo = 'dbalantacaicedo@imcreativo.edu.co' WHERE id_personas = 239;
-- Dayan Palacios Zuñiga -> DAYAN PALACIOS ZUÑIGA (similitud 1.05) | antes: cpc8113@gmail.com
UPDATE imcreati_datam.personas SET i_correo = 'dayan.palacios@imcreativo.edu.co' WHERE id_personas = 240;
-- DAYANA CAROLINA BOLAÑOS PALACIOS -> DAYANA CAROLINA BOLAÑOS PALACIOS (similitud 1.05) | antes: vacio
UPDATE imcreati_datam.personas SET i_correo = 'dayanabolanos@imcreativo.edu.co' WHERE id_personas = 241;
-- DEINER DANILO DAGUA -> DEINER DANILO DAGUA (similitud 1.05) | antes: cpc8113@gmail.com
UPDATE imcreati_datam.personas SET i_correo = 'ddagua@imcreativo.edu.co' WHERE id_personas = 247;
-- DEINER FELIPE HERNANDEZ PANTOJA -> DEINER FELIPE HERNANDEZ PANTOJA (similitud 1.05) | antes: cpc8113@gmail.com
UPDATE imcreati_datam.personas SET i_correo = 'deiner.hernandez@imcreativo.edu.co' WHERE id_personas = 248;
-- Denzel Santiago Holguin Aguilar -> DENZEL SANTIAGO HOLGUIN AGUILAR (similitud 1.05) | antes: vacio
UPDATE imcreati_datam.personas SET i_correo = 'denzelholguin@imcreativo.edu.co' WHERE id_personas = 1515;
-- DENZEL YESID ANZOLA MERA -> DENZEL YESID ANZOLA MERA (similitud 1.05) | antes: cpc8113@gmail.com
UPDATE imcreati_datam.personas SET i_correo = 'denzel@imcreativo.edu.co' WHERE id_personas = 250;
-- Diana Fernanda Sarria Daza -> DIANA FERNANDA SARRIA DAZA (similitud 1.05) | antes: vacio
UPDATE imcreati_datam.personas SET i_correo = 'dianasarria@imcreativo.edu.co' WHERE id_personas = 254;
-- Diana Marcela Quitumbo Rivera -> DIANA MARCELA QUITUMBO RIVERA (similitud 1.05) | antes: vacio
UPDATE imcreati_datam.personas SET i_correo = 'dianarivera@imcreativo.edu.co' WHERE id_personas = 255;
-- Diego Alexander Erazo Serrato -> DIEGO ALEXANDER ERAZO SERRATO (similitud 1.05) | antes: imcreativo@hotmail.com
UPDATE imcreati_datam.personas SET i_correo = 'diegoerazo@imcreativo.edu.co' WHERE id_personas = 262;
-- Dilan Camilo Muñoz -> DILAN CAMILO MUÑOZ MOSQUERA (similitud 1.04) | antes: vacio
UPDATE imcreati_datam.personas SET i_correo = 'dilanmunoz@imcreativo.edu.co' WHERE id_personas = 267;
-- DILAN SANTIAGO RAMOS USURIAGA -> DILAN SANTIAGO RAMOS UZURIAGA (similitud 1.02) | antes: vacio
UPDATE imcreati_datam.personas SET i_correo = 'dilan.ramos@imcreativo.edu.co' WHERE id_personas = 270;
-- Dulce maria Lucumi realpe -> DULCE MARIA LUCUMI REALPE (similitud 1.05) | antes: vacio
UPDATE imcreati_datam.personas SET i_correo = 'dlucumirealpe@imcreativo.edu.co' WHERE id_personas = 278;
-- Duvan Andres Yule Lucumi -> DUVAN ANDRES YULE LUCUMI (similitud 1.05) | antes: vacio
UPDATE imcreati_datam.personas SET i_correo = 'duvanyule@imcreativo.edu.co' WHERE id_personas = 280;
-- Dylan Camilo Vidal Mina -> DYLAN CAMILO VIDAL MINA (similitud 1.05) | antes: cpc8113@gmail.com
UPDATE imcreati_datam.personas SET i_correo = 'dylan.vidal@imcreativo.edu.co' WHERE id_personas = 283;
-- Dylan Mathias Agreda Gonzalez -> DYLAN MATHIAS AGREDA GONZALEZ (similitud 1.05) | antes: cpc8113@gmail.com
UPDATE imcreati_datam.personas SET i_correo = 'dylanagreda@imcreativo.edu.co' WHERE id_personas = 284;
-- Dylan Santiago Daza Cifuentes -> DYLAN SANTIAGO DAZA CIFUENTES (similitud 1.05) | antes: cpc8113@gmail.com
UPDATE imcreati_datam.personas SET i_correo = 'dylan.daza@imcreativo.edu.co' WHERE id_personas = 285;
-- Dylan Stiven Perez Rengifo -> DYLAN STIVEN PEREZ RENGIFO (similitud 1.05) | antes: cpc8113@gmail.com
UPDATE imcreati_datam.personas SET i_correo = 'dylan.perez@imcreativo.edu.co' WHERE id_personas = 286;
-- Dylan thiago Acevedo young -> DYLAN THIAGO ACEVEDO YOUNG (similitud 1.05) | antes: vacio
UPDATE imcreati_datam.personas SET i_correo = 'dacevedoyoung@imcreativo.edu.co' WHERE id_personas = 287;
-- Eileen Tatiana Valero -> EILEEN TATIANA VALERO TOMBE (similitud 1.04) | antes: cpc8113@gmail.com
UPDATE imcreati_datam.personas SET i_correo = 'eileen.valero@imcreativo.edu.co' WHERE id_personas = 293;
-- Eily Yissely Escobar Arteaga -> EILY YISSELY ESCOBAR ARTEAGA (similitud 1.05) | antes: vacio
UPDATE imcreati_datam.personas SET i_correo = 'eilyarteaga@imcreativo.edu.co' WHERE id_personas = 1436;
-- Elays Alhana Ulquizo Ponce -> ELAYS ALHANA URQUIZO PONCE (similitud 1.01) | antes: 0
UPDATE imcreati_datam.personas SET i_correo = 'elays@imcreativo.edu.co' WHERE id_personas = 294;
-- Elian Santiago Quintero Córdoba -> ELIAN SANTIAGO QUINTERO CORDOBA (similitud 1.05) | antes: vacio
UPDATE imcreati_datam.personas SET i_correo = 'equintero@imcreativo.edu.co' WHERE id_personas = 1449;
-- EMMANUEL DUARTE COY -> EMANUEL DUARTE COY (similitud 1.02) | antes: vacio
UPDATE imcreati_datam.personas SET i_correo = 'eduartecoy@imcreativo.edu.co' WHERE id_personas = 299;
-- EMANUEL VARELA ALVAREZ -> EMANUEL VARELA ALVAREZ (similitud 1.05) | antes: vacio
UPDATE imcreati_datam.personas SET i_correo = 'emanuel.varela@imcreativo.edu.co' WHERE id_personas = 301;
-- Emely Pavi Guejia -> EMELY VALERIA PAVI GUEJIA (similitud 1.04) | antes: vacio
UPDATE imcreati_datam.personas SET i_correo = 'emelypavi@imcreativo.edu.co' WHERE id_personas = 307;
-- EMILY CLAROS VASQUEZ -> EMILY CLAROS VASQUEZ (similitud 1.05) | antes: cpc8113@gmail.com
UPDATE imcreati_datam.personas SET i_correo = 'emily.claros@imcreativo.edu.co' WHERE id_personas = 312;
-- Emily Escobar Ballesteros -> EMILY ESCOBAR BALLESTEROS (similitud 1.05) | antes: vacio
UPDATE imcreati_datam.personas SET i_correo = 'eescobar@imcreativo.edu.co' WHERE id_personas = 1516;
-- EMILY JULIANA HERNANDEZ CADENA -> EMILY JULIANA HERNANDEZ CADENA (similitud 1.05) | antes: imcreativo@gmail.com
UPDATE imcreati_datam.personas SET i_correo = 'emily.hernandez@imcreativo.edu.co' WHERE id_personas = 314;
-- emmanuel betancourth  banguero -> EMMANUEL BETANCOURTH BANGUERO (similitud 1.05) | antes: cpc8113@gmail.com
UPDATE imcreati_datam.personas SET i_correo = 'emmanuel.betancourth@imcreativo.edu.co' WHERE id_personas = 318;
-- EMMANUEL CAICEDO SANDOVAL -> EMMANUEL CAICEDO SANDOVAL (similitud 1.05) | antes: cpc8113@gmail.com
UPDATE imcreati_datam.personas SET i_correo = 'emmanuel.caicedo@imcreativo.edu.co' WHERE id_personas = 317;
-- Emmanuel Mina mina -> EMMANUEL MINA MINA (similitud 1.05) | antes: imcreativo@imcreativo.edu.co
UPDATE imcreati_datam.personas SET i_correo = 'eminamina@imcreativo.edu.co' WHERE id_personas = 323;
-- Emmanuel Osorio Enao -> EMMANUEL OSORIO HENAO (similitud 1.02) | antes: cpc8113@gmail.com
UPDATE imcreati_datam.personas SET i_correo = 'emmanuel.osorio@imcreativo.edu.co' WHERE id_personas = 319;
-- Emanuel Viafara Carabali -> EMMANUEL VIAFARA CARABALI (similitud 1.02) | antes: vacio
UPDATE imcreati_datam.personas SET i_correo = 'emanuelviafara@imcreativo.edu.co' WHERE id_personas = 316;
-- Esteban Pardo sandoval -> ESTEBAN PARDO SANDOVAL (similitud 1.05) | antes: cpc8113@gmail.com
UPDATE imcreati_datam.personas SET i_correo = 'epardosandoval@imcreativo.edu.co' WHERE id_personas = 331;
-- Estefanny Camila Rivas Narvaez -> ESTEFANNY CAMILA RIVAS NARVAEZ (similitud 1.05) | antes: vacio
UPDATE imcreati_datam.personas SET i_correo = 'estefannyrivas@imcreativo.edu.co' WHERE id_personas = 338;
-- Euly Triviño Vergara -> EULY TRIVIÑO VERGARA (similitud 1.05) | antes: vacio
UPDATE imcreati_datam.personas SET i_correo = 'eulytrivino@imcreativo.edu.co' WHERE id_personas = 1471;
-- EVAN FREDT MONROY FORERO -> EVAN FREDT MONRROY FORERO (similitud 1.03) | antes: cpc8113@gmail.com
UPDATE imcreati_datam.personas SET i_correo = 'evan@imcreativo.edu.co' WHERE id_personas = 343;
-- Evelyn Dayana Taborda -> EVELYN DAYANA TABORDA PEÑA (similitud 1.04) | antes: vacio
UPDATE imcreati_datam.personas SET i_correo = 'evelyntaborda@imcreativo.edu.co' WHERE id_personas = 347;
-- FABER ALEICER GUIETIO CRUZ -> FABER ALEICER GUIETIO CRUZ (similitud 1.05) | antes: imcreativo@gmail.com
UPDATE imcreati_datam.personas SET i_correo = 'faber.guietio@imcreativo.edu.co' WHERE id_personas = 353;
-- Fabian Andres Medina Garcia -> FABIAN ANDRES MEDINA GARCIA (similitud 1.05) | antes: imcreativo@gmail.com
UPDATE imcreati_datam.personas SET i_correo = 'fabianandresmedina@imcreativo.edu.co' WHERE id_personas = 355;
-- FANNOR VALENCIA CANDELO -> FANOR VALENCIA CANDELO (similitud 1.00) | antes: vacio
UPDATE imcreati_datam.personas SET i_correo = 'fannor.valencia@imcreativo.edu.co' WHERE id_personas = 1508;
-- Felipe Figueroa Legizamon -> FELIPE FIGUEROA LEGIZAMON (similitud 1.05) | antes: vacio
UPDATE imcreati_datam.personas SET i_correo = 'felipefigueroa@imcreativo.edu.co' WHERE id_personas = 365;
-- Fhares jafeth Ramos erazo -> FHARES JAFETH RAMOS ERAZO (similitud 1.05) | antes: cpc8113@gmail.com
UPDATE imcreati_datam.personas SET i_correo = 'framoserazo@imcreativo.edu.co' WHERE id_personas = 366;
-- Flor Natalia Correa -> FLOR NATALIA CORREA ARROLLO (similitud 1.04) | antes: vacio
UPDATE imcreati_datam.personas SET i_correo = 'florcorrea@imcreativo.edu.co' WHERE id_personas = 368;
-- Francisco Javier Correa -> FRANCISCO JAVIER CORREA ARROLLO (similitud 1.04) | antes: imcreativo@hotmail,com
UPDATE imcreati_datam.personas SET i_correo = 'franciscocorrea@imcreativo.edu.co' WHERE id_personas = 369;
-- FRANCY ELENA MINA ZAPATA -> FRANCY ELENA MINA ZAPATA (similitud 1.05) | antes: vacio
UPDATE imcreati_datam.personas SET i_correo = 'francyelenaminazapata@imcreativo.edu.co' WHERE id_personas = 370;
-- Franck Jhoan Moya Fernandez -> FRANK JHOAN MOYA FERNANDEZ (similitud 1.03) | antes: vacio
UPDATE imcreati_datam.personas SET i_correo = 'franckmoya@imcreativo.edu.co' WHERE id_personas = 372;
-- frederic  josue ortega villarreal -> FREDERIC JOSUE ORTEGA VILLAREAL (similitud 1.04) | antes: cpc8113@gmail.com
UPDATE imcreati_datam.personas SET i_correo = 'frederic.ortega@imcreativo.edu.co' WHERE id_personas = 375;
-- Frederyck Francois Ilarraza Estanga -> FREDERICK FRANCOYS ILARRAZA ESTANGA (similitud 0.99) | antes: imcreativo@gmail.com
UPDATE imcreati_datam.personas SET i_correo = 'frederyckilarraza@imcreativo.edu.co' WHERE id_personas = 376;
-- Gabriel Viafara Medina -> GABRIEL VIAFARA MEDINA (similitud 1.05) | antes: vacio
UPDATE imcreati_datam.personas SET i_correo = 'gabrielviafara@imcreativo.edu.co' WHERE id_personas = 378;
-- GABRIELA CARABALI MOSQUERA -> GABRIELA CARABALI MOSQUERA (similitud 1.05) | antes: imcreativo@gmail.com
UPDATE imcreati_datam.personas SET i_correo = 'gabriela.carabali@imcreativo.edu.co' WHERE id_personas = 387;
-- Gabriela Caro Bonilla -> GABRIELA CARO BONILLA (similitud 1.05) | antes: imcreativo@hotmail.com
UPDATE imcreati_datam.personas SET i_correo = 'gabrielacaro@imcreativo.edu.co' WHERE id_personas = 393;
-- Gabriela Escamilla isaza -> GABRIELA ESCAMILLA ISAZA (similitud 1.05) | antes: imcreativo@gmail.com
UPDATE imcreati_datam.personas SET i_correo = 'gescamillaisaza@imcreativo.edu.co' WHERE id_personas = 394;
-- GABRIELA NAZARIT ROTAVISTA -> GABRIELA NAZARIT ROTAVISTA (similitud 1.05) | antes: cpc8113@gmail.com
UPDATE imcreati_datam.personas SET i_correo = 'gabriela.nazarit@imcreativo.edu.co' WHERE id_personas = 384;
-- GABRIELA PUERTAS GALVIS -> GABRIELA PUERTA GALVIS (similitud 1.03) | antes: vacio
UPDATE imcreati_datam.personas SET i_correo = 'gabrielap@imcreativo.edu.co' WHERE id_personas = 390;
-- Gerhard Smith Osorio Castró -> GEHARD SMITH OSORIO CASTRO (similitud 1.03) | antes: vacio
UPDATE imcreati_datam.personas SET i_correo = 'smithosorio@imcreativo.edu.co' WHERE id_personas = 396;
-- Geiles Vanessa Alvarez  Fontalvo -> GEILES VANESSA ALVAREZ FONTALVO (similitud 1.05) | antes: imcreativo@gmail.com
UPDATE imcreati_datam.personas SET i_correo = 'geiles.alvarez@imcreativo.edu.co' WHERE id_personas = 397;
-- Geronimo Viveros Celada -> GERONIMO VIVEROS CELADA (similitud 1.05) | antes: vacio
UPDATE imcreati_datam.personas SET i_correo = 'gviveros@imcreativo.edu.co' WHERE id_personas = 1467;
-- GERSON ANDRES HERNANDEZ CAMPO -> GERSON ANDRES HERNANDEZ CAMPO (similitud 1.05) | antes: cpc8113@gmail.com
UPDATE imcreati_datam.personas SET i_correo = 'gerson.hernandez@imcreativo.edu.co' WHERE id_personas = 404;
-- Gissel Renata Chaverra Castañeda -> GISSEL RENATA CHAVERRA CASTAÑEDA (similitud 1.05) | antes: vacio
UPDATE imcreati_datam.personas SET i_correo = 'gchaverracastaneda@imcreativo.edu.co' WHERE id_personas = 1518;
-- Manuela Gomez Poveda -> GOMEZ POVEDA MANUELA (similitud 1.00) | antes: cpc8113@gmail.com
UPDATE imcreati_datam.personas SET i_correo = 'manuelagomez@imcreativo.edu.co' WHERE id_personas = 408;
-- GUSTAVO ADOLFO SALAZAR -> GUSTAVO ADOLFO SALAZAR CAÑAS (similitud 1.04) | antes: cpc8113@gmail.com
UPDATE imcreati_datam.personas SET i_correo = 'gsalazar@imcreativo.edu.co' WHERE id_personas = 411;
-- Hae Luciana Castillo Chacon -> HAE LUCIANA CASTILLO CHACON (similitud 1.05) | antes: imcreativo@imcreativo.edu.co
UPDATE imcreati_datam.personas SET i_correo = 'hcastillochacon@imcreativo.edu.co' WHERE id_personas = 412;
-- HANNA CHARID TORRES ORTEGA -> HANNA CHARID TORRES ORTEGA (similitud 1.05) | antes: vacio
UPDATE imcreati_datam.personas SET i_correo = 'hanna.torres@imcreativo.edu.co' WHERE id_personas = 414;
-- Hanna Lucia Montoya Escue -> HANNA LUCIA MONTOYA ESCUE (similitud 1.05) | antes: vacio
UPDATE imcreati_datam.personas SET i_correo = 'hmontoyaescue@imcreativo.edu.co' WHERE id_personas = 415;
-- Hanna Paloma Beltrán Arboleda -> HANNA PALOMA BELTRAN ARBOLEDA (similitud 1.05) | antes: vacio
UPDATE imcreati_datam.personas SET i_correo = 'hbeltran@imcreativo.edu.co' WHERE id_personas = 1511;
-- Hellen Dahiana Villafañe Medina -> HELEN DAHIANNA VILLAFAÑE MEDINA (similitud 1.01) | antes: vacio
UPDATE imcreati_datam.personas SET i_correo = 'hellenvillafane@imcreativo.edu.co' WHERE id_personas = 421;
-- Hellen dahyana volveras -> HELEN DAHYANA VOLVERAS ANDRADE (similitud 1.01) | antes: imcreativo@hotmai.com
UPDATE imcreati_datam.personas SET i_correo = 'hvolveras@imcreativo.edu.co' WHERE id_personas = 422;
-- Helen Jaritza Gembuel -> HELEN JARITZA GEMBUEL VITONAS (similitud 1.04) | antes: 0
UPDATE imcreati_datam.personas SET i_correo = 'helengembuel@imcreativo.edu.co' WHERE id_personas = 424;
-- Helen sopia Quenguan chica -> HELEN SOPHIA QUENGUAN CHICA (similitud 1.03) | antes: imcreativo@imcreativo.edu.co
UPDATE imcreati_datam.personas SET i_correo = 'hquenguanchica@imcreativo.edu.co' WHERE id_personas = 425;
-- Hellen Balanta Morales -> HELLEN BALANTA MORALES (similitud 1.05) | antes: cpc8113@gmail.com
UPDATE imcreati_datam.personas SET i_correo = 'hellenbalanta@imcreativo.edu.co' WHERE id_personas = 426;
-- Hellen Sofia Sandoval Vitonas -> HELLEN SOFIA SANDOVAL VITONAS (similitud 1.05) | antes: vacio
UPDATE imcreati_datam.personas SET i_correo = 'hsandoval@imcreativo.edu.co' WHERE id_personas = 1452;
-- Hernando José Ortega Laguna -> HERNANDO JOSE ORTEGA LAGUNA (similitud 1.05) | antes: vacio
UPDATE imcreati_datam.personas SET i_correo = 'hortegalaguna@imcreativo.edu.co' WHERE id_personas = 1457;
-- Heylen dayanna Lopez guerrero -> HEYLEN DAYANNA LOPEZ GUERRERO (similitud 1.05) | antes: imcreativo@imcreativo.edu.co
UPDATE imcreati_datam.personas SET i_correo = 'hlopezguerrero@imcreativo.edu.co' WHERE id_personas = 428;
-- Hilary Rodriguez Astudillo -> HILARY RODRIGUEZ ASTUDILLO (similitud 1.05) | antes: vacio
UPDATE imcreati_datam.personas SET i_correo = 'hilaryrodriguez@imcreativo.edu.co' WHERE id_personas = 1477;
-- Ian Samuel Urbano Garzón -> IAN SAMUEL GARZON URBANO (similitud 1.05) | antes: vacio
UPDATE imcreati_datam.personas SET i_correo = 'samuelb@imcreativo.edu.co' WHERE id_personas = 432;
-- Ian Santiago Lucumi Orozco -> IAN SANTIAGO LUCUMI OROZCO (similitud 1.05) | antes: cpc8113@gmail.com
UPDATE imcreati_datam.personas SET i_correo = 'ianlucumi@imcreativo.edu.co' WHERE id_personas = 433;
-- Ian Steven Chantri Gonzalez -> IAN STEVEN CHANTRI GONZALEZ (similitud 1.05) | antes: cpc8113@gmail.com
UPDATE imcreati_datam.personas SET i_correo = 'ian.chantri@imcreativo.edu.co' WHERE id_personas = 434;
-- Ian Yosue Riofrío Gómez -> IAN YOSUE RIOFRIO GOMEZ (similitud 1.05) | antes: cpc8113@gmail.com
UPDATE imcreati_datam.personas SET i_correo = 'iriofriogomez@imcreativo.edu.co' WHERE id_personas = 435;
-- iris jhary vasquez  quiguanas -> IRIS JHARY VASQUEZ QUIGUANAS (similitud 1.05) | antes: cpc8113@gmail.com
UPDATE imcreati_datam.personas SET i_correo = 'iris.vasquez@imcreativo.edu.co' WHERE id_personas = 440;
-- Isabel cristina Arias fernandez -> ISABEL CRISTINA ARIAS FERNANDEZ (similitud 1.05) | antes: imcreativo@imcreativo.edu.co
UPDATE imcreati_datam.personas SET i_correo = 'iariasfernandez@imcreativo.edu.co' WHERE id_personas = 443;
-- ISABEL SOFIA MUÑOZ -> ISABEL SOFIA MUÑOZ CRUZ (similitud 1.04) | antes: vacio
UPDATE imcreati_datam.personas SET i_correo = 'isabel.munoz@imcreativo.edu.co' WHERE id_personas = 444;
-- ISABEL SOPHIA HOLGUIN OROZCO -> ISABEL SOPHIA HOLGUIN OROZCO (similitud 1.05) | antes: vacio
UPDATE imcreati_datam.personas SET i_correo = 'isabel.holguin@imcreativo.edu.co' WHERE id_personas = 445;
-- Isabella Camacho Escobar -> ISABELLA CAMACHO ESCOBAR (similitud 1.05) | antes: imcreativo@gmail.com
UPDATE imcreati_datam.personas SET i_correo = 'isabellacamacho@imcreativo.edu.co' WHERE id_personas = 455;
-- Isabella Garcia ordoñez -> ISABELLA GARCIA ORDOÑEZ (similitud 1.05) | antes: 0
UPDATE imcreati_datam.personas SET i_correo = 'igarciaordonez@imcreativo.edu.co' WHERE id_personas = 458;
-- Isabella Isaza Yonda -> ISABELLA ISAZA YONDA (similitud 1.05) | antes: vacio
UPDATE imcreati_datam.personas SET i_correo = 'iisazayonda@imcreativo.edu.co' WHERE id_personas = 1447;
-- Itzaianne luciana Grimaldos diaz -> ITZAIANNE LUCIANA GRIMALDOS DIAZ (similitud 1.05) | antes: 0
UPDATE imcreati_datam.personas SET i_correo = 'igrimaldosdiaz@imcreativo.edu.co' WHERE id_personas = 460;
-- Ivanna Balanta Riascos -> IVANNA BALANTA RIASCOS (similitud 1.05) | antes: cpc8113@gmail.com
UPDATE imcreati_datam.personas SET i_correo = 'ibalantariascos@imcreativo.edu.co' WHERE id_personas = 462;
-- Ivanna Guerrero rivera -> IVANNA GUERRERO RIVERA (similitud 1.05) | antes: imcreativo@imcreativo.edu.co
UPDATE imcreati_datam.personas SET i_correo = 'iguerrerorivera@imcreativo.edu.co' WHERE id_personas = 464;
-- Jaber Duvan Collazos Arturi -> JABER DUVAN COLLAZOS ARTURI (similitud 1.05) | antes: 0
UPDATE imcreati_datam.personas SET i_correo = 'jaber.collazos@imcreativo.edu.co' WHERE id_personas = 468;
-- jackeline carabali -> JACKELINE CARABALI (similitud 1.05) | antes: vacio
UPDATE imcreati_datam.personas SET i_correo = 'jackeline@imcreativo.edu.co' WHERE id_personas = 470;
-- JACOBO VELASCO VARGAS -> JACOBO VELASCO VARGAS (similitud 1.05) | antes: imcreativo@gmail.com
UPDATE imcreati_datam.personas SET i_correo = 'jacobo.velasco@imcreativo.edu.co' WHERE id_personas = 472;
-- Jael Camilo Orrego Gonzáles -> JAEL CAMILO ORREGO GONZALES (similitud 1.05) | antes: imcreativo@imcreativo.edu.co
UPDATE imcreati_datam.personas SET i_correo = 'jorrego@imcreativo.edu.co' WHERE id_personas = 474;
-- Jairo Alejandro Cadena Guerrero -> JAIRO ALEJANDRO CADENA GUERRERO (similitud 1.05) | antes: vacio
UPDATE imcreati_datam.personas SET i_correo = 'alejandrocadena@imcreativo.edu.co' WHERE id_personas = 475;
-- JAIRO ANDRES GARCIA MARTINEZ -> JAIRO ANDRES GARCIA MARTINEZ (similitud 1.05) | antes: cpc8113@gmail.com
UPDATE imcreati_datam.personas SET i_correo = 'jairo.garcia@imcreativo.edu.co' WHERE id_personas = 476;
-- Javier Andres Murillo -> JAVIER ANDRES MURILLO MOSQUERA (similitud 1.04) | antes: vacio
UPDATE imcreati_datam.personas SET i_correo = 'javiermurillo@imcreativo.edu.co' WHERE id_personas = 480;
-- Jean Carlos Gómez Patiño -> JEAN CARLOS GOMEZ PATIÑO (similitud 1.05) | antes: vacio
UPDATE imcreati_datam.personas SET i_correo = 'jgomez@imcreativo.edu.co' WHERE id_personas = 1462;
-- Jean Paul Padilla -> JEAN PAUL PADILLA VIDAL (similitud 1.04) | antes: vacio
UPDATE imcreati_datam.personas SET i_correo = 'jeanpadilla@imcreativo.edu.co' WHERE id_personas = 483;
-- Jeanfranco michael Ducan rico -> JEANFRANCO MICHAEL DUCAN RICO (similitud 1.05) | antes: imcreativo@imcreativo.edu.co
UPDATE imcreati_datam.personas SET i_correo = 'jducanrico@imcreativo.edu.co' WHERE id_personas = 484;
-- Jehicob Nicolás Jacanamijoy Sánchez -> JEHICOB NICOLAS JACAMAMIJOY SANCHEZ (similitud 1.03) | antes: vacio
UPDATE imcreati_datam.personas SET i_correo = 'jehicobsanchez@imcreativo.edu.co' WHERE id_personas = 486;
-- Jerónimo Cruz Gonzáles -> JERONIMO CRUZ GONZALES (similitud 1.05) | antes: vacio
UPDATE imcreati_datam.personas SET i_correo = 'jcruzgonzales@imcreativo.edu.co' WHERE id_personas = 1519;
-- Jeronimo Taborda moreno -> JERONIMO TABORDA MORENO (similitud 1.05) | antes: 0
UPDATE imcreati_datam.personas SET i_correo = 'jtabordamoreno@imcreativo.edu.co' WHERE id_personas = 496;
-- Jerson Andres Araujo Santander -> JERSON ANDRES ARAUJO SANTANDER (similitud 1.05) | antes: imcreativo@gmail.com
UPDATE imcreati_datam.personas SET i_correo = 'jerson.araujo@imcreativo.edu.co' WHERE id_personas = 497;
-- Jesus manuel Molina franco -> JESUS MANUEL MOLINA FRANCO (similitud 1.05) | antes: imcreativo@imcreativo.edu.co
UPDATE imcreati_datam.personas SET i_correo = 'jmolinafranco@imcreativo.edu.co' WHERE id_personas = 504;
-- Jhan Pool Mina -> JHAN POOL MINA CARABALI (similitud 1.04) | antes: vacio
UPDATE imcreati_datam.personas SET i_correo = 'jhanmina@imcreativo.edu.co' WHERE id_personas = 509;
-- JHANNA SOFIA COLORADO -> JHANNA SOFIA COLORADO VALENCIA (similitud 1.04) | antes: vacio
UPDATE imcreati_datam.personas SET i_correo = 'jcolorado@imcreativo.edu.co' WHERE id_personas = 510;
-- Jherson Arley Ceron Rodriguez -> JHERSON ARLEY CERON RODRIGUEZ (similitud 1.05) | antes: 0
UPDATE imcreati_datam.personas SET i_correo = 'jherson.ceron@imcreativo.edu.co' WHERE id_personas = 512;
-- Jhoan Emmanuel Erazo Diaz -> JHOAN EMMANUEL ERAZO DIAZ (similitud 1.05) | antes: cpc8113@gmail.com
UPDATE imcreati_datam.personas SET i_correo = 'jhoanemmadiaz@imcreativo.edu.co' WHERE id_personas = 515;
-- Jhoan Sebastian Correa Arroyo -> JHOAN SEBASTIAN CORREA ARROYO (similitud 1.05) | antes: 0
UPDATE imcreati_datam.personas SET i_correo = 'jhoan.correa@imcreativo.edu.co' WHERE id_personas = 518;
-- Jhoan Sebastian Garcia Ledezma -> JHOAN SEBASTIAN GARCIA LEDESMA (similitud 1.01) | antes: vacio
UPDATE imcreati_datam.personas SET i_correo = 'jgarcia@imcreativo.edu.co' WHERE id_personas = 1460;
-- Jhoan Stiven Ulcue Galindez -> JHOAN STIVEN ULCUE GALINDEZ (similitud 1.05) | antes: vacio
UPDATE imcreati_datam.personas SET i_correo = 'julcuegalindez@imcreativo.edu.co' WHERE id_personas = 1458;
-- Jhoan Alexis Castillo -> JHOJAN ALEXIS CASTILLO VIVEROS (similitud 1.01) | antes: vacio
UPDATE imcreati_datam.personas SET i_correo = 'jhoancastillo@imcreativo.edu.co' WHERE id_personas = 522;
-- JHOJAN STIVEN LOPEZ CUETIA -> JHOJAN STIVEN LOPEZ CUETIA (similitud 1.05) | antes: 0
UPDATE imcreati_datam.personas SET i_correo = 'jhojan.lopez@imcreativo.edu.co' WHERE id_personas = 523;
-- Jhon Jairo Gomez Alvear -> JHON JAIRO GOMEZ ALVEAR (similitud 1.05) | antes: cpc8113@gmail.com
UPDATE imcreati_datam.personas SET i_correo = 'jhonjairo.gomez@imcreativo.edu.co' WHERE id_personas = 530;
-- JHON JAIRO MOSQUERA HERNANDEZ -> JHON JAIRO MOSQUERA HERNANDEZ (similitud 1.05) | antes: vacio
UPDATE imcreati_datam.personas SET i_correo = 'jhon.mosquera@imcreativo.edu.co' WHERE id_personas = 528;
-- Jhonathan Joseph Diaz Chaguendo -> JHONATHAN JOSEPH DIAZ CHAGUENDO (similitud 1.05) | antes: vacio
UPDATE imcreati_datam.personas SET i_correo = 'jdiaz@imcreativo.edu.co' WHERE id_personas = 1513;
-- Jhonnie Felipe Mosquera Quinto -> JHONNIER FELIPE MOSQUERA QUINTO (similitud 1.03) | antes: vacio
UPDATE imcreati_datam.personas SET i_correo = 'felipemosquera@imcreativo.edu.co' WHERE id_personas = 535;
-- JOHAN ALEJANDRO LOPEZ ERAZO -> JOHAN ALEJANDRO LOPEZ ERAZO (similitud 1.05) | antes: vacio
UPDATE imcreati_datam.personas SET i_correo = 'johan.lopez@imcreativo.edu.co' WHERE id_personas = 547;
-- Johan Andres Sanchez -> JOHAN ANDRES SANCHEZ MELO (similitud 1.04) | antes: vacio
UPDATE imcreati_datam.personas SET i_correo = 'jhoansanchez@imcreativo.edu.co' WHERE id_personas = 548;
-- JOHAN DAVID VELASQUEZ CHAVEZ -> JOHAN DAVID VELASQUEZ CHAVEZ (similitud 1.05) | antes: imcreatico@gmail.com
UPDATE imcreati_datam.personas SET i_correo = 'johan.velasquez@imcreativo.edu.co' WHERE id_personas = 551;
-- Johan esteban Castillo imbachi -> JOHAN ESTEBAN CASTILLO IMBACHI (similitud 1.05) | antes: 0
UPDATE imcreati_datam.personas SET i_correo = 'jcastilloimbachi@imcreativo.edu.co' WHERE id_personas = 553;
-- John Alejandro Duarte Coy -> JOHN ALEJANDRO DUARTE COY (similitud 1.05) | antes: vacio
UPDATE imcreati_datam.personas SET i_correo = 'johnduarte@imcreativo.edu.co' WHERE id_personas = 1483;
-- John alexis Zambrano arisala -> JOHN ALEXIS ZAMBRANO ARISALA (similitud 1.05) | antes: vacio
UPDATE imcreati_datam.personas SET i_correo = 'jzambranoarisala@imcreativo.edu.co' WHERE id_personas = 560;
-- Jose Daniel Caldon Trochez -> JOSE DANIEL CALDON TROCHEZ (similitud 1.05) | antes: cpc8113@gmail.com
UPDATE imcreati_datam.personas SET i_correo = 'josedanielcaldon@imcreativo.edu.co' WHERE id_personas = 566;
-- Jose Daniel Lerma Obregon -> JOSE DANIEL LERMA OBREGON (similitud 1.05) | antes: cpc8113@gmail.com
UPDATE imcreati_datam.personas SET i_correo = 'josedaniel.lerma@imcreativo.edu.co' WHERE id_personas = 567;
-- Jose david Julicue salazar -> JOSE DAVID JULICUE SALAZAR (similitud 1.05) | antes: imcreativo@imcreativo.edu.co
UPDATE imcreati_datam.personas SET i_correo = 'jjulicuesalazar@imcreativo.edu.co' WHERE id_personas = 568;
-- José David Melo Gómez -> JOSE DAVID MELO GOMEZ (similitud 1.05) | antes: vacio
UPDATE imcreati_datam.personas SET i_correo = 'jmelo@imcreativo.edu.co' WHERE id_personas = 1525;
-- Jose Eduardo Lame -> JOSE EDUARDO LAME GUETIO (similitud 1.04) | antes: vacio
UPDATE imcreati_datam.personas SET i_correo = 'joselame@imcreativo.edu.co' WHERE id_personas = 570;
-- Jose Manuel Concha Olave -> JOSE MANUEL CONCHA OLAVE (similitud 1.05) | antes: imcreatico@gmail.com
UPDATE imcreati_datam.personas SET i_correo = 'josemconcha@imcreativo.edu.co' WHERE id_personas = 573;
-- Jose Nicolas Cordoba Meneses -> JOSE NICOLAS CORDOBA MENECES (similitud 1.01) | antes: vacio
UPDATE imcreati_datam.personas SET i_correo = 'josecordoba@imcreativo.edu.co' WHERE id_personas = 1484;
-- Jose Santiago Guasaquillo -> JOSE SANTIAGO GUASAQUILLO C. (similitud 1.04) | antes: imcreativo@gmail.com
UPDATE imcreati_datam.personas SET i_correo = 'joseguasaquillo@imcreativo.edu.co' WHERE id_personas = 575;
-- Joselyn Almaris Borregal -> JOSELYN ALMARIS BORREGAL MONTALVO (similitud 1.04) | antes: imcreativo@hotmail.com
UPDATE imcreati_datam.personas SET i_correo = 'joselynborregal@imcreativo.edu.co' WHERE id_personas = 576;
-- Joshua Esteban Rengifo Guevara -> JOSHUA ESTEBAN RENGIFO GUEVARA (similitud 1.05) | antes: vacio
UPDATE imcreati_datam.personas SET i_correo = 'joshuarengifo@imcreativo.edu.co' WHERE id_personas = 580;
-- Josue Tobar Quiguanas -> JOSUE TOBAR QUIGUANAS (similitud 1.05) | antes: cpc8113@gmail.com
UPDATE imcreati_datam.personas SET i_correo = 'josue.tobar@imcreativo.edu.co' WHERE id_personas = 582;
-- JUAN SEBASTIAN ROJAS VASQUEZ -> JUAN  SEBASTIAN ROJAS VASQUEZ (similitud 1.05) | antes: 2
UPDATE imcreati_datam.personas SET i_correo = 'juan.rojas@imcreativo.edu.co' WHERE id_personas = 585;
-- Juan Angel Montoya Secue -> JUAN ANGEL MONTOYA SECUE (similitud 1.05) | antes: 2
UPDATE imcreati_datam.personas SET i_correo = 'juan.montoya@imcreativo.edu.co' WHERE id_personas = 588;
-- Juan Camilo Rojas Ipia -> JUAN CAMILO ROJAS IPIA (similitud 1.05) | antes: 0
UPDATE imcreati_datam.personas SET i_correo = 'juancamilo.rojas@imcreativo.edu.co' WHERE id_personas = 591;
-- Juan Daniel Gonzales Sanclemente -> JUAN DANIEL GONZALEZ SANCLEMENTE (similitud 1.02) | antes: vacio
UPDATE imcreati_datam.personas SET i_correo = 'juangonzales@imcreativo.edu.co' WHERE id_personas = 1514;
-- Juan David Cruz Balta -> JUAN DAVID CRUZ BALTA (similitud 1.05) | antes: cpc8113@gmail.com
UPDATE imcreati_datam.personas SET i_correo = 'juancruz@imcreativo.edu.co' WHERE id_personas = 600;
-- Juan David Pantoja -> JUAN DAVID PANTOJA PORTILLO (similitud 1.04) | antes: vacio
UPDATE imcreati_datam.personas SET i_correo = 'juanpantoja@imcreativo.edu.co' WHERE id_personas = 611;
-- JUAN DAVID RAMIREZ PAZ -> JUAN DAVID RAMIREZ PAZ (similitud 1.05) | antes: vacio
UPDATE imcreati_datam.personas SET i_correo = 'juan.ramirez@imcreativo.edu.co' WHERE id_personas = 605;
-- Juan David Rivera Campo -> JUAN DAVID RIVERA CAMPO (similitud 1.05) | antes: imcreativo@gmail.com
UPDATE imcreati_datam.personas SET i_correo = 'juanrivera@imcreativo.edu.co' WHERE id_personas = 607;
-- Juan david Velasco triviño -> JUAN DAVID VELASCO TRIVIÑO (similitud 1.05) | antes: imcreativo@imcreativo.edu.co
UPDATE imcreati_datam.personas SET i_correo = 'jvelascotrivino@imcreativo.edu.co' WHERE id_personas = 609;
-- Juan diego Amador amu -> JUAN DIEGO AMADOR AMU (similitud 1.05) | antes: 0
UPDATE imcreati_datam.personas SET i_correo = 'jamadoramu@imcreativo.edu.co' WHERE id_personas = 615;
-- Juan Diego Larrahondo Chate -> JUAN DIEGO LARRAHONDO CHATE (similitud 1.05) | antes: vacio
UPDATE imcreati_datam.personas SET i_correo = 'juanlarrahondo@imcreativo.edu.co' WHERE id_personas = 1490;
-- Juan Diego Mestra Dicue -> JUAN DIEGO MESTRA DICUE (similitud 1.05) | antes: vacio
UPDATE imcreati_datam.personas SET i_correo = 'juandiego.mestra@imcreativo.edu.co' WHERE id_personas = 616;
-- Juan diego Rodriguez martinez -> JUAN DIEGO RODRIGUEZ MARTINEZ (similitud 1.05) | antes: 0
UPDATE imcreati_datam.personas SET i_correo = 'jrodriguezmartinez@imcreativo.edu.co' WHERE id_personas = 614;
-- Juan Diego Vergara -> JUAN DIEGO VERGARA CAVICHE (similitud 1.04) | antes: vacio
UPDATE imcreati_datam.personas SET i_correo = 'juanvergara@imcreativo.edu.co' WHERE id_personas = 625;
-- Juan esteban Abonia rodriguez -> JUAN ESTEBAN ABONIA RODRIGUEZ (similitud 1.05) | antes: imcreatico@gmail.com
UPDATE imcreati_datam.personas SET i_correo = 'jaboniarodriguez@imcreativo.edu.co' WHERE id_personas = 627;
-- Juan Esteban Acosta Gonzáles -> JUAN ESTEBAN ACOSTA GONZALEZ (similitud 1.02) | antes: 0
UPDATE imcreati_datam.personas SET i_correo = 'juanacosta@imcreativo.edu.co' WHERE id_personas = 629;
-- Juan Esteban Banguero Figueroa -> JUAN ESTEBAN BANGUERO FIGUEROA (similitud 1.05) | antes: vacio
UPDATE imcreati_datam.personas SET i_correo = 'juanbanguero@imcreativo.edu.co' WHERE id_personas = 638;
-- Juan Esteban Delgado -> JUAN ESTEBAN DELGADO DURAN (similitud 1.04) | antes: vacio
UPDATE imcreati_datam.personas SET i_correo = 'juandelgado@imcreativo.edu.co' WHERE id_personas = 633;
-- Juan esteban Osorio betancouth -> JUAN ESTEBAN OSORIO BETANCOUTH (similitud 1.05) | antes: vacio
UPDATE imcreati_datam.personas SET i_correo = 'josoriobetancouth@imcreativo.edu.co' WHERE id_personas = 628;
-- Juan esteban Ozorio Betancouth -> JUAN ESTEBAN OZORIO BETANCOUTH (similitud 1.05) | antes: cpc8113@gmail.com
UPDATE imcreati_datam.personas SET i_correo = 'juanozorio@imcreativo.edu.co' WHERE id_personas = 631;
-- Juan Esteban Sarria -> JUAN ESTEBAN SARRIA LARA (similitud 1.04) | antes: imcreativo@gmail.com
UPDATE imcreati_datam.personas SET i_correo = 'juansarria@imcreativo.edu.co' WHERE id_personas = 634;
-- Juan fernando Lizcano popo -> JUAN FERNANDO LIZCANO POPO (similitud 1.05) | antes: imcreativo@gmail.com
UPDATE imcreati_datam.personas SET i_correo = 'jlizcanopopo@imcreativo.edu.co' WHERE id_personas = 644;
-- Juan Fernando Palacios -> JUAN FERNANDO PALACIOS OREJUELA (similitud 1.04) | antes: vacio
UPDATE imcreati_datam.personas SET i_correo = 'juanpalacios@imcreativo.edu.co' WHERE id_personas = 646;
-- Juan fernando Ulcue barbosa -> JUAN FERNANDO ULCUE BARBOSA (similitud 1.05) | antes: vacio
UPDATE imcreati_datam.personas SET i_correo = 'julcuebarbosa@imcreativo.edu.co' WHERE id_personas = 645;
-- Juan José Castillo Peña -> JUAN JOSE CASTILLO PEÑA (similitud 1.05) | antes: cpc8113@gmail.com
UPDATE imcreati_datam.personas SET i_correo = 'jcastillo@imcreativo.edu.co' WHERE id_personas = 659;
-- JUAN  JOSE MAZUERA  GOMEZ -> JUAN JOSE MAZUERA GOMEZ (similitud 1.05) | antes: imcreatico@gmail.com
UPDATE imcreati_datam.personas SET i_correo = 'juan.mazuera@imcreativo.edu.co' WHERE id_personas = 668;
-- Juan Jose Mina -> JUAN JOSE MINA CARABALI (similitud 1.04) | antes: vacio
UPDATE imcreati_datam.personas SET i_correo = 'juanmina@imcreativo.edu.co' WHERE id_personas = 672;
-- Juan jose Rivas valencia -> JUAN JOSE RIVAS VALENCIA (similitud 1.05) | antes: cpc8113@gmail.com
UPDATE imcreati_datam.personas SET i_correo = 'jrivasvalencia@imcreativo.edu.co' WHERE id_personas = 655;
-- Juan Jose Saavedra -> JUAN JOSE SAAVEDRA MERA (similitud 1.04) | antes: vacio
UPDATE imcreati_datam.personas SET i_correo = 'juansaavedra@imcreativo.edu.co' WHERE id_personas = 662;
-- Juan Jose Tintinago -> JUAN JOSE TINTINANGO ROQUE (similitud 1.01) | antes: vacio
UPDATE imcreati_datam.personas SET i_correo = 'juantintinago@imcreativo.edu.co' WHERE id_personas = 667;
-- JUAN MANUEL AGUIRRE MORENO -> JUAN MANUEL AGUIRRE MORENO (similitud 1.05) | antes: vacio
UPDATE imcreati_datam.personas SET i_correo = 'j.manuel.aguirre@imcreativo.edu.co' WHERE id_personas = 678;
-- Juan Manuel Caicedo Marroquin -> JUAN MANUEL CAICEDO MARROQUIN (similitud 1.05) | antes: vacio
UPDATE imcreati_datam.personas SET i_correo = 'juancaicedo@imcreativo.edu.co' WHERE id_personas = 679;
-- JUAN MANUEL PAREDES MERA -> JUAN MANUEL PAREDES MERA (similitud 1.05) | antes: imcreativo@imcreativo.edu.co
UPDATE imcreati_datam.personas SET i_correo = 'jparedesmera@imcreativo.edu.co' WHERE id_personas = 674;
-- Juan Manuel Ulcue Morano -> JUAN MANUEL ULCUE MORANO (similitud 1.05) | antes: imcreativo@gmail.com
UPDATE imcreati_datam.personas SET i_correo = 'juan.ulcue@imcreativo.edu.co' WHERE id_personas = 676;
-- Juan Martin Aragon Meneces -> JUAN MARTIN ARAGON MENECES (similitud 1.05) | antes: 0
UPDATE imcreati_datam.personas SET i_correo = 'juanmartinaragon@imcreativo.edu.co' WHERE id_personas = 682;
-- Juan Martin Santacruz Cristancho -> JUAN MARTIN SANTACRUZ CRISTANCHO (similitud 1.05) | antes: 0
UPDATE imcreati_datam.personas SET i_correo = 'juan.santacruz@imcreativo.edu.co' WHERE id_personas = 681;
-- JUAN MARTIN TABORDA OROZCO -> JUAN MARTIN TABORDA OROZCO (similitud 1.05) | antes: AAA@gmail.com
UPDATE imcreati_datam.personas SET i_correo = 'juan.taborda@imcreativo.edu.co' WHERE id_personas = 680;
-- Juan Matias Narvadez Urbano -> JUAN MATIAS NARVAEZ URBANO (similitud 1.03) | antes: cpc8113@gmail.com
UPDATE imcreati_datam.personas SET i_correo = 'juanmnarvadez@imcreativo.edu.co' WHERE id_personas = 685;
-- Juan miguel Velasquez quintero -> JUAN MIGUEL VELASQUEZ QUINTERO (similitud 1.05) | antes: vacio
UPDATE imcreati_datam.personas SET i_correo = 'jvelasquezquintero@imcreativo.edu.co' WHERE id_personas = 687;
-- JUAN SEBASTIAN DAGUA CONDA -> JUAN SEBASTIAN DAGUA CONDA (similitud 1.05) | antes: cpc8113@gmail.com
UPDATE imcreati_datam.personas SET i_correo = 'juan.conda@imcreativo.edu.co' WHERE id_personas = 698;
-- JUAN SEBASTIAN GONZALEZ ANDRADE -> JUAN SEBASTIAN GONZALES ANDRADE (similitud 1.02) | antes: cpc8113@gmail.com
UPDATE imcreati_datam.personas SET i_correo = 'juan.gonzalez@imcreativo.edu.co' WHERE id_personas = 697;
-- Juan Sebastian Jimenez Garcia -> JUAN SEBASTIAN JIMENEZ GARCIA (similitud 1.05) | antes: cpc8113@gmail.com
UPDATE imcreati_datam.personas SET i_correo = 'juansebastian.jimenez@imcreativo.edu.co' WHERE id_personas = 696;
-- Juan Sebastian moncada -> JUAN SEBASTIAN MONCADA ORTIZ (similitud 1.04) | antes: imcreativo@gmail.com
UPDATE imcreati_datam.personas SET i_correo = 'juanmoncada@imcreativo.edu.co' WHERE id_personas = 699;
-- JUAN SEBASTIAN ZAPATA MONTILLA -> JUAN SEBASTIAN ZAPATA MONTILLA (similitud 1.05) | antes: imcreatico@gmail.com
UPDATE imcreati_datam.personas SET i_correo = 'juan.zapata@imcreativo.edu.co' WHERE id_personas = 700;
-- Juana Valentina Romero Sánchez -> JUANA VALENTINA ROMERO SANCHEZ (similitud 1.05) | antes: vacio
UPDATE imcreati_datam.personas SET i_correo = 'juanaromero@imcreativo.edu.co' WHERE id_personas = 708;
-- Julian Camilo Deans Guevara -> JULIAN CAMILO DEANS GEVARA (similitud 1.03) | antes: imcreativo@gmail.com
UPDATE imcreati_datam.personas SET i_correo = 'juliandeans@imcreativo.edu.co' WHERE id_personas = 713;
-- JULIAN DAVID BETANCOURT ANTE -> JULIAN DAVID BETANCOURT ANTE (similitud 1.05) | antes: imcreativo@gmail.com
UPDATE imcreati_datam.personas SET i_correo = 'julian.bernate@imcreativo.edu.co' WHERE id_personas = 714;
-- Julian David Narvaez Celis -> JULIAN DAVID NARVAEZ CELIS (similitud 1.05) | antes: vacio
UPDATE imcreati_datam.personas SET i_correo = 'jnarvaez@imcreativo.edu.co' WHERE id_personas = 1465;
-- Julian Felipe Moreno Rengifo -> JULIAN FELIPE MORENO RENGIFO (similitud 1.05) | antes: cpc8113@gmail.com
UPDATE imcreati_datam.personas SET i_correo = 'julian.moreno@imcreativo.edu.co' WHERE id_personas = 716;
-- Jussef Samir Ortega -> JUSSEF SAMIR ORTEGA TAQUEZ (similitud 1.04) | antes: vacio
UPDATE imcreati_datam.personas SET i_correo = 'jussefortega@imcreativo.edu.co' WHERE id_personas = 725;
-- Karen Brillyd Lasso Zapata -> KAREN BRILLID LASSO  ZAPATA (similitud 1.01) | antes: vacio
UPDATE imcreati_datam.personas SET i_correo = 'karenlasso@imcreativo.edu.co' WHERE id_personas = 726;
-- Karen Eliana Dizu -> KAREN ELIANA DIZU GIRALDO (similitud 1.04) | antes: imcreativo@gmail.com
UPDATE imcreati_datam.personas SET i_correo = 'karendizu@imcreativo.edu.co' WHERE id_personas = 728;
-- Karen lizeth Lopez rosales -> KAREN LIZETH LOPEZ ROSALES (similitud 1.05) | antes: imcreativo@imcreativo.edu.co
UPDATE imcreati_datam.personas SET i_correo = 'klopezrosales@imcreativo.edu.co' WHERE id_personas = 730;
-- Karen Viviana Banguero -> KAREN VIVIANA BANGUERO MINA (similitud 1.04) | antes: vacio
UPDATE imcreati_datam.personas SET i_correo = 'karenviviana@imcreativo.edu.co' WHERE id_personas = 735;
-- KAROL DAHIANA HERNANDEZ CASTILLO -> KAROL DAHIANA HERNANDEZ CASTILLO (similitud 1.05) | antes: imcreativo@hotmail
UPDATE imcreati_datam.personas SET i_correo = 'karol.hernandez@imcreativo.edu.co' WHERE id_personas = 738;
-- Karol Lizeth Gonzáles Alvarez -> KAROL LIZETH GONZALES ALVAREZ (similitud 1.05) | antes: vacio
UPDATE imcreati_datam.personas SET i_correo = 'karolgonzales@imcreativo.edu.co' WHERE id_personas = 1482;
-- Karoll Melissa Romero Sánchez -> KAROL MELISSA ROMERO SANCHEZ (similitud 1.03) | antes: vacio
UPDATE imcreati_datam.personas SET i_correo = 'karollmsanchez@imcreativo.edu.co' WHERE id_personas = 740;
-- Karol Tatiana Riascos -> KAROL TATIANA RIASCOS SANTACRUZ (similitud 1.04) | antes: imcreativo@hotmail,com
UPDATE imcreati_datam.personas SET i_correo = 'karolriascos@imcreativo.edu.co' WHERE id_personas = 744;
-- Katerin Dayana Sandoval -> KATERIN DAYANA SANDOVAL ORTEGA (similitud 1.04) | antes: imcreativo@gmail.com
UPDATE imcreati_datam.personas SET i_correo = 'katerinsandoval@imcreativo.edu.co' WHERE id_personas = 749;
-- Kelly obregón -> KELLY OBREGON (similitud 1.05) | antes: vacio
UPDATE imcreati_datam.personas SET i_correo = 'kellyobregon@imcreativo.edu.co' WHERE id_personas = 756;
-- Kelsy Lucumi Ante -> KELSY LUCUMI ANTE (similitud 1.05) | antes: imcreativo@gmail.com
UPDATE imcreati_datam.personas SET i_correo = 'kelsylucumi@imcreativo.edu.co' WHERE id_personas = 758;
-- KENIA NICOLE PINEDA RIOS -> KENIA NICOL PINEDA RIOS (similitud 1.03) | antes: imcreativo@hotmail.com
UPDATE imcreati_datam.personas SET i_correo = 'kenia.pineda@imcreativo.edu.co' WHERE id_personas = 759;
-- Kerany Pineda Realpe -> KERANY PINEDA REALPE (similitud 1.05) | antes: vacio
UPDATE imcreati_datam.personas SET i_correo = 'keranypineda@imcreativo.edu.co' WHERE id_personas = 1505;
-- KEVIN ANDRES LOPEZ AMAYA -> KEVIN ANDRES LOPEZ AMAYA (similitud 1.05) | antes: cpc8113@gmail.com
UPDATE imcreati_datam.personas SET i_correo = 'kevin.lopez@imcreativo.edu.co' WHERE id_personas = 766;
-- KEVIN ANDRES MOSQUERA GARCIA -> KEVIN ANDRES MOSQUERA GARCIA (similitud 1.05) | antes: vacio
UPDATE imcreati_datam.personas SET i_correo = 'kevin.mosquera@imcreativo.edu.co' WHERE id_personas = 765;
-- Kevin Daian Mosquera -> KEVIN DAIAN MOSQUERA VILLEGAS (similitud 1.04) | antes: imcreativo@hotmail.com
UPDATE imcreati_datam.personas SET i_correo = 'kevinmosquera@imcreativo.edu.co' WHERE id_personas = 768;
-- Laura isabela Lucumi zuñiga -> LAURA ISABELA LUCUMI ZUÑIGA (similitud 1.05) | antes: vacio
UPDATE imcreati_datam.personas SET i_correo = 'llucumizuniga@imcreativo.edu.co' WHERE id_personas = 781;
-- LAURA LORENA BETANCOURTH ANTE -> LAURA LORENA BETANCOURT ANTE (similitud 1.04) | antes: vacio
UPDATE imcreati_datam.personas SET i_correo = 'laura.betancourt@imcreativo.edu.co' WHERE id_personas = 783;
-- Laura manuela Guerrero solis -> LAURA MANUELA GUERRERO SOLIS (similitud 1.05) | antes: carolina@gmail.com
UPDATE imcreati_datam.personas SET i_correo = 'lguerrerosolis@imcreativo.edu.co' WHERE id_personas = 785;
-- Laura nohemy Campo roque -> LAURA NOHEMY CAMPO ROQUE (similitud 1.05) | antes: imcreativo@imcreativo.edu.co
UPDATE imcreati_datam.personas SET i_correo = 'lcamporoque@imcreativo.edu.co' WHERE id_personas = 787;
-- Laura Sofia Benitez -> LAURA SOFIA BENITEZ RAMIREZ (similitud 1.04) | antes: imcreativo@gmail.com
UPDATE imcreati_datam.personas SET i_correo = 'laurabenitez@imcreativo.edu.co' WHERE id_personas = 793;
-- Laura Sofia Garcia Escobar -> LAURA SOFIA GARCIA ESCOBAR (similitud 1.05) | antes: imcreativo@gmail.com
UPDATE imcreati_datam.personas SET i_correo = 'laura.garcia@imcreativo.edu.co' WHERE id_personas = 790;
-- Laura Sofia Sandoval Pinzon -> LAURA SOFIA SANDOVAL PINZON (similitud 1.05) | antes: 0
UPDATE imcreati_datam.personas SET i_correo = 'laura.sandoval@imcreativo.edu.co' WHERE id_personas = 792;
-- Laura sofia Chala medina -> LAURA SOFÍA CHALA MEDINA (similitud 1.05) | antes: vacio
UPDATE imcreati_datam.personas SET i_correo = 'lchalamedina@imcreativo.edu.co' WHERE id_personas = 796;
-- Laura Valentina Pino Jiménez -> LAURA VALENTINA PINO JIMENEZ (similitud 1.05) | antes: cpc8113@gmail.com
UPDATE imcreati_datam.personas SET i_correo = 'laurapino@imcreativo.edu.co' WHERE id_personas = 799;
-- Leidy mariana Granobles calambas -> LEIDY MARIANA GRANOBLES CALAMBAS (similitud 1.05) | antes: imcreativo@imcreativo.edu.co
UPDATE imcreati_datam.personas SET i_correo = 'lgranoblescalambas@imcreativo.edu.co' WHERE id_personas = 810;
-- LEZLY SARAY NARAEZ BANDERAS -> LEZLY SARAY NARVAEZ BANDERAS (similitud 1.03) | antes: cpc8113@gmail.com
UPDATE imcreati_datam.personas SET i_correo = 'lezly.narvaez@imcreativo.edu.co' WHERE id_personas = 818;
-- Liam Didier Carrasco Díaz -> LIAM DIDIER CARRASCO DIAZ (similitud 1.05) | antes: imcreativo@imcreativo.edu.co
UPDATE imcreati_datam.personas SET i_correo = 'liamcarrasco@imcreativo.edu.co' WHERE id_personas = 819;
-- Liam Gael Soto Teran -> LIAM GAEL SOTO TERAN (similitud 1.05) | antes: cpc8113@gmail.com
UPDATE imcreati_datam.personas SET i_correo = 'lsototeran@imcreativo.edu.co' WHERE id_personas = 820;
-- Liam Santiago Ortiz Tenorio -> LIAM SANTIAGO ORTIZ TENORIO (similitud 1.05) | antes: cpc8113@gmail.com
UPDATE imcreati_datam.personas SET i_correo = 'liamortiz@imcreativo.edu.co' WHERE id_personas = 821;
-- Liam Yael Narvaez Urbano -> LIAM YAEL NARVAEZ URBANO (similitud 1.05) | antes: cpc8113@gmail.com
UPDATE imcreati_datam.personas SET i_correo = 'liamyael@imcreativo.edu.co' WHERE id_personas = 822;
-- Lian daniel Ruiz zapata -> LIAN DANIEL RUIZ ZAPATA (similitud 1.05) | antes: vacio
UPDATE imcreati_datam.personas SET i_correo = 'lruizzapata@imcreativo.edu.co' WHERE id_personas = 826;
-- Lian Guadalupe Arteaga Parreño -> LIAN GUADALUPE ARTEAGA PARREÑO (similitud 1.05) | antes: vacio
UPDATE imcreati_datam.personas SET i_correo = 'guadalupearteaga@imcreativo.edu.co' WHERE id_personas = 1459;
-- Lian jared Cadena ruiz -> LIAN JARED CADENA RUIZ (similitud 1.05) | antes: vacio
UPDATE imcreati_datam.personas SET i_correo = 'lcadenaruiz@imcreativo.edu.co' WHERE id_personas = 829;
-- Lian Rios viafara -> LIAN RIOS VIAFARA (similitud 1.05) | antes: imcreativo@imcreativo.edu.co
UPDATE imcreati_datam.personas SET i_correo = 'lriosviafara@imcreativo.edu.co' WHERE id_personas = 824;
-- Libnny Dayali Taconas Ramos -> LIBNNY DAYALI TOCONAS RAMOS (similitud 1.01) | antes: vacio
UPDATE imcreati_datam.personas SET i_correo = 'ltaconasramos@imcreativo.edu.co' WHERE id_personas = 1522;
-- Linda Salome Lata Guetio -> LINDA SALOME LATA GUETIO (similitud 1.05) | antes: vacio
UPDATE imcreati_datam.personas SET i_correo = 'lindalata@imcreativo.edu.co' WHERE id_personas = 1492;
-- LISNEY CAMILA PADILLA  FERNANDEZ -> LISNEY CAMILA PADILLA FERNANDEZ (similitud 1.05) | antes: cpc8113@gmail.com
UPDATE imcreati_datam.personas SET i_correo = 'lisney.padilla@imcreativo.edu.co' WHERE id_personas = 841;
-- Lizeth Gabriela Conejo -> LIZETH GABRIELA CONEJO RINCON (similitud 1.04) | antes: vacio
UPDATE imcreati_datam.personas SET i_correo = 'gabrielaconejo@imcreativo.edu.co' WHERE id_personas = 843;
-- Luciana Palacios Diaz -> LUCIANA PALACIOS DIAZ (similitud 1.05) | antes: vacio
UPDATE imcreati_datam.personas SET i_correo = 'luciana.palacios@imcreativo.edu.co' WHERE id_personas = 848;
-- LUCIANA ROMERO GOMEZ -> LUCIANA ROMERO GOMEZ (similitud 1.05) | antes: cpc8113@gmail.com
UPDATE imcreati_datam.personas SET i_correo = 'luciana.romero@imcreativo.edu.co' WHERE id_personas = 849;
-- Luis Felipe Claros -> LUIS FELIPE Claros Lopez (similitud 1.04) | antes: vacio
UPDATE imcreati_datam.personas SET i_correo = 'luisclaros@imcreativo.edu.co' WHERE id_personas = 860;
-- LUIS FELIPE HOYOS BRAVO -> LUIS FELIPE HOYOS BRAVO (similitud 1.05) | antes: imcreativo@hotmail.com
UPDATE imcreati_datam.personas SET i_correo = 'luis.hoyos@imcreativo.edu.co' WHERE id_personas = 861;
-- Luis miguel Diaz lopez -> LUIS MIGUEL DIAZ LOPEZ (similitud 1.05) | antes: imcreativo@imcreativo.edu.co
UPDATE imcreati_datam.personas SET i_correo = 'ldiazlopez@imcreativo.edu.co' WHERE id_personas = 864;
-- LUIS SANTIAGO PAREDES OLIVEROS -> LUIS SANTIAGO PAREDES OLIVEROS (similitud 1.05) | antes: cpc8113@gmail.com
UPDATE imcreati_datam.personas SET i_correo = 'luis.paredes@imcreativo.edu.co' WHERE id_personas = 868;
-- Luisa Daliana Monrroy Zuluaga -> LUISA DALIANA MONRROY ZULUAGA (similitud 1.05) | antes: cpc8113@gmail.com
UPDATE imcreati_datam.personas SET i_correo = 'luisa.monrroy@imcreativo.edu.co' WHERE id_personas = 871;
-- Mabel Lizeth Muñoz -> MABEL LIZETH MUÑOZ RIVERA (similitud 1.04) | antes: imcreativo@gmail.com
UPDATE imcreati_datam.personas SET i_correo = 'mabelmunos@imcreativo.edu.co' WHERE id_personas = 880;
-- Madelyn Cifuentes Muñoz -> MADELYN Cifuentes Muñoz (similitud 1.05) | antes: vacio
UPDATE imcreati_datam.personas SET i_correo = 'madelyn.cifuentes@imcreativo.edu.co' WHERE id_personas = 882;
-- Mael Gabriel Tombe Rincon -> MAEL GABRIEL TOMBE RINCON (similitud 1.05) | antes: cpc8113@gmail.com
UPDATE imcreati_datam.personas SET i_correo = 'mtomberincon@imcreativo.edu.co' WHERE id_personas = 884;
-- Maia alejandra sanchez ruales -> MAIA ALEJANDRA SANCHEZ RUALES (similitud 1.05) | antes: cpc8113@gmail.com
UPDATE imcreati_datam.personas SET i_correo = 'maia.sanchez@imcreativo.edu.co' WHERE id_personas = 885;
-- Maicol stiven Calambas cuene -> MAICOL STIVEN CALAMBAS CUENE (similitud 1.05) | antes: imcreativo@imcreativo.edu.co
UPDATE imcreati_datam.personas SET i_correo = 'mcalambascuene@imcreativo.edu.co' WHERE id_personas = 889;
-- MAILY GABRIELA VELASQUEZ PILLIMUE -> MAILY GABRIELA VASQUEZ PILLIMUE (similitud 1.02) | antes: imcreativo@gmail.com
UPDATE imcreati_datam.personas SET i_correo = 'maily.velasquez@imcreativo.edu.co' WHERE id_personas = 891;
-- Mailyn Mariana Medina Díaz -> MAILYN MARIANA MEDINA DIAZ (similitud 1.05) | antes: vacio
UPDATE imcreati_datam.personas SET i_correo = 'mmedinadiaz@imcreativo.edu.co' WHERE id_personas = 1517;
-- MAITHE CARO CORREA -> MAITHE CARO CORREA (similitud 1.05) | antes: imcreativo@gmail.com
UPDATE imcreati_datam.personas SET i_correo = 'maithe.caro@imcreativo.edu.co' WHERE id_personas = 894;
-- Manuel Alejandro Posada -> MANUEL ALEJANDRO POSADA GONZALEZ (similitud 1.04) | antes: imcreativo@hotmail,com
UPDATE imcreati_datam.personas SET i_correo = 'manuelposada@imcreativo.edu.co' WHERE id_personas = 895;
-- Manuela Mina Mera -> MANUELA MINA MERA (similitud 1.05) | antes: vacio
UPDATE imcreati_datam.personas SET i_correo = 'manuelamina@imcreativo.edu.co' WHERE id_personas = 1493;
-- Marcela Buitrago Montoya -> MARCELA BUITRAGO MONTOYA (similitud 1.05) | antes: cpc8113@gmail.com
UPDATE imcreati_datam.personas SET i_correo = 'mercela.b@imcreativo.edu.co' WHERE id_personas = 898;
-- Mari paz Gembuel -> MARI PAZ GEMBUEL CAMPO (similitud 1.04) | antes: imcreativo@gmail.com
UPDATE imcreati_datam.personas SET i_correo = 'maripazgembuel@imcreativo.edu.co' WHERE id_personas = 900;
-- María Angel Vargas Marin -> MARIA ANGEL VARGAS MARIN (similitud 1.05) | antes: vacio
UPDATE imcreati_datam.personas SET i_correo = 'mariavargas@imcreativo.edu.co' WHERE id_personas = 908;
-- María Antonia Insusaty Solarte -> MARIA ANTONIA Insasaty Solarte (similitud 1.02) | antes: vacio
UPDATE imcreati_datam.personas SET i_correo = 'mariasolarte@imcreativo.edu.co' WHERE id_personas = 909;
-- Maria Camila Jojoa -> MARIA CAMILA Jojoa Pino (similitud 1.04) | antes: vacio
UPDATE imcreati_datam.personas SET i_correo = 'mariajojoa@imcreativo.edu.co' WHERE id_personas = 918;
-- Maria Camila Obando banguero -> MARIA CAMILA OBANDO BANGUERO (similitud 1.05) | antes: vacio
UPDATE imcreati_datam.personas SET i_correo = 'maria.obando@imcreativo.edu.co' WHERE id_personas = 911;
-- Maria camila Quiceno balladales -> MARIA CAMILA QUICENO BALLADALES (similitud 1.05) | antes: imcreatico@gmail.com
UPDATE imcreati_datam.personas SET i_correo = 'mquicenoballadales@imcreativo.edu.co' WHERE id_personas = 920;
-- Maria Camila Rincon -> MARIA CAMILA Rincon Mejia (similitud 1.04) | antes: vacio
UPDATE imcreati_datam.personas SET i_correo = 'mariarincon@imcreativo.edu.co' WHERE id_personas = 917;
-- MARIA CAMILA SIMBAQUEBA ESCOBAR -> MARIA CAMILA SIMBAQUERA ESCOBAR (similitud 1.02) | antes: 0
UPDATE imcreati_datam.personas SET i_correo = 'maria.simbaqueba@imcreativo.edu.co' WHERE id_personas = 913;
-- Maria Camila Velez Morales -> MARIA CAMILA VELEZ MORALES (similitud 1.05) | antes: vacio
UPDATE imcreati_datam.personas SET i_correo = 'camilavelez@imcreativo.edu.co' WHERE id_personas = 925;
-- Maria de los angeles Varon jimenez -> MARIA DE LOS ANGELES VARON JIMENZ (similitud 1.03) | antes: 0
UPDATE imcreati_datam.personas SET i_correo = 'mvaronjimenez@imcreativo.edu.co' WHERE id_personas = 931;
-- MARIA DEL MAR SOTO YUCO -> MARIA DEL MAR SOTO YUCO (similitud 1.05) | antes: 0
UPDATE imcreati_datam.personas SET i_correo = 'maria.soto@imcreativo.edu.co' WHERE id_personas = 933;
-- María Guadalupe Vargas Salguero -> MARIA GUADALUPE VARGAS SALGERO (similitud 1.03) | antes: vacio
UPDATE imcreati_datam.personas SET i_correo = 'guadalupevargas@imcreativo.edu.co' WHERE id_personas = 1475;
-- María Isabel Montealegre Garzón -> MARIA ISABEL MONTEALEGRE GARZON (similitud 1.05) | antes: vacio
UPDATE imcreati_datam.personas SET i_correo = 'mariagarzon@imcreativo.edu.co' WHERE id_personas = 1530;
-- MARIA JOSE CARABALI CANDELO -> MARIA JOSE Carabali Candelo (similitud 1.05) | antes: vacio
UPDATE imcreati_datam.personas SET i_correo = 'mcarabalicandelo@imcreativo.edu.co' WHERE id_personas = 949;
-- Maria Jose Marin -> MARIA JOSE Marin Moncada (similitud 1.04) | antes: vacio
UPDATE imcreati_datam.personas SET i_correo = 'mariamarin@imcreativo.edu.co' WHERE id_personas = 947;
-- María José Ossa Andrade -> MARIA JOSE OSSA ANDRADE (similitud 1.05) | antes: 0
UPDATE imcreati_datam.personas SET i_correo = 'maraj.andrade@imcreativo.edu.co' WHERE id_personas = 946;
-- MARIA JOSE PANTOJA BUITRON -> MARIA JOSE PANTOJA BUITRON (similitud 1.05) | antes: imcreativo@gmail.com
UPDATE imcreati_datam.personas SET i_correo = 'maria.pantoja@imcreativo.edu.co' WHERE id_personas = 951;
-- MARIA JOSE QUIÑONES RAMIREZ -> MARIA JOSE QUIÑONES RAMIREZ (similitud 1.05) | antes: cpc8113@gmail.com
UPDATE imcreati_datam.personas SET i_correo = 'mariajose.ramirez@imcreativo.edu.co' WHERE id_personas = 943;
-- Maria Luisa Serna Rico -> MARIA LUISA SERNA RICO (similitud 1.05) | antes: imcreativo@imcreativo.edu.co
UPDATE imcreati_datam.personas SET i_correo = 'mariaserna@imcreativo.edu.co' WHERE id_personas = 959;
-- Maria Paz Mosquera Meneses -> MARIA PAZ MOSQUERA MENECES (similitud 1.01) | antes: vacio
UPDATE imcreati_datam.personas SET i_correo = 'mariamosquera@imcreativo.edu.co' WHERE id_personas = 1527;
-- MARIA YESENIA BALANTA BALANTA -> MARIA YESENIA BALANTA (similitud 1.05) | antes: vacio
UPDATE imcreati_datam.personas SET i_correo = 'maria.balanta@imcreativo.edu.co' WHERE id_personas = 966;
-- Mariana Ausique Garzon -> MARIANA AUSIQUE GARZON (similitud 1.05) | antes: cpc8113@gmail.com
UPDATE imcreati_datam.personas SET i_correo = 'mariana.ausique@imcreativo.edu.co' WHERE id_personas = 974;
-- Mariana Bernate Carvajal -> MARIANA BERNATE CARVAJAL (similitud 1.05) | antes: cpc8113@gmail.com
UPDATE imcreati_datam.personas SET i_correo = 'marianabernate@imcreativo.edu.co' WHERE id_personas = 976;
-- Mariana Camila Conda Robledo -> MARIANA CAMILA CONDA ROBLEDO (similitud 1.05) | antes: vacio
UPDATE imcreati_datam.personas SET i_correo = 'marianaconda@imcreativo.edu.co' WHERE id_personas = 1488;
-- Mariana Garcia carabali -> MARIANA GARCIA CARABALI (similitud 1.05) | antes: cpc8113@gmail.com
UPDATE imcreati_datam.personas SET i_correo = 'mgarciacarabali@imcreativo.edu.co' WHERE id_personas = 968;
-- Mariana Gutierrez Realpe -> MARIANA GUTIERREZ REALPE (similitud 1.05) | antes: imcreativo@gmail.com
UPDATE imcreati_datam.personas SET i_correo = 'mariana.gutierrrez@imcreativo.edu.co' WHERE id_personas = 975;
-- MARIANA MORENO COLLAZOS -> MARIANA MORENO COLLAZOS (similitud 1.05) | antes: cpc8113@gmail.com
UPDATE imcreati_datam.personas SET i_correo = 'mariana.moreno@imcreativo.edu.co' WHERE id_personas = 978;
-- Mariana Villareal Betancour -> MARIANA VILLAREAL BETANCOUR (similitud 1.05) | antes: vacio
UPDATE imcreati_datam.personas SET i_correo = 'mvillareal@imcreativo.edu.co' WHERE id_personas = 1450;
-- Mariangel Cuetia Sanchez -> MARIANGEL CUETIA SANCHEZ (similitud 1.05) | antes: vacio
UPDATE imcreati_datam.personas SET i_correo = 'mcuetiasanchez@imcreativo.edu.co' WHERE id_personas = 1520;
-- Mariangel Ledezma carabali -> MARIANGEL LEDEZMA CARABALI (similitud 1.05) | antes: vacio
UPDATE imcreati_datam.personas SET i_correo = 'mledezmacarabali@imcreativo.edu.co' WHERE id_personas = 987;
-- Marien Estrella Sanchez Avendaño -> MARIEN ESTRELLA SANCHEZ AVENDANO (similitud 1.05) | antes: cpc8113@gmail.com
UPDATE imcreati_datam.personas SET i_correo = 'marien.sanchez@imcreativo.edu.co' WHERE id_personas = 992;
-- Martin Alvarez molina -> MARTIN ALVAREZ MOLINA (similitud 1.05) | antes: imcreativo@gmail.com
UPDATE imcreati_datam.personas SET i_correo = 'malvarezmolina@imcreativo.edu.co' WHERE id_personas = 997;
-- Martin Bravo diaz -> MARTIN BRAVO DIAZ (similitud 1.05) | antes: cpc8113@gmail.com
UPDATE imcreati_datam.personas SET i_correo = 'mbravodiaz@imcreativo.edu.co' WHERE id_personas = 998;
-- Martin Francisco Ruco Lasprilla -> MARTIN FRANSISCO RUCO LASPRILLA (similitud 1.02) | antes: vacio
UPDATE imcreati_datam.personas SET i_correo = 'martinruco@imcreativo.edu.co' WHERE id_personas = 1497;
-- Martin Posso Rivera -> MARTIN Posso Rivera (similitud 1.05) | antes: vacio
UPDATE imcreati_datam.personas SET i_correo = 'martin.posso@imcreativo.edu.co' WHERE id_personas = 999;
-- Martin Quinto viafara -> MARTIN QUINTO VIAFARA (similitud 1.05) | antes: cpc8113@gmail.com
UPDATE imcreati_datam.personas SET i_correo = 'mquintoviafara@imcreativo.edu.co' WHERE id_personas = 1001;
-- Martin Samboni tabares -> MARTIN SAMBONI TABARES (similitud 1.05) | antes: 0
UPDATE imcreati_datam.personas SET i_correo = 'msambonitabares@imcreativo.edu.co' WHERE id_personas = 1000;
-- Martin sebastian Ansasoy benitez -> MARTIN SEBASTIAN ANSASOY BENITEZ (similitud 1.05) | antes: imcreatico@gmail.com
UPDATE imcreati_datam.personas SET i_correo = 'mansasoybenitez@imcreativo.edu.co' WHERE id_personas = 1003;
-- martina recoman fernandez -> MARTINA RECOMAN FERNANDEZ (similitud 1.05) | antes: cpc8113@gmail.com
UPDATE imcreati_datam.personas SET i_correo = 'martina.recoman@imcreativo.edu.co' WHERE id_personas = 1004;
-- MARVIN ANDRES RACINES VASQUEZ -> MARVIN ANDRES RACINES VASQUEZ (similitud 1.05) | antes: imcreatico@gmail.com
UPDATE imcreati_datam.personas SET i_correo = 'marvin.racines@imcreativo.edu.co' WHERE id_personas = 1005;
-- Maryuri Garces Velasco -> MARYURI GARCES VELAZCO (similitud 1.01) | antes: imcreativo@gmail.com
UPDATE imcreati_datam.personas SET i_correo = 'maryurigarces@imcreativo.edu.co' WHERE id_personas = 1006;
-- Mateo Gonzáles Mancilla -> MATEO GONZALES MANCILLA (similitud 1.05) | antes: vacio
UPDATE imcreati_datam.personas SET i_correo = 'mgonzales@imcreativo.edu.co' WHERE id_personas = 1463;
-- Mathias Zambrano erazo -> MATHIAS ZAMBRANO ERAZO (similitud 1.05) | antes: 0
UPDATE imcreati_datam.personas SET i_correo = 'mzambranoerazo@imcreativo.edu.co' WHERE id_personas = 1012;
-- Matias Dagua amaya -> MATIAS DAGUA AMAYA (similitud 1.05) | antes: cpc8113@gmail.com
UPDATE imcreati_datam.personas SET i_correo = 'matias.dagua@imcreativo.edu.co' WHERE id_personas = 1021;
-- Matias Fernandez mina -> MATIAS FERNANDEZ MINA (similitud 1.05) | antes: imcreativo@gmail.com
UPDATE imcreati_datam.personas SET i_correo = 'mfernandezmina@imcreativo.edu.co' WHERE id_personas = 1023;
-- Matias Garzon mera -> MATIAS GARZON MERA (similitud 1.05) | antes: vacio
UPDATE imcreati_datam.personas SET i_correo = 'mgarzonmera@imcreativo.edu.co' WHERE id_personas = 1025;
-- Mathias Lopez Navia -> MATIAS LOPEZ NAVIA (similitud 1.01) | antes: imcreativo@gmail.com
UPDATE imcreati_datam.personas SET i_correo = 'mathiaslopez@imcreativo.edu.co' WHERE id_personas = 1016;
-- Matias Nazarit rotavista -> MATIAS NAZARIT ROTAVISTA (similitud 1.05) | antes: vacio
UPDATE imcreati_datam.personas SET i_correo = 'mnazaritrotavista@imcreativo.edu.co' WHERE id_personas = 1017;
-- MATTHEW GIL GARCIA -> MATTHEW GIL GARCIA (similitud 1.05) | antes: cpc8113@gmail.com
UPDATE imcreati_datam.personas SET i_correo = 'matthew.gil@imcreativo.edu.co' WHERE id_personas = 1026;
-- MAUREEN ZOHEMY CAMPAÑA HERNANDEZ -> MAUREN ZOHEMY CAMPAÑA HERNANDEZ (similitud 1.03) | antes: imcreativo@gmail.com
UPDATE imcreati_datam.personas SET i_correo = 'maureen.campana@imcreativo.edu.co' WHERE id_personas = 1027;
-- Max Alejandro Lopez  Urtatis -> MAX ALEJANDRO LOPEZ URTATIS (similitud 1.05) | antes: 0
UPDATE imcreati_datam.personas SET i_correo = 'max.lopez@imcreativo.edu.co' WHERE id_personas = 1029;
-- Maximo Ansasoy Benitez -> MAXIMO ANSASOY BENITEZ (similitud 1.05) | antes: imcreativo@imcreativo.edu.co
UPDATE imcreati_datam.personas SET i_correo = 'maximoansasoybenitez@imcreativo.edu.co' WHERE id_personas = 1030;
-- MELANI DANIELA RODRIGUEZ GONZALEZ -> MELANI DANIELA RODRIGUEZ GONZALES (similitud 1.02) | antes: imcreativo@imcreativo.edu.co
UPDATE imcreati_datam.personas SET i_correo = 'melani.rodriguez@imcreativo.edu.co' WHERE id_personas = 1033;
-- Melanie Sofia Ruiz Popayán -> MELANIE SOFIA RUIZ POPAYAN (similitud 1.05) | antes: vacio
UPDATE imcreati_datam.personas SET i_correo = 'melanieruiz@imcreativo.edu.co' WHERE id_personas = 1466;
-- Melany kamila Cruz cerón -> MELANY KAMILA CRUZ CERON (similitud 1.05) | antes: imcreativo@imcreativo.edu.co
UPDATE imcreati_datam.personas SET i_correo = 'mcruzceron@imcreativo.edu.co' WHERE id_personas = 1036;
-- MERARI SANCHEZ PEÑA -> MERARI SANCHEZ PEÑA (similitud 1.05) | antes: vacio
UPDATE imcreati_datam.personas SET i_correo = 'merary.sanchez@imcreativo.edu.co' WHERE id_personas = 1039;
-- Merilyn Fernanda Vallejo -> MERILYM FERNANDA VALLEJO REBOLLEDO (similitud 1.00) | antes: imcreativo@gmail.com
UPDATE imcreati_datam.personas SET i_correo = 'merilynvallejo@imcreativo.edu.co' WHERE id_personas = 1040;
-- Mia salome Moya gomez -> MIA SALOME MOYA GOMEZ (similitud 1.05) | antes: vacio
UPDATE imcreati_datam.personas SET i_correo = 'mmoyagomez@imcreativo.edu.co' WHERE id_personas = 1043;
-- Michel Fernanda Rosero -> MICHELL FERNANDA ROSERO CORTES (similitud 1.02) | antes: imcreativo@gmail.com
UPDATE imcreati_datam.personas SET i_correo = 'michelrosero@imcreativo.edu.co' WHERE id_personas = 1051;
-- Miguel Angel Alvarez Pechene -> MIGUEL ANGEL ALVAREZ PECHENE (similitud 1.05) | antes: vacio
UPDATE imcreati_datam.personas SET i_correo = 'migel.alvarez@imcreativo.edu.co' WHERE id_personas = 1066;
-- MIGUEL ANGEL ARBOLEDA MONTENEGRO -> MIGUEL ANGEL Arboleda Montenegro (similitud 1.05) | antes: vacio
UPDATE imcreati_datam.personas SET i_correo = 'miguel.arboleda@imcreativo.edu.co' WHERE id_personas = 1069;
-- Miguel Angel Lasso -> MIGUEL ANGEL LASSO BEDOYA (similitud 1.04) | antes: cpc8113@gmail.com
UPDATE imcreati_datam.personas SET i_correo = 'mlasso@imcreativo.edu.co' WHERE id_personas = 1055;
-- Miguel Angel Sánchez Villanueva -> MIGUEL ANGEL Sanchez Villanueva (similitud 1.05) | antes: vacio
UPDATE imcreati_datam.personas SET i_correo = 'miguelvsanchez@imcreativo.edu.co' WHERE id_personas = 1067;
-- Miguel Angel Vallejo -> MIGUEL ANGEL VALLEJO BURBANO (similitud 1.04) | antes: imcreatico@gmail.com
UPDATE imcreati_datam.personas SET i_correo = 'miguelvallejo@imcreativo.edu.co' WHERE id_personas = 1060;
-- Miguel santiago Acosta arenas -> MIGUEL SANTIAGO ACOSTA ARENAS (similitud 1.05) | antes: miguelsantiago@gmail.com
UPDATE imcreati_datam.personas SET i_correo = 'macostaarenas@imcreativo.edu.co' WHERE id_personas = 1073;
-- Naia Martina Mora Diaz -> NAIA MARTINA MORA DIAZ (similitud 1.05) | antes: cpc8113@gmail.com
UPDATE imcreati_datam.personas SET i_correo = 'naia.mora@imcreativo.edu.co' WHERE id_personas = 1078;
-- Natalia Jordan Castro -> NATALIA JORDAN CASTRO (similitud 1.05) | antes: imcreativo@gmail.com
UPDATE imcreati_datam.personas SET i_correo = 'nataliajordan@imcreativo.edu.co' WHERE id_personas = 1084;
-- NATALIA MOSQUERA VELEZ -> NATALIA MOSQUERA VELEZ (similitud 1.05) | antes: imcreativo@hotmail.com
UPDATE imcreati_datam.personas SET i_correo = 'natalia.mosquera@imcreativo.edu.co' WHERE id_personas = 1083;
-- Nataly Alejandra Sánchez Díaz -> NATALY ALEJANDRA SANCHEZ DIAZ (similitud 1.05) | antes: cpc8113@gmail.com
UPDATE imcreati_datam.personas SET i_correo = 'natalysanchez@imcreativo.edu.co' WHERE id_personas = 1086;
-- neiver Santiago Díaz Valencia -> NEIVER SANTIAGO Valencia Diaz (similitud 1.05) | antes: vacio
UPDATE imcreati_datam.personas SET i_correo = 'neiverdiaz@imcreativo.edu.co' WHERE id_personas = 1090;
-- Nicolas Andres Lonndoño -> NICOLAS ANDRES LONDOÑO (similitud 1.02) | antes: imcreativo@imcreativo.edu.co
UPDATE imcreati_datam.personas SET i_correo = 'nlonndono@imcreativo.edu.co' WHERE id_personas = 1105;
-- Nicolas david Guerrero rivera -> NICOLAS DAVID GUERRERO RIVERA (similitud 1.05) | antes: imcreativo@imcreativo.edu.co
UPDATE imcreati_datam.personas SET i_correo = 'nguerrerorivera@imcreativo.edu.co' WHERE id_personas = 1106;
-- Nicolás Fernando Murillo Valencia -> NICOLAS FERNANDO MURILLO VALENCIA (similitud 1.05) | antes: imcreativo@imcreativo.edu.co
UPDATE imcreati_datam.personas SET i_correo = 'nmurillovalencia@imcreativo.edu.co' WHERE id_personas = 1107;
-- NICOLAS IMBACHI GUEVARA -> NICOLAS IMBACHI GUEVARA (similitud 1.05) | antes: cpc8113@gmail.com
UPDATE imcreati_datam.personas SET i_correo = 'nicolas.imbachi@imcreativo.edu.co' WHERE id_personas = 1099;
-- NICOLL CERQUERA MANCILLA -> NICOLL CERQUERA MANCILLA (similitud 1.05) | antes: 0
UPDATE imcreati_datam.personas SET i_correo = 'nicoll.cerquera@imcreativo.edu.co' WHERE id_personas = 1108;
-- Nicolle Delgado rodriguez -> NICOLLE DELGADO RODRIGUEZ (similitud 1.05) | antes: imcreativo@imcreativo.edu.co
UPDATE imcreati_datam.personas SET i_correo = 'ndelgadorodriguez@imcreativo.edu.co' WHERE id_personas = 1109;
-- Nikolas Ortega Taquez -> NIKOLAS ORTEGA TAQUEZ (similitud 1.05) | antes: cpc8113@gmail.com
UPDATE imcreati_datam.personas SET i_correo = 'nikolas.ortega@imcreativo.edu.co' WHERE id_personas = 1114;
-- nikolas perdomo perez -> NIKOLAS PERDOMO PEREZ (similitud 1.05) | antes: vacio
UPDATE imcreati_datam.personas SET i_correo = 'nikolas.perdomo@imcreativo.edu.co' WHERE id_personas = 1113;
-- Obed emmanuel Viluche campo -> OBED EMMANUEL VILUCHE CAMPO (similitud 1.05) | antes: vacio
UPDATE imcreati_datam.personas SET i_correo = 'oviluchecampo@imcreativo.edu.co' WHERE id_personas = 1116;
-- Oriana Illo Cano -> ORIANA ILLO CANO (similitud 1.05) | antes: vacio
UPDATE imcreati_datam.personas SET i_correo = 'orianaillo@imcreativo.edu.co' WHERE id_personas = 1486;
-- Oriana Michell Villano Zapata -> ORIANA MICHELL VILLANO ZAPATA (similitud 1.05) | antes: vacio
UPDATE imcreati_datam.personas SET i_correo = 'oriana.villano@imcreativo.edu.co' WHERE id_personas = 1119;
-- ORIANA DAZA CIFUENTES -> ORIANNA DAZA CIFUENTES (similitud 1.01) | antes: imcreatico@gmail.com
UPDATE imcreati_datam.personas SET i_correo = 'oriana.daza@imcreativo.edu.co' WHERE id_personas = 1120;
-- Oscar josue Cortes paredes -> OSCAR JOSUE CORTES PAREDES (similitud 1.05) | antes: vacio
UPDATE imcreati_datam.personas SET i_correo = 'ocortesparedes@imcreativo.edu.co' WHERE id_personas = 1124;
-- Oskar CHILITO MOLINA -> OSKAR CHILITO MOLINA (similitud 1.05) | antes: cpc8113@gmail.com
UPDATE imcreati_datam.personas SET i_correo = 'oskar.chilito@imcreativo.edu.co' WHERE id_personas = 1125;
-- PALOMA MONTENEGRO FLOREZ -> PALOMA MONTENEGRO FLOREZ (similitud 1.05) | antes: cpc8113@gmail.com
UPDATE imcreati_datam.personas SET i_correo = 'paloma.montenegro@imcreativo.edu.co' WHERE id_personas = 1129;
-- Paula Andrea Montenegro -> PAULA ANDREA MONTENEGRO Q. (similitud 1.04) | antes: imcreativo@gmail.com
UPDATE imcreati_datam.personas SET i_correo = 'paulamontenegro@imcreativo.edu.co' WHERE id_personas = 1137;
-- Paula Filigrama Tafur -> PAULA FILIGRAMA TAFUR (similitud 1.05) | antes: vacio
UPDATE imcreati_datam.personas SET i_correo = 'paulatafur@imcreativo.edu.co' WHERE id_personas = 1510;
-- Paula saray Rivas ducan -> PAULA SARAY RIVAS DUCAN (similitud 1.05) | antes: imcreativo@imcreativo.edu.co
UPDATE imcreati_datam.personas SET i_correo = 'privasducan@imcreativo.edu.co' WHERE id_personas = 1139;
-- Renata Mosquera Villafañe -> RENATA MOSQUERA VILLAFAÑE (similitud 1.05) | antes: cpc8113@gmail.com
UPDATE imcreati_datam.personas SET i_correo = 'rmosqueravillafane@imcreativo.edu.co' WHERE id_personas = 1150;
-- Ricardo Zapata Meneses -> RICARDO ZAPATA MENESES (similitud 1.05) | antes: vacio
UPDATE imcreati_datam.personas SET i_correo = 'ricardozapata@imcreativo.edu.co' WHERE id_personas = 1151;
-- Rihanna celeste Solarte higidio -> RIHANNA CELESTE SOLARTE HIGIDO (similitud 1.03) | antes: rihanna@gmail.com
UPDATE imcreati_datam.personas SET i_correo = 'rsolartehigidio@imcreativo.edu.co' WHERE id_personas = 1152;
-- RONALD RUIZ LOPEZ -> RONALD RUIZ LOPEZ (similitud 1.05) | antes: vacio
UPDATE imcreati_datam.personas SET i_correo = 'rruizlopez@imcreativo.edu.co' WHERE id_personas = 1503;
-- ROSA CATALINA CONDA VIVEROS -> ROSA CATALINA Conda Viveros (similitud 1.05) | antes: vacio
UPDATE imcreati_datam.personas SET i_correo = 'rosa.conda@imcreativo.edu.co' WHERE id_personas = 1156;
-- Rosa María Ramírez Torres -> ROSA MARIA RAMIREZ TORRES (similitud 1.05) | antes: vacio
UPDATE imcreati_datam.personas SET i_correo = 'rosamaria@imcreativo.edu.co' WHERE id_personas = 1157;
-- Roselyn Dayana Ulcue Perea -> ROSELYN DAYANA Ulcue Perea (similitud 1.05) | antes: vacio
UPDATE imcreati_datam.personas SET i_correo = 'roselynulcue@imcreativo.edu.co' WHERE id_personas = 1158;
-- RUBENLIS NAIZ VILORIA FERNANDEZ -> RUBENLIS NAIZ VILORIA FERNANDEZ (similitud 1.05) | antes: imcreativo@hotmail.com
UPDATE imcreati_datam.personas SET i_correo = 'rubenlis.viloria@imcreativo.edu.co' WHERE id_personas = 1160;
-- Salome Aguirre guzman -> SALOME AGUIRRE GUZMAN (similitud 1.05) | antes: cpc8113@gmail.com
UPDATE imcreati_datam.personas SET i_correo = 'saguirreguzman@imcreativo.edu.co' WHERE id_personas = 1169;
-- Salome Barrios Larrahondo -> SALOME BARRIOS LARRAHONDO (similitud 1.05) | antes: vacio
UPDATE imcreati_datam.personas SET i_correo = 'sbarrios@imcreativo.edu.co' WHERE id_personas = 1445;
-- Salome Carabali Lasso -> SALOME CARABALI LASSO (similitud 1.05) | antes: vacio
UPDATE imcreati_datam.personas SET i_correo = 'scarabali@imcreativo.edu.co' WHERE id_personas = 1469;
-- Salome Cardona Soto -> SALOME CARDONA SOTO (similitud 1.05) | antes: imcreativo@gmail.com
UPDATE imcreati_datam.personas SET i_correo = 'salome.cardona@imcreativo.edu.co' WHERE id_personas = 1172;
-- Salome Gutierrez rodriguez -> SALOME GUTIERREZ RODRIGUEZ (similitud 1.05) | antes: imcreativo@imcreativo.edu.co
UPDATE imcreati_datam.personas SET i_correo = 'sgutierrezrodriguez@imcreativo.edu.co' WHERE id_personas = 1176;
-- Salome Ibargue Camilo -> SALOME IBARGUE CAMILO (similitud 1.05) | antes: 0
UPDATE imcreati_datam.personas SET i_correo = 'salomeibarguecamilo@imcreativo.edu.co' WHERE id_personas = 1174;
-- SALOME NAZARIT CARABALI -> SALOME NAZARIT CARABALI (similitud 1.05) | antes: cpc8113@gmail.com
UPDATE imcreati_datam.personas SET i_correo = 'salome.nazarit@imcreativo.edu.co' WHERE id_personas = 1166;
-- Salome Velez Castillo -> SALOME VELEZ CASTILLO (similitud 1.05) | antes: cpc8113@gmail.com
UPDATE imcreati_datam.personas SET i_correo = 'salome.velez@imcreativo.edu.co' WHERE id_personas = 1177;
-- Samantha Muñoz ochoa -> SAMANTA MUÑOZ OCHOA (similitud 1.02) | antes: imcreativo@imcreativo.edu.co
UPDATE imcreati_datam.personas SET i_correo = 'smunozochoa@imcreativo.edu.co' WHERE id_personas = 1178;
-- Samantha Barbosa ramirez -> SAMANTHA BARBOSA RAMIREZ (similitud 1.05) | antes: 0
UPDATE imcreati_datam.personas SET i_correo = 'sbarbosaramirez@imcreativo.edu.co' WHERE id_personas = 1179;
-- Samara Montero Mina -> SAMARA MONTERO MINA (similitud 1.05) | antes: imcreativo@imcreativo.edu.co
UPDATE imcreati_datam.personas SET i_correo = 'smonteromina@imcreativo.edu.co' WHERE id_personas = 1180;
-- Samuel david Perdomo viscue -> SAMEL DAVID PERDOMO VISCUE (similitud 1.03) | antes: imcreativo@imcreativo.edu.co
UPDATE imcreati_datam.personas SET i_correo = 'sperdomoviscue@imcreativo.edu.co' WHERE id_personas = 1184;
-- Samuel Alejandro Romero Blanco -> SAMUEL ALEJANDRO Romero Blanco (similitud 1.05) | antes: vacio
UPDATE imcreati_datam.personas SET i_correo = 'samuelromero@imcreativo.edu.co' WHERE id_personas = 1209;
-- Samuel andres Huetio salazar -> SAMUEL ANDRES HUETIO SALAZAR (similitud 1.05) | antes: imcreativo@imcreativo.edu.co
UPDATE imcreati_datam.personas SET i_correo = 'shuetiosalazar@imcreativo.edu.co' WHERE id_personas = 1211;
-- Samuel Astaiza Gonzáles -> SAMUEL Astaiza Gonzales (similitud 1.05) | antes: vacio
UPDATE imcreati_datam.personas SET i_correo = 'samuelgonzales@imcreativo.edu.co' WHERE id_personas = 1198;
-- Samuel David Artunduaga  Azos -> SAMUEL DAVID ARTUNDUAGA AZOS (similitud 1.05) | antes: 0
UPDATE imcreati_datam.personas SET i_correo = 'samuel.artunduaga@imcreativo.edu.co' WHERE id_personas = 1212;
-- Samuel david Valencia amu -> SAMUEL DAVID VALENCIA AMU (similitud 1.05) | antes: 0
UPDATE imcreati_datam.personas SET i_correo = 'svalenciaamu@imcreativo.edu.co' WHERE id_personas = 1215;
-- Samuel David Vásquez Diaz -> SAMUEL DAVID VASQUEZ DIAZ (similitud 1.05) | antes: cpc8113@gmail.com
UPDATE imcreati_datam.personas SET i_correo = 'samuel.vasquez@imcreativo.edu.co' WHERE id_personas = 1213;
-- Samuel David Zabala Arteaga -> SAMUEL DAVID ZABALA ARTEAGA (similitud 1.05) | antes: imcreativo@imcreativo.edu.co
UPDATE imcreati_datam.personas SET i_correo = 'szabalaarteaga@imcreativo.edu.co' WHERE id_personas = 1214;
-- SAMUEL DAZA HERRERA -> SAMUEL DAZA HERRERA (similitud 1.05) | antes: cpc8113@gmail.com
UPDATE imcreati_datam.personas SET i_correo = 'samuel.daza@imcreativo.edu.co' WHERE id_personas = 1188;
-- SAMUEL DUARTE ANDRADE -> SAMUEL DUARTE ANDRADE (similitud 1.05) | antes: imcreativo@gmail.com
UPDATE imcreati_datam.personas SET i_correo = 'samuel@imcreativo.edu.co' WHERE id_personas = 1199;
-- Samuel Felipe Dueñas  Montero -> SAMUEL FELIPE DUEÑAS MONTERO (similitud 1.05) | antes: cpc8113@gmail.com
UPDATE imcreati_datam.personas SET i_correo = 'samuel.duenas@imcreativo.edu.co' WHERE id_personas = 1216;
-- Samuel Melo Linares -> SAMUEL GERARDO MELO LINARES (similitud 1.04) | antes: vacio
UPDATE imcreati_datam.personas SET i_correo = 'samuelmelo@imcreativo.edu.co' WHERE id_personas = 1479;
-- SAMUEL HERNANDEZ CAMPO -> SAMUEL HERNANDEZ CAMPO (similitud 1.05) | antes: cpc8113@gmail.com
UPDATE imcreati_datam.personas SET i_correo = 'samuel.hernandezcampo@imcreativo.edu.co' WHERE id_personas = 1189;
-- Samuel mathias Ortiz suarez -> SAMUEL MATHIAS ORTIZ SUAREZ (similitud 1.05) | antes: vacio
UPDATE imcreati_datam.personas SET i_correo = 'sortizsuarez@imcreativo.edu.co' WHERE id_personas = 1217;
-- Samuel Nieto Mantilla -> SAMUEL NIETO MANTILLA (similitud 1.05) | antes: cpc8113@gmail.com
UPDATE imcreati_datam.personas SET i_correo = 'samuel.nieto@imcreativo.edu.co' WHERE id_personas = 1195;
-- Samuel Palacio Molina -> SAMUEL Palacio Molina (similitud 1.05) | antes: vacio
UPDATE imcreati_datam.personas SET i_correo = 'samuelpalacio@imcreativo.edu.co' WHERE id_personas = 1197;
-- Samuel Pulgarin Gutierrez -> SAMUEL PULGARIN GUTIERREZ (similitud 1.05) | antes: vacio
UPDATE imcreati_datam.personas SET i_correo = 'samuelpulgarin@imcreativo.edu.co' WHERE id_personas = 1185;
-- SAMUEL SIMBAQUEVA ESCOBAR -> SAMUEL SIMBAQUEVA ESCOBAR (similitud 1.05) | antes: 0
UPDATE imcreati_datam.personas SET i_correo = 'samuel.simbaqueva@imcreativo.edu.co' WHERE id_personas = 1190;
-- Samuel Solarte Revelo -> SAMUEL SOLARTE REVELO (similitud 1.05) | antes: cpc8113@gmail.com
UPDATE imcreati_datam.personas SET i_correo = 'samuelsolarte@imcreativo.edu.co' WHERE id_personas = 1191;
-- Samuel Velasco Alvarez -> SAMUEL VELAZCO ALVAREZ (similitud 1.01) | antes: cpc8113@gmail.com
UPDATE imcreati_datam.personas SET i_correo = 'samuel.velasco@imcreativo.edu.co' WHERE id_personas = 1194;
-- Santiago Coral gomez -> SANTIAGO CORAL GOMEZ (similitud 1.05) | antes: vacio
UPDATE imcreati_datam.personas SET i_correo = 'scoralgomez@imcreativo.edu.co' WHERE id_personas = 1222;
-- Santiago Cuellar largo -> SANTIAGO CUELLAR LARGO (similitud 1.05) | antes: 365259854
UPDATE imcreati_datam.personas SET i_correo = 'scuellarlargo@imcreativo.edu.co' WHERE id_personas = 1221;
-- Santiago Daniel Santoro Alburjas -> SANTIAGO DANIEL SANTORO ALBURJAS (similitud 1.05) | antes: vacio
UPDATE imcreati_datam.personas SET i_correo = 'ssantoro@imcreativo.edu.co' WHERE id_personas = 1472;
-- Santiago Fajardo Ortega -> SANTIAGO FAJARDO ORTEGA (similitud 1.05) | antes: vacio
UPDATE imcreati_datam.personas SET i_correo = 'sfajardo@imcreativo.edu.co' WHERE id_personas = 1453;
-- santiago figueroa palacios -> SANTIAGO FIGUEROA PALACIOS (similitud 1.05) | antes: cpc8113@gmail.com
UPDATE imcreati_datam.personas SET i_correo = 'santiagofigueroa@imcreativo.edu.co' WHERE id_personas = 1226;
-- Santiago Ordoñez Castillo -> SANTIAGO ORDOÑEZ CASTILLO (similitud 1.05) | antes: vacio
UPDATE imcreati_datam.personas SET i_correo = 'santiago.ordonez@imcreativo.edu.co' WHERE id_personas = 1224;
-- Santiago Posso Larrahondo -> SANTIAGO POSSO LARRAHONDO (similitud 1.05) | antes: cpc8113@gmail.com
UPDATE imcreati_datam.personas SET i_correo = 'santiago.posso@imcreativo.edu.co' WHERE id_personas = 1225;
-- Santiago Sandoval Rojas -> SANTIAGO SANDOVAL ROJAS (similitud 1.05) | antes: vacio
UPDATE imcreati_datam.personas SET i_correo = 'ssandoval@imcreativo.edu.co' WHERE id_personas = 1473;
-- Santiago Sarria larrahondo -> SANTIAGO SARRIA LARRAHONDO (similitud 1.05) | antes: imcreativo@imcreativo.edu.co
UPDATE imcreati_datam.personas SET i_correo = 'ssarrialarrahondo@imcreativo.edu.co' WHERE id_personas = 1245;
-- Santiago Sotelo valencia -> SANTIAGO SOTELO VALENCIA (similitud 1.05) | antes: 0
UPDATE imcreati_datam.personas SET i_correo = 'ssotelovalencia@imcreativo.edu.co' WHERE id_personas = 1244;
-- SANTIAGO TOBAR QUIGUANAS -> SANTIAGO TOBAR QUIGUANAS (similitud 1.05) | antes: imcreativo@gmail.com
UPDATE imcreati_datam.personas SET i_correo = 'santiago.tobar@imcreativo.edu.co' WHERE id_personas = 1227;
-- Santiago. Valero Tombe -> SANTIAGO VALERO TOMBE (similitud 1.05) | antes: vacio
UPDATE imcreati_datam.personas SET i_correo = 'santiago.valero@imcreativo.edu.co' WHERE id_personas = 1223;
-- SANTIAGO VIVAS GAMBOA -> SANTIAGO VIVAS GAMBOA (similitud 1.05) | antes: cpc8113@gmail.com
UPDATE imcreati_datam.personas SET i_correo = 'santiago.vivas@imcreativo.edu.co' WHERE id_personas = 1229;
-- SANTIAGO ZAPATA ALVAREZ -> SANTIAGO ZAPATA ALVAREZ (similitud 1.05) | antes: vacio
UPDATE imcreati_datam.personas SET i_correo = 'szapataalvarez@imcreativo.edu.co' WHERE id_personas = 1500;
-- SARA GISELLE ESCALANTE GARCIA -> SARA GISELLE Escalante Garcia (similitud 1.05) | antes: vacio
UPDATE imcreati_datam.personas SET i_correo = 'sara.escalante@imcreativo.edu.co' WHERE id_personas = 1257;
-- Sara isabella Medina marulanda -> SARA ISABELLA MEDINA MARULANDA (similitud 1.05) | antes: imcreativo@imcreativo.edu.co
UPDATE imcreati_datam.personas SET i_correo = 'smedinamarulanda@imcreativo.edu.co' WHERE id_personas = 1259;
-- Sara Loaiza garcia -> SARA LOAIZA GARCIA (similitud 1.05) | antes: cpc8113@gmail.com
UPDATE imcreati_datam.personas SET i_correo = 'sloaizagarcia@imcreativo.edu.co' WHERE id_personas = 1250;
-- SARA LUCIA GOMEZ REBOLLEDO -> SARA LUCIA GOMEZ REBOLLEDO (similitud 1.05) | antes: cpc8113@gmail.com
UPDATE imcreati_datam.personas SET i_correo = 'sara.gomez@imcreativo.edu.co' WHERE id_personas = 1262;
-- Sara Lucia Porras Barbosa -> SARA LUCIA PORRAS BARBOSA (similitud 1.05) | antes: cpc8113@gmail.com
UPDATE imcreati_datam.personas SET i_correo = 'sporrasbarbosa@imcreativo.edu.co' WHERE id_personas = 1261;
-- Sara Michel Collazos Rivera -> SARA MICHEL COLLAZOS RIVERA (similitud 1.05) | antes: vacio
UPDATE imcreati_datam.personas SET i_correo = 'scollazos@imcreativo.edu.co' WHERE id_personas = 1461;
-- Sara Nicolle Erazo -> SARA NICOLE ERAZO ENRIQUEZ (similitud 1.02) | antes: vacio
UPDATE imcreati_datam.personas SET i_correo = 'saraerazo@imcreativo.edu.co' WHERE id_personas = 1265;
-- SARA NICOLE RIVERA CICLOS -> SARA NICOLE RIVERA CICLOS (similitud 1.05) | antes: imcreativo@hotmail.com
UPDATE imcreati_datam.personas SET i_correo = 'sara.rivera@imcreativo.edu.co' WHERE id_personas = 1264;
-- Sara Nicol Reyes Riascos -> SARA NICOLL REYES RIASCOS (similitud 1.03) | antes: 0
UPDATE imcreati_datam.personas SET i_correo = 'sarareyes@imcreativo.edu.co' WHERE id_personas = 1266;
-- Sara Peña Mosquera -> SARA PEÑA MOSQUERA (similitud 1.05) | antes: vacio
UPDATE imcreati_datam.personas SET i_correo = 'saramosquera@imcreativo.edu.co' WHERE id_personas = 1495;
-- Sara Sofia Lopez Yuco -> SARA SOFIA LOPEZ YUCO (similitud 1.05) | antes: vacio
UPDATE imcreati_datam.personas SET i_correo = 'saralopez@imcreativo.edu.co' WHERE id_personas = 1268;
-- Sara Sofia Ramos Cantoñi -> SARA SOFIA RAMOS CANTOÑI (similitud 1.05) | antes: vacio
UPDATE imcreati_datam.personas SET i_correo = 'sararamos@imcreativo.edu.co' WHERE id_personas = 1267;
-- SARA SOFIA VASQUEZ CHAMORRO -> SARA SOFIA VASQUEZ CHAMORRO (similitud 1.05) | antes: cpc8113@gmail.com
UPDATE imcreati_datam.personas SET i_correo = 'sara.vasquez@imcreativo.edu.co' WHERE id_personas = 1270;
-- SARA VALENTINA RENGIFO MUÑOZ -> SARA VALENTINA RENGIFO MUÑOZ (similitud 1.05) | antes: imcreativo@gmail.com
UPDATE imcreati_datam.personas SET i_correo = 'sara.rengifo@imcreativo.edu.co' WHERE id_personas = 1275;
-- Sarah Ibargue camilo -> SARAH IBARGUE CAMILO (similitud 1.05) | antes: 0
UPDATE imcreati_datam.personas SET i_correo = 'sibarguecamilo@imcreativo.edu.co' WHERE id_personas = 1281;
-- Sarahy Sofía Campo -> SARAHY SOFIA Campo Zapata (similitud 1.04) | antes: vacio
UPDATE imcreati_datam.personas SET i_correo = 'sarahysofiacampo@imcreativo.edu.co' WHERE id_personas = 1284;
-- Scarleth sofia Garcia ledezma -> SCARLETH SOFIA GARCIA LEDEZMA (similitud 1.05) | antes: imcreativo@imcreativo.edu.co
UPDATE imcreati_datam.personas SET i_correo = 'sgarcialedezma@imcreativo.edu.co' WHERE id_personas = 1287;
-- Sebastian David Castillo Rivas -> SEBASTIAN DAVID CASTILLO RIVAS (similitud 1.05) | antes: cpc8113@gmail.com
UPDATE imcreati_datam.personas SET i_correo = 'sebastiancastillo@imcreativo.edu.co' WHERE id_personas = 1296;
-- sebastian figueroa palacios -> SEBASTIAN FIGUEROA PALACIOS (similitud 1.05) | antes: cpc8113@gmail.com
UPDATE imcreati_datam.personas SET i_correo = 'sebastianfigueroa@imcreativo.edu.co' WHERE id_personas = 1290;
-- Sebastian Florez Rojo -> SEBASTIAN FLOREZ ROJO (similitud 1.05) | antes: imcreativo@gmail.com
UPDATE imcreati_datam.personas SET i_correo = 'sebastianflorez@imcreativo.edu.co' WHERE id_personas = 1291;
-- Sebastian Lasso Guzman -> SEBASTIAN LASSO GUZMAN (similitud 1.05) | antes: imcreativo@imcreativo.edu.co
UPDATE imcreati_datam.personas SET i_correo = 'slassoguzman@imcreativo.edu.co' WHERE id_personas = 1293;
-- Sebastian Sichel Dorado -> SEBASTIAN SICHEL DORADO (similitud 1.05) | antes: imcreativo@imcreativo.edu.co
UPDATE imcreati_datam.personas SET i_correo = 'ssicheldorado@imcreativo.edu.co' WHERE id_personas = 1294;
-- SHAIRA VALENTINA ESCALANTE GARCIA -> SHAIRA VALENTINA Escalante Garcia (similitud 1.05) | antes: vacio
UPDATE imcreati_datam.personas SET i_correo = 'shaira.escalante@imcreativo.edu.co' WHERE id_personas = 1303;
-- Sharik Manuela Chaguendo Golu -> SHARIK MANUELA CHAGUENDO GOLU (similitud 1.05) | antes: vacio
UPDATE imcreati_datam.personas SET i_correo = 'schaguendo@imcreativo.edu.co' WHERE id_personas = 1454;
-- SHAROLD LAURIDO BUITRON -> SHAROLD LAURIDO BUITRON (similitud 1.05) | antes: vacio
UPDATE imcreati_datam.personas SET i_correo = 'sharold.laurido@imcreativo.edu.co' WHERE id_personas = 1306;
-- Silvia fernanda Lopez castaño -> SILVIA FERNANDA LOPEZ CASTAÑO (similitud 1.05) | antes: imcreativo@imcreativo.edu.co
UPDATE imcreati_datam.personas SET i_correo = 'slopezcastano@imcreativo.edu.co' WHERE id_personas = 1312;
-- Simon Ochoa tristancho -> SIMON OCHOA TRISTANCHO (similitud 1.05) | antes: imcreativo@imcreativo.edu.co
UPDATE imcreati_datam.personas SET i_correo = 'sochoatristancho@imcreativo.edu.co' WHERE id_personas = 1315;
-- SOFIA CATALINA MINA -> SOFIA CATALINA MINA LLANES (similitud 1.04) | antes: vacio
UPDATE imcreati_datam.personas SET i_correo = 'scatalinamina@imcreativo.edu.co' WHERE id_personas = 1507;
-- Steven Gherard Martinez Banguero -> STEVEN GHERARD MARTINEZ BANGUERO (similitud 1.05) | antes: vacio
UPDATE imcreati_datam.personas SET i_correo = 'stevenmartinez@imcreativo.edu.co' WHERE id_personas = 1464;
-- Stiven Ronaldo Quinchao Payaguaje -> STIVEN RONALDO QUINCHAO PAYAGUAGE (similitud 1.02) | antes: 0
UPDATE imcreati_datam.personas SET i_correo = 'stivenronaldo@imcreativo.edu.co' WHERE id_personas = 1317;
-- THAIEL SAMUEL CASTAÑEDA VELASCO -> THAIEL SAMUEL CASTAÑEDA VELASCO (similitud 1.05) | antes: vacio
UPDATE imcreati_datam.personas SET i_correo = 'tcastanedavelasco@imcreativo.edu.co' WHERE id_personas = 1444;
-- Thaliana Holguin cardona -> THALIANA HOLGUIN CARDONA (similitud 1.05) | antes: imcreativo@imcreativo.edu.co
UPDATE imcreati_datam.personas SET i_correo = 'tholguincardona@imcreativo.edu.co' WHERE id_personas = 1322;
-- Thiago Balanta quintero -> THIAGO BALANTA QUINTERO (similitud 1.05) | antes: vacio
UPDATE imcreati_datam.personas SET i_correo = 'tbalantaquintero@imcreativo.edu.co' WHERE id_personas = 1324;
-- Thiago Ibargue camilo -> THIAGO IBARGUE CAMILO (similitud 1.05) | antes: imcreativo@imcreativo.edu.co
UPDATE imcreati_datam.personas SET i_correo = 'tibarguecamilo@imcreativo.edu.co' WHERE id_personas = 1326;
-- Thomas Sanchez Pechene -> THOMAS SANCHEZ PECHENE (similitud 1.05) | antes: cpc8113@gmail.com
UPDATE imcreati_datam.personas SET i_correo = 'thomas.sanchez@imcreativo.edu.co' WHERE id_personas = 1332;
-- Mariana Torres Varona -> TORRES VARONA MARIANA (similitud 1.00) | antes: vacio
UPDATE imcreati_datam.personas SET i_correo = 'marianatorres@imcreativo.edu.co' WHERE id_personas = 1336;
-- Dairon Fernando Urbano -> URBANO DAIRON FERNANDO (similitud 1.00) | antes: cpc8113@gmail.com
UPDATE imcreati_datam.personas SET i_correo = 'dairon.urbano@imcreativo.edu.co' WHERE id_personas = 1339;
-- Johan Fernando Usurriaga Mina -> USURIAGA MINA JOHAN FERNANDO (similitud 0.98) | antes: imcreativo@gmail.com
UPDATE imcreati_datam.personas SET i_correo = 'johanusurriaga@imcreativo.edu.co' WHERE id_personas = 1340;
-- Valentina Diaz Grajales -> VALENTINA Diaz Grajales (similitud 1.05) | antes: vacio
UPDATE imcreati_datam.personas SET i_correo = 'valentinadiaz@imcreativo.edu.co' WHERE id_personas = 1348;
-- VALENTINA MUÑOZ DORADO -> VALENTINA MUÑOZ DORADO (similitud 1.05) | antes: imcreativo@gmail.com
UPDATE imcreati_datam.personas SET i_correo = 'valentina.munoz@imcreativo.edu.co' WHERE id_personas = 1344;
-- Valeri Lasso sandoval -> VALERI LASSO SANDOVAL (similitud 1.05) | antes: imcreativo@gmail.com
UPDATE imcreati_datam.personas SET i_correo = 'vlassosandoval@imcreativo.edu.co' WHERE id_personas = 1358;
-- Valeria Martinez Dorado -> VALERIA MARTINEZ DORADO (similitud 1.05) | antes: vacio
UPDATE imcreati_datam.personas SET i_correo = 'valeriamartinez@imcreativo.edu.co' WHERE id_personas = 1360;
-- Valeria Ortiz Paz -> VALERIA ORTIZ PAZ (similitud 1.05) | antes: imcreativo@gmail.com
UPDATE imcreati_datam.personas SET i_correo = 'valeriaortiz@imcreativo.edu.co' WHERE id_personas = 1362;
-- Valerie sofia Young pinzon -> VALERIE SOFIA YOUNG PINZON (similitud 1.05) | antes: 0
UPDATE imcreati_datam.personas SET i_correo = 'vyoungpinzon@imcreativo.edu.co' WHERE id_personas = 1369;
-- VALERY HOLGUIN OROZCO -> VALERY Holguin Orozco (similitud 1.05) | antes: vacio
UPDATE imcreati_datam.personas SET i_correo = 'valery.holguin@imcreativo.edu.co' WHERE id_personas = 1370;
-- Valery Rivera portilo -> VALERY RIVERA PORTILLO (similitud 1.03) | antes: imcreativo@imcreativo.edu.co
UPDATE imcreati_datam.personas SET i_correo = 'vriveraportilo@imcreativo.edu.co' WHERE id_personas = 1371;
-- VALERY SOFIA RUBIO BARBOSA -> VALERY SOFIA RUBIO BARBOSA (similitud 1.05) | antes: cpc8113@gmail.com
UPDATE imcreati_datam.personas SET i_correo = 'valeryrubio@imcreativo.edu.co' WHERE id_personas = 1375;
-- VALERYN SOFIA CARABALI TEGUE -> VALERYN SOFIA CARABALI TEGUE (similitud 1.05) | antes: imcreativo@gmail.com
UPDATE imcreati_datam.personas SET i_correo = 'valeryn.sofia@imcreativo.edu.co' WHERE id_personas = 1379;
-- VICTOR EDUARDO HURTADO CASTILLO -> VICTOR EDUARDO HURTADO CASTILLO (similitud 1.05) | antes: imcreativo@gmail.com
UPDATE imcreati_datam.personas SET i_correo = 'victor.hurtado@imcreativo.edu.co' WHERE id_personas = 1383;
-- Victoria isabela Palacios sánchez -> VICTORIA ISABELA PALACIOS SANCHEZ (similitud 1.05) | antes: imcreativo@imcreativo.edu.co
UPDATE imcreati_datam.personas SET i_correo = 'vpalaciossanchez@imcreativo.edu.co' WHERE id_personas = 1386;
-- Victoria Loaiza Escobar -> VICTORIA LOAIZA ESCOBAR (similitud 1.05) | antes: vacio
UPDATE imcreati_datam.personas SET i_correo = 'victoria.loaiza@imcreativo.edu.co' WHERE id_personas = 1385;
-- Victoria Sofia Muñoz Fontalvo -> VICTORIA SOFIA MUÑOZ FONTALVO (similitud 1.05) | antes: cpc8113@gmail.com
UPDATE imcreati_datam.personas SET i_correo = 'victoriamunoz@imcreativo.edu.co' WHERE id_personas = 1387;
-- Wesly Emmanuel Carabali Valencia -> WESLY EMMANUEL CARABALI VALENCIA (similitud 1.05) | antes: vacio
UPDATE imcreati_datam.personas SET i_correo = 'weslycarabali@imcreativo.edu.co' WHERE id_personas = 1512;
-- Wilfren javier Pereira ortiz -> WILFREN JAVIER PEREIRA ORTIZ (similitud 1.05) | antes: imcreativo@imcreativo.edu.co
UPDATE imcreati_datam.personas SET i_correo = 'wpereiraortiz@imcreativo.edu.co' WHERE id_personas = 1390;
-- WILGER JAVIER SIERRA SANCHEZ -> WILGER JAVIER SIERRA SANCHEZ (similitud 1.05) | antes: imcreativo@gmail.com
UPDATE imcreati_datam.personas SET i_correo = 'wilger.sierra@imcreativo.edu.co' WHERE id_personas = 1391;
-- Xiomara Mina Cortes -> XIOMARA MINA CORTES (similitud 1.05) | antes: 0
UPDATE imcreati_datam.personas SET i_correo = 'xiomaramina@imcreativo.edu.co' WHERE id_personas = 1394;
-- Xiomara Velasco -> XIOMARA VELASCO (similitud 1.05) | antes: vacio
UPDATE imcreati_datam.personas SET i_correo = 'xiomara.velasco@imcreativo.edu.co' WHERE id_personas = 1395;
-- Yahel josue Cadena ruiz -> YAHEL JOSUE CADENA RUIZ (similitud 1.05) | antes: vacio
UPDATE imcreati_datam.personas SET i_correo = 'ycadenaruiz@imcreativo.edu.co' WHERE id_personas = 1396;
-- Yeilan stivi Balanta -> YEILAN STIVI BALANTA CAICEDO (similitud 1.04) | antes: cpc8113@gmail.com
UPDATE imcreati_datam.personas SET i_correo = 'ybalanta@imcreativo.edu.co' WHERE id_personas = 1399;
-- Yeilin oriana Rivera martínez -> YEILIN ORIANA RIVERA MARTINEZ (similitud 1.05) | antes: imcreativo@imcreativo.edu.co
UPDATE imcreati_datam.personas SET i_correo = 'yriveramartinez@imcreativo.edu.co' WHERE id_personas = 1400;
-- YEISON ESTIVEN NAZARIT  PATIÑO -> YEISON ESTIVEN NAZARIT PATINO (similitud 1.05) | antes: cpc8113@gmail.com
UPDATE imcreati_datam.personas SET i_correo = 'yeison.nazarit@imcreativo.edu.co' WHERE id_personas = 1402;
-- Yerlin Vanessa Guetia Cometa -> YERLIN VANESSA GUETIA COMETA (similitud 1.05) | antes: vacio
UPDATE imcreati_datam.personas SET i_correo = 'yerlinguetia@imcreativo.edu.co' WHERE id_personas = 1489;
-- Yiseth Plaza Carabali -> YISETH PLAZA CARABALI (similitud 1.05) | antes: vacio
UPDATE imcreati_datam.personas SET i_correo = 'yisethplaza@imcreativo.edu.co' WHERE id_personas = 1413;
-- Yohan Esteban Campo Salazar -> YOHAN ESTEBAN Campo Salazar (similitud 1.05) | antes: vacio
UPDATE imcreati_datam.personas SET i_correo = 'yohancampo@imcreativo.edu.co' WHERE id_personas = 1414;
-- Yordi Alejandro Osorio Meneses -> YORDI ALEJANDRO OSORIO MENESES (similitud 1.05) | antes: imcreativo@imcreativo.edu.co
UPDATE imcreati_datam.personas SET i_correo = 'yosoriomeneses@imcreativo.edu.co' WHERE id_personas = 1415;
-- Yulieth alejandra Lara mera -> YULIETH ALEJANDRA LARA MERA (similitud 1.05) | antes: yulieth23@gmail.com
UPDATE imcreati_datam.personas SET i_correo = 'ylaramera@imcreativo.edu.co' WHERE id_personas = 1422;
-- Valentina Palacios Sanchez -> YULSI VALENTINA PALACIOS SANCHEZ (similitud 1.04) | antes: imcreativo@imcreativo.edu.co
UPDATE imcreati_datam.personas SET i_correo = 'vpalacios@imcreativo.edu.co' WHERE id_personas = 1423;
-- Zhaira sofia Hewitt viveros -> ZHAIRA SOFIA HEWITT VIVEROS (similitud 1.05) | antes: imcreativo@gmail.com
UPDATE imcreati_datam.personas SET i_correo = 'zhewittviveros@imcreativo.edu.co' WHERE id_personas = 1429;
-- Zhuri Yineth Rivera -> ZHURI YINETH RIVERA VILLARREAL (similitud 1.04) | antes: imcreativo@gmail.com
UPDATE imcreati_datam.personas SET i_correo = 'zhuririvera@imcreativo.edu.co' WHERE id_personas = 1430;

COMMIT;

-- ===================== DUDOSOS: revisar y descomentar a mano =====================
-- [similitud baja] Adrian Felipe Gonzales Carabali <agonzalescarabali@imcreativo.edu.co>
--   UPDATE imcreati_datam.personas SET i_correo = 'agonzalescarabali@imcreativo.edu.co' WHERE id_personas = 6;  -- ADRIAN FELIPE GONZALES C. (similitud 0.85) | antes: cpc8113@gmail.com
-- [el CSV solo tiene un nombre y un apellido] Adrian Gonzales <adrian.gonzales@imcreativo.edu.co>
--   UPDATE imcreati_datam.personas SET i_correo = 'adrian.gonzales@imcreativo.edu.co' WHERE id_personas = 6;  -- ADRIAN FELIPE GONZALES C. (similitud 1.02) | antes: cpc8113@gmail.com
-- [el CSV solo tiene un nombre y un apellido] Alejandra Garcia <alejandra.garcia@imcreativo.edu.co>
--   UPDATE imcreati_datam.personas SET i_correo = 'alejandra.garcia@imcreativo.edu.co' WHERE id_personas = 469;  -- JACINTO ALEJANDRO GARCIA GALINDO (similitud 0.97) | antes: vacio
-- [el CSV solo tiene un nombre y un apellido] Alejandro Orejuela <alejandroorejuela@imcreativo.edu.co>
--   UPDATE imcreati_datam.personas SET i_correo = 'alejandroorejuela@imcreativo.edu.co' WHERE id_personas = 18;  -- ALEJANDRO OREJUELA USSA (similitud 1.03) | antes: vacio
-- [similitud baja] ALICE VIOLETA MUÑOZ RIVERA <alicemunoz@imcreativo.edu.co>
--   UPDATE imcreati_datam.personas SET i_correo = 'alicemunoz@imcreativo.edu.co' WHERE id_personas = 26;  -- ALICE  VIOLETA MUÑOZ  R. (similitud 0.86) | antes: 0
-- [el CSV solo tiene un nombre y un apellido] Ana Gómez <agomez@imcreativo.edu.co>
--   UPDATE imcreati_datam.personas SET i_correo = 'agomez@imcreativo.edu.co' WHERE id_personas = 44;  -- ANA SOFIA GOMEZ REBOLLEDO (similitud 1.02) | antes: cpc8113@gmail.com
-- [similitud baja] Ana Polonia Carabali <ana.polonia@imcreativo.edu.co>
--   UPDATE imcreati_datam.personas SET i_correo = 'ana.polonia@imcreativo.edu.co' WHERE id_personas = 35;  -- ANA CARABALI V. (similitud 0.88) | antes: vacio
-- [la persona ya tiene otro correo institucional] Ana Sofia Arboleda Bolaños <anasofiaarboleda@imcreativo.edu.co>
--   UPDATE imcreati_datam.personas SET i_correo = 'anasofiaarboleda@imcreativo.edu.co' WHERE id_personas = 49;  -- ANA SOFIA ARBOLEDA BOLAÑOS (similitud 1.05) | antes: dana.piamba@imcreativo.edu.co
-- [la persona ya tiene otro correo institucional] Ana Sofia Castiblanco Lopez <anasofiaclopez@imcreativo.edu.co>
--   UPDATE imcreati_datam.personas SET i_correo = 'anasofiaclopez@imcreativo.edu.co' WHERE id_personas = 46;  -- ANA SOFIA CASTIBLANCO LOPEZ (similitud 1.05) | antes: juan.bolanos@imcreativo.edu.co
-- [la persona ya tiene otro correo institucional] Ana sofia Monsalve astuillo <amonsalveastuillo@imcreativo.edu.co>
--   UPDATE imcreati_datam.personas SET i_correo = 'amonsalveastuillo@imcreativo.edu.co' WHERE id_personas = 43;  -- ANA SOFIA MONSALVE ASTUDILLO (similitud 1.04) | antes: anasofia.monsalve@imcreativo.edu.co
-- [varias personas con nombre parecido] Ana Sofia Moreno Vera <anamoreno@imcreativo.edu.co>
--   UPDATE imcreati_datam.personas SET i_correo = 'anamoreno@imcreativo.edu.co' WHERE id_personas = 48;  -- ANA SOFIA MORENO VERA (similitud 1.05) | antes: imcreatico@gmail.com
--   UPDATE imcreati_datam.personas SET i_correo = 'anamoreno@imcreativo.edu.co' WHERE id_personas = 1494;  -- ANA SOFIA MORENO VERA (similitud 1.05) | antes: vacio
-- [varias personas con nombre parecido] Andres Bolanos <andresfbolanos@imcreativo.edu.co>
--   UPDATE imcreati_datam.personas SET i_correo = 'andresfbolanos@imcreativo.edu.co' WHERE id_personas = 60;  -- ANDRES FELIPE BOLAÑOS (similitud 1.03) | antes: andres@imcreativo.edu.co
--   UPDATE imcreati_datam.personas SET i_correo = 'andresfbolanos@imcreativo.edu.co' WHERE id_personas = 61;  -- ANDRES FELIPE BOLAÑOS PALACIOS (similitud 1.02) | antes: andresbolanos@imcreativo.edu.co
--   UPDATE imcreati_datam.personas SET i_correo = 'andresfbolanos@imcreativo.edu.co' WHERE id_personas = 357;  -- FABIAN ANDRES BOLAÑOS ROSERO (similitud 1.02) | antes: fabian.a.bolanos@imcreativo.edu.co
-- [la persona ya tiene otro correo institucional] Andres camilo Castro sarria <acastrosarria@imcreativo.edu.co>
--   UPDATE imcreati_datam.personas SET i_correo = 'acastrosarria@imcreativo.edu.co' WHERE id_personas = 54;  -- ANDRES CAMILO CASTRO SARRIA (similitud 1.05) | antes: dbenavidez@imcreativo.edu.co
-- [la persona ya tiene otro correo institucional] Andres Isaac Prado Figueroa <andresprado@imcreativo.edu.co>
--   UPDATE imcreati_datam.personas SET i_correo = 'andresprado@imcreativo.edu.co' WHERE id_personas = 64;  -- ANDRES ISAAC PRADO FIGUEROA (similitud 1.05) | antes: karn.benitez@imcreativo.edu.co
-- [la persona ya tiene otro correo institucional] Andres jose Lemus avendaño <alemusavendano@imcreativo.edu.co>
--   UPDATE imcreati_datam.personas SET i_correo = 'alemusavendano@imcreativo.edu.co' WHERE id_personas = 65;  -- ANDRES JOSE LEMUS AVENDAÃƑÂƑÃ‚Â‘O (similitud 1.03) | antes: andres.lemus@imcreativo.edu.co
-- [similitud baja] Andrés Felipe Gil Gómez <andres.gil@imcreativo.edu.co>
--   UPDATE imcreati_datam.personas SET i_correo = 'andres.gil@imcreativo.edu.co' WHERE id_personas = 55;  -- ANDRES FELIPE GIL (similitud 0.86) | antes: cpc8113@gmail.com
-- [similitud baja] ANGELA MARIA CASTILLO TEGUE <angelamariacastillo@imcreativo.edu.co>
--   UPDATE imcreati_datam.personas SET i_correo = 'angelamariacastillo@imcreativo.edu.co' WHERE id_personas = 71;  -- ANGELA MARIA CASTILLO (similitud 0.84) | antes: vacio
-- [la persona ya recibio el correo angelica.zuniga@imcreativo.edu.co] Angelica Zuñiga morano <azunigamorano@imcreativo.edu.co>
--   UPDATE imcreati_datam.personas SET i_correo = 'azunigamorano@imcreativo.edu.co' WHERE id_personas = 75;  -- ANGELICA JULIANA ZUÑIGA MORANO (similitud 1.04) | antes: imcreativo@gmail.com
-- [varias personas con nombre parecido] Anne Lucia Escobar Ruiz <luciaescobar@imcreativo.edu.co>
--   UPDATE imcreati_datam.personas SET i_correo = 'luciaescobar@imcreativo.edu.co' WHERE id_personas = 1509;  -- ANNE LUCIA ESCOBAR RUIZ (similitud 1.05) | antes: vacio
--   UPDATE imcreati_datam.personas SET i_correo = 'luciaescobar@imcreativo.edu.co' WHERE id_personas = 86;  -- ANNIE LUCIA ESCOBAR RUIZ (similitud 1.02) | antes: vacio
-- [similitud baja] Antony santiago Mascobetto caicedo <amascobettocaicedo@imcreativo.edu.co>
--   UPDATE imcreati_datam.personas SET i_correo = 'amascobettocaicedo@imcreativo.edu.co' WHERE id_personas = 91;  -- ANTONY SANTIAGO MASCOBETTO C. (similitud 0.88) | antes: victor.maca@imcreativo.edu.co
-- [varias personas con nombre parecido] ASHLEY YANIRA MUESES AREVALO <ashley.mueses@imcreativo.edu.co>
--   UPDATE imcreati_datam.personas SET i_correo = 'ashley.mueses@imcreativo.edu.co' WHERE id_personas = 98;  -- ASHLEY YANIRA MUESES AREVALO (similitud 1.05) | antes: imcreativo@hotmail.com
--   UPDATE imcreati_datam.personas SET i_correo = 'ashley.mueses@imcreativo.edu.co' WHERE id_personas = 101;  -- ASHLY YANIRA MUESES AREVALO (similitud 1.03) | antes: vacio
-- [varias personas con nombre parecido] Ashly Marcela Mina <ashlymina@imcreativo.edu.co>
--   UPDATE imcreati_datam.personas SET i_correo = 'ashlymina@imcreativo.edu.co' WHERE id_personas = 1438;  -- ashly marcela mina (similitud 1.05) | antes: ashly@imcreativo.edu.co
--   UPDATE imcreati_datam.personas SET i_correo = 'ashlymina@imcreativo.edu.co' WHERE id_personas = 99;  -- ASHLY MARCELA MINA PALACIOS (similitud 1.04) | antes: vacio
-- [similitud baja] Asly Fernanda Burbano Valencia <asly.burbano@imcreativo.edu.co>
--   UPDATE imcreati_datam.personas SET i_correo = 'asly.burbano@imcreativo.edu.co' WHERE id_personas = 102;  -- ASLY FERNANDA BURBANO (similitud 0.87) | antes: vacio
-- [similitud baja] Camilo Bangera Mosquera <camilo.banguera@imcreativo.edu.co>
--   UPDATE imcreati_datam.personas SET i_correo = 'camilo.banguera@imcreativo.edu.co' WHERE id_personas = 590;  -- JUAN CAMILO BANGERO GOMEZ (similitud 0.82) | antes: juan.banguero@imcreativo.edu.co
-- [la persona ya tiene otro correo institucional] Carlos daniel Machado alzate <cmachadoalzate@imcreativo.edu.co>
--   UPDATE imcreati_datam.personas SET i_correo = 'cmachadoalzate@imcreativo.edu.co' WHERE id_personas = 137;  -- CARLOS DANIEL MACHADO ALZATE (similitud 1.05) | antes: carlos.daniel@imcreativo.edu.co
-- [el CSV solo tiene un nombre y un apellido] Carlos Rodríguez <crodriguez@imcreativo.edu.co>
--   UPDATE imcreati_datam.personas SET i_correo = 'crodriguez@imcreativo.edu.co' WHERE id_personas = 1496;  -- CARLOS MANUEL RODRIGUEZ REYES (similitud 1.02) | antes: vacio
-- [la persona ya tiene otro correo institucional] CAROL ANDREA GONZALEZ CAVICHE <carol.gonzales@imcreativo.edu.co>
--   UPDATE imcreati_datam.personas SET i_correo = 'carol.gonzales@imcreativo.edu.co' WHERE id_personas = 144;  -- CAROL ANDREA GONZALES CAVICHE (similitud 1.02) | antes: karol.andrea@imcreativo.edu.co
-- [varias personas con nombre parecido] CAROLINA PALACIOS <coordinacion@imcreativo.edu.co>
--   UPDATE imcreati_datam.personas SET i_correo = 'coordinacion@imcreativo.edu.co' WHERE id_personas = 147;  -- CAROLINA PALACIOS C. (similitud 1.03) | antes: carolina.palacios@imcreativo.edu.co
--   UPDATE imcreati_datam.personas SET i_correo = 'coordinacion@imcreativo.edu.co' WHERE id_personas = 241;  -- DAYANA CAROLINA BOLAÑOS PALACIOS (similitud 1.02) | antes: vacio
-- [varias personas con nombre parecido] CAROLINA PALACIOS <documentosdegraduacion@imcreativo.edu.co>
--   UPDATE imcreati_datam.personas SET i_correo = 'documentosdegraduacion@imcreativo.edu.co' WHERE id_personas = 147;  -- CAROLINA PALACIOS C. (similitud 1.03) | antes: carolina.palacios@imcreativo.edu.co
--   UPDATE imcreati_datam.personas SET i_correo = 'documentosdegraduacion@imcreativo.edu.co' WHERE id_personas = 241;  -- DAYANA CAROLINA BOLAÑOS PALACIOS (similitud 1.02) | antes: vacio
-- [similitud baja] carolina palacios carabali <carolina@imcreativo.edu.co>
--   UPDATE imcreati_datam.personas SET i_correo = 'carolina@imcreativo.edu.co' WHERE id_personas = 147;  -- CAROLINA PALACIOS C. (similitud 0.88) | antes: carolina.palacios@imcreativo.edu.co
--   UPDATE imcreati_datam.personas SET i_correo = 'carolina@imcreativo.edu.co' WHERE id_personas = 241;  -- DAYANA CAROLINA BOLAÑOS PALACIOS (similitud 0.87) | antes: vacio
-- [similitud baja] CAROLINA PALACIOS CARABALI <examenesfinales2020@imcreativo.edu.co>
--   UPDATE imcreati_datam.personas SET i_correo = 'examenesfinales2020@imcreativo.edu.co' WHERE id_personas = 147;  -- CAROLINA PALACIOS C. (similitud 0.88) | antes: carolina.palacios@imcreativo.edu.co
--   UPDATE imcreati_datam.personas SET i_correo = 'examenesfinales2020@imcreativo.edu.co' WHERE id_personas = 241;  -- DAYANA CAROLINA BOLAÑOS PALACIOS (similitud 0.87) | antes: vacio
-- [varias personas con nombre parecido] Caterine Dominguez Sanchez <caterinedominguez@imcreativo.edu.co>
--   UPDATE imcreati_datam.personas SET i_correo = 'caterinedominguez@imcreativo.edu.co' WHERE id_personas = 152;  -- CATERINE DOMINGUEZ SANCHEZ (similitud 1.05) | antes: imcreatico@gmail.com
--   UPDATE imcreati_datam.personas SET i_correo = 'caterinedominguez@imcreativo.edu.co' WHERE id_personas = 151;  -- CATERINE SANCHEZ DOMINGEZ (similitud 1.04) | antes: vacio
-- [la persona ya tiene otro correo institucional] Conny Astrid Castellano Villamil <ccastellanovillamil@imcreativo.edu.co>
--   UPDATE imcreati_datam.personas SET i_correo = 'ccastellanovillamil@imcreativo.edu.co' WHERE id_personas = 162;  -- CONNY ASTRID CASTELLANO VILLAMIL (similitud 1.05) | antes: alan.castillo@imcreativo.edu.co
-- [similitud baja] Cristian David Carabali Urtado <cristian.carabali@imcreativo.edu.co>
--   UPDATE imcreati_datam.personas SET i_correo = 'cristian.carabali@imcreativo.edu.co' WHERE id_personas = 163;  -- CRISTHIAN CARABALI URTADO (similitud 0.82) | antes: imcreativo@imcreativo.edu.co
--   UPDATE imcreati_datam.personas SET i_correo = 'cristian.carabali@imcreativo.edu.co' WHERE id_personas = 166;  -- CRISTIAN ALEJANDRO MEZU CARABALI (similitud 0.63) | antes: imcreatico@gmail.com
--   UPDATE imcreati_datam.personas SET i_correo = 'cristian.carabali@imcreativo.edu.co' WHERE id_personas = 156;  -- CHRISTIAN ANDRES BERMUDEZ CARABALI (similitud 0.63) | antes: cpc8113@gmail.com
-- [la persona ya tiene otro correo institucional] Cristian Echavarria Cruz <cristiancruz@imcreativo.edu.co>
--   UPDATE imcreati_datam.personas SET i_correo = 'cristiancruz@imcreativo.edu.co' WHERE id_personas = 167;  -- CRISTIAN ALEXANDER ECHAVARRIA CRUZ (similitud 1.04) | antes: cristian.echavarria@imcreativo.edu.co
-- [la persona ya tiene otro correo institucional] Cristian felipe Vargas muñoz <cvargasmunoz@imcreativo.edu.co>
--   UPDATE imcreati_datam.personas SET i_correo = 'cvargasmunoz@imcreativo.edu.co' WHERE id_personas = 172;  -- CRISTIAN FELIPE VARGAS MUÑOZ (similitud 1.05) | antes: solanyi@imcreativo.edu.co
-- [el CSV solo tiene un nombre y un apellido] Daimar Sánchez <daimar@imcreativo.edu.co>
--   UPDATE imcreati_datam.personas SET i_correo = 'daimar@imcreativo.edu.co' WHERE id_personas = 178;  -- DAIMAR FERNANDA SANCHEZ (similitud 1.03) | antes: cpc8113@gmail.com
-- [varias personas con nombre parecido] DANA ISABELA PEÑA DIAZ <danna.isabela@imcreativo.edu.co>
--   UPDATE imcreati_datam.personas SET i_correo = 'danna.isabela@imcreativo.edu.co' WHERE id_personas = 182;  -- DANA ISABELA PEÑA DIAZ (similitud 1.05) | antes: cpc8113@gmail.com
--   UPDATE imcreati_datam.personas SET i_correo = 'danna.isabela@imcreativo.edu.co' WHERE id_personas = 217;  -- DANNA ISABELLA PEÑA DIAZ (similitud 1.01) | antes: vacio
-- [algun nombre o apellido del CSV no coincide] Daniel Felipe Poveda Saavedra <danielpoveda@imcreativo.edu.co>
--   UPDATE imcreati_datam.personas SET i_correo = 'danielpoveda@imcreativo.edu.co' WHERE id_personas = 1146;  -- POVEDA SAAVEDRA DANIEL FELEPE (similitud 0.95) | antes: cpc8113@gmail.com
-- [la persona ya tiene otro correo institucional] Daniel Grueso hernandez <dgruesohernandez@imcreativo.edu.co>
--   UPDATE imcreati_datam.personas SET i_correo = 'dgruesohernandez@imcreativo.edu.co' WHERE id_personas = 188;  -- DANIEL GRUESO HERNANDEZ (similitud 1.05) | antes: ivannamosquera@imcreativo.edu.co
-- [la persona ya tiene otro correo institucional] Danilo Emmanuel Cordoba Enriquez <emmanuel.cordoba@imcreativo.edu.co>
--   UPDATE imcreati_datam.personas SET i_correo = 'emmanuel.cordoba@imcreativo.edu.co' WHERE id_personas = 210;  -- DANILO EMMANUEL CORDOBA ENRRIQUEZ (similitud 1.04) | antes: emmanuelcordoba@imcreativo.edu.co
-- [la persona ya tiene otro correo institucional] Danna Acosta Zambrano <danna.acosta@imcreativo.edu.co>
--   UPDATE imcreati_datam.personas SET i_correo = 'danna.acosta@imcreativo.edu.co' WHERE id_personas = 220;  -- DANNA MARIANA ACOSTA ZAMBRANO (similitud 1.04) | antes: danna.moreno@imcreativo.edu.co
--   UPDATE imcreati_datam.personas SET i_correo = 'danna.acosta@imcreativo.edu.co' WHERE id_personas = 219;  -- DANNA MARIANA ACOSTA (similitud 0.85) | antes: vacio
-- [la persona ya recibio el correo daguirrelucumi@imcreativo.edu.co] Danna camila Aguirre <daguirre@imcreativo.edu.co>
--   UPDATE imcreati_datam.personas SET i_correo = 'daguirre@imcreativo.edu.co' WHERE id_personas = 181;  -- DANA CAMILA AGUIRRE LUCUMI (similitud 1.01) | antes: imcreativo@imcreativo.edu.co
-- [la persona ya tiene otro correo institucional] DANNA ELIZABETH BENAVIDEZ CHAVEZ <danna.benavidez@imcreativo.edu.co>
--   UPDATE imcreati_datam.personas SET i_correo = 'danna.benavidez@imcreativo.edu.co' WHERE id_personas = 213;  -- DANNA ELIZABETH BENAVIDEZ CHAVEZ (similitud 1.05) | antes: juan.zambrano@imcreativo.edu.co
--   UPDATE imcreati_datam.personas SET i_correo = 'danna.benavidez@imcreativo.edu.co' WHERE id_personas = 214;  -- DANNA GABRIELA BENAVIDEZ (similitud 0.75) | antes: dbenavidez@imcreativo.edu.co
-- [algun nombre o apellido del CSV no coincide] Danna Lizeth Ramirez Rodriges <danna.ramirez@imcreativo.edu.co>
--   UPDATE imcreati_datam.personas SET i_correo = 'danna.ramirez@imcreativo.edu.co' WHERE id_personas = 218;  -- DANNA LIZETH RAMIREZ RODRIGUEZ (similitud 0.99) | antes: cpc8113@gmail.com
-- [varias personas con nombre parecido] Danna sofia Heredia castillo <dherediacastillo@imcreativo.edu.co>
--   UPDATE imcreati_datam.personas SET i_correo = 'dherediacastillo@imcreativo.edu.co' WHERE id_personas = 222;  -- DANNA SOFIA HEREDIA CASTILLO (similitud 1.05) | antes: imcreativo@imcreativo.edu.co
--   UPDATE imcreati_datam.personas SET i_correo = 'dherediacastillo@imcreativo.edu.co' WHERE id_personas = 183;  -- DANA SOFIA CASTILLO HEREDIA (similitud 1.02) | antes: imcreatico@gmail.com
-- [el correo ya lo tiene la persona id 220] DANNA SOPHIA MORENO MONTILLA <danna.moreno@imcreativo.edu.co>
--   UPDATE imcreati_datam.personas SET i_correo = 'danna.moreno@imcreativo.edu.co' WHERE id_personas = 223;  -- DANNA SOPHIA MORENO MONTILLA (similitud 1.05) | antes: vacio
-- [algun nombre o apellido del CSV no coincide] DANNA VALENTINA SANCHEZ REINOSO <danna.reinoso@imcreativo.edu.co>
--   UPDATE imcreati_datam.personas SET i_correo = 'danna.reinoso@imcreativo.edu.co' WHERE id_personas = 216;  -- DANNA ISABELA SANCHEZ REINOSO (similitud 0.93) | antes: vacio
-- [la persona ya tiene otro correo institucional] Darey esmeralda Velasco hilamo <dvelascohilamo@imcreativo.edu.co>
--   UPDATE imcreati_datam.personas SET i_correo = 'dvelascohilamo@imcreativo.edu.co' WHERE id_personas = 226;  -- DAREY ESMERALDA VELASCO HILAMO (similitud 1.05) | antes: daney.velasco@imcreativo.edu.co
-- [el CSV solo tiene un nombre y un apellido] Darey Velasco <darey.velasco@imcreativo.edu.co>
--   UPDATE imcreati_datam.personas SET i_correo = 'darey.velasco@imcreativo.edu.co' WHERE id_personas = 226;  -- DAREY ESMERALDA VELASCO HILAMO (similitud 1.02) | antes: daney.velasco@imcreativo.edu.co
-- [varias personas con nombre parecido] DAVID SALAZAR <davidsalazar@imcreativo.edu.co>
--   UPDATE imcreati_datam.personas SET i_correo = 'davidsalazar@imcreativo.edu.co' WHERE id_personas = 232;  -- DAVID SALAZAR CAÑAS (similitud 1.03) | antes: imcreativo@gmail.com
--   UPDATE imcreati_datam.personas SET i_correo = 'davidsalazar@imcreativo.edu.co' WHERE id_personas = 568;  -- JOSE DAVID JULICUE SALAZAR (similitud 1.02) | antes: imcreativo@imcreativo.edu.co
-- [varias personas con nombre parecido] dayana bolaños <dayanabolanos222@imcreativo.edu.co>
--   UPDATE imcreati_datam.personas SET i_correo = 'dayanabolanos222@imcreativo.edu.co' WHERE id_personas = 242;  -- DAYANA CAROLINA BOLAÑOS P. (similitud 1.02) | antes: vacio
--   UPDATE imcreati_datam.personas SET i_correo = 'dayanabolanos222@imcreativo.edu.co' WHERE id_personas = 241;  -- DAYANA CAROLINA BOLAÑOS PALACIOS (similitud 1.02) | antes: vacio
-- [la persona ya recibio el correo dianarivera@imcreativo.edu.co] Diana Marcela Quitumbo <dianaquitumbo@imcreativo.edu.co>
--   UPDATE imcreati_datam.personas SET i_correo = 'dianaquitumbo@imcreativo.edu.co' WHERE id_personas = 255;  -- DIANA MARCELA QUITUMBO RIVERA (similitud 1.04) | antes: vacio
-- [la persona ya recibio el correo dianarivera@imcreativo.edu.co] Diana Quitumbo Rivera <dianaqr@imcreativo.edu.co>
--   UPDATE imcreati_datam.personas SET i_correo = 'dianaqr@imcreativo.edu.co' WHERE id_personas = 255;  -- DIANA MARCELA QUITUMBO RIVERA (similitud 1.04) | antes: vacio
-- [la persona ya tiene otro correo institucional] Dilan Andrey Grueso Gaitan <dilangrueso@imcreativo.edu.co>
--   UPDATE imcreati_datam.personas SET i_correo = 'dilangrueso@imcreativo.edu.co' WHERE id_personas = 274;  -- DILANN ANDREY GRUESO GAITAN (similitud 1.03) | antes: carolina@imcreativo.edu.co
-- [algun nombre o apellido del CSV no coincide] Dilan Farid Montero Volveras <dilan.montero@imcreativo.edu.co>
--   UPDATE imcreati_datam.personas SET i_correo = 'dilan.montero@imcreativo.edu.co' WHERE id_personas = 269;  -- DILAN FARID MONTERO (similitud 0.90) | antes: vacio
-- [algun nombre o apellido del CSV no coincide] Dilan steven Mezu arteaga <dmezuarteaga@imcreativo.edu.co>
--   UPDATE imcreati_datam.personas SET i_correo = 'dmezuarteaga@imcreativo.edu.co' WHERE id_personas = 273;  -- DILAN STIVEN MEZU ARTEAGA (similitud 1.00) | antes: imcreativo@imcreativo.edu.co
--   UPDATE imcreati_datam.personas SET i_correo = 'dmezuarteaga@imcreativo.edu.co' WHERE id_personas = 266;  -- DILAN MEZU ARTEAGA (similitud 0.85) | antes: vacio
-- [similitud baja] Dulce Maria Cuellar Ortiz <dulcecuellar@imcreativo.edu.co>
--   UPDATE imcreati_datam.personas SET i_correo = 'dulcecuellar@imcreativo.edu.co' WHERE id_personas = 277;  -- DULCE MARIA CUELLAR (similitud 0.84) | antes: cpc8113@gmail.com
-- [varias personas con nombre parecido] Edwin Santiago Montoya Ipia <edwin.montoya@imcreativo.edu.co>
--   UPDATE imcreati_datam.personas SET i_correo = 'edwin.montoya@imcreativo.edu.co' WHERE id_personas = 292;  -- EDWIN SANTIAGO MONTOYA IPIA (similitud 1.05) | antes: 0
--   UPDATE imcreati_datam.personas SET i_correo = 'edwin.montoya@imcreativo.edu.co' WHERE id_personas = 1506;  -- EDWIN SANTIAGO MONTOYA IPIA (similitud 1.05) | antes: vacio
-- [el CSV solo tiene un nombre y un apellido] Emanuel Alvarez <emanuel.alvarez@imcreativo.edu.co>
--   UPDATE imcreati_datam.personas SET i_correo = 'emanuel.alvarez@imcreativo.edu.co' WHERE id_personas = 301;  -- EMANUEL VARELA ALVAREZ (similitud 1.03) | antes: vacio
-- [la persona ya tiene otro correo institucional] Emanuel Reyes castañeda <ereyescastaneda@imcreativo.edu.co>
--   UPDATE imcreati_datam.personas SET i_correo = 'ereyescastaneda@imcreativo.edu.co' WHERE id_personas = 304;  -- EMANUEL REYES CASTAÑEDA (similitud 1.05) | antes: emanuel.reyes@imcreativo.edu.co
--   UPDATE imcreati_datam.personas SET i_correo = 'ereyescastaneda@imcreativo.edu.co' WHERE id_personas = 1496;  -- CARLOS MANUEL RODRIGUEZ REYES (similitud 0.77) | antes: vacio
-- [similitud baja] Emanuel Zapata Castillo <ezapatacastillo@imcreativo.edu.co>
--   UPDATE imcreati_datam.personas SET i_correo = 'ezapatacastillo@imcreativo.edu.co' WHERE id_personas = 13;  -- ALAN MANUEL RUIZ ZAPATA (similitud 0.81) | antes: alan.ruiz@imcreativo.edu.co
-- [similitud baja] Emilia Helena Ramos Sinisterra <emiliaramos@imcreativo.edu.co>
--   UPDATE imcreati_datam.personas SET i_correo = 'emiliaramos@imcreativo.edu.co' WHERE id_personas = 309;  -- EMILIA ELENA RAMOS S. (similitud 0.83) | antes: cpc8113@gmail.com
-- [el CSV solo tiene un nombre y un apellido] Emmanuel Mina <emmanuel.mina@imcreativo.edu.co>
--   UPDATE imcreati_datam.personas SET i_correo = 'emmanuel.mina@imcreativo.edu.co' WHERE id_personas = 323;  -- EMMANUEL MINA MINA (similitud 1.05) | antes: imcreativo@imcreativo.edu.co
--   UPDATE imcreati_datam.personas SET i_correo = 'emmanuel.mina@imcreativo.edu.co' WHERE id_personas = 315;  -- EMMAMUEL ALEXANDER MINA RAMOS (similitud 0.96) | antes: vacio
-- [la persona ya recibio el correo emanuel.varela@imcreativo.edu.co] Emmanuel Varela alvarez <evarelaalvarez@imcreativo.edu.co>
--   UPDATE imcreati_datam.personas SET i_correo = 'evarelaalvarez@imcreativo.edu.co' WHERE id_personas = 301;  -- EMANUEL VARELA ALVAREZ (similitud 1.02) | antes: vacio
-- [la persona ya tiene otro correo institucional] Esteban Mora collazos <emoracollazos@imcreativo.edu.co>
--   UPDATE imcreati_datam.personas SET i_correo = 'emoracollazos@imcreativo.edu.co' WHERE id_personas = 333;  -- ESTEBAN MORA COLLAZOS (similitud 1.05) | antes: estebanmora@imcreativo.edu.co
-- [el CSV solo tiene un nombre y un apellido] Euler Lasso <eulerlasso@imcreativo.edu.co>
--   UPDATE imcreati_datam.personas SET i_correo = 'eulerlasso@imcreativo.edu.co' WHERE id_personas = 342;  -- EULER MARINO LASSO (similitud 1.03) | antes: vacio
-- [algun nombre o apellido del CSV no coincide] Evelyn Sharlyn Rojas <evelynrojas@imcreativo.edu.co>
--   UPDATE imcreati_datam.personas SET i_correo = 'evelynrojas@imcreativo.edu.co' WHERE id_personas = 346;  -- EVELLYN SHARLOT ROJAS PAJA (similitud 0.93) | antes: imcreativo@gmail.com
-- [similitud baja] Fabian Alberto Castro <fcastro@imcreativo.edu.co>
--   UPDATE imcreati_datam.personas SET i_correo = 'fcastro@imcreativo.edu.co' WHERE id_personas = 354;  -- FABIAN A. IRIARTE CASTRO (similitud 0.85) | antes: vacio
-- [el CSV solo tiene un nombre y un apellido] Fabio Zambrano <fabiozambrano@imcreativo.edu.co>
--   UPDATE imcreati_datam.personas SET i_correo = 'fabiozambrano@imcreativo.edu.co' WHERE id_personas = 359;  -- FABIO A. ZAMBRANO (similitud 1.03) | antes: vacio
-- [varias personas con nombre parecido] felipe bolanos <felipe@imcreativo.edu.co>
--   UPDATE imcreati_datam.personas SET i_correo = 'felipe@imcreativo.edu.co' WHERE id_personas = 60;  -- ANDRES FELIPE BOLAÑOS (similitud 1.03) | antes: andres@imcreativo.edu.co
--   UPDATE imcreati_datam.personas SET i_correo = 'felipe@imcreativo.edu.co' WHERE id_personas = 61;  -- ANDRES FELIPE BOLAÑOS PALACIOS (similitud 1.02) | antes: andresbolanos@imcreativo.edu.co
-- [la persona ya tiene otro correo institucional] Franyeli carolina Navarro suarez <fnavarrosuarez@imcreativo.edu.co>
--   UPDATE imcreati_datam.personas SET i_correo = 'fnavarrosuarez@imcreativo.edu.co' WHERE id_personas = 374;  -- FRANYELI CAROLINA SUAREZ NAVARRO (similitud 1.05) | antes: franyeli.suarez@imcreativo.edu.co
-- [varias personas con nombre parecido] Gabriel Alejandro Arias Navarro <gabriel.arias@imcreativo.edu.co>
--   UPDATE imcreati_datam.personas SET i_correo = 'gabriel.arias@imcreativo.edu.co' WHERE id_personas = 379;  -- GABRIEL ALEJANDRO ARIAS NAVARRO (similitud 1.05) | antes: vacio
--   UPDATE imcreati_datam.personas SET i_correo = 'gabriel.arias@imcreativo.edu.co' WHERE id_personas = 1531;  -- GABRIEL ALEJANDRO ARIAS NAVARRO (similitud 1.05) | antes: vacio
-- [similitud baja] Gabriela Benavidez giraldo <gbenavidezgiraldo@imcreativo.edu.co>
--   UPDATE imcreati_datam.personas SET i_correo = 'gbenavidezgiraldo@imcreativo.edu.co' WHERE id_personas = 214;  -- DANNA GABRIELA BENAVIDEZ (similitud 0.85) | antes: dbenavidez@imcreativo.edu.co
-- [la persona ya tiene otro correo institucional] Gabriela Gerra Andrade <gabriela.gerra@imcreativo.edu.co>
--   UPDATE imcreati_datam.personas SET i_correo = 'gabriela.gerra@imcreativo.edu.co' WHERE id_personas = 386;  -- GABRIELA GUERRA ANDRADE (similitud 1.03) | antes: gabriela@imcreativo.edu.co
-- [el CSV solo tiene un nombre y un apellido] GABRIELA PUERTA <gabrielapuerta@imcreativo.edu.co>
--   UPDATE imcreati_datam.personas SET i_correo = 'gabrielapuerta@imcreativo.edu.co' WHERE id_personas = 390;  -- GABRIELA PUERTA GALVIS (similitud 1.03) | antes: vacio
-- [la persona ya tiene otro correo institucional] Gabriela Rengifo cabrera <grengifocabrera@imcreativo.edu.co>
--   UPDATE imcreati_datam.personas SET i_correo = 'grengifocabrera@imcreativo.edu.co' WHERE id_personas = 381;  -- GABRIELA RENGIFO CABRERA (similitud 1.05) | antes: solanyi@imcreativo.edu.co
-- [la persona ya tiene otro correo institucional] Gerly Paola Herrera Cruz <gerlypaola.herrera@imcreativo.edu.co>
--   UPDATE imcreati_datam.personas SET i_correo = 'gerlypaola.herrera@imcreativo.edu.co' WHERE id_personas = 400;  -- GERLY PAOLA HERRERA CRUZ (similitud 1.05) | antes: gerly.herrera@imcreativo.edu.co
-- [similitud baja] German david Betancourt torres <gbetancourttorres@imcreativo.edu.co>
--   UPDATE imcreati_datam.personas SET i_correo = 'gbetancourttorres@imcreativo.edu.co' WHERE id_personas = 402;  -- GERMAN DAVID BETANCOURT T. (similitud 0.88) | antes: german.betancour@imcreativo.edu.co
-- [la persona ya tiene otro correo institucional] Geronimo Rodriguez rosero <grodriguezrosero@imcreativo.edu.co>
--   UPDATE imcreati_datam.personas SET i_correo = 'grodriguezrosero@imcreativo.edu.co' WHERE id_personas = 403;  -- GERONIMO RODRIGUEZ ROSERO (similitud 1.05) | antes: Geronimo.rodrigues@imcreativo.edu.co
-- [varias personas con nombre parecido] Ghilary Rodríguez <ghilary.r@imcreativo.edu.co>
--   UPDATE imcreati_datam.personas SET i_correo = 'ghilary.r@imcreativo.edu.co' WHERE id_personas = 405;  -- GHILARY RODRIGUEZ MORALES (similitud 1.03) | antes: vacio
--   UPDATE imcreati_datam.personas SET i_correo = 'ghilary.r@imcreativo.edu.co' WHERE id_personas = 1477;  -- HILARY RODRIGUEZ ASTUDILLO (similitud 0.99) | antes: vacio
-- [similitud baja] Gina Vanessa Perdomo <ginavanessa@imcreativo.edu.co>
--   UPDATE imcreati_datam.personas SET i_correo = 'ginavanessa@imcreativo.edu.co' WHERE id_personas = 406;  -- GINA V. PERDOMO (similitud 0.85) | antes: vacio
-- [la persona ya recibio el correo juan.gonzalez@imcreativo.edu.co] GONZALEZ ANDRADE JUAN SEBASTIAN <sebastian.g@imcreativo.edu.co>
--   UPDATE imcreati_datam.personas SET i_correo = 'sebastian.g@imcreativo.edu.co' WHERE id_personas = 697;  -- JUAN SEBASTIAN GONZALES ANDRADE (similitud 0.97) | antes: cpc8113@gmail.com
-- [el CSV solo tiene un nombre y un apellido] Guadalupe Cordoba <guadalupecordoba@imcreativo.edu.co>
--   UPDATE imcreati_datam.personas SET i_correo = 'guadalupecordoba@imcreativo.edu.co' WHERE id_personas = 854;  -- LUCIANA GUADALUPE ENRIQUEZ CORDOBA (similitud 1.02) | antes: luciana.cordoba@imcreativo.edu.co
--   UPDATE imcreati_datam.personas SET i_correo = 'guadalupecordoba@imcreativo.edu.co' WHERE id_personas = 853;  -- LUCIANA GAUDALUPE CORDOBA ENRIQUEZ (similitud 0.97) | antes: luisangel.chavez@imcreativo.edu.co
-- [la persona ya recibio el correo samuelb@imcreativo.edu.co] Ian Samuel Garzón Urbano <samuelgarzon@imcreativo.edu.co>
--   UPDATE imcreati_datam.personas SET i_correo = 'samuelgarzon@imcreativo.edu.co' WHERE id_personas = 432;  -- IAN SAMUEL GARZON URBANO (similitud 1.05) | antes: vacio
-- [el CSV solo tiene un nombre y un apellido] Isis Gerrero <gerrero.isis@imcreativo.edu.co>
--   UPDATE imcreati_datam.personas SET i_correo = 'gerrero.isis@imcreativo.edu.co' WHERE id_personas = 459;  -- ISIS MARITZA GUERRERO PASCAL (similitud 0.99) | antes: imcreativo@gmail.com
-- [la persona ya tiene otro correo institucional] Jaan Esteban Arcila Rivera <jaanesteban@imcreativo.edu.co>
--   UPDATE imcreati_datam.personas SET i_correo = 'jaanesteban@imcreativo.edu.co' WHERE id_personas = 467;  -- JAAN ESTEBAN ARCILA RIVERA (similitud 1.05) | antes: juanestebanarcila@imcreativo.edu.co
-- [la persona ya recibio el correo jairo.garcia@imcreativo.edu.co] Jairo Andrés García Martinez <jairoandresgarcia@imcreativo.edu.co>
--   UPDATE imcreati_datam.personas SET i_correo = 'jairoandresgarcia@imcreativo.edu.co' WHERE id_personas = 476;  -- JAIRO ANDRES GARCIA MARTINEZ (similitud 1.05) | antes: cpc8113@gmail.com
-- [algun nombre o apellido del CSV no coincide] JANELLE SHALOM NARVAEZ GARZON <janelle.narvaez@imcreativo.edu.co>
--   UPDATE imcreati_datam.personas SET i_correo = 'janelle.narvaez@imcreativo.edu.co' WHERE id_personas = 477;  -- JANELLE SHARON NARVAEZ GARZON (similitud 0.95) | antes: AA@gmail.com
-- [algun nombre o apellido del CSV no coincide] Jean Pierre Garcia Morelo <jgarciamorelo@imcreativo.edu.co>
--   UPDATE imcreati_datam.personas SET i_correo = 'jgarciamorelo@imcreativo.edu.co' WHERE id_personas = 395;  -- GARCIA MORENO JEAN PIERRE (similitud 0.95) | antes: imcreativo@imcreativo.edu.co
-- [la persona ya tiene otro correo institucional] Jennifer Escobar <jennifer.escobar@imcreativo.edu.co>
--   UPDATE imcreati_datam.personas SET i_correo = 'jennifer.escobar@imcreativo.edu.co' WHERE id_personas = 489;  -- JENNIFFER ESCOBAR (similitud 1.02) | antes: jenniffer.escobar@imcreativo.edu.co
-- [el CSV solo tiene un nombre y un apellido] Jennifer Rodríguez <jenniferrodriguez@imcreativo.edu.co>
--   UPDATE imcreati_datam.personas SET i_correo = 'jenniferrodriguez@imcreativo.edu.co' WHERE id_personas = 488;  -- JENNIFER TATIANA RODRIGUEZ (similitud 1.03) | antes: vacio
-- [el CSV solo tiene un nombre y un apellido] Jenny Murillo <jenny.f.murillo@imcreativo.edu.co>
--   UPDATE imcreati_datam.personas SET i_correo = 'jenny.f.murillo@imcreativo.edu.co' WHERE id_personas = 490;  -- JENNY F. MURILLO P. (similitud 1.02) | antes: vacio
-- [similitud baja] Jeremias Hadid Zabaleta Ramirez <jeremiaszabaleta@imcreativo.edu.co>
--   UPDATE imcreati_datam.personas SET i_correo = 'jeremiaszabaleta@imcreativo.edu.co' WHERE id_personas = 492;  -- JEREMIAS ZABALETA RAMIREZ (similitud 0.84) | antes: vacio
-- [algun nombre o apellido del CSV no coincide] Jeremy exahel Zabaleta ramírez <jzabaletaramirez@imcreativo.edu.co>
--   UPDATE imcreati_datam.personas SET i_correo = 'jzabaletaramirez@imcreativo.edu.co' WHERE id_personas = 493;  -- JEREMY EXHAEL ZABALETA RAMIREZ (similitud 1.00) | antes: imcreativo@imcreativo.edu.co
-- [la persona ya tiene otro correo institucional] Jeronimo Mera viveros <jmeraviveros@imcreativo.edu.co>
--   UPDATE imcreati_datam.personas SET i_correo = 'jmeraviveros@imcreativo.edu.co' WHERE id_personas = 494;  -- JERONIMO MERA VIVEROS (similitud 1.05) | antes: carlos.daniel@imcreativo.edu.co
-- [similitud baja] Jessica Alejandra Pabon Bernal <jessicapabon@imcreativo.edu.co>
--   UPDATE imcreati_datam.personas SET i_correo = 'jessicapabon@imcreativo.edu.co' WHERE id_personas = 1409;  -- YESSICA A. PABON BERNAL (similitud 0.80) | antes: vacio
--   UPDATE imcreati_datam.personas SET i_correo = 'jessicapabon@imcreativo.edu.co' WHERE id_personas = 1408;  -- YESSICA PABON (similitud 0.64) | antes: vacio
-- [similitud baja] Jessica Marien Brand Perez <jessica.brand@imcreativo.edu.co>
--   UPDATE imcreati_datam.personas SET i_correo = 'jessica.brand@imcreativo.edu.co' WHERE id_personas = 487;  -- JEHSSICA M. BRAND (similitud 0.64) | antes: vacio
-- [similitud baja] Jheycop Ronaldo Delgado Molina <ronaldodelgado@imcreativo.edu.co>
--   UPDATE imcreati_datam.personas SET i_correo = 'ronaldodelgado@imcreativo.edu.co' WHERE id_personas = 513;  -- JHEYCOP RONALDO DELGADO (similitud 0.84) | antes: cpc8113@gmail.com
-- [similitud baja] Jhoan Esteban Campo <jhoancampo@imcreativo.edu.co>
--   UPDATE imcreati_datam.personas SET i_correo = 'jhoancampo@imcreativo.edu.co' WHERE id_personas = 291;  -- EDWIN JHOAN CAMPO GUERRERO (similitud 0.86) | antes: imcreativo@hotmail.com
-- [similitud baja] Jhoan Manuel Lopez <jhoanlopez@imcreativo.edu.co>
--   UPDATE imcreati_datam.personas SET i_correo = 'jhoanlopez@imcreativo.edu.co' WHERE id_personas = 519;  -- JHOJAN LOPEZ ERAZO (similitud 0.84) | antes: imcreativo@gmail.com
--   UPDATE imcreati_datam.personas SET i_correo = 'jhoanlopez@imcreativo.edu.co' WHERE id_personas = 523;  -- JHOJAN STIVEN LOPEZ CUETIA (similitud 0.84) | antes: 0
-- [algun nombre o apellido del CSV no coincide] Jhojan Alejandro Lopez Erazo <jhojanlopez@imcreativo.edu.co>
--   UPDATE imcreati_datam.personas SET i_correo = 'jhojanlopez@imcreativo.edu.co' WHERE id_personas = 519;  -- JHOJAN LOPEZ ERAZO (similitud 0.90) | antes: imcreativo@gmail.com
--   UPDATE imcreati_datam.personas SET i_correo = 'jhojanlopez@imcreativo.edu.co' WHERE id_personas = 523;  -- JHOJAN STIVEN LOPEZ CUETIA (similitud 0.72) | antes: 0
-- [algun nombre o apellido del CSV no coincide] JHON ANDRES BARRIOS CABRERA <jhon.barrios@imcreativo.edu.co>
--   UPDATE imcreati_datam.personas SET i_correo = 'jhon.barrios@imcreativo.edu.co' WHERE id_personas = 524;  -- JHON ANDRES BARRIOS (similitud 0.91) | antes: vacio
-- [el CSV solo tiene un nombre y un apellido] Jhonnatan Giraldo <jhonnatangiraldo@imcreativo.edu.co>
--   UPDATE imcreati_datam.personas SET i_correo = 'jhonnatangiraldo@imcreativo.edu.co' WHERE id_personas = 534;  -- JHONNATAN GIRALDO BARRERA (similitud 1.03) | antes: imcreativo@gmail.com
-- [similitud baja] Johan Alberto Quintero Cordoba <johanquintero@imcreativo.edu.co>
--   UPDATE imcreati_datam.personas SET i_correo = 'johanquintero@imcreativo.edu.co' WHERE id_personas = 508;  -- JHAN FRANCO ACALO QUINTERO (similitud 0.66) | antes: jhan.acalo@imcreativo.edu.co
-- [varias personas con nombre parecido] JOHAN JACOB ALFARO MONTENEGRO <johan.alfaro@imcreativo.edu.co>
--   UPDATE imcreati_datam.personas SET i_correo = 'johan.alfaro@imcreativo.edu.co' WHERE id_personas = 546;  -- JOHAN  JACOB ALFARO MONTENEGRO (similitud 1.05) | antes: vacio
--   UPDATE imcreati_datam.personas SET i_correo = 'johan.alfaro@imcreativo.edu.co' WHERE id_personas = 555;  -- JOHAN JACOB ALFARO MONTENEGRO (similitud 1.05) | antes: vacio
-- [similitud baja] Jose David Melo Salazar <josemelo@imcreativo.edu.co>
--   UPDATE imcreati_datam.personas SET i_correo = 'josemelo@imcreativo.edu.co' WHERE id_personas = 1525;  -- JOSE DAVID MELO GOMEZ (similitud 0.83) | antes: vacio
--   UPDATE imcreati_datam.personas SET i_correo = 'josemelo@imcreativo.edu.co' WHERE id_personas = 556;  -- JOHAN JOSE SANCHEZ MELO (similitud 0.68) | antes: imcreativo@gmail.com
-- [similitud baja] Jose Elias Sanchez Sanchez <jose.sanchez@imcreativo.edu.co>
--   UPDATE imcreati_datam.personas SET i_correo = 'jose.sanchez@imcreativo.edu.co' WHERE id_personas = 556;  -- JOHAN JOSE SANCHEZ MELO (similitud 0.83) | antes: imcreativo@gmail.com
-- [la persona ya recibio el correo josemconcha@imcreativo.edu.co] JOSE MANUEL CONCHA OLAVE <jose.concha@imcreativo.edu.co>
--   UPDATE imcreati_datam.personas SET i_correo = 'jose.concha@imcreativo.edu.co' WHERE id_personas = 573;  -- JOSE MANUEL CONCHA OLAVE (similitud 1.05) | antes: imcreatico@gmail.com
-- [varias personas con nombre parecido] Joseph Gabriel Mina Palacios <jminapalacios@imcreativo.edu.co>
--   UPDATE imcreati_datam.personas SET i_correo = 'jminapalacios@imcreativo.edu.co' WHERE id_personas = 579;  -- JOSEPH GABRIEL MINA PALACIOS (similitud 1.05) | antes: imcreativo@imcreativo.edu.co
--   UPDATE imcreati_datam.personas SET i_correo = 'jminapalacios@imcreativo.edu.co' WHERE id_personas = 1523;  -- JOSEPH GABRIEL MINA PALACIOS (similitud 1.05) | antes: vacio
-- [algun nombre o apellido del CSV no coincide] Juan Angel Montoya Escue <juanmontoya@imcreativo.edu.co>
--   UPDATE imcreati_datam.personas SET i_correo = 'juanmontoya@imcreativo.edu.co' WHERE id_personas = 588;  -- JUAN ANGEL MONTOYA SECUE (similitud 0.99) | antes: 2
-- [la persona ya tiene otro correo institucional] Juan camilo Banguero gomez <jbanguerogomez@imcreativo.edu.co>
--   UPDATE imcreati_datam.personas SET i_correo = 'jbanguerogomez@imcreativo.edu.co' WHERE id_personas = 590;  -- JUAN CAMILO BANGERO GOMEZ (similitud 1.03) | antes: juan.banguero@imcreativo.edu.co
--   UPDATE imcreati_datam.personas SET i_correo = 'jbanguerogomez@imcreativo.edu.co' WHERE id_personas = 630;  -- JUAN ESTEBAN BANGUERO LOURIDO (similitud 0.65) | antes: juanesteban.bangero@imcreativo.edu.co
--   UPDATE imcreati_datam.personas SET i_correo = 'jbanguerogomez@imcreativo.edu.co' WHERE id_personas = 638;  -- JUAN ESTEBAN BANGUERO FIGUEROA (similitud 0.65) | antes: vacio
-- [la persona ya tiene otro correo institucional] Juan david Cobo valderrama <jcobovalderrama@imcreativo.edu.co>
--   UPDATE imcreati_datam.personas SET i_correo = 'jcobovalderrama@imcreativo.edu.co' WHERE id_personas = 603;  -- JUAN DAVID COBO VALDERRAMA (similitud 1.05) | antes: juandavidcobo@imcreativo.edu.co
-- [el correo ya lo tiene la persona id 602] JUAN DAVID CORTES <jcortes@imcreativo.edu.co>
--   UPDATE imcreati_datam.personas SET i_correo = 'jcortes@imcreativo.edu.co' WHERE id_personas = 610;  -- JUAN DAVID CORTES (similitud 1.05) | antes: vacio
-- [la persona ya tiene otro correo institucional] Juan david Quiguanas montaño <jquiguanasmontano@imcreativo.edu.co>
--   UPDATE imcreati_datam.personas SET i_correo = 'jquiguanasmontano@imcreativo.edu.co' WHERE id_personas = 604;  -- JUAN DAVID QUIGUANAS MONTAÑO (similitud 1.05) | antes: jquiguanas@imcreativo.edu.co
-- [la persona ya recibio el correo josoriobetancouth@imcreativo.edu.co] Juan Esteban Osorio <juan.osorio@imcreativo.edu.co>
--   UPDATE imcreati_datam.personas SET i_correo = 'juan.osorio@imcreativo.edu.co' WHERE id_personas = 628;  -- JUAN ESTEBAN OSORIO BETANCOUTH (similitud 1.04) | antes: vacio
-- [algun nombre o apellido del CSV no coincide] Juan Esteban Samboni Solarte <juansamboni@imcreativo.edu.co>
--   UPDATE imcreati_datam.personas SET i_correo = 'juansamboni@imcreativo.edu.co' WHERE id_personas = 1498;  -- JUAN SEBASTIAN SAMBONI SOLARTE (similitud 0.94) | antes: vacio
-- [la persona ya tiene otro correo institucional] Juan felipe Acevedo lopez <jacevedolopez@imcreativo.edu.co>
--   UPDATE imcreati_datam.personas SET i_correo = 'jacevedolopez@imcreativo.edu.co' WHERE id_personas = 641;  -- JUAN FELIPE ACEVEDO LOPEZ (similitud 1.05) | antes: jacevedo@imcreativo.edu.co
-- [la persona ya recibio el correo jlizcanopopo@imcreativo.edu.co] Juan Fernando Lizcano <juan.lizcano@imcreativo.edu.co>
--   UPDATE imcreati_datam.personas SET i_correo = 'juan.lizcano@imcreativo.edu.co' WHERE id_personas = 644;  -- JUAN FERNANDO LIZCANO POPO (similitud 1.04) | antes: imcreativo@gmail.com
-- [la persona ya recibio el correo julcuebarbosa@imcreativo.edu.co] Juan Fernando Ulcue <juanf.ulcue@imcreativo.edu.co>
--   UPDATE imcreati_datam.personas SET i_correo = 'juanf.ulcue@imcreativo.edu.co' WHERE id_personas = 645;  -- JUAN FERNANDO ULCUE BARBOSA (similitud 1.04) | antes: vacio
-- [algun nombre o apellido del CSV no coincide] JUAN FERNANDO VALENCIA AVILA <juanfernandovalenciaavila@imcreativo.edu.co>
--   UPDATE imcreati_datam.personas SET i_correo = 'juanfernandovalenciaavila@imcreativo.edu.co' WHERE id_personas = 649;  -- JUAN FERNANDO VALENCIA (similitud 0.92) | antes: vacio
--   UPDATE imcreati_datam.personas SET i_correo = 'juanfernandovalenciaavila@imcreativo.edu.co' WHERE id_personas = 597;  -- JUAN CAMILO PAVI VALENCIA (similitud 0.78) | antes: vacio
--   UPDATE imcreati_datam.personas SET i_correo = 'juanfernandovalenciaavila@imcreativo.edu.co' WHERE id_personas = 705;  -- JUAN SEBASTIAN VALENCIA GOMEZ (similitud 0.73) | antes: vacio
-- [algun nombre o apellido del CSV no coincide] JUAN JACABO PEREZ LINCE <jacoboperez@imcreativo.edu.co>
--   UPDATE imcreati_datam.personas SET i_correo = 'jacoboperez@imcreativo.edu.co' WHERE id_personas = 653;  -- JUAN JACOBO PEREZ LINCE (similitud 1.00) | antes: imcreativo@hotmail.com
-- [la persona ya tiene otro correo institucional] Juan jacob Agular diaz <jagulardiaz@imcreativo.edu.co>
--   UPDATE imcreati_datam.personas SET i_correo = 'jagulardiaz@imcreativo.edu.co' WHERE id_personas = 652;  -- JUAN JACOB AGUILAR DIAZ (similitud 1.03) | antes: juan.aguilar@imcreativo.edu.co
-- [la persona ya tiene otro correo institucional] Juan Jacob Ramos Viveros <jramosviveros@imcreativo.edu.co>
--   UPDATE imcreati_datam.personas SET i_correo = 'jramosviveros@imcreativo.edu.co' WHERE id_personas = 651;  -- JUAN JACOB RAMOS VIVEROS (similitud 1.05) | antes: juanjacoboramos@imcreativo.edu.co
--   UPDATE imcreati_datam.personas SET i_correo = 'jramosviveros@imcreativo.edu.co' WHERE id_personas = 584;  -- JUAN RAMOS VIVEROS (similitud 0.91) | antes: juanjacoboramos@imcreativo.edu.co
--   UPDATE imcreati_datam.personas SET i_correo = 'jramosviveros@imcreativo.edu.co' WHERE id_personas = 594;  -- JUAN CAMILO SANDOVAL RAMOS (similitud 0.76) | antes: vacio
-- [la persona ya recibio el correo jcastillo@imcreativo.edu.co] Juan Jose Castilllo Peña <juanjose.castillo@imcreativo.edu.co>
--   UPDATE imcreati_datam.personas SET i_correo = 'juanjose.castillo@imcreativo.edu.co' WHERE id_personas = 659;  -- JUAN JOSE CASTILLO PEÑA (similitud 1.04) | antes: cpc8113@gmail.com
-- [la persona ya recibio el correo juan.mazuera@imcreativo.edu.co] Juan Jose Mazuera <juanmazuera@imcreativo.edu.co>
--   UPDATE imcreati_datam.personas SET i_correo = 'juanmazuera@imcreativo.edu.co' WHERE id_personas = 668;  -- JUAN JOSE MAZUERA GOMEZ (similitud 1.04) | antes: imcreatico@gmail.com
-- [similitud baja] Juan Manuel López Valencia <juanmanuel.lopez@imcreativo.edu.co>
--   UPDATE imcreati_datam.personas SET i_correo = 'juanmanuel.lopez@imcreativo.edu.co' WHERE id_personas = 641;  -- JUAN FELIPE ACEVEDO LOPEZ (similitud 0.70) | antes: jacevedo@imcreativo.edu.co
--   UPDATE imcreati_datam.personas SET i_correo = 'juanmanuel.lopez@imcreativo.edu.co' WHERE id_personas = 665;  -- JUAN JOSE LOPEZ MORENO (similitud 0.70) | antes: vacio
-- [varias personas con nombre parecido] JUAN PABLO HERNANDEZ OLAYA <juan.p.hernandez@imcreativo.edu.co>
--   UPDATE imcreati_datam.personas SET i_correo = 'juan.p.hernandez@imcreativo.edu.co' WHERE id_personas = 690;  -- JUAN PABLO HERNANDEZ OLAYA (similitud 1.05) | antes: imcreativo@gmail.com
--   UPDATE imcreati_datam.personas SET i_correo = 'juan.p.hernandez@imcreativo.edu.co' WHERE id_personas = 693;  -- JUAN PABLO OLAYA HERNANDEZ (similitud 1.05) | antes: vacio
--   UPDATE imcreati_datam.personas SET i_correo = 'juan.p.hernandez@imcreativo.edu.co' WHERE id_personas = 622;  -- JUAN DIEGO HERNANDEZ SOLARTE (similitud 0.71) | antes: imcreativo@gmail.com
-- [algun nombre o apellido del CSV no coincide] Juan Paulo Montenegro <juanmontenegro@imcreativo.edu.co>
--   UPDATE imcreati_datam.personas SET i_correo = 'juanmontenegro@imcreativo.edu.co' WHERE id_personas = 688;  -- JUAN PABLO MONTENEGRO MINA (similitud 0.97) | antes: vacio
-- [el CSV solo tiene un nombre y un apellido] Juan Pérez <jperez@imcreativo.edu.co>
--   UPDATE imcreati_datam.personas SET i_correo = 'jperez@imcreativo.edu.co' WHERE id_personas = 653;  -- JUAN JACOBO PEREZ LINCE (similitud 1.02) | antes: imcreativo@hotmail.com
-- [la persona ya tiene otro correo institucional] Juan sebastian Martin guevara <jmartinguevara@imcreativo.edu.co>
--   UPDATE imcreati_datam.personas SET i_correo = 'jmartinguevara@imcreativo.edu.co' WHERE id_personas = 694;  -- JUAN SEBASTIAN MARTIN GUEVARA (similitud 1.05) | antes: victor.maca@imcreativo.edu.co
--   UPDATE imcreati_datam.personas SET i_correo = 'jmartinguevara@imcreativo.edu.co' WHERE id_personas = 614;  -- JUAN DIEGO RODRIGUEZ MARTINEZ (similitud 0.66) | antes: 0
-- [la persona ya tiene otro correo institucional] Juan sebastian Yonda bolaños <jyondabolanos@imcreativo.edu.co>
--   UPDATE imcreati_datam.personas SET i_correo = 'jyondabolanos@imcreativo.edu.co' WHERE id_personas = 704;  -- JUAN SEBASTIAN YONDA BOLAÃƑÂ±OS (similitud 1.03) | antes: jyonda@imcreativo.edu.co
-- [algun nombre o apellido del CSV no coincide] Juan Sebastián Rodríguez <juans.rodriguez@imcreativo.edu.co>
--   UPDATE imcreati_datam.personas SET i_correo = 'juans.rodriguez@imcreativo.edu.co' WHERE id_personas = 627;  -- JUAN ESTEBAN ABONIA RODRIGUEZ (similitud 0.93) | antes: imcreatico@gmail.com
--   UPDATE imcreati_datam.personas SET i_correo = 'juans.rodriguez@imcreativo.edu.co' WHERE id_personas = 614;  -- JUAN DIEGO RODRIGUEZ MARTINEZ (similitud 0.85) | antes: 0
-- [la persona ya tiene otro correo institucional] Juaquin Guaza <juaquin.guaza@imcreativo.edu.co>
--   UPDATE imcreati_datam.personas SET i_correo = 'juaquin.guaza@imcreativo.edu.co' WHERE id_personas = 541;  -- JOAQUIN GUAZA (similitud 0.98) | antes: joaquin.guaza@imcreativo.edu.co
-- [similitud baja] Julian David Sanchez Leon <julian.sanchez@imcreativo.edu.co>
--   UPDATE imcreati_datam.personas SET i_correo = 'julian.sanchez@imcreativo.edu.co' WHERE id_personas = 711;  -- JULIAN ANDRES FIGUEROA SANCHEZ (similitud 0.65) | antes: imcreativo@gmail.com
-- [el CSV solo tiene un nombre y un apellido] Juliana Aragon <juliana.aragon@imcreativo.edu.co>
--   UPDATE imcreati_datam.personas SET i_correo = 'juliana.aragon@imcreativo.edu.co' WHERE id_personas = 720;  -- JULIANA ARAGON MENECES (similitud 1.03) | antes: 0
-- [similitud baja] Karen Fernanda Cordoba <karencordoba@imcreativo.edu.co>
--   UPDATE imcreati_datam.personas SET i_correo = 'karencordoba@imcreativo.edu.co' WHERE id_personas = 733;  -- KAREN VALENTINA CORDOBA MUÑOZ (similitud 0.86) | antes: imcreativo@gmail.com
-- [similitud baja] Karen Vanesa Lopez <karenlopez@imcreativo.edu.co>
--   UPDATE imcreati_datam.personas SET i_correo = 'karenlopez@imcreativo.edu.co' WHERE id_personas = 730;  -- KAREN LIZETH LOPEZ ROSALES (similitud 0.87) | antes: imcreativo@imcreativo.edu.co
-- [similitud baja] Karol Andrea Gonzales <karol.andrea@imcreativo.edu.co>
--   UPDATE imcreati_datam.personas SET i_correo = 'karol.andrea@imcreativo.edu.co' WHERE id_personas = 1482;  -- KAROL LIZETH GONZALES ALVAREZ (similitud 0.87) | antes: vacio
-- [la persona ya tiene otro correo institucional] Karol andrea Ulcue barbosa <kulcuebarbosa@imcreativo.edu.co>
--   UPDATE imcreati_datam.personas SET i_correo = 'kulcuebarbosa@imcreativo.edu.co' WHERE id_personas = 737;  -- KAROL ANDREA ULCUE BARBOSA (similitud 1.05) | antes: karn.benitez@imcreativo.edu.co
-- [varias personas con nombre parecido] KAROL DAYANA YULE LOPEZ <karol.yule@imcreativo.edu.co>
--   UPDATE imcreati_datam.personas SET i_correo = 'karol.yule@imcreativo.edu.co' WHERE id_personas = 739;  -- KAROL DAYANA YULE LOPEZ (similitud 1.05) | antes: vacio
--   UPDATE imcreati_datam.personas SET i_correo = 'karol.yule@imcreativo.edu.co' WHERE id_personas = 747;  -- KAROLL DAYANA YULE LOPEZ (similitud 1.03) | antes: vacio
-- [varias personas con nombre parecido] Karol López <karol.lopez@imcreativo.edu.co>
--   UPDATE imcreati_datam.personas SET i_correo = 'karol.lopez@imcreativo.edu.co' WHERE id_personas = 745;  -- KAROL TATIANA LOPEZ (similitud 1.03) | antes: vacio
--   UPDATE imcreati_datam.personas SET i_correo = 'karol.lopez@imcreativo.edu.co' WHERE id_personas = 739;  -- KAROL DAYANA YULE LOPEZ (similitud 1.02) | antes: vacio
--   UPDATE imcreati_datam.personas SET i_correo = 'karol.lopez@imcreativo.edu.co' WHERE id_personas = 746;  -- KAROL VANESA LOPEZ PAZ (similitud 1.02) | antes: imcreativo@hotmail,com
-- [similitud baja] Karol tatiana Lizcano popo <klizcanopopo@imcreativo.edu.co>
--   UPDATE imcreati_datam.personas SET i_correo = 'klizcanopopo@imcreativo.edu.co' WHERE id_personas = 743;  -- KAROL TATIANA LIZCANO (similitud 0.85) | antes: karol.lizcano@imcreativo.edu.co
-- [varias personas con nombre parecido] Katerin Arias <katerinarias@imcreativo.edu.co>
--   UPDATE imcreati_datam.personas SET i_correo = 'katerinarias@imcreativo.edu.co' WHERE id_personas = 748;  -- KATERIN ARIAS VELASCO (similitud 1.03) | antes: imcreativo@gmail.com
--   UPDATE imcreati_datam.personas SET i_correo = 'katerinarias@imcreativo.edu.co' WHERE id_personas = 751;  -- KATHERIN ARIAS VELSCO (similitud 1.00) | antes: vacio
-- [la persona ya tiene otro correo institucional] Katherin alexa Madrid olave <kmadridolave@imcreativo.edu.co>
--   UPDATE imcreati_datam.personas SET i_correo = 'kmadridolave@imcreativo.edu.co' WHERE id_personas = 752;  -- KATHERYN ALEXA MADRID OLAVE (similitud 1.02) | antes: katheryn.madrid@imcreativo.edu.co
-- [similitud baja] Kely Johanna Navarrete López <kelynavarrete@imcreativo.edu.co>
--   UPDATE imcreati_datam.personas SET i_correo = 'kelynavarrete@imcreativo.edu.co' WHERE id_personas = 755;  -- KELLY NAVARRETE (similitud 0.56) | antes: vacio
-- [la persona ya tiene otro correo institucional] Kenyerlin sofia Rodriguez gonzales <krodriguezgonzales@imcreativo.edu.co>
--   UPDATE imcreati_datam.personas SET i_correo = 'krodriguezgonzales@imcreativo.edu.co' WHERE id_personas = 760;  -- KENYEIN SOFIA RODRIGUEZ GONZALES (similitud 1.02) | antes: kenyein.rodriguez@imcreativo.edu.co
-- [la persona ya recibio el correo kevin.mosquera@imcreativo.edu.co] KEVIN ANDRES MOSQUERA  GARCIA <kevinandres.mosquera@imcreativo.edu.co>
--   UPDATE imcreati_datam.personas SET i_correo = 'kevinandres.mosquera@imcreativo.edu.co' WHERE id_personas = 765;  -- KEVIN ANDRES MOSQUERA GARCIA (similitud 1.05) | antes: vacio
-- [similitud baja] Kevin Andrés Ramírez Zúñiga <kevinandresramirez@imcreativo.edu.co>
--   UPDATE imcreati_datam.personas SET i_correo = 'kevinandresramirez@imcreativo.edu.co' WHERE id_personas = 767;  -- KEVIN ANDRES RAMIREZ DIAZ (similitud 0.84) | antes: kevin.ramirez@imcreativo.edu.co
-- [varias personas con nombre parecido] Kevin Fernando Peñafiel <kevinpenafiel@imcreativo.edu.co>
--   UPDATE imcreati_datam.personas SET i_correo = 'kevinpenafiel@imcreativo.edu.co' WHERE id_personas = 769;  -- KEVIN FERNANDO PEÑAFIEL VARGAS (similitud 1.04) | antes: vacio
--   UPDATE imcreati_datam.personas SET i_correo = 'kevinpenafiel@imcreativo.edu.co' WHERE id_personas = 770;  -- KEVIN FERNANDO PEÑFIEL VARGAS (similitud 1.00) | antes: imcreativo@gmail.com
-- [el CSV solo tiene un nombre y un apellido] Laura Betancourt <laurabetancourt@imcreativo.edu.co>
--   UPDATE imcreati_datam.personas SET i_correo = 'laurabetancourt@imcreativo.edu.co' WHERE id_personas = 783;  -- LAURA LORENA BETANCOURT ANTE (similitud 1.02) | antes: vacio
-- [la persona ya recibio el correo llucumizuniga@imcreativo.edu.co] Laura Isabella Lucumi Zúñiga <laura.lucumi@imcreativo.edu.co>
--   UPDATE imcreati_datam.personas SET i_correo = 'laura.lucumi@imcreativo.edu.co' WHERE id_personas = 781;  -- LAURA ISABELA LUCUMI ZUÑIGA (similitud 1.03) | antes: vacio
-- [la persona ya recibio el correo laura.betancourt@imcreativo.edu.co] Laura lorena Betancourt <laura.lorena.betancourt@imcreativo.edu.co>
--   UPDATE imcreati_datam.personas SET i_correo = 'laura.lorena.betancourt@imcreativo.edu.co' WHERE id_personas = 783;  -- LAURA LORENA BETANCOURT ANTE (similitud 1.04) | antes: vacio
-- [similitud baja] laura marcela palacios carabali <laura@imcreativo.edu.co>
--   UPDATE imcreati_datam.personas SET i_correo = 'laura@imcreativo.edu.co' WHERE id_personas = 784;  -- LAURA M. PALACIOS C. (similitud 0.70) | antes: vacio
-- [el correo ya lo tiene la persona id 798, 852] LAURA SOFIA CORTES ARBOLEDA <laura.cortes@imcreativo.edu.co>
--   UPDATE imcreati_datam.personas SET i_correo = 'laura.cortes@imcreativo.edu.co' WHERE id_personas = 797;  -- LAURA SOFÍA CORTES ARBOLEDA (similitud 1.05) | antes: vacio
-- [la persona ya recibio el correo lchalamedina@imcreativo.edu.co] Laura Sofía Chala Medina <laura.chala@imcreativo.edu.co>
--   UPDATE imcreati_datam.personas SET i_correo = 'laura.chala@imcreativo.edu.co' WHERE id_personas = 796;  -- LAURA SOFÍA CHALA MEDINA (similitud 1.05) | antes: vacio
-- [varias personas con nombre parecido] LAURA VALENTINA MERA OLASCOAGA <laura.mera@imcreativo.edu.co>
--   UPDATE imcreati_datam.personas SET i_correo = 'laura.mera@imcreativo.edu.co' WHERE id_personas = 802;  -- LAURA VALENTINA MERA OLASCOAGA (similitud 1.05) | antes: vacio
--   UPDATE imcreati_datam.personas SET i_correo = 'laura.mera@imcreativo.edu.co' WHERE id_personas = 801;  -- LAURA VALENTINA Mera Olascuaga (similitud 1.02) | antes: vacio
-- [varias personas con nombre parecido] Lauren salome Rojas escobedo <lrojasescobedo@imcreativo.edu.co>
--   UPDATE imcreati_datam.personas SET i_correo = 'lrojasescobedo@imcreativo.edu.co' WHERE id_personas = 803;  -- LAUREN SALOME ROJAS ESCOBEDO (similitud 1.05) | antes: imcreativo@imcreativo.edu.co
--   UPDATE imcreati_datam.personas SET i_correo = 'lrojasescobedo@imcreativo.edu.co' WHERE id_personas = 1499;  -- LAUREN SALOME ROJAS ESCOBEDO (similitud 1.05) | antes: vacio
-- [varias personas con nombre parecido] LAUREN SOFIA MENDEZ MUÑOZ <lauren.mendez@imcreativo.edu.co>
--   UPDATE imcreati_datam.personas SET i_correo = 'lauren.mendez@imcreativo.edu.co' WHERE id_personas = 805;  -- LAUREN SOFIA Mendez Muñoz (similitud 1.05) | antes: vacio
--   UPDATE imcreati_datam.personas SET i_correo = 'lauren.mendez@imcreativo.edu.co' WHERE id_personas = 806;  -- LAUREN SOFIA MENDEZ MUÑOZ (similitud 1.05) | antes: cpc8113@gmail.com
-- [similitud baja] Leidy Viviana Medina <leidymedina@imcreativo.edu.co>
--   UPDATE imcreati_datam.personas SET i_correo = 'leidymedina@imcreativo.edu.co' WHERE id_personas = 811;  -- LEIDY V. MEDINA (similitud 0.85) | antes: vacio
-- [la persona ya tiene otro correo institucional] Liam yowan Maquilon g <lmaquilong@imcreativo.edu.co>
--   UPDATE imcreati_datam.personas SET i_correo = 'lmaquilong@imcreativo.edu.co' WHERE id_personas = 823;  -- LIAM YOWAN MAQUILON G (similitud 1.05) | antes: matias.jordan@imcreativo.edu.co
-- [la persona ya recibio el correo lcadenaruiz@imcreativo.edu.co] Lian Jared Cadena <lian.cadena@imcreativo.edu.co>
--   UPDATE imcreati_datam.personas SET i_correo = 'lian.cadena@imcreativo.edu.co' WHERE id_personas = 829;  -- LIAN JARED CADENA RUIZ (similitud 1.04) | antes: vacio
-- [la persona ya tiene otro correo institucional] LIAN MARTIN ROMERO GOMEZ <lian.romero@imcreativo.edu.co>
--   UPDATE imcreati_datam.personas SET i_correo = 'lian.romero@imcreativo.edu.co' WHERE id_personas = 830;  -- LIAN MARTIN Romero Gomez (similitud 1.05) | antes: lianromero@imcreativo.edu.co
-- [algun nombre o apellido del CSV no coincide] Lili Zarai Castillo Ulcue <lili.castillo@imcreativo.edu.co>
--   UPDATE imcreati_datam.personas SET i_correo = 'lili.castillo@imcreativo.edu.co' WHERE id_personas = 833;  -- LILI ZARAY CASTILLO ULCUE (similitud 0.99) | antes: 0
-- [la persona ya tiene otro correo institucional] Luciana Patiño girado <lpatinogirado@imcreativo.edu.co>
--   UPDATE imcreati_datam.personas SET i_correo = 'lpatinogirado@imcreativo.edu.co' WHERE id_personas = 852;  -- LUCIANA PATIÑO GIRALDO (similitud 1.03) | antes: laura.cortes@imcreativo.edu.co
-- [algun nombre o apellido del CSV no coincide] Luis felipe Hoyos Bravo <lbravo@imcreativo.edu.co>
--   UPDATE imcreati_datam.personas SET i_correo = 'lbravo@imcreativo.edu.co' WHERE id_personas = 861;  -- LUIS FELIPE HOYOS BRAVO (similitud 0.92) | antes: imcreativo@hotmail.com
-- [varias personas con nombre parecido] LUIS YAMPIER MONRROY DELGADO <luis.monrroy@imcreativo.edu.co>
--   UPDATE imcreati_datam.personas SET i_correo = 'luis.monrroy@imcreativo.edu.co' WHERE id_personas = 870;  -- LUIS YAMPIER MONRROY DELGADO (similitud 1.05) | antes: vacio
--   UPDATE imcreati_datam.personas SET i_correo = 'luis.monrroy@imcreativo.edu.co' WHERE id_personas = 869;  -- LUIS YAMPIER Monroy Delgado (similitud 1.03) | antes: vacio
--   UPDATE imcreati_datam.personas SET i_correo = 'luis.monrroy@imcreativo.edu.co' WHERE id_personas = 871;  -- LUISA DALIANA MONRROY ZULUAGA (similitud 0.68) | antes: cpc8113@gmail.com
-- [la persona ya recibio el correo luisa.monrroy@imcreativo.edu.co] luisa daliana monrroy zuluaga <luisadaliana@imcreativo.edu.co>
--   UPDATE imcreati_datam.personas SET i_correo = 'luisadaliana@imcreativo.edu.co' WHERE id_personas = 871;  -- LUISA DALIANA MONRROY ZULUAGA (similitud 1.05) | antes: cpc8113@gmail.com
-- [similitud baja] MARI LUZ CARABALI <mcarabali@imcreativo.edu.co>
--   UPDATE imcreati_datam.personas SET i_correo = 'mcarabali@imcreativo.edu.co' WHERE id_personas = 962;  -- MARIA PAULA CARABALI AMU (similitud 0.81) | antes: vacio
--   UPDATE imcreati_datam.personas SET i_correo = 'mcarabali@imcreativo.edu.co' WHERE id_personas = 949;  -- MARIA JOSE Carabali Candelo (similitud 0.75) | antes: vacio
--   UPDATE imcreati_datam.personas SET i_correo = 'mcarabali@imcreativo.edu.co' WHERE id_personas = 958;  -- MARIA JOSE BERNATE CARABALI (similitud 0.75) | antes: vacio
-- [la persona ya tiene otro correo institucional] Maria alejandra Bedoya <mbedoya@imcreativo.edu.co>
--   UPDATE imcreati_datam.personas SET i_correo = 'mbedoya@imcreativo.edu.co' WHERE id_personas = 905;  -- MARIA ALEJANDRA BEDOYA HERNANDEZ (similitud 1.04) | antes: andres.villamil@imcreativo.edu.co
-- [la persona ya recibio el correo maria.obando@imcreativo.edu.co] Maria camila Obando <mobando@imcreativo.edu.co>
--   UPDATE imcreati_datam.personas SET i_correo = 'mobando@imcreativo.edu.co' WHERE id_personas = 911;  -- MARIA CAMILA OBANDO BANGUERO (similitud 1.04) | antes: vacio
-- [varias personas con nombre parecido] Maria Campuzano <maria.campuzano@imcreativo.edu.co>
--   UPDATE imcreati_datam.personas SET i_correo = 'maria.campuzano@imcreativo.edu.co' WHERE id_personas = 902;  -- MARIA Campuzano (similitud 1.05) | antes: vacio
--   UPDATE imcreati_datam.personas SET i_correo = 'maria.campuzano@imcreativo.edu.co' WHERE id_personas = 929;  -- MARIA CECILIA CAMPUZANO (similitud 1.03) | antes: vacio
-- [algun nombre o apellido del CSV no coincide] MARIA CECILIA CAMPUZANO BURBANO <mariaceciliacampuzano@imcreativo.edu.co>
--   UPDATE imcreati_datam.personas SET i_correo = 'mariaceciliacampuzano@imcreativo.edu.co' WHERE id_personas = 929;  -- MARIA CECILIA CAMPUZANO (similitud 0.93) | antes: vacio
--   UPDATE imcreati_datam.personas SET i_correo = 'mariaceciliacampuzano@imcreativo.edu.co' WHERE id_personas = 902;  -- MARIA Campuzano (similitud 0.76) | antes: vacio
-- [la persona ya tiene otro correo institucional] Maria fernanda Garcia lucumi <mgarcialucumi@imcreativo.edu.co>
--   UPDATE imcreati_datam.personas SET i_correo = 'mgarcialucumi@imcreativo.edu.co' WHERE id_personas = 935;  -- MARIA FERNANDA GARCIA LUCUMI (similitud 1.05) | antes: mariafernanda.garcia@imcreativo.edu.co
--   UPDATE imcreati_datam.personas SET i_correo = 'mgarcialucumi@imcreativo.edu.co' WHERE id_personas = 956;  -- MARIA JOSE CASTILLO GARCIA (similitud 0.69) | antes: maria.castillo@imcreativo.edu.co
-- [la persona ya tiene otro correo institucional] Maria isabel Carbajal <mcarbajal@imcreativo.edu.co>
--   UPDATE imcreati_datam.personas SET i_correo = 'mcarbajal@imcreativo.edu.co' WHERE id_personas = 938;  -- MARIA ISABEL CARVAJAL BONILLA (similitud 0.97) | antes: dbenavidez@imcreativo.edu.co
-- [la persona ya tiene otro correo institucional] Maria isabel Carvajal <mcarvajal@imcreativo.edu.co>
--   UPDATE imcreati_datam.personas SET i_correo = 'mcarvajal@imcreativo.edu.co' WHERE id_personas = 938;  -- MARIA ISABEL CARVAJAL BONILLA (similitud 1.04) | antes: dbenavidez@imcreativo.edu.co
-- [varias personas con nombre parecido] MARIA JAREISY LOPEZ CARMONA <maria.lopez@imcreativo.edu.co>
--   UPDATE imcreati_datam.personas SET i_correo = 'maria.lopez@imcreativo.edu.co' WHERE id_personas = 939;  -- MARIA JAREISY LOPEZ CARMONA (similitud 1.05) | antes: imcreativo@hotmail.com
--   UPDATE imcreati_datam.personas SET i_correo = 'maria.lopez@imcreativo.edu.co' WHERE id_personas = 940;  -- MARIA JARENSY Lopez Carmona (similitud 1.01) | antes: vacio
--   UPDATE imcreati_datam.personas SET i_correo = 'maria.lopez@imcreativo.edu.co' WHERE id_personas = 937;  -- MARÍA FERNANDA LóPEZ LUCUMI (similitud 0.73) | antes: vacio
-- [similitud baja] MARIA JOSE BENITEZ RAMIREZ <maria.j.ramirez@imcreativo.edu.co>
--   UPDATE imcreati_datam.personas SET i_correo = 'maria.j.ramirez@imcreativo.edu.co' WHERE id_personas = 950;  -- MARIA JOSE BENITEZ CASTILLO (similitud 0.89) | antes: imcreativo@hotmail.com
-- [varias personas con nombre parecido] Maria Jose Viveros <mariaviveros@imcreativo.edu.co>
--   UPDATE imcreati_datam.personas SET i_correo = 'mariaviveros@imcreativo.edu.co' WHERE id_personas = 948;  -- MARIA JOSE Viveros Celada (similitud 1.04) | antes: vacio
--   UPDATE imcreati_datam.personas SET i_correo = 'mariaviveros@imcreativo.edu.co' WHERE id_personas = 952;  -- MARIA JOSE VIVEROS SOLARTE (similitud 1.04) | antes: imcreativo@gmail.com
--   UPDATE imcreati_datam.personas SET i_correo = 'mariaviveros@imcreativo.edu.co' WHERE id_personas = 914;  -- MARIA CAMILA ANDRADE VIVEROS (similitud 0.78) | antes: 0
-- [la persona ya tiene otro correo institucional] Maria paulina Fernandez ortega <mfernandezortega@imcreativo.edu.co>
--   UPDATE imcreati_datam.personas SET i_correo = 'mfernandezortega@imcreativo.edu.co' WHERE id_personas = 963;  -- MARIA PAULINA FERNANDEZ ORTEGA (similitud 1.05) | antes: valentina.carabali@imcreativo.edu.co
--   UPDATE imcreati_datam.personas SET i_correo = 'mfernandezortega@imcreativo.edu.co' WHERE id_personas = 905;  -- MARIA ALEJANDRA BEDOYA HERNANDEZ (similitud 0.71) | antes: andres.villamil@imcreativo.edu.co
--   UPDATE imcreati_datam.personas SET i_correo = 'mfernandezortega@imcreativo.edu.co' WHERE id_personas = 936;  -- MARIA FERNANDA HERNANDEZ S. (similitud 0.69) | antes: vacio
-- [similitud baja] maria.alejandra arias gonzales <maria.alejandra@imcreativo.edu.co>
--   UPDATE imcreati_datam.personas SET i_correo = 'maria.alejandra@imcreativo.edu.co' WHERE id_personas = 957;  -- MARIA JOSE QUIGUANAS ARIAS (similitud 0.71) | antes: vacio
-- [varias personas con nombre parecido] Mariana Mezu  Rengifo <marianamezu@imcreativo.edu.co>
--   UPDATE imcreati_datam.personas SET i_correo = 'marianamezu@imcreativo.edu.co' WHERE id_personas = 970;  -- MARIANA MEZU  RENGIFO (similitud 1.05) | antes: vacio
--   UPDATE imcreati_datam.personas SET i_correo = 'marianamezu@imcreativo.edu.co' WHERE id_personas = 973;  -- MARIANA MEZU RENGIFO (similitud 1.05) | antes: cpc8113@gmail.com
-- [el CSV solo tiene un nombre y un apellido] Mariana Paredes <mariana.paredes@imcreativo.edu.co>
--   UPDATE imcreati_datam.personas SET i_correo = 'mariana.paredes@imcreativo.edu.co' WHERE id_personas = 971;  -- MARIANA PAREDES OLIVEROS (similitud 1.03) | antes: cpc8113@gmail.com
-- [la persona ya tiene otro correo institucional] Mariana Vanegas villamarin <mvanegasvillamarin@imcreativo.edu.co>
--   UPDATE imcreati_datam.personas SET i_correo = 'mvanegasvillamarin@imcreativo.edu.co' WHERE id_personas = 972;  -- MARIANA VANEGAS VILLAMARIN (similitud 1.05) | antes: marianavanegas@imcreativo.edu.co
-- [la persona ya tiene otro correo institucional] Maribel Diaz Lopez <maribeldiazlopez@imcreativo.edu.co>
--   UPDATE imcreati_datam.personas SET i_correo = 'maribeldiazlopez@imcreativo.edu.co' WHERE id_personas = 989;  -- MARIBEL DIAZ LOPEZ (similitud 1.05) | antes: dana.piamba@imcreativo.edu.co
-- [la persona ya tiene otro correo institucional] Marlon steban Morales realpe <mmoralesrealpe@imcreativo.edu.co>
--   UPDATE imcreati_datam.personas SET i_correo = 'mmoralesrealpe@imcreativo.edu.co' WHERE id_personas = 995;  -- MARLON STEBAN MORALES REALPE (similitud 1.05) | antes: marlon.morales@imcreativo.edu.co
-- [la persona ya recibio el correo mbravodiaz@imcreativo.edu.co] martin bravo diaz <martinbravo@imcreativo.edu.co>
--   UPDATE imcreati_datam.personas SET i_correo = 'martinbravo@imcreativo.edu.co' WHERE id_personas = 998;  -- MARTIN BRAVO DIAZ (similitud 1.05) | antes: cpc8113@gmail.com
-- [la persona ya recibio el correo mansasoybenitez@imcreativo.edu.co] MARTIN SEBASTIAN ANSASOY  BENITES <martin.ansasoy@imcreativo.edu.co>
--   UPDATE imcreati_datam.personas SET i_correo = 'martin.ansasoy@imcreativo.edu.co' WHERE id_personas = 1003;  -- MARTIN SEBASTIAN ANSASOY BENITEZ (similitud 1.01) | antes: imcreatico@gmail.com
-- [similitud baja] María Alejandra Gómez <mgomez@imcreativo.edu.co>
--   UPDATE imcreati_datam.personas SET i_correo = 'mgomez@imcreativo.edu.co' WHERE id_personas = 954;  -- MARIA JOSE GOMEZ RODRIGUEZ (similitud 0.85) | antes: vacio
-- [similitud baja] María Angel Sánchez Melo <mariamelo@imcreativo.edu.co>
--   UPDATE imcreati_datam.personas SET i_correo = 'mariamelo@imcreativo.edu.co' WHERE id_personas = 904;  -- MARIA Sanchez Melo (similitud 0.85) | antes: vacio
--   UPDATE imcreati_datam.personas SET i_correo = 'mariamelo@imcreativo.edu.co' WHERE id_personas = 910;  -- MARIA C. SANCHEZ (similitud 0.63) | antes: vacio
--   UPDATE imcreati_datam.personas SET i_correo = 'mariamelo@imcreativo.edu.co' WHERE id_personas = 885;  -- MAIA ALEJANDRA SANCHEZ RUALES (similitud 0.62) | antes: cpc8113@gmail.com
-- [similitud baja] María Fernanda Gonzales Mina <maria.fernanda@imcreativo.edu.co>
--   UPDATE imcreati_datam.personas SET i_correo = 'maria.fernanda@imcreativo.edu.co' WHERE id_personas = 874;  -- LUISA MARIA GONZALES TEGUE (similitud 0.69) | antes: cpc8113@gmail.com
-- [la persona ya recibio el correo mcarabalicandelo@imcreativo.edu.co] María José Carabali Candelo <mariajosecarabali@imcreativo.edu.co>
--   UPDATE imcreati_datam.personas SET i_correo = 'mariajosecarabali@imcreativo.edu.co' WHERE id_personas = 949;  -- MARIA JOSE Carabali Candelo (similitud 1.05) | antes: vacio
-- [la persona ya recibio el correo maria.pantoja@imcreativo.edu.co] María José Pantoja Buitron <mpantoja@imcreativo.edu.co>
--   UPDATE imcreati_datam.personas SET i_correo = 'mpantoja@imcreativo.edu.co' WHERE id_personas = 951;  -- MARIA JOSE PANTOJA BUITRON (similitud 1.05) | antes: imcreativo@gmail.com
-- [la persona ya recibio el correo mledezmacarabali@imcreativo.edu.co] Maríangel Ledesma Carabalí <mariangel.ledesma@imcreativo.edu.co>
--   UPDATE imcreati_datam.personas SET i_correo = 'mariangel.ledesma@imcreativo.edu.co' WHERE id_personas = 987;  -- MARIANGEL LEDEZMA CARABALI (similitud 1.01) | antes: vacio
-- [la persona ya tiene otro correo institucional] Mathias Andres Ordoñez Tabares <mathiasordonez@imcreativo.edu.co>
--   UPDATE imcreati_datam.personas SET i_correo = 'mathiasordonez@imcreativo.edu.co' WHERE id_personas = 1013;  -- MATHIAS ANDRES ORDOÑEZ TABAREZ (similitud 1.01) | antes: carolina@imcreativo.edu.co
-- [varias personas con nombre parecido] Mathias Carabali carabali <mcarabalicarabali@imcreativo.edu.co>
--   UPDATE imcreati_datam.personas SET i_correo = 'mcarabalicarabali@imcreativo.edu.co' WHERE id_personas = 1011;  -- MATHIAS CARABALI CARABALI (similitud 1.05) | antes: vacio
--   UPDATE imcreati_datam.personas SET i_correo = 'mcarabalicarabali@imcreativo.edu.co' WHERE id_personas = 1501;  -- MATHIAS CARABALI CARABALI (similitud 1.05) | antes: vacio
-- [la persona ya tiene otro correo institucional] Mathias Mosquera salazar <mmosquerasalazar@imcreativo.edu.co>
--   UPDATE imcreati_datam.personas SET i_correo = 'mmosquerasalazar@imcreativo.edu.co' WHERE id_personas = 1010;  -- MATHIAS MOSQUERA SALAZAR (similitud 1.05) | antes: mathias.mosquera@imcreativo.edu.co
-- [la persona ya tiene otro correo institucional] Matias Benitez Alvares <mbenitezalvarez@imcreativo.edu.co>
--   UPDATE imcreati_datam.personas SET i_correo = 'mbenitezalvarez@imcreativo.edu.co' WHERE id_personas = 1020;  -- MATIAS BENITES ALVARES (similitud 1.01) | antes: matias.benites@imcreativo.edu.co
-- [el CSV solo tiene un nombre y un apellido] Matias Nazarit <matias.nazarit@imcreativo.edu.co>
--   UPDATE imcreati_datam.personas SET i_correo = 'matias.nazarit@imcreativo.edu.co' WHERE id_personas = 1017;  -- MATIAS NAZARIT ROTAVISTA (similitud 1.03) | antes: vacio
-- [varias personas con nombre parecido] Matias Rodriguez Viveros <mrodriguezviveros@imcreativo.edu.co>
--   UPDATE imcreati_datam.personas SET i_correo = 'mrodriguezviveros@imcreativo.edu.co' WHERE id_personas = 1022;  -- MATIAS RODRIGUEZ VIVEROS (similitud 1.05) | antes: imcreativo@imcreativo.edu.co
--   UPDATE imcreati_datam.personas SET i_correo = 'mrodriguezviveros@imcreativo.edu.co' WHERE id_personas = 1524;  -- MATIAS RODRIGUEZ VIVEROS (similitud 1.05) | antes: vacio
-- [la persona ya recibio el correo mcruzceron@imcreativo.edu.co] Melany Kamila Cruz Ceron <melanycruz@imcreativo.edu.co>
--   UPDATE imcreati_datam.personas SET i_correo = 'melanycruz@imcreativo.edu.co' WHERE id_personas = 1036;  -- MELANY KAMILA CRUZ CERON (similitud 1.05) | antes: imcreativo@imcreativo.edu.co
-- [varias personas con nombre parecido] Michelle Tamara Alvarado Nanclares <michellealvarado@imcreativo.edu.co>
--   UPDATE imcreati_datam.personas SET i_correo = 'michellealvarado@imcreativo.edu.co' WHERE id_personas = 1052;  -- MICHELLE  TAMARA ALVARADO NANCLAREZ (similitud 1.02) | antes: vacio
--   UPDATE imcreati_datam.personas SET i_correo = 'michellealvarado@imcreativo.edu.co' WHERE id_personas = 1053;  -- MICHELLE TAMARA Alvaro Nanclares (similitud 1.01) | antes: vacio
-- [varias personas con nombre parecido] Miguel Angel Larrahondo <miguellarrahondo@imcreativo.edu.co>
--   UPDATE imcreati_datam.personas SET i_correo = 'miguellarrahondo@imcreativo.edu.co' WHERE id_personas = 1068;  -- MIGUEL ANGEL Larrahondo Adarve (similitud 1.04) | antes: vacio
--   UPDATE imcreati_datam.personas SET i_correo = 'miguellarrahondo@imcreativo.edu.co' WHERE id_personas = 1070;  -- MIGUEL ANGEL LARRAHONDO A. (similitud 1.04) | antes: imcreativo@hotmail,com
-- [la persona ya tiene otro correo institucional] Mishell ariana Castellano villamil <mcastellanovillamil@imcreativo.edu.co>
--   UPDATE imcreati_datam.personas SET i_correo = 'mcastellanovillamil@imcreativo.edu.co' WHERE id_personas = 1076;  -- MISHELL ARANA CASTELLANO VILLAMIL (similitud 1.03) | antes: isabella.bonilla@imcreativo.edu.co
-- [similitud baja] Natalia Andrea Aparicio <natalia.aparicio@imcreativo.edu.co>
--   UPDATE imcreati_datam.personas SET i_correo = 'natalia.aparicio@imcreativo.edu.co' WHERE id_personas = 1082;  -- NATALIA APARICIO BUITRAGO (similitud 0.86) | antes: cpc8113@gmail.com
-- [varias personas con nombre parecido] Natalia Ortiz <natalia-ortiz@imcreativo.edu.co>
--   UPDATE imcreati_datam.personas SET i_correo = 'natalia-ortiz@imcreativo.edu.co' WHERE id_personas = 731;  -- KAREN NATALIA ORTIZ M. (similitud 1.02) | antes: cpc8113@gmail.com
--   UPDATE imcreati_datam.personas SET i_correo = 'natalia-ortiz@imcreativo.edu.co' WHERE id_personas = 1121;  -- ORTIZ NATALIA (similitud 1.00) | antes: cpc8113@gmail.com
-- [el CSV solo tiene un nombre y un apellido] Nathalia Sandoval <nsandoval@imcreativo.edu.co>
--   UPDATE imcreati_datam.personas SET i_correo = 'nsandoval@imcreativo.edu.co' WHERE id_personas = 1087;  -- NATHALIA SANDOVAL VITONAS (similitud 1.03) | antes: imcreativo@gmail.com
-- [la persona ya tiene otro correo institucional] Nathalia zel Valencia garzon <nvalenciagarzon@imcreativo.edu.co>
--   UPDATE imcreati_datam.personas SET i_correo = 'nvalenciagarzon@imcreativo.edu.co' WHERE id_personas = 1088;  -- NATHALIA ZEL VALENCIA GARZON (similitud 1.05) | antes: nathalia.valencia@imcreativo.edu.co
-- [la persona ya tiene otro correo institucional] Nathalia Zell Valencia Garzón <nathalia.zell@imcreativo.edu.co>
--   UPDATE imcreati_datam.personas SET i_correo = 'nathalia.zell@imcreativo.edu.co' WHERE id_personas = 1088;  -- NATHALIA ZEL VALENCIA GARZON (similitud 1.01) | antes: nathalia.valencia@imcreativo.edu.co
-- [la persona ya recibio el correo neiverdiaz@imcreativo.edu.co] NEIVER SANTIAGO VALENCIA DIAZ <neiversantiago@imcreativo.edu.co>
--   UPDATE imcreati_datam.personas SET i_correo = 'neiversantiago@imcreativo.edu.co' WHERE id_personas = 1090;  -- NEIVER SANTIAGO Valencia Diaz (similitud 1.05) | antes: vacio
-- [similitud baja] Nicolle dayanna Rodriguez moyano <nrodriguezmoyano@imcreativo.edu.co>
--   UPDATE imcreati_datam.personas SET i_correo = 'nrodriguezmoyano@imcreativo.edu.co' WHERE id_personas = 1112;  -- NICOLLE DAYANNA RODRIGUEZ M. (similitud 0.86) | antes: cpc8113@gmail.com
--   UPDATE imcreati_datam.personas SET i_correo = 'nrodriguezmoyano@imcreativo.edu.co' WHERE id_personas = 1111;  -- NICOLLE DAYANA RODRIGUEZ (similitud 0.81) | antes: imcreativo@hotmail.com
--   UPDATE imcreati_datam.personas SET i_correo = 'nrodriguezmoyano@imcreativo.edu.co' WHERE id_personas = 1109;  -- NICOLLE DELGADO RODRIGUEZ (similitud 0.61) | antes: imcreativo@imcreativo.edu.co
-- [varias personas con nombre parecido] Nicolle Rodríguez <nicolle.rodriguez@imcreativo.edu.co>
--   UPDATE imcreati_datam.personas SET i_correo = 'nicolle.rodriguez@imcreativo.edu.co' WHERE id_personas = 1109;  -- NICOLLE DELGADO RODRIGUEZ (similitud 1.03) | antes: imcreativo@imcreativo.edu.co
--   UPDATE imcreati_datam.personas SET i_correo = 'nicolle.rodriguez@imcreativo.edu.co' WHERE id_personas = 1111;  -- NICOLLE DAYANA RODRIGUEZ (similitud 1.03) | antes: imcreativo@hotmail.com
--   UPDATE imcreati_datam.personas SET i_correo = 'nicolle.rodriguez@imcreativo.edu.co' WHERE id_personas = 1112;  -- NICOLLE DAYANNA RODRIGUEZ M. (similitud 1.02) | antes: cpc8113@gmail.com
-- [el CSV solo tiene un nombre y un apellido] Paola Benitez <paola.a.benitez@imcreativo.edu.co>
--   UPDATE imcreati_datam.personas SET i_correo = 'paola.a.benitez@imcreativo.edu.co' WHERE id_personas = 1132;  -- PAOLA ANDREA BENITEZ (similitud 1.03) | antes: paula.a.benites@imcreativo.edu.co
-- [la persona ya tiene otro correo institucional] Paula andrea Cobo valderrama <pcobovalderrama@imcreativo.edu.co>
--   UPDATE imcreati_datam.personas SET i_correo = 'pcobovalderrama@imcreativo.edu.co' WHERE id_personas = 1136;  -- PAULA ANDREA COBO VALDERRAMA (similitud 1.05) | antes: paulaandreacobo@imcreativo.edu.co
-- [similitud baja] Roberth Santiago Labio Mestizo <rsantiagolabio@imcreativo.edu.co>
--   UPDATE imcreati_datam.personas SET i_correo = 'rsantiagolabio@imcreativo.edu.co' WHERE id_personas = 1153;  -- ROBERTH Labio Mestizo (similitud 0.83) | antes: vacio
-- [el CSV solo tiene un nombre y un apellido] Salome Aguirre <salome.a@imcreativo.edu.co>
--   UPDATE imcreati_datam.personas SET i_correo = 'salome.a@imcreativo.edu.co' WHERE id_personas = 1169;  -- SALOME AGUIRRE GUZMAN (similitud 1.03) | antes: cpc8113@gmail.com
-- [el CSV solo tiene un nombre y un apellido] Salome Losada <slosada@imcreativo.edu.co>
--   UPDATE imcreati_datam.personas SET i_correo = 'slosada@imcreativo.edu.co' WHERE id_personas = 1175;  -- SALOME LOSADA BEDOYA (similitud 1.03) | antes: imcreativo@imcreativo.edu.co
-- [algun nombre o apellido del CSV no coincide] Salome Peralta Castaña <salome.peralta@imcreativo.edu.co>
--   UPDATE imcreati_datam.personas SET i_correo = 'salome.peralta@imcreativo.edu.co' WHERE id_personas = 1164;  -- SALOME PERALTA CASTALLEDA (similitud 0.96) | antes: vacio
-- [algun nombre o apellido del CSV no coincide] Salome Peralta castañeda <speraltacastaneda@imcreativo.edu.co>
--   UPDATE imcreati_datam.personas SET i_correo = 'speraltacastaneda@imcreativo.edu.co' WHERE id_personas = 1164;  -- SALOME PERALTA CASTALLEDA (similitud 0.99) | antes: vacio
-- [la persona ya tiene otro correo institucional] Salomen Delgado rodriguez <sdelgadorodriguez@imcreativo.edu.co>
--   UPDATE imcreati_datam.personas SET i_correo = 'sdelgadorodriguez@imcreativo.edu.co' WHERE id_personas = 1163;  -- SALOME DELGADO RODRIGUEZ (similitud 1.01) | antes: isabela.cruz@imcreativo.edu.co
-- [la persona ya tiene otro correo institucional] Samara Ipia Ordoñez <samara.ipia@imcreativo.edu.co>
--   UPDATE imcreati_datam.personas SET i_correo = 'samara.ipia@imcreativo.edu.co' WHERE id_personas = 1182;  -- SAMARA IPIA ORDOÑEZ (similitud 1.05) | antes: salomeipia@imcreativo.edu.co
-- [algun nombre o apellido del CSV no coincide] SAMUEL DAVID ZABALA ORTEGA <szabalaortega@imcreativo.edu.co>
--   UPDATE imcreati_datam.personas SET i_correo = 'szabalaortega@imcreativo.edu.co' WHERE id_personas = 1214;  -- SAMUEL DAVID ZABALA ARTEAGA (similitud 0.98) | antes: imcreativo@imcreativo.edu.co
-- [similitud baja] Samuel Lopez Villan Lopez Villan <s.lopezvillan@imcreativo.edu.co>
--   UPDATE imcreati_datam.personas SET i_correo = 's.lopezvillan@imcreativo.edu.co' WHERE id_personas = 1205;  -- SAMUEL villano lopez (similitud 0.76) | antes: samuel.lopez@imcreativo.edu.co
--   UPDATE imcreati_datam.personas SET i_correo = 's.lopezvillan@imcreativo.edu.co' WHERE id_personas = 1206;  -- SAMUEL LOPEZ VILLANO (similitud 0.76) | antes: imcreativo@hotmail.com
-- [la persona ya tiene otro correo institucional] Samuel Mejía Hernández <samuelmejia@imcreativo.edu.co>
--   UPDATE imcreati_datam.personas SET i_correo = 'samuelmejia@imcreativo.edu.co' WHERE id_personas = 1196;  -- SAMUEL MEJIA HERNANDEZ (similitud 1.05) | antes: samuel.mejia@imcreativo.edu.co
-- [varias personas con nombre parecido] Samuel Quiñones Velez <squinonesvelez@imcreativo.edu.co>
--   UPDATE imcreati_datam.personas SET i_correo = 'squinonesvelez@imcreativo.edu.co' WHERE id_personas = 1204;  -- SAMUEL QUIÑONES VELEZ (similitud 1.05) | antes: imcreativo@imcreativo.edu.co
--   UPDATE imcreati_datam.personas SET i_correo = 'squinonesvelez@imcreativo.edu.co' WHERE id_personas = 1187;  -- SAMUEL QUIÑONEZ VELEZ (similitud 1.02) | antes: samuel.quinonez@imcreativo.edu.co
-- [la persona ya tiene otro correo institucional] Samuel Rios balanta <sriosbalanta@imcreativo.edu.co>
--   UPDATE imcreati_datam.personas SET i_correo = 'sriosbalanta@imcreativo.edu.co' WHERE id_personas = 1186;  -- SAMUEL RIOS BALANTA (similitud 1.05) | antes: isabella.bonilla@imcreativo.edu.co
-- [la persona ya recibio el correo samuel.simbaqueva@imcreativo.edu.co] SAMUEL SIMBAQUEBA ESCOBAR <samuel.simbaqueba@imcreativo.edu.co>
--   UPDATE imcreati_datam.personas SET i_correo = 'samuel.simbaqueba@imcreativo.edu.co' WHERE id_personas = 1190;  -- SAMUEL SIMBAQUEVA ESCOBAR (similitud 1.02) | antes: 0
-- [el CSV solo tiene un nombre y un apellido] sandra riascos <sandra@imcreativo.edu.co>
--   UPDATE imcreati_datam.personas SET i_correo = 'sandra@imcreativo.edu.co' WHERE id_personas = 1220;  -- SANDRA M. RIASCOS (similitud 1.03) | antes: sandra.m.riazcos@imcreativo.edu.co
-- [varias personas con nombre parecido] SANTIAGO ALEXANDER ORTIZ  VANEGAS <santiago.ortiz@imcreativo.edu.co>
--   UPDATE imcreati_datam.personas SET i_correo = 'santiago.ortiz@imcreativo.edu.co' WHERE id_personas = 1248;  -- SANTIAGO ALEXANDER ORTIZ  VANEGAS (similitud 1.05) | antes: vacio
--   UPDATE imcreati_datam.personas SET i_correo = 'santiago.ortiz@imcreativo.edu.co' WHERE id_personas = 1249;  -- SANTIAGO ALEXANDER ORTIZ VANEGAS (similitud 1.05) | antes: isabella.bonilla@imcreativo.edu.co
--   UPDATE imcreati_datam.personas SET i_correo = 'santiago.ortiz@imcreativo.edu.co' WHERE id_personas = 1232;  -- SANTIAGO HERMAN ORTIZ (similitud 0.67) | antes: imcreativo@gmail.com
-- [la persona ya tiene otro correo institucional] Santiago Mera ballesteros <smeraballesteros@imcreativo.edu.co>
--   UPDATE imcreati_datam.personas SET i_correo = 'smeraballesteros@imcreativo.edu.co' WHERE id_personas = 1228;  -- SANTIAGO MERA BALLESTEROS (similitud 1.05) | antes: santiago@imcreativo.edu.co
-- [varias personas con nombre parecido] Santiago Mezu <santiagomezu@imcreativo.edu.co>
--   UPDATE imcreati_datam.personas SET i_correo = 'santiagomezu@imcreativo.edu.co' WHERE id_personas = 1237;  -- SANTIAGO MESA MEZU (similitud 1.03) | antes: imcreatico@gmail.com
--   UPDATE imcreati_datam.personas SET i_correo = 'santiagomezu@imcreativo.edu.co' WHERE id_personas = 1236;  -- SANTIAGO MEZU MESA (similitud 1.03) | antes: imcreativo@gmail.com
--   UPDATE imcreati_datam.personas SET i_correo = 'santiagomezu@imcreativo.edu.co' WHERE id_personas = 1240;  -- SANTIAGO UZURIAGA MEZU (similitud 1.03) | antes: vacio
-- [el CSV solo tiene un nombre y un apellido] Santiago Molina <santiagomolina@imcreativo.edu.co>
--   UPDATE imcreati_datam.personas SET i_correo = 'santiagomolina@imcreativo.edu.co' WHERE id_personas = 1230;  -- SANTIAGO MOLINA CEBALLOS (similitud 1.03) | antes: imcreativo@hotmail,com
-- [varias personas con nombre parecido] Sara Alexandra Carabali Montoya <sara.carabali.montoya@imcreativo.edu.co>
--   UPDATE imcreati_datam.personas SET i_correo = 'sara.carabali.montoya@imcreativo.edu.co' WHERE id_personas = 1254;  -- SARA ALEXANDRA CARABALI MONTOYA (similitud 1.05) | antes: vacio
--   UPDATE imcreati_datam.personas SET i_correo = 'sara.carabali.montoya@imcreativo.edu.co' WHERE id_personas = 1526;  -- SARA ALEXANDRA CARABALI MONTOYA (similitud 1.05) | antes: vacio
--   UPDATE imcreati_datam.personas SET i_correo = 'sara.carabali.montoya@imcreativo.edu.co' WHERE id_personas = 1269;  -- SARA SOFIA CARABALI CASTILLA (similitud 0.71) | antes: sara.carabali@imcreativo.edu.co
-- [varias personas con nombre parecido] SARA EMILY ROMERO RODRIGUEZ <sara.romero@imcreativo.edu.co>
--   UPDATE imcreati_datam.personas SET i_correo = 'sara.romero@imcreativo.edu.co' WHERE id_personas = 1255;  -- SARA EMELY ROMERO RODRIGUEZ (similitud 0.99) | antes: imcreativo@hotmail.com
--   UPDATE imcreati_datam.personas SET i_correo = 'sara.romero@imcreativo.edu.co' WHERE id_personas = 1256;  -- SARA EMELY Romero Rodiguez (similitud 0.97) | antes: vacio
-- [el CSV solo tiene un nombre y un apellido] Sara Gonzales <sara.gozales@imcreativo.edu.co>
--   UPDATE imcreati_datam.personas SET i_correo = 'sara.gozales@imcreativo.edu.co' WHERE id_personas = 1251;  -- SARA GONZALES SANCLEMENTE (similitud 1.03) | antes: sara.gonzalez@imcreativo.edu.co
--   UPDATE imcreati_datam.personas SET i_correo = 'sara.gozales@imcreativo.edu.co' WHERE id_personas = 1263;  -- SARA MAITE RODRIGUEZ GONZALEZ (similitud 0.96) | antes: vacio
-- [la persona ya tiene otro correo institucional] Sara Gonzales sanclemente <sgonzalessanclemente@imcreativo.edu.co>
--   UPDATE imcreati_datam.personas SET i_correo = 'sgonzalessanclemente@imcreativo.edu.co' WHERE id_personas = 1251;  -- SARA GONZALES SANCLEMENTE (similitud 1.05) | antes: sara.gonzalez@imcreativo.edu.co
--   UPDATE imcreati_datam.personas SET i_correo = 'sgonzalessanclemente@imcreativo.edu.co' WHERE id_personas = 1263;  -- SARA MAITE RODRIGUEZ GONZALEZ (similitud 0.82) | antes: vacio
-- [la persona ya tiene otro correo institucional] Sara Valentina Grueso <sgrueso@imcreativo.edu.co>
--   UPDATE imcreati_datam.personas SET i_correo = 'sgrueso@imcreativo.edu.co' WHERE id_personas = 1276;  -- SARA VALENTINA GRUESO HURTADO (similitud 1.04) | antes: valentina.grueso@imcreativo.edu.co
-- [la persona ya tiene otro correo institucional] Sara valentina Grueso hurtado <sgruesohurtado@imcreativo.edu.co>
--   UPDATE imcreati_datam.personas SET i_correo = 'sgruesohurtado@imcreativo.edu.co' WHERE id_personas = 1276;  -- SARA VALENTINA GRUESO HURTADO (similitud 1.05) | antes: valentina.grueso@imcreativo.edu.co
-- [similitud baja] SARAH JESSEBETH CORDOBA HERNÁNDEZ <sarah.cordoba@imcreativo.edu.co>
--   UPDATE imcreati_datam.personas SET i_correo = 'sarah.cordoba@imcreativo.edu.co' WHERE id_personas = 1280;  -- SARAH Cordoba Hernandez (similitud 0.87) | antes: vacio
--   UPDATE imcreati_datam.personas SET i_correo = 'sarah.cordoba@imcreativo.edu.co' WHERE id_personas = 1282;  -- SARAH JESSEBETH CORDOBA H. (similitud 0.85) | antes: sarah.cordoba@imcreativo.edu.co
-- [algun nombre o apellido del CSV no coincide] Sarith Valeria Diaz Florez <sarith.diaz@imcreativo.edu.co>
--   UPDATE imcreati_datam.personas SET i_correo = 'sarith.diaz@imcreativo.edu.co' WHERE id_personas = 1286;  -- SARITH VALERIA DIAZ FLORES (similitud 1.00) | antes: cpc8113@gmail.com
-- [la persona ya tiene otro correo institucional] Sebastian andres Balanta camayo <sbalantacamayo@imcreativo.edu.co>
--   UPDATE imcreati_datam.personas SET i_correo = 'sbalantacamayo@imcreativo.edu.co' WHERE id_personas = 1295;  -- SEBASTIAN ANDRES BALANTA CAMAYO (similitud 1.05) | antes: s.balanta@imcreativo.edu.co
-- [la persona ya tiene otro correo institucional] Sebastian Rojas betancourt <srojasbetancourt@imcreativo.edu.co>
--   UPDATE imcreati_datam.personas SET i_correo = 'srojasbetancourt@imcreativo.edu.co' WHERE id_personas = 1289;  -- SEBASTIAN ROJAS BETANCOURT (similitud 1.05) | antes: Geronimo.rodrigues@imcreativo.edu.co
--   UPDATE imcreati_datam.personas SET i_correo = 'srojasbetancourt@imcreativo.edu.co' WHERE id_personas = 585;  -- JUAN  SEBASTIAN ROJAS VASQUEZ (similitud 0.81) | antes: 2
-- [la persona ya tiene otro correo institucional] SEBASTIAN YONDA BOLAÑOS <sebastian.yonda@imcreativo.edu.co>
--   UPDATE imcreati_datam.personas SET i_correo = 'sebastian.yonda@imcreativo.edu.co' WHERE id_personas = 704;  -- JUAN SEBASTIAN YONDA BOLAÃƑÂ±OS (similitud 1.02) | antes: jyonda@imcreativo.edu.co
-- [varias personas con nombre parecido] Sergio Alejandro Briñez Bautista <sergio.brinez@imcreativo.edu.co>
--   UPDATE imcreati_datam.personas SET i_correo = 'sergio.brinez@imcreativo.edu.co' WHERE id_personas = 1298;  -- SERGIO ALEJANDRO BRIÑEZ BAUTISTA (similitud 1.05) | antes: imcreativo@gmail.com
--   UPDATE imcreati_datam.personas SET i_correo = 'sergio.brinez@imcreativo.edu.co' WHERE id_personas = 1297;  -- SEGIO ALEJANDRO BRIÑEZ BAUTISTA (similitud 1.03) | antes: vacio
-- [algun nombre o apellido del CSV no coincide] Siara Mayte Rodriguez Gonzáles <siararodriguez@imcreativo.edu.co>
--   UPDATE imcreati_datam.personas SET i_correo = 'siararodriguez@imcreativo.edu.co' WHERE id_personas = 1263;  -- SARA MAITE RODRIGUEZ GONZALEZ (similitud 0.93) | antes: vacio
--   UPDATE imcreati_datam.personas SET i_correo = 'siararodriguez@imcreativo.edu.co' WHERE id_personas = 1255;  -- SARA EMELY ROMERO RODRIGUEZ (similitud 0.67) | antes: imcreativo@hotmail.com
--   UPDATE imcreati_datam.personas SET i_correo = 'siararodriguez@imcreativo.edu.co' WHERE id_personas = 1256;  -- SARA EMELY Romero Rodiguez (similitud 0.65) | antes: vacio
-- [la persona ya tiene otro correo institucional] Solanyi Pillimue Pillimue <solanyipillimue@imcreativo.edu.co>
--   UPDATE imcreati_datam.personas SET i_correo = 'solanyipillimue@imcreativo.edu.co' WHERE id_personas = 1316;  -- SOLANYI PILLIMUE GUAZAQUILLO (similitud 1.03) | antes: solanyi@imcreativo.edu.co
-- [el CSV solo tiene un nombre y un apellido] Tania Marulanda <tania.m@imcreativo.edu.co>
--   UPDATE imcreati_datam.personas SET i_correo = 'tania.m@imcreativo.edu.co' WHERE id_personas = 1321;  -- TANIA MARCELA MARULANDA (similitud 1.03) | antes: vacio
-- [similitud baja] Thiago Andrés Velasquez Quintero <tvelasquezquintero@imcreativo.edu.co>
--   UPDATE imcreati_datam.personas SET i_correo = 'tvelasquezquintero@imcreativo.edu.co' WHERE id_personas = 1333;  -- TIAGO ADRIAN VELASQUEZ QUINTERO (similitud 0.85) | antes: cpc8113@gmail.com
-- [la persona ya tiene otro correo institucional] Thiago Garcia Lucumi <tgarcialucumi@imcreativo.edu.co>
--   UPDATE imcreati_datam.personas SET i_correo = 'tgarcialucumi@imcreativo.edu.co' WHERE id_personas = 1325;  -- THIAGO GARCIA LUCUMI (similitud 1.05) | antes: thiagogarcia@imcreativo.edu.co
-- [la persona ya tiene otro correo institucional] Valentina Bermeo Perdomo <valentinabermeoo@imcreativo.edu.co>
--   UPDATE imcreati_datam.personas SET i_correo = 'valentinabermeoo@imcreativo.edu.co' WHERE id_personas = 1347;  -- VALENTINA Bermedo Perdono (similitud 1.00) | antes: valentinabermeo@imcreativo.edu.co
-- [varias personas con nombre parecido] VALENTINA GIRALDO PELAEZ <valentina.giraldo@imcreativo.edu.co>
--   UPDATE imcreati_datam.personas SET i_correo = 'valentina.giraldo@imcreativo.edu.co' WHERE id_personas = 1349;  -- VALENTINA Pelaez Giraldo (similitud 1.05) | antes: vacio
--   UPDATE imcreati_datam.personas SET i_correo = 'valentina.giraldo@imcreativo.edu.co' WHERE id_personas = 1350;  -- VALENTINA GIRALDO PELAEZ (similitud 1.05) | antes: imcreatico@gmail.com
-- [la persona ya tiene otro correo institucional] Valentina Mosquera fernandez <vmosquerafernandez@imcreativo.edu.co>
--   UPDATE imcreati_datam.personas SET i_correo = 'vmosquerafernandez@imcreativo.edu.co' WHERE id_personas = 1341;  -- VALENTINA MOSQUERA FERNANDEZ (similitud 1.05) | antes: solanyi@imcreativo.edu.co
-- [el CSV solo tiene un nombre y un apellido] Valentina Narvaez <valentina.narvaez@imcreativo.edu.co>
--   UPDATE imcreati_datam.personas SET i_correo = 'valentina.narvaez@imcreativo.edu.co' WHERE id_personas = 1345;  -- VALENTINA NARVAEZ PUERTOCARRERO (similitud 1.03) | antes: cpc8113@gmail.com
-- [el CSV solo tiene un nombre y un apellido] VALENTINA Prieto <valentinaprieto@imcreativo.edu.co>
--   UPDATE imcreati_datam.personas SET i_correo = 'valentinaprieto@imcreativo.edu.co' WHERE id_personas = 1351;  -- VALENTINA PRIETO ORTEGA (similitud 1.03) | antes: imcreatico@gmail.com
-- [el CSV solo tiene un nombre y un apellido] Valentina Salazar <valentinasalazar@imcreativo.edu.co>
--   UPDATE imcreati_datam.personas SET i_correo = 'valentinasalazar@imcreativo.edu.co' WHERE id_personas = 1346;  -- VALENTINA Salazar Viafara (similitud 1.03) | antes: vacio
-- [la persona ya recibio el correo valeryrubio@imcreativo.edu.co] Valery sofia Rubio barbosa <vrubiobarbosa@imcreativo.edu.co>
--   UPDATE imcreati_datam.personas SET i_correo = 'vrubiobarbosa@imcreativo.edu.co' WHERE id_personas = 1375;  -- VALERY SOFIA RUBIO BARBOSA (similitud 1.05) | antes: cpc8113@gmail.com
-- [la persona ya recibio el correo valeryn.sofia@imcreativo.edu.co] Valeryn Sofia Carabali Tegue <valeryncarabali@imcreativo.edu.co>
--   UPDATE imcreati_datam.personas SET i_correo = 'valeryncarabali@imcreativo.edu.co' WHERE id_personas = 1379;  -- VALERYN SOFIA CARABALI TEGUE (similitud 1.05) | antes: imcreativo@gmail.com
-- [varias personas con nombre parecido] Wilmer Bastidas Castellano <wilmerbastidas@imcreativo.edu.co>
--   UPDATE imcreati_datam.personas SET i_correo = 'wilmerbastidas@imcreativo.edu.co' WHERE id_personas = 1392;  -- WILMER BASTIDAS CASTELLANO (similitud 1.05) | antes: imcreativo@gmail.com
--   UPDATE imcreati_datam.personas SET i_correo = 'wilmerbastidas@imcreativo.edu.co' WHERE id_personas = 1393;  -- WILMER MAURICIO Bastidas Castellano (similitud 1.04) | antes: vacio
-- [varias personas con nombre parecido] Yerson santiago Ordoñez <yordonez@imcreativo.edu.co>
--   UPDATE imcreati_datam.personas SET i_correo = 'yordonez@imcreativo.edu.co' WHERE id_personas = 1404;  -- YERSON SANTIAGO ORDOÑEZ ALVAREZ (similitud 1.04) | antes: imcreatico@gmail.com
--   UPDATE imcreati_datam.personas SET i_correo = 'yordonez@imcreativo.edu.co' WHERE id_personas = 1481;  -- YERSON SANTIAGO ORDOÑEZ ALVAREZ (similitud 1.04) | antes: vacio
-- [varias personas con nombre parecido] Yesenia Ramos Viafara <yeseniaramos@imcreativo.edu.co>
--   UPDATE imcreati_datam.personas SET i_correo = 'yeseniaramos@imcreativo.edu.co' WHERE id_personas = 1405;  -- YESENIA Ramos Viafara (similitud 1.05) | antes: vacio
--   UPDATE imcreati_datam.personas SET i_correo = 'yeseniaramos@imcreativo.edu.co' WHERE id_personas = 1407;  -- YESSENIA RAMOS VIAFARA (similitud 1.02) | antes: imcreatico@gmail.com
-- [similitud baja] Yosiani Segura Vasquez <yosiani@imcreativo.edu.co>
--   UPDATE imcreati_datam.personas SET i_correo = 'yosiani@imcreativo.edu.co' WHERE id_personas = 1416;  -- YOSIANI SEGURA SANCHEZ (similitud 0.89) | antes: cpc8113@gmail.com
-- [varias personas con nombre parecido] Yuliana Katerine Bastidas <yulianabastidas@imcreativo.edu.co>
--   UPDATE imcreati_datam.personas SET i_correo = 'yulianabastidas@imcreativo.edu.co' WHERE id_personas = 1419;  -- YULIANA KATERINE BASTIDAS CASTELLANO (similitud 1.04) | antes: imcreativo@gmail.com
--   UPDATE imcreati_datam.personas SET i_correo = 'yulianabastidas@imcreativo.edu.co' WHERE id_personas = 1420;  -- YULIANA KATHERINE bastidas castellano (similitud 1.02) | antes: vacio
-- [la persona ya tiene otro correo institucional] ZAIRA KATHERINE PIAMBA MOPAN <zaira.piamba@imcreativo.edu.co>
--   UPDATE imcreati_datam.personas SET i_correo = 'zaira.piamba@imcreativo.edu.co' WHERE id_personas = 1426;  -- ZAIRA KATHERINE PIAMBA MOPAN (similitud 1.05) | antes: dana.piamba@imcreativo.edu.co
-- [la persona ya tiene otro correo institucional] Zaira Katherine Piamba Mopan <zhaira.piamba@imcreativo.edu.co>
--   UPDATE imcreati_datam.personas SET i_correo = 'zhaira.piamba@imcreativo.edu.co' WHERE id_personas = 1426;  -- ZAIRA KATHERINE PIAMBA MOPAN (similitud 1.05) | antes: dana.piamba@imcreativo.edu.co
-- [similitud baja] Zaray Carolina Caicedo Portocarrero <zaraycaicedo@imcreativo.edu.co>
--   UPDATE imcreati_datam.personas SET i_correo = 'zaraycaicedo@imcreativo.edu.co' WHERE id_personas = 1428;  -- ZARAY CAROLINA CAICEDO P. (similitud 0.89) | antes: imcreativo@gmail.com
-- [la persona ya recibio el correo zhewittviveros@imcreativo.edu.co] Zhaira Sofia Hewitt <shaira.hewitt@imcreativo.edu.co>
--   UPDATE imcreati_datam.personas SET i_correo = 'shaira.hewitt@imcreativo.edu.co' WHERE id_personas = 1429;  -- ZHAIRA SOFIA HEWITT VIVEROS (similitud 1.04) | antes: imcreativo@gmail.com

-- ===================== SIN NINGUNA PERSONA PARECIDA =====================
-- academico academico <academico@imcreativo.edu.co> (/)
-- Administracion Mundo Creativo <administrativo@imcreativo.edu.co> (/)
-- Alejandro valero <alejandro.valero@imcreativo.edu.co> (/)
-- Alex David Alvarez Larrahondo <alexdavid.alvarez@imcreativo.edu.co> (/)
-- Ana Lucia Sandoval Zamora <ana_zamora@imcreativo.edu.co> (/)
-- Ana Sofía Azos Guaza <anasofiaazos@imcreativo.edu.co> (/)
-- andres brown <andresbrown11@imcreativo.edu.co> (/)
-- andres jobs <andresjobs@imcreativo.edu.co> (/)
-- Andrés Felipe Pérez <aperez@imcreativo.edu.co> (/)
-- Andrés Pri <andresf@imcreativo.edu.co> (/)
-- Angel Orozco upegui <angel.orozco@imcreativo.edu.co> (/)
-- angelica caicedo <angelica@imcreativo.edu.co> (/)
-- Angie Jimena Zapata Saucedo <angiezapata@imcreativo.edu.co> (/Estudiantes-colegio)
-- anguiepaola Paola <angiepaola@imcreativo.edu.co> (/)
-- ANTONELLA MUÑOZ VERGARA <antonela.munoz@imcreativo.edu.co> (/)
-- Asesorias Mundo Creativo <asesorias@imcreativo.edu.co> (/)
-- Aura Regina Menza Campo <aura.regina@imcreativo.edu.co> (/)
-- Backup Backup <backup@imcreativo.edu.co> (/)
-- Brayan Stiven Basto Ipia <brayanbastos@imcreativo.edu.co> (/)
-- Briam Ferney Barajas Alvis <briam@imcreativo.edu.co> (/)
-- Camilo Andrés Ramírez Zúñiga <camilo.a.ramirez@imcreativo.edu.co> (/Estudiantes-colegio)
-- canva mundo creativo <canva3@imcreativo.edu.co> (/)
-- canva1 cuenta <canva1@imcreativo.edu.co> (/)
-- canva2 mundocreativo <canva2@imcreativo.edu.co> (/)
-- Carlos Andrés Carabali Carabali <carloscarabali@imcreativo.edu.co> (/)
-- CLAUDIA LORENA RIVERA <lore.rivera@imcreativo.edu.co> (/)
-- Claudia Lorena Rivera <crivera@imcreativo.edu.co> (/)
-- Colegio Mundo Creativo <colegio@imcreativo.edu.co> (/)
-- Computador Sala De Sistemas <imcpc1@imcreativo.edu.co> (/)
-- CREAR ALTERNAMENTE 2021 <crear.alternamente@imcreativo.edu.co> (/Docentes)
-- Cristian camilo salcedo codazzi <cristiancamilosalcedo@imcreativo.edu.co> (/)
-- Cristian camilo Salcedo Codazzi <cristiansalcedo@imcreativo.edu.co> (/)
-- DANEY ESMERALDA VELASCO HILAMO <daney.velasco@imcreativo.edu.co> (/)
-- Daney Palacios <daneypalacios@imcreativo.edu.co> (/)
-- DANIEL ALEJANDRO CUARAN BOTINA <daniel.cuaran@imcreativo.edu.co> (/Estudiantes-colegio)
-- Daniela viafara <danielaviafara@imcreativo.edu.co> (/Docentes)
-- Danna Alejandra Jiménez <danna.jimenez@imcreativo.edu.co> (/)
-- david bastidas <david@imcreativo.edu.co> (/)
-- DAYANA QUIGUANAS DAGUA <dayana.d@imcreativo.edu.co> (/Tecnicos)
-- Deivis Julio Blaco <deivis@imcreativo.edu.co> (/)
-- Denin stiven Balanta <dbalanta@imcreativo.edu.co> (/)
-- Deyver Nicolas Carabali Orejuela <deyver.carabali@imcreativo.edu.co> (/)
-- Diana mileidy Filigrana <dfiligrana@imcreativo.edu.co> (/)
-- DIANA MILEIDY FILIGRANA MOLINA <diana@imcreativo.edu.co> (/)
-- Diana Ulcue <diana.ulcue@imcreativo.edu.co> (/)
-- Diego Ariel Tenorio <diego.ariel@imcreativo.edu.co> (/)
-- Dilan Alexis Figueroa Collazos <dfigueroacollazos@imcreativo.edu.co> (/)
-- diseño mundo creativo <canva5@imcreativo.edu.co> (/)
-- diseño mundocreativo <canva7@imcreativo.edu.co> (/)
-- dising crear <canva9@imcreativo.edu.co> (/)
-- Disly Lorena Balanta Passu <dislybalanta@imcreativo.edu.co> (/)
-- Duvan Antury <duvan.antury@imcreativo.edu.co> (/)
-- Duvan guillermo zuleta moreno <duvanzuleta@imcreativo.edu.co> (/)
-- EDERSON CARABALI SALAZAR <ederson.c@imcreativo.edu.co> (/Tecnicos)
-- Edward Felipe Sandoval Chamizas <edwardsandoval@imcreativo.edu.co> (/)
-- Ehna guadalupe Tombe rincon <etomberincon@imcreativo.edu.co> (/)
-- ejemplo principal <ejemplo@imcreativo.edu.co> (/Estudiantes-colegio)
-- ELIZABETH VELEZ <elizabeth.velez@imcreativo.edu.co> (/)
-- Elvis Harold Castillo <elvis.castillo@imcreativo.edu.co> (/)
-- Erika Lorena Izasa <erika@imcreativo.edu.co> (/)
-- Esmy Elizabeth Soto Taquinas <elizabeth.soto@imcreativo.edu.co> (/)
-- Estefania Galarza <estefania.galarza@imcreativo.edu.co> (/)
-- estiben pena <estiben.pena@imcreativo.edu.co> (/)
-- Estudiante Estudiante <estudianteestudiante@imcreativo.edu.co> (/)
-- Eyder Fernando Guasa Carabali <eyder@imcreativo.edu.co> (/)
-- Eyder Fernando Guaza <eyder.guaza@imcreativo.edu.co> (/)
-- Eyleen tatiana Valero tombe <evalerotombe@imcreativo.edu.co> (/)
-- FABER CAICEDO RODALLEGA <faber.c@imcreativo.edu.co> (/Tecnicos)
-- Fabian Alfredo Rubio <fabian.alfredo@imcreativo.edu.co> (/)
-- FABIAN ANDRES TOVAR LARRAHONDO <fabian_tovar@imcreativo.edu.co> (/)
-- fanny Perea <fannyperea@imcreativo.edu.co> (/)
-- Gabriela Pretel Diaz <gabriela.pretel@imcreativo.edu.co> (/)
-- Grado Cuarto <gradocuarto@imcreativo.edu.co> (/)
-- Grado Noveno <gradonoveno@imcreativo.edu.co> (/Docentes)
-- Grado Octavo <gradooctavo@imcreativo.edu.co> (/)
-- Grado Once <gradoonce@imcreativo.edu.co> (/Docentes)
-- Grado Preescolar <gradopreescolar@imcreativo.edu.co> (/)
-- Grado Presscolar <gradopresscolar@imcreativo.edu.co> (/)
-- Grado Primero <gradoprimero@imcreativo.edu.co> (/)
-- Grado Quito <gradoquinto@imcreativo.edu.co> (/)
-- Grado Segundo <gradosegundo@imcreativo.edu.co> (/)
-- grado sexto tarde <gradosextotarde@imcreativo.edu.co> (/)
-- Grado Tercero <gradotercero@imcreativo.edu.co> (/)
-- Grado Transición <gradotransicion@imcreativo.edu.co> (/)
-- HEISEN HAWER AGRONO NAZARIT <heisen.agrono@imcreativo.edu.co> (/Tecnicos)
-- Hermanos Santana <hermanos.santana@imcreativo.edu.co> (/)
-- Hian jhoel Quitumbo labio <hquitumbolabio@imcreativo.edu.co> (/)
-- imc mundo creativo <canva4@imcreativo.edu.co> (/)
-- Ivan Marino Dagua <idagua@imcreativo.edu.co> (/)
-- Ivan marino Dagua rivera <idaguarivera@imcreativo.edu.co> (/)
-- JAIDER FELIPE SOLIS CAICEDO <felipe.s@imcreativo.edu.co> (/Estudiantes-colegio)
-- Jeiner Alberto Castro <jcastro@imcreativo.edu.co> (/)
-- JEISON FERNANDO LOPEZ ROQUE <jeisonlopez@imcreativo.edu.co> (/)
-- JENIFFER ADRIANA JARAMILLO TUNUBALA <jeniffer.jaramillo@imcreativo.edu.co> (/)
-- jeronimo bermeo ordoñez <jeronimo.bermeo@imcreativo.edu.co> (/)
-- Jerusalen Jerusalen <jerusalen@imcreativo.edu.co> (/)
-- Jessica Fernanda Mera Moreno <jessica.mera@imcreativo.edu.co> (/)
-- Jhoan Andrés Larrahondo Mosquera <jhoanlarrahondo@imcreativo.edu.co> (/)
-- JHOAN DAVID PADILLA VIDAL <jhoan.padilla@imcreativo.edu.co> (/Estudiantes-colegio)
-- Jhohan Vargas <johanv@imcreativo.edu.co> (/)
-- Jhon faber Rodríguez Viveros <jhon.faber@imcreativo.edu.co> (/)
-- JHON MANUEL LOPEZ  VALENCIA <jhon.lopez@imcreativo.edu.co> (/Estudiantes-colegio)
-- JHON WILLIAM VARGAS PEÑA <jhon.vargas@imcreativo.edu.co> (/Tecnicos)
-- Jorge Luis López <jlopez@imcreativo.edu.co> (/)
-- Juan  Sebastian Ballesteros <jballesteros@imcreativo.edu.co> (/)
-- JUAN CAMILO CHAVEZ ORTEGA <juan.chavez@imcreativo.edu.co> (/Estudiantes-colegio)
-- Juan Camilo Garzon <juancamilogarzon@imcreativo.edu.co> (/)
-- JUAN DAVID LONDOÑO CAICEDO <david.londono@imcreativo.edu.co> (/Tecnicos)
-- JUAN JOSE BALANTA AGRONO <jose.balanta@imcreativo.edu.co> (/Tecnicos)
-- Juan Martin Legisamon Legisamon <juanmlegisamon@imcreativo.edu.co> (/)
-- Juan Pablo Dominguez <juanpablodominguez@imcreativo.edu.co> (/)
-- Julio Cesar Calimeño <juliocesar@imcreativo.edu.co> (/)
-- Jupaf Crear <jupafcrear@imcreativo.edu.co> (/)
-- Juvenal Cantoñi pasz <jcantonipasz@imcreativo.edu.co> (/)
-- Karen Ulcue <karen.ulcue@imcreativo.edu.co> (/)
-- Keilly Tatiana Patillo Solarte <keilly@imcreativo.edu.co> (/)
-- Keimi Daliana Pardo Lasso <keimipardo@imcreativo.edu.co> (/)
-- Keiner Santiago Romero <kromero@imcreativo.edu.co> (/)
-- KELLY BARCO <kelly.barco@imcreativo.edu.co> (/)
-- KEREN JASIBE NARVAEZ GARZON <keren.narvaez@imcreativo.edu.co> (/)
-- keren Ulcue <kerenulcue@imcreativo.edu.co> (/)
-- LAUREN ISABELA LONDOÑO <lauren.isabela@imcreativo.edu.co> (/)
-- LEIDY DAYANA NARVAEZ CORTEZ <leidy.narvaez@imcreativo.edu.co> (/Estudiantes-colegio)
-- Leiker Leiker <leiker@imcreativo.edu.co> (/)
-- Liam daniel Solis campusano <lsoliscampusano@imcreativo.edu.co> (/)
-- Liam martin Romero gomez <lromerogomez@imcreativo.edu.co> (/)
-- Linda Viviana Santacruz <linda@imcreativo.edu.co> (/)
-- Lisbeth Thaliana Camio Montano <lisbeth.camio@imcreativo.edu.co> (/)
-- Luara Lizeth Rios Lopez <laurarios@imcreativo.edu.co> (/Estudiantes-colegio)
-- luis Daniel <luisdaniel@imcreativo.edu.co> (/)
-- luis Daniel <luis.daniel@imcreativo.edu.co> (/)
-- Luis Eduardo Villegas <luiseduardo@imcreativo.edu.co> (/)
-- LUIS EVELIO OROZCO GRANDE <luis.orozco@imcreativo.edu.co> (/Tecnicos)
-- LUIS OROZCO <luis.cuetia@imcreativo.edu.co> (/Tecnicos)
-- LUZ MIRIAM CUETIA ULCUE <luz.cuetia@imcreativo.edu.co> (/Tecnicos)
-- Maria angel Chara <mchara@imcreativo.edu.co> (/)
-- Maria Camila Calambas <mariacamila.calambas@imcreativo.edu.co> (/)
-- mariana montero <mariana@imcreativo.edu.co> (/)
-- Mariluz Carabali <mariluzcarabali@imcreativo.edu.co> (/)
-- Mario Albeiro Cordero Romero <mariocordero@imcreativo.edu.co> (/)
-- Marlon Daza Campo <marlon.daza@imcreativo.edu.co> (/)
-- Marlon Stiven Gamboa Conda <marlon.gamboa@imcreativo.edu.co> (/)
-- MARTHA CECILIA QUIÑONES QUINTERO <martha.q@imcreativo.edu.co> (/Tecnicos)
-- María Alejandra Hul <mariahul@imcreativo.edu.co> (/)
-- María Angel Leon Jimenez <mleon@imcreativo.edu.co> (/)
-- Mathias Andres Ordoñez <matiasordonez@imcreativo.edu.co> (/)
-- Matriculas IMCREATIVO <matriculas@imcreativo.edu.co> (/)
-- Mayerlin mena Lenis <mayerlin@imcreativo.edu.co> (/)
-- Michael jair Rivaz narvaez <mrivaznarvaez@imcreativo.edu.co> (/)
-- Miguel Romo Muñoz <miguelromo@imcreativo.edu.co> (/)
-- MIKER DAVID RUIZ POPAYAN <miker.ruiz@imcreativo.edu.co> (/)
-- MILTON CESAR SALINAS RAMOS <milton.salinas@imcreativo.edu.co> (/Tecnicos)
-- monitor matematicas <monitor_matematicas@imcreativo.edu.co> (/)
-- mundo creativo <canva6@imcreativo.edu.co> (/)
-- Mundo Creativo <academico2024@imcreativo.edu.co> (/)
-- Mundo Creativo <gradosexto@imcreativo.edu.co> (/)
-- Mundo Creativo <gradoseptimo@imcreativo.edu.co> (/)
-- Mundo Creativo Colegio <mundocreativo2023@imcreativo.edu.co> (/)
-- mundo creativo diseño <canva8@imcreativo.edu.co> (/)
-- musica creativo <musica@imcreativo.edu.co> (/)
-- Nicolas Salinas Angulo <nicolasangulo@imcreativo.edu.co> (/)
-- Nicolle Dayana Florez <nicolleflorez@imcreativo.edu.co> (/Estudiantes-colegio)
-- nuevo estudiante <ejemploestu@imcreativo.edu.co> (/)
-- Orlando Ballen <orlandoballen@imcreativo.edu.co> (/)
-- Oscar  Javier Zabala Garzon <oscarjavier@imcreativo.edu.co> (/)
-- Oswaldo Medina <oswaldo@imcreativo.edu.co> (/)
-- papeleria crear <papeleriacrear@imcreativo.edu.co> (/)
-- Paula Andrea Cabo Valderrama <paulaandreacobo@imcreativo.edu.co> (/)
-- Publicidad Mundo Creativo <mundocreativo_publicidad@imcreativo.edu.co> (/)
-- Ricardo Dagua medina <rdaguamedina@imcreativo.edu.co> (/)
-- richard benavides <richard@imcreativo.edu.co> (/)
-- Rubi Acosta Narvaez <acosta.rubi@imcreativo.edu.co> (/)
-- RUDVEL ULCUE RAMOS <rudvel.u@imcreativo.edu.co> (/Tecnicos)
-- Saair Quintero Camacho <saaircamacho@imcreativo.edu.co> (/)
-- Salome Cabrera Ramirez <scabreraramirez@imcreativo.edu.co> (/)
-- SAMUEL PEÑA CARABALI <samuelp@imcreativo.edu.co> (/Tecnicos)
-- Santiago Curan <santiago.coral@imcreativo.edu.co> (/)
-- secretaria creativo <secretaria@imcreativo.edu.co> (/Docentes)
-- secretaria Imc <secretariaimc@imcreativo.edu.co> (/Docentes)
-- Seminario planificacion deportiva IMC <planificaciondeportiva@imcreativo.edu.co> (/Docentes)
-- SHARON THALIANA QUINTERO  QUINA <sharon.quintero@imcreativo.edu.co> (/)
-- SHARON VALERIA LAURIDOLUCUMI <sharon.laurido@imcreativo.edu.co> (/)
-- Sindy Lorena Rodallega Caicedo <sindy@imcreativo.edu.co> (/)
-- Soporté IMC <soporte@imcreativo.edu.co> (/Empleados)
-- Soraya Sterling <sorayasterling@imcreativo.edu.co> (/)
-- Soraya Sterling <soraya@imcreativo.edu.co> (/Docentes)
-- sther hurtado fernandez <esther@imcreativo.edu.co> (/)
-- Técnico en deporte y entrenamiento físico <tecnicodeporte@imcreativo.edu.co> (/)
-- Unibe Torres <unibe@imcreativo.edu.co> (/)
-- Urdely Ballestero lopez <uballesterolopez@imcreativo.edu.co> (/)
-- Valery Montoya Vasquez <valerymontoya@imcreativo.edu.co> (/)
-- VERLY SHARID FERNANDEZ HERNANDEZ <verly.fernandez@imcreativo.edu.co> (/)
-- Violeta Rivera Muñoz <violetarivera@imcreativo.edu.co> (/Estudiantes-colegio)
-- Wilmar De la rosa Jiménez <wilmar@imcreativo.edu.co> (/)
-- Yafleidy Caicedo Carabali <yafleidy.caicedo@imcreativo.edu.co> (/)
-- YAQUELINE DAGUA SECUE <yaqueline.dagua@imcreativo.edu.co> (/Tecnicos)
-- YEIDY SOFIA TOVAR LARRAHONDO <yeidy@imcreativo.edu.co> (/)
-- Yeili Calderon <yeili.calderon@imcreativo.edu.co> (/)
-- YERALDINE GARCIA CARABALI <yeraldine.g@imcreativo.edu.co> (/Tecnicos)
-- YHON ALEXANDER SOLIS AMBUILA <yhon.solis@imcreativo.edu.co> (/Tecnicos)
-- Yilberth David Nene Chocue <yilberth@imcreativo.edu.co> (/)
-- Yojanna del Carmen Cervantes Blanco <yojannacervantes@imcreativo.edu.co> (/)
-- Yubier Enrique Taquinas <ytaquinas@imcreativo.edu.co> (/)
-- Yubier enrique Taquinas ramos <ytaquinasramos@imcreativo.edu.co> (/)
-- yuenci cometa medina <yuenci@imcreativo.edu.co> (/)
