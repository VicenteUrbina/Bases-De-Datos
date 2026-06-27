

--
-- Poblamos la tabla.
--
INSERT INTO `region` (`R_ID`, `R_Nombre`, `R_Enumeracion`) VALUES -- Todas las regiones de Chile segun su numero de region (creacion) investigando el orden por numero se quito dado que iba descendiente  (norte a sur) pero como la ultima creada era central se quitaron, los ordene por numero de region.
    (1,'Region Tarapaca', 'I'),
    (2,'Region Antofagasta', 'II'),
    (3,'Region Atacama', 'III'),
    (4,'Region Coquimbo', 'IV'),
    (5,'Region Valparaiso', 'V'),
    (6,'Region O"Higgins', 'VI'),
    (7,'Region Maule', 'VII'),
    (8,'Region BioBio', 'VIII'),
    (9,'Region Araucania', 'IX'),
    (10,'Region Los Lagos', 'X'),
    (11,'Region Aysén', 'XI'),
    (12,'Region Magallanes', 'XII'),
    (13,'Region Metropolitana', 'RM'),
    (14,'Region Los Ríos', 'XIV'),
    (15,'Region Arica y Parinacota', 'XV'),
    (16,'Region Ñuble', 'XVI');

INSERT INTO `campus` (`C_Id`, `C_Nombre`, `C_Calle`, `C_ID_Region`) VALUES
    (1,'Campus Casa Central Valparaiso','Avenida España 1680',5), -- Region Valparaiso 5
    (2,'Campus San joaquin','Avenida Vicuña Mackenna 3939',13), -- Region Metropolitana 13 
    (3,'Campus Vitacura','Avenida Santa María 6400',13), -- Region Metropolitana 13
    (4,'Sede Viña Del Mar','Avenida Federico Santa María 6090',5), -- Region Valparaiso 5
    (5,'Sede Concepción','Arteaga Alemparte 943',8); -- Region BioBio 8

INSERT INTO `tamañoempresa` (`T_Id`, `T_tamaño`) VALUES
    (1,'Microempresa'),
    (2,'Mediana'),
    (3,'Grande');

INSERT INTO `tipoiniciativa` (`TI_Id`, `TI_Tipo`) VALUES
    (1,'Nueva'),
    (2,'Existente');

INSERT INTO `tipopersona` (`TP_Id`, `TP_Tipo`) VALUES
    (1,'Profesor'),
    (2,'estudiante');

INSERT INTO `estadopostulacion` (`EP_Id`, `EP_Nombre`) VALUES
    (1,'En Revision'),
    (2,'Aprobada'),
    (3,'Rechazada'),
    (4,'Cerrada');

