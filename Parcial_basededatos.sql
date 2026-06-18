DROP DATABASE IF EXISTS sistema_usuarios;
CREATE DATABASE sistema_usuarios;
USE sistema_usuarios;

CREATE TABLE Usuarios (
  Id         INT          NOT NULL AUTO_INCREMENT,
  Nombre     VARCHAR(60)  NOT NULL,
  Email      VARCHAR(100) NOT NULL,
  Contrasena VARCHAR(100) NOT NULL,
  Estado     ENUM('activo','suspendido','eliminado') NOT NULL,
  Verificado BOOLEAN      NOT NULL,
  PRIMARY KEY (Id),
  UNIQUE (Email)
);

CREATE TABLE Autenticacion (
  Id          INT          NOT NULL AUTO_INCREMENT,
  Id_usuario  INT          NOT NULL,
  Tipo_metodo ENUM('contrasena','sms','correo','biometrico') NOT NULL,
  Credencial  VARCHAR(100) NOT NULL,
  Activo      BOOLEAN      NOT NULL,
  PRIMARY KEY (Id),
  UNIQUE (Id_usuario, Tipo_metodo),
  FOREIGN KEY (Id_usuario) REFERENCES Usuarios (Id)
);

CREATE TABLE Servicios (
  Id          INT           NOT NULL AUTO_INCREMENT,
  Nombre      VARCHAR(50)   NOT NULL,
  Descripcion VARCHAR(150)  NULL,
  Precio      DECIMAL(10,2) NOT NULL,
  Tipo_plan   ENUM('mensual','anual','pago_unico') NOT NULL,
  Disponible  BOOLEAN       NOT NULL,
  PRIMARY KEY (Id),
  UNIQUE (Nombre),
  CHECK (Precio >= 0)
);

CREATE TABLE Contrataciones (
  Id           INT  NOT NULL AUTO_INCREMENT,
  Id_usuario   INT  NOT NULL,
  Id_servicio  INT  NOT NULL,
  Fecha_inicio DATE NOT NULL,
  Estado       ENUM('vigente','vencida','cancelada') NOT NULL,
  Renovacion   BOOLEAN NOT NULL,
  PRIMARY KEY (Id),
  UNIQUE (Id_usuario, Id_servicio, Fecha_inicio),
  FOREIGN KEY (Id_usuario) REFERENCES Usuarios (Id),
  FOREIGN KEY (Id_servicio) REFERENCES Servicios (Id)
);

CREATE TABLE Pagos (
  Id              INT           NOT NULL AUTO_INCREMENT,
  Id_contratacion INT           NOT NULL,
  Monto           DECIMAL(10,2) NOT NULL,
  Fecha_pago      DATETIME      NOT NULL,
  Metodo_pago     ENUM('tarjeta','transferencia','efectivo') NOT NULL,
  Referencia      VARCHAR(20)   NOT NULL,
  Confirmado      BOOLEAN       NOT NULL,
  PRIMARY KEY (Id),
  UNIQUE (Referencia),
  CHECK (Monto > 0),
  FOREIGN KEY (Id_contratacion) REFERENCES Contrataciones (Id)
);

CREATE TABLE Auditoria_Accesos (
  Id          INT         NOT NULL AUTO_INCREMENT,
  Id_usuario  INT         NOT NULL,
  Fecha       DATETIME    NOT NULL,
  Dispositivo VARCHAR(40) NOT NULL,
  Resultado   ENUM('exitoso','fallido','bloqueado') NOT NULL,
  Sospechoso  BOOLEAN     NOT NULL,
  PRIMARY KEY (Id),
  UNIQUE (Id_usuario, Fecha),
  FOREIGN KEY (Id_usuario) REFERENCES Usuarios (Id)
);

