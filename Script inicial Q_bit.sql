--Q-BIT

--ROL

CREATE TABLE tab_rol(
id_rol 				INT 			GENERATED ALWAYS AS IDENTITY,
nombre				VARCHAR(20)		NOT NULL,
descripcion			VARCHAR(100)	NOT NULL,
estado				BOOLEAN			NOT NULL DEFAULT TRUE,
CONSTRAINT pk_rol PRIMARY KEY (id_rol),
CONSTRAINT uq_rol_nombre UNIQUE (nombre)
);



--DEPARTAMENTO

CREATE TABLE tab_dpto(
id_dpto				INT				GENERATED ALWAYS AS IDENTITY,
nombre				VARCHAR(40)		NOT NULL,
descripcion			VARCHAR(100)	NOT NULL,
estado				BOOLEAN 		NOT NULL DEFAULT TRUE,
CONSTRAINT pk_dpto PRIMARY KEY (id_dpto),
CONSTRAINT uq_dpto_nombre UNIQUE (nombre)
);


--USUARIO

CREATE TABLE tab_usuario (
id_usuario 			INT				GENERATED ALWAYS AS IDENTITY,
id_rol				INT				NOT NULL,
id_dpto				INT				NOT NULL,
nombre				VARCHAR(40)		NOT NULL,
apellido			VARCHAR(40)		NOT NULL,
correo				VARCHAR(100)	NOT NULL,
nombre_usuario		VARCHAR(40)		NOT NULL,
password_hash		VARCHAR(20)		NOT NULL,
telefono			DECIMAL(10,0)	NOT NULL,
estado				VARCHAR(15)		NOT NULL DEFAULT 'Activo',
fecha_creacion		TIMESTAMP		NOT NULL DEFAULT CURRENT_TIMESTAMP,
fecha_ultimo_acceso	TIMESTAMP		NOT NULL,
CONSTRAINT pk_usuario PRIMARY KEY (id_usuario),
CONSTRAINT uq_usuario_correo UNIQUE (correo),
CONSTRAINT uq_nombre_usuario UNIQUE (nombre_usuario),
CONSTRAINT fk_usuario_rol FOREIGN KEY (id_rol) REFERENCES tab_rol (id_rol),
CONSTRAINT fk_usuario_dpto FOREIGN KEY (id_dpto) REFERENCES tab_dpto (id_dpto),
CONSTRAINT ck_usuario_estado CHECK (estado IN ('ACTIVO', 'INACTIVO','BLOQUEADO'))
);