INSERT INTO `integrantes` (`I_Rut`, `I_Nombre`, `I_Tipo_ID`, `I_Campus`) VALUES
    -- 
    -- Profesores
    --
    ('14.555.666-7', 'Ricardo Salas', 1, 1),
    ('15.222.333-K', 'Mauricio Figueroa', 1, 2),
    ('18.222.333-4', 'Claudio Lobos', 1, 1),
    ('11.999.888-0', 'José Luis Martí', 1, 2),
    ('10.333.444-1', 'Federico Meza', 1, 1),
    ('10.432.111-2', 'Agustín González', 1, 1),
    ('12.555.666-K', 'Andrea Vásquez', 1, 2),
    ('11.222.333-4', 'Carlos Castro', 1, 1),
    ('14.777.888-9', 'Claudio Torres', 1, 2),
    ('15.111.222-3', 'Diego Aracena', 1, 1),
    ('08.555.444-2', 'Hernán Astudillo', 1, 1),
    ('07.666.555-4', 'Luis Hevia', 1, 1),
    ('10.888.777-6', 'Mauricio Solar', 1, 2),
    ('11.777.666-9', 'Ricardo Ñanculef', 1, 1),
    ('10.222.111-4', 'Xavier Bonnaire', 1, 1),
    --
    -- Estudiantes
    --
    ('19.455.102-3', 'Matías Lagos', 2, 1), 
    ('19.882.334-K', 'Valentina Paz', 2, 1),
    ('20.122.544-1', 'Lucas Mardones', 2, 2), 
    ('20.344.981-2', 'Isidora Vera', 2, 2),
    ('21.002.331-5', 'Benjamín Toro', 2, 1), 
    ('19.776.442-9', 'Florencia Saavedra', 2, 2),
    ('20.551.887-4', 'Vicente Guerra', 2, 1), 
    ('21.112.443-8', 'Antonia Fuenzalida', 2, 2),
    ('19.992.110-6', 'Maximiliano Leiva', 2, 1), 
    ('20.883.221-7', 'Martina Escobar', 2, 2),
    ('21.221.998-3', 'Joaquín Araya', 2, 1), 
    ('20.443.112-5', 'Fernanda Rojas', 2, 2),
    ('19.332.887-K', 'Andrés Valdés', 2, 1), 
    ('21.055.443-2', 'Sofía Henríquez', 2, 2),
    ('20.665.119-0', 'Cristóbal Peña', 2, 1), 
    ('19.554.223-4', 'Catalina Farías', 2, 2),
    ('21.119.882-7', 'Gabriel Godoy', 2, 1), 
    ('20.221.776-8', 'Constanza Jara', 2, 2),
    ('19.112.554-1', 'Felipe Cárcamo', 2, 1), 
    ('21.332.001-K', 'Javiera Orellana', 2, 2),
    ('20.776.443-2', 'Bastián Rivas', 2, 1), 
    ('19.442.881-5', 'Emilia Santibáñez', 2, 2),
    ('21.001.223-9', 'Ignacio Tello', 2, 1), 
    ('20.554.112-6', 'Pascale Ibáñez', 2, 2),
    ('19.887.332-0', 'Renato Zúñiga', 2, 1);

INSERT INTO `empresaexterna` (`E_Rut`, `E_Nombre`, `E_NombreRepresentante`, `E_MailRepresentante`, `E_NumeroRepresentante`, `E_Tamaño`, `E_ConvenioUSM`) VALUES
    ('76.123.456-7', 'Codelco', 'Juan Minero', 'j.minero@codelco.cl', '988887777', 3, 1),
    ('88.444.555-2', 'NotCo', 'Karina Alimento', 'k.alimento@notco.com', '966665555', 2, 0),
    ('96.777.888-K', 'Cornershop', 'Luis Entrega', 'l.entrega@uber.com', '911112222', 3, 1),
    ('77.333.222-1', 'TecnoPyme', 'Ana Bits', 'a.bits@tecnopyme.cl', '944443333', 1, 0),
    ('81.999.000-4', 'EcoEnergía', 'Raúl Solar', 'r.solar@eco.cl', '955554444', 2, 1),
    ('92.333.444-5', 'Indra Company Chile', 'Gerardo Técnico', 'g.tecnico@indracompany.com', '933334444', 3, 1),
    ('76.843.468-1', 'Meta Platforms Chile SpA', 'Mark Zuckerberg', 'termsofservice@meta.com', '900000000', 3, 0);