INSERT INTO Usuarios (Nombre, Email, Contrasena, Estado, Verificado) VALUES
('Joshua Blanco',   'joshuablancob275@gmail.com',   'hash_joshua_001',   'activo',     TRUE),
('Alec Biruet',    'alecbiruet@hotmail.com',  'hash_alec_002',  'activo',     TRUE),
('Adrian Castillo',    'Adriancastillo@gmail.com',    'hash_adrian_003', 'activo',     FALSE),
('Jorge Curioso', 'jorgecurioso@hotmail.com', 'hash_curioso_004','suspendido', TRUE),
('Alana Gonzales',   'alanagonzales@gmail.com',   'hash_alana_005', 'activo',     TRUE),
('Lana Montana',   'lanamontana@hotmail.com', 'hash_lana_006', 'activo',     FALSE),
('Laura Castillo', 'lauracastillo@hotmail.com', 'hash_laura_007', 'activo',     TRUE),
('Jimena Gaez',  'jimenagaez@gmail.com',  'hash_jimena_008', 'eliminado',  TRUE),
('Carl Castro',    'carlcastro@hotmail.com',  'hash_carl_009','activo',     TRUE),
('Steward Smith',  'stewardsmith@gmail.com',  'hash_smith_010','activo',    FALSE);

INSERT INTO Autenticacion (Id_usuario, Tipo_metodo, Credencial, Activo) VALUES
(1,  'contrasena', 'hash_joshua_001',    TRUE),
(2,  'contrasena', 'hash_alec_002',   TRUE),
(3,  'contrasena', 'hash_adrian_003',  TRUE),
(3,  'sms',        '+507-6111-2233',  TRUE),
(4,  'contrasena', 'hash_curioso_004', FALSE),
(5,  'correo',     'alanagonzales@gmail.com', TRUE),
(6,  'contrasena', 'hash_lana_006',  TRUE),
(7,  'biometrico', 'huella_laura_07', TRUE),
(9,  'contrasena', 'hash_carl_009', TRUE),
(10, 'sms',        '+507-6999-8877',  TRUE);

INSERT INTO Servicios (Nombre, Descripcion, Precio, Tipo_plan, Disponible) VALUES
('Pasarela de Pagos Web',     'Procesamiento de tarjetas de credito y debito',           29.99,   'mensual',    TRUE),
('Facturación Electrónica',    'Sistema en la nube avalado para emitir facturas',          14.99,  'mensual',    TRUE),
('Diseño de Tienda Online',       'Diseño de Tienda Online',       850.00,  'Pago unico',      TRUE),
('Soporte Técnico y Mantenimiento', 'Asistencia técnica y actualizaciones de seguridad',       39.99,   'mensual',    TRUE),
('Hosting Cloud Premium',  'Alojamiento en la nube de alta velocidad', 34.99,   'mensual',    TRUE),
('Certificado SSL',    'Certificado de seguridad anual',  49.00,  'anual',      TRUE),
('Automatización de Marketing',' Software para envío masivo de correos,', 50.00, 'menusal', TRUE),
(' Certificado de Seguridad SSL Avanzad',  'Encriptación de datos de nivel bancario ',       75.00,  'anual',    TRUE),
('VPS Empresarial',    'Servidor virtual 8 GB RAM',       59.99,  'mensual',    FALSE),
('Migracion de Sitio', 'Traslado completo de sitio web',  120.00, 'pago_unico', TRUE);

INSERT INTO Contrataciones (Id_usuario, Id_servicio, Fecha_inicio, Estado, Renovacion) VALUES
(1,  1,  '2026-01-10', 'vigente',   TRUE),
(1,  3,  '2026-01-10', 'vigente',   TRUE),
(2,  2,  '2026-02-01', 'vigente',   TRUE),
(3,  7,  '2026-02-15', 'vigente',   FALSE),
(4,  1,  '2025-11-05', 'cancelada', FALSE),
(5,  4,  '2026-03-01', 'vigente',   TRUE),
(5,  6,  '2026-03-01', 'vigente',   FALSE),
(6,  5,  '2026-03-20', 'vigente',   TRUE),
(7,  8,  '2025-12-01', 'vencida',   FALSE),
(9,  10, '2026-04-12', 'vigente',   FALSE);

