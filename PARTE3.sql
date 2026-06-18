CREATE DATABASE IF NOT EXISTS mi_base_de_datos;
USE mi_base_de_datos;

SET FOREIGN_KEY_CHECKS = 0;
DROP TABLE IF EXISTS reporte;
DROP TABLE IF EXISTS Pagos;
DROP TABLE IF EXISTS Authenticacion;
DROP TABLE IF EXISTS Usuario;
DROP TABLE IF EXISTS Pruebas;
DROP TABLE IF EXISTS Tipo_Usuario;
SET FOREIGN_KEY_CHECKS = 1;

CREATE TABLE Tipo_Usuario (
  Id   INT          NOT NULL AUTO_INCREMENT,
  Tipo VARCHAR(50)  NULL,
  PRIMARY KEY (Id)
);

CREATE TABLE Usuario (
  Id           INT          NOT NULL AUTO_INCREMENT,
  Id_Tipo      INT          NOT NULL,
  Nombre       VARCHAR(100) NOT NULL,
  Apellido     VARCHAR(100) NOT NULL,
  Token        VARCHAR(255) NOT NULL,
  Usuario      VARCHAR(100) NOT NULL,
  Contrasena   VARCHAR(255) NOT NULL,
  Sexo         VARCHAR(20)  NOT NULL,
  Ciudad       VARCHAR(100) NOT NULL,
  Tipo_empresa VARCHAR(100) NOT NULL,
  Direccion    VARCHAR(255) NOT NULL,
  PRIMARY KEY (Id)
);

CREATE TABLE Authenticacion (
  Id_entrada         INT          NOT NULL AUTO_INCREMENT,
  Id_usuario         INT          NOT NULL,
  Usuario            VARCHAR(100) NOT NULL,
  Contrasena         VARCHAR(255) NOT NULL,
  Nombre_dispositivo VARCHAR(150) NOT NULL,
  Token              VARCHAR(255) NOT NULL,
  PRIMARY KEY (Id_entrada)
);

CREATE TABLE Pagos (
  Id          INT           NOT NULL AUTO_INCREMENT,
  Id_usuario  INT           NOT NULL,
  Metodo_Pago VARCHAR(50)   NOT NULL,
  Fecha       DATETIME      NOT NULL,
  Estado_Pago BOOLEAN       NOT NULL,
  Monto       DECIMAL(10,2) NOT NULL,
  PRIMARY KEY (Id)
);

CREATE TABLE Pruebas (
  Id_acceso     INT          NOT NULL AUTO_INCREMENT,
  Referencia    VARCHAR(100) NOT NULL,
  Nombre        VARCHAR(150) NOT NULL,
  Descripcion   VARCHAR(500) NOT NULL,
  Fecha_ingreso DATETIME     NOT NULL,
  Estado        BOOLEAN      NOT NULL,
  PRIMARY KEY (Id_acceso)
);

CREATE TABLE reporte (
  Id         INT NOT NULL AUTO_INCREMENT,
  Id_usuario INT NOT NULL,
  Id_test    INT NOT NULL,
  PRIMARY KEY (Id)
);

ALTER TABLE Usuario
  ADD CONSTRAINT FK_Tipo_Usuario_TO_Usuario
    FOREIGN KEY (Id_Tipo) REFERENCES Tipo_Usuario (Id);

ALTER TABLE Authenticacion
  ADD CONSTRAINT FK_Usuario_TO_Authenticacion
    FOREIGN KEY (Id_usuario) REFERENCES Usuario (Id);

ALTER TABLE Pagos
  ADD CONSTRAINT FK_Usuario_TO_Pagos
    FOREIGN KEY (Id_usuario) REFERENCES Usuario (Id);

ALTER TABLE reporte
  ADD CONSTRAINT FK_Usuario_TO_reporte
    FOREIGN KEY (Id_usuario) REFERENCES Usuario (Id);

ALTER TABLE reporte
  ADD CONSTRAINT FK_Pruebas_TO_reporte
    FOREIGN KEY (Id_test) REFERENCES Pruebas (Id_acceso);