INSERT INTO `postulacion` (`P_Id`, `P_Codigo_interno`, `P_Nombre`, `P_Presupuesto`, `P_Fecha`, `P_Descripcion`, `P_Otros_Documentos`, `P_Iniciativa_ID`, `P_Responsable1_Rut`, `P_Responsable2_Rut`, `P_Empresa_Rut`, `P_Region_Realizar`, `P_Region_Impacto`, `P_Estado_ID`, `P_ID_Campus`) VALUES
    (1,  'proy-001', 'Minería Inteligente',      15000000, '2026-03-01', 'IA para Codelco',           'anexo_tecnico_codelco.pdf', 1, '14.555.666-7', '15.222.333-K', '76.123.456-7', 2,  2,  2, 1),
    (2,  'proy-002', 'Alimentos Pro',             12000000, '2026-03-05', 'Fórmulas NotCo',            'cert_sanitario.pdf',        2, '15.222.333-K', '18.222.333-4', '88.444.555-2', 13, 13, 1, 2),
    (3,  'proy-003', 'App Despacho',               8000000, '2026-03-10', 'Rutas Cornershop',          'api_docs.zip',              1, '14.555.666-7', '11.999.888-0', '96.777.888-K', 5,  13, 2, 1),
    (4,  'proy-004', 'Web Pyme',                   5000000, '2026-03-12', 'E-commerce local',          'plan_negocios.pdf',         1, '18.222.333-4', '10.333.444-1', '77.333.222-1', 5,  5,  3, 1),
    (5,  'proy-005', 'Solar Valpo',               25000000, '2026-03-15', 'Energía renovable',         'impacto_ambiental.pdf',     2, '11.999.888-0', '14.555.666-7', '81.999.000-4', 5,  5,  1, 2),
    (6,  'proy-006', 'Drones Codelco',            30000000, '2026-03-18', 'Monitoreo faenas',          'permisos_dgac.pdf',         1, '14.555.666-7', '10.432.111-2', '76.123.456-7', 2,  3,  2, 1),
    (7,  'proy-007', 'Moleculas Not',              9000000, '2026-03-20', 'Análisis químicos',         'estudio_quimico.pdf',       2, '12.555.666-K', '11.222.333-4', '88.444.555-2', 13, 13, 1, 2),
    (8,  'proy-008', 'Ciberseguridad Trenes',     28000000, '2026-03-22', 'Protección crítica Indra',  'manual_iso27001.pdf',       1, '14.777.888-9', '15.111.222-3', '92.333.444-5', 13, 13, 2, 2),
    (9,  'proy-009', 'Grid Inteligente',          14000000, '2026-03-25', 'Smart Grids USM',           'diagrama_electrico.dwg',    1, '08.555.444-2', '07.666.555-4', '81.999.000-4', 13, 5,  1, 1),
    (10, 'proy-010', 'Control Tráfico Aéreo',     45000000, '2026-03-28', 'Optimización Indra',        'cert_indra_global.pdf',     2, '10.888.777-6', '11.777.666-9', '92.333.444-5', 13, 13, 2, 2),
    (11, 'proy-011', 'IA en Salud Pública', 22000000, '2026-04-01', 'Detección temprana con Indra', 'anexo_salud.pdf', 1, '10.333.444-1', '14.555.666-7', '92.333.444-5', 13, 13, 1, 2);