INSERT INTO Pagos (Id_contratacion, Monto, Fecha_pago, Metodo_pago, Referencia, Confirmado) VALUES
(1,  9.99,   '2026-01-10 09:15:00', 'tarjeta',       'REF-0001', TRUE),
(2,  14.50,  '2026-01-10 09:16:00', 'tarjeta',       'REF-0002', TRUE),
(3,  24.99,  '2026-02-01 14:02:00', 'transferencia', 'REF-0003', TRUE),
(4,  350.00, '2026-02-15 10:45:00', 'transferencia', 'REF-0004', TRUE),
(5,  9.99,   '2025-11-05 08:30:00', 'efectivo',      'REF-0005', TRUE),
(6,  5.99,   '2026-03-01 16:20:00', 'tarjeta',       'REF-0006', TRUE),
(7,  49.00,  '2026-03-01 16:22:00', 'tarjeta',       'REF-0007', TRUE),
(8,  7.50,   '2026-03-20 11:11:00', 'tarjeta',       'REF-0008', TRUE),
(9,  35.00,  '2025-12-01 09:00:00', 'tarjeta',       'REF-0009', TRUE),
(10, 120.00, '2026-04-12 13:40:00', 'transferencia', 'REF-0010', FALSE);

INSERT INTO Auditoria_Accesos (Id_usuario, Fecha, Dispositivo, Resultado, Sospechoso) VALUES
(1,  '2026-06-01 08:01:00', 'Windows - Chrome',  'exitoso',   FALSE),
(1,  '2026-06-02 22:47:00', 'Android - App',     'exitoso',   FALSE),
(2,  '2026-06-02 09:30:00', 'macOS - Safari',    'exitoso',   FALSE),
(3,  '2026-06-03 03:12:00', 'Linux - Firefox',   'fallido',   TRUE),
(3,  '2026-06-03 03:13:00', 'Linux - Firefox',   'fallido',   TRUE),
(3,  '2026-06-03 03:15:00', 'Linux - Firefox',   'bloqueado', TRUE),
(4,  '2026-06-04 10:00:00', 'Windows - Edge',    'bloqueado', FALSE),
(5,  '2026-06-05 12:25:00', 'iPhone - App',      'exitoso',   FALSE),
(7,  '2026-06-06 18:40:00', 'Windows - Chrome',  'exitoso',   FALSE),
(9,  '2026-06-07 07:55:00', 'Android - Chrome',  'exitoso',   FALSE);


INSERT INTO Usuarios (Nombre, Email, Contrasena, Estado, Verificado)
VALUES ('Daniela Quintero', 'daniela.quintero@gmail.com', 'hash_daniela_011', 'activo', FALSE);


SELECT Id, Nombre, Email
FROM Usuarios
WHERE Estado = 'activo' AND Verificado = TRUE;

UPDATE Usuarios
SET Verificado = TRUE
WHERE Id = 11;

UPDATE Usuarios
SET Estado = 'eliminado'
WHERE Id = 6;

CREATE VIEW vista_negocio AS
SELECT u.Nombre AS Usuario, s.Nombre AS Servicio, p.Monto, p.Fecha_pago, p.Confirmado
FROM Usuarios u
JOIN Contrataciones c ON c.Id_usuario = u.Id
JOIN Servicios s ON s.Id = c.Id_servicio
JOIN Pagos p ON p.Id_contratacion = c.Id;

SELECT * FROM vista_negocio WHERE Confirmado = TRUE;


CREATE VIEW vista_seguridad AS
SELECT Id, Nombre, Email, Estado, Verificado
FROM Usuarios;

SELECT * FROM vista_seguridad WHERE Estado = 'activo';

CREATE VIEW vista_auditoria AS
SELECT a.Fecha, u.Nombre AS Usuario, u.Estado, a.Dispositivo, a.Resultado, a.Sospechoso
FROM Auditoria_Accesos a
JOIN Usuarios u ON u.Id = a.Id_usuario;

SELECT * FROM vista_auditoria WHERE Resultado = 'fallido' OR Sospechoso = TRUE;