INSERT INTO `equipotrabajo` (`EQ_Rut_Integrante`, `EQ_Id_Postulacion`, `EQ_AreaEspecializacion`, `EQ_EMAIL`, `EQ_Rol`, `EQ_Telefono`) VALUES
    --
    -- Proy 1
    --
    ('14.555.666-7', 1, 'IA', 'ricardo.salas@usm.cl', 'Director', NULL), 
    ('15.222.333-K', 1, 'IA', 'mauricio.figueroa@usm.cl', 'Investigador', NULL), 
    ('18.222.333-4', 1, 'IA', 'claudio.lobos@usm.cl', 'Asesor', NULL),
    ('19.455.102-3', 1, 'Dev', 'm.lagos@usm.cl', 'Dev', NULL), 
    ('19.882.334-K', 1, 'QA', 'v.paz@usm.cl', 'QA', NULL), 
    ('20.122.544-1', 1, 'Doc', 'l.mar@usm.cl', 'Doc', NULL), 
    ('20.344.981-2', 1, 'Dev', 'i.vera@usm.cl', 'Dev', NULL), 
    ('21.002.331-5', 1, 'Sup', 'b.toro@usm.cl', 'Apoyo', NULL),
    --
    -- Proy 2
    --
    ('11.999.888-0', 2, 'Bio', 'jose.marti@usm.cl', 'Director', NULL), 
    ('10.333.444-1', 2, 'Bio', 'federico.meza@usm.cl', 'Investigador', NULL), 
    ('10.432.111-2', 2, 'Bio', 'agustin.gonzalez@usm.cl', 'Asesor', NULL),
    ('19.776.442-9', 2, 'Dev', 'f.saav@usm.cl', 'Dev', NULL), 
    ('20.551.887-4', 2, 'QA', 'v.guerra@usm.cl', 'QA', NULL), 
    ('21.112.443-8', 2, 'Doc', 'a.fuen@usm.cl', 'Doc', NULL), 
    ('19.992.110-6', 2, 'Dev', 'm.lei@usm.cl', 'Dev', NULL), 
    ('20.883.221-7', 2, 'Sup', 'm.esco@usm.cl', 'Apoyo', NULL),
    --
    -- Proy 3
    --
    ('12.555.666-K', 3, 'Log', 'andrea.vasquez@usm.cl', 'Director', NULL), 
    ('11.222.333-4', 3, 'Log', 'carlos.castro@usm.cl', 'Investigador', NULL), 
    ('14.777.888-9', 3, 'Log', 'claudio.torres@usm.cl', 'Asesor', NULL),
    ('21.221.998-3', 3, 'Dev', 'j.ara@usm.cl', 'Dev', NULL), 
    ('20.443.112-5', 3, 'QA', 'f.roj@usm.cl', 'QA', NULL), 
    ('19.332.887-K', 3, 'Doc', 'a.val@usm.cl', 'Doc', NULL), 
    ('21.055.443-2', 3, 'Dev', 's.hen@usm.cl', 'Dev', NULL), 
    ('20.665.119-0', 3, 'Sup', 'c.pen@usm.cl', 'Apoyo', NULL),
    --
    -- Proy 4
    --
    ('15.111.222-3', 4, 'Web', 'diego.aracena@usm.cl', 'Director', NULL), 
    ('08.555.444-2', 4, 'Web', 'hernan.astudillo@usm.cl', 'Investigador', NULL), 
    ('07.666.555-4', 4, 'Web', 'luis.hevia@usm.cl', 'Asesor', NULL),
    ('19.554.223-4', 4, 'Dev', 'c.far@usm.cl', 'Dev', NULL), 
    ('21.119.882-7', 4, 'QA', 'g.god@usm.cl', 'QA', NULL), 
    ('20.221.776-8', 4, 'Doc', 'c.jar@usm.cl', 'Doc', NULL), 
    ('19.112.554-1', 4, 'Dev', 'f.car@usm.cl', 'Dev', NULL), 
    ('21.332.001-K', 4, 'Sup', 'j.ore@usm.cl', 'Apoyo', NULL),
    --
    -- Proy 5
    --
    ('10.888.777-6', 5, 'Renovable', 'mauricio.solar@usm.cl', 'Director', NULL), 
    ('11.777.666-9', 5, 'Renovable', 'ricardo.nanculef@usm.cl', 'Investigador', NULL), 
    ('10.222.111-4', 5, 'Renovable', 'xavier.bonnaire@usm.cl', 'Asesor', NULL),
    ('20.776.443-2', 5, 'Dev', 'b.riv@usm.cl', 'Dev', NULL), 
    ('19.442.881-5', 5, 'QA', 'e.san@usm.cl', 'QA', NULL), 
    ('21.001.223-9', 5, 'Doc', 'i.tel@usm.cl', 'Doc', NULL), 
    ('20.554.112-6', 5, 'Dev', 'p.iba@usm.cl', 'Dev', NULL), 
    ('19.887.332-0', 5, 'Sup', 'r.zun@usm.cl', 'Apoyo', NULL),
    --
    -- Proy 6
    --
    ('14.555.666-7', 6, 'IA', 'ricardo.salas@usm.cl', 'Director', NULL), 
    ('10.432.111-2', 6, 'IA', 'agustin.gonzalez@usm.cl', 'Investigador', NULL), 
    ('18.222.333-4', 6, 'IA', 'claudio.lobos@usm.cl', 'Asesor', NULL),
    ('19.455.102-3', 6, 'Dev', 'm.lagos@usm.cl', 'Dev', NULL), 
    ('19.882.334-K', 6, 'QA', 'v.paz@usm.cl', 'QA', NULL), 
    ('20.122.544-1', 6, 'Doc', 'l.mar@usm.cl', 'Doc', NULL), 
    ('20.344.981-2', 6, 'Dev', 'i.vera@usm.cl', 'Dev', NULL), 
    ('21.002.331-5', 6, 'Sup', 'b.toro@usm.cl', 'Apoyo', NULL),
    --
    -- Proy 7
    --
    ('12.555.666-K', 7, 'Bio', 'andrea.vasquez@usm.cl', 'Director', NULL), 
    ('11.222.333-4', 7, 'Bio', 'carlos.castro@usm.cl', 'Investigador', NULL), 
    ('14.777.888-9', 7, 'Bio', 'claudio.torres@usm.cl', 'Asesor', NULL),
    ('19.776.442-9', 7, 'Dev', 'f.saav@usm.cl', 'Dev', NULL), 
    ('20.551.887-4', 7, 'QA', 'v.guerra@usm.cl', 'QA', NULL), 
    ('21.112.443-8', 7, 'Doc', 'a.fuen@usm.cl', 'Doc', NULL), 
    ('19.992.110-6', 7, 'Dev', 'm.lei@usm.cl', 'Dev', NULL), 
    ('20.883.221-7', 7, 'Sup', 'm.esco@usm.cl', 'Apoyo', NULL),
    --
    -- Proy 8
    --
    ('14.777.888-9', 8, 'Ciber', 'claudio.torres@usm.cl', 'Director', NULL), 
    ('15.111.222-3', 8, 'Ciber', 'diego.aracena@usm.cl', 'Investigador', NULL), 
    ('11.999.888-0', 8, 'Ciber', 'jose.marti@usm.cl', 'Asesor', NULL),
    ('19.554.223-4', 8, 'Dev', 'c.far@usm.cl', 'Dev', NULL), 
    ('21.119.882-7', 8, 'QA', 'g.god@usm.cl', 'QA', NULL), 
    ('20.221.776-8', 8, 'Doc', 'c.jar@usm.cl', 'Doc', NULL), 
    ('19.112.554-1', 8, 'Dev', 'f.car@usm.cl', 'Dev', NULL), 
    ('21.332.001-K', 8, 'Sup', 'j.ore@usm.cl', 'Apoyo', NULL),
    --
    -- Proy 9
    --
    ('08.555.444-2', 9, 'Grid', 'hernan.astudillo@usm.cl', 'Director', NULL), 
    ('07.666.555-4', 9, 'Grid', 'luis.hevia@usm.cl', 'Investigador', NULL),
    ('20.776.443-2', 9, 'Dev', 'b.riv@usm.cl', 'Dev', NULL), 
    ('19.442.881-5', 9, 'QA', 'e.san@usm.cl', 'QA', NULL), 
    ('21.001.223-9', 9, 'Doc', 'i.tel@usm.cl', 'Doc', NULL),
    --
    -- Proy 10
    --
    ('10.888.777-6', 10, 'Aéreo', 'mauricio.solar@usm.cl', 'Director', NULL), 
    ('11.777.666-9', 10, 'Aéreo', 'ricardo.nanculef@usm.cl', 'Investigador', NULL), 
    ('10.222.111-4', 10, 'Aéreo', 'xavier.bonnaire@usm.cl', 'Asesor', NULL),
    ('19.455.102-3', 10, 'Dev', 'm.lagos@usm.cl', 'Dev', NULL), 
    ('20.443.112-5', 10, 'QA', 'f.roj@usm.cl', 'QA', NULL), 
    ('20.221.776-8', 10, 'Doc', 'c.jar@usm.cl', 'Doc', NULL), 
    ('21.055.443-2', 10, 'Dev', 's.hen@usm.cl', 'Dev', NULL), 
    ('19.887.332-0', 10, 'Sup', 'r.zun@usm.cl', 'Apoyo', NULL),
    --
    -- Proy 11
    --
    ('10.333.444-1', 11, 'Salud', 'federico.meza@usm.cl', 'Director', NULL),
    ('14.555.666-7', 11, 'IA', 'ricardo.salas@usm.cl', 'Investigador', NULL),
    ('15.222.333-K', 11, 'Datos', 'mauricio.figueroa@usm.cl', 'Asesor', NULL),
    ('21.002.331-5', 11, 'Dev', 'b.toro@usm.cl', 'Desarrollador', NULL),
    ('19.776.442-9', 11, 'Dev', 'f.saav@usm.cl', 'Desarrollador', NULL),
    ('20.551.887-4', 11, 'QA', 'v.guerra@usm.cl', 'Tester', NULL),
    ('21.112.443-8', 11, 'Doc', 'a.fuen@usm.cl', 'Documentación', NULL),
    ('19.992.110-6', 11, 'Dev', 'm.lei@usm.cl', 'Desarrollador', NULL);

INSERT INTO `etapa` (`ET_Nombre`,`ET_Semanas`,`ET_Entregable`,`ET_Postulacion_ID`) VALUES

    ('Diseño IA', 4, 'Arquitectura', 1), 
    ('Entrenamiento', 8, 'Modelo', 1), 
    ('Pruebas', 3, 'Reporte', 1),
    ('Investigación NotCo', 5, 'Viabilidad', 2), 
    ('Desarrollo', 7, 'Muestras', 2), 
    ('QA Sensorial', 3, 'Informe', 2),
    ('Análisis Burocrático Eterno', 40, 'Revisión 1', 10),
    ('Desarrollo Interminable', 60, 'Código Alpha', 10),
    ('Requisitos App', 3, 'Especificación', 3), 
    ('Desarrollo App', 6, 'Beta', 3), 
    ('Despliegue', 2, 'Reporte', 3),
    ('UX/UI Pyme', 3, 'Mockups', 4), 
    ('Desarrollo Web', 5, 'Portal', 4), 
    ('Capacitación', 2, 'Manual', 4),
    ('Factibilidad Solar', 4, 'Estudio', 5), 
    ('Diseño Hardware', 8, 'Planos', 5), 
    ('Prototipo', 4, 'Funcional', 5),
    ('Normativa Vuelo', 3, 'Permisos', 6), 
    ('Armado Dron', 6, 'Hardware', 6), 
    ('Prueba Faena', 4, 'Video', 6),
    ('Modelado Químico', 5, 'Estructura', 7), 
    ('Simulación', 6, 'Datos', 7), 
    ('Validación', 3, 'Informe Final', 7),
    ('Pruebas de Certificación Aérea', 50, 'Certificado Final', 10),
    ('Auditoría Indra', 4, 'Vulnerabilidades', 8), 
    ('Hardening', 6, 'Sistemas OK', 8), 
    ('Pentesting', 4, 'Reporte Final', 8),
    ('Diseño Red Grid', 4, 'Topología', 9), 
    ('Despliegue Sensores', 6, 'Red Piloto', 9), 
    ('Análisis Datos', 4, 'Dashboard', 9),
    ('Recolección de Datos', 4, 'Dataset Limpio', 11),
    ('Entrenamiento Red Neuronal', 10, 'Modelo .h5', 11),
    ('Validación Clínica', 6, 'Informe Médico', 11);
