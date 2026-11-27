--Q-BIT
--USUARIOS


--ROL

CREATE TABLE IF NOT EXISTS tab_rol(
id_rol 				INT 			GENERATED ALWAYS AS IDENTITY,
nombre				VARCHAR(20)		NOT NULL,
descripcion			VARCHAR(100)	NOT NULL,
estado				BOOLEAN			NOT NULL DEFAULT TRUE,
CONSTRAINT pk_rol PRIMARY KEY (id_rol),
CONSTRAINT uq_rol_nombre UNIQUE (nombre)
);



--DEPARTAMENTO

CREATE TABLE IF NOT EXISTS tab_dpto(
id_dpto				INT				GENERATED ALWAYS AS IDENTITY,
nombre				VARCHAR(40)		NOT NULL,
descripcion			VARCHAR(100)	NOT NULL,
estado				BOOLEAN 		NOT NULL DEFAULT TRUE,
CONSTRAINT pk_dpto PRIMARY KEY (id_dpto),
CONSTRAINT uq_dpto_nombre UNIQUE (nombre)
);


--USUARIO

CREATE TABLE IF NOT EXISTS tab_usuario (
id_usuario 			INT				GENERATED ALWAYS AS IDENTITY,
id_rol				INT				NOT NULL,
id_dpto				INT				NOT NULL,
nombre				VARCHAR(40)		NOT NULL,
apellido			VARCHAR(40)		NOT NULL,
correo				VARCHAR(100)	NOT NULL,
nombre_usuario		VARCHAR(40)		NOT NULL,
password_hash		VARCHAR(255)		NOT NULL,
telefono			VARCHAR(12)		NOT NULL,
estado				VARCHAR(15)		NOT NULL DEFAULT 'ACTIVO',
fecha_creacion		TIMESTAMP		NOT NULL DEFAULT CURRENT_TIMESTAMP,
fecha_ultimo_acceso	TIMESTAMP,
CONSTRAINT pk_usuario PRIMARY KEY (id_usuario),
CONSTRAINT uq_usuario_correo UNIQUE (correo),
CONSTRAINT uq_nombre_usuario UNIQUE (nombre_usuario),
CONSTRAINT fk_usuario_rol FOREIGN KEY (id_rol) REFERENCES tab_rol (id_rol),
CONSTRAINT fk_usuario_dpto FOREIGN KEY (id_dpto) REFERENCES tab_dpto (id_dpto),
CONSTRAINT ck_usuario_estado CHECK (estado IN ('ACTIVO', 'INACTIVO','BLOQUEADO'))
);



--INVENTARIO DE ACTIVOS TECNOLOGICOS


--CATEGORIA DE ACTIVOS
CREATE TABLE IF NOT EXISTS tab_cat_activos(
id_cat						INT					GENERATED ALWAYS AS IDENTITY,
nombre						VARCHAR(30)			NOT NULL,
descripcion 				VARCHAR(100)		NOT NULL,
estado						BOOLEAN				NOT NULL DEFAULT TRUE,
CONSTRAINT pk_cat_activo PRIMARY KEY (id_cat),
CONSTRAINT uq_cat_activo_nombre UNIQUE (nombre)  
);


--UBICACION
CREATE TABLE IF NOT EXISTS tab_ubicacion(
id_ubicacion				INT					GENERATED ALWAYS AS IDENTITY,
nombre						VARCHAR(40)			NOT NULL,
descripcion					VARCHAR(100),
edificio					VARCHAR(30),
piso						VARCHAR(10),
area						VARCHAR(20),
estado 						BOOLEAN				NOT NULL DEFAULT TRUE,
CONSTRAINT pk_ubicacion PRIMARY KEY (id_ubicacion)
);

--PROVEEDORES
CREATE TABLE IF NOT EXISTS tab_proveedor(
id_proveedor				INT					GENERATED ALWAYS AS IDENTITY,
nombre						VARCHAR(30)			NOT NULL,
nit							VARCHAR(15)			NOT NULL,
telefono					DECIMAL(10,0)		NOT NULL,
correo						VARCHAR(100)		NOT NULL,
direccion					VARCHAR(30)			NOT NULL,
estado						BOOLEAN				NOT NULL DEFAULT TRUE,
CONSTRAINT pk_proveedor PRIMARY KEY (id_proveedor),
CONSTRAINT uq_proveedor_nit UNIQUE (nit)
);


--ACTIVOS TECNOLOGICOS
CREATE TABLE IF NOT EXISTS tab_activo_tecnologico(
id_activo					INT					GENERATED ALWAYS AS IDENTITY,
id_cat						INT					NOT NULL,
id_ubicacion				INT					NOT NULL,
id_proveedor				INT,
codigo_inventario			VARCHAR(15)			NOT NULL,
nombre						VARCHAR(50)			NOT NULL,
marca						VARCHAR(20)			NOT NULL,
modelo						VARCHAR(15)			NOT NULL,
numero_serie				VARCHAR(30)			NOT NULL,
fecha_adquisicion			DATE,
fecha_fin_garantia			DATE,
estado						VARCHAR(10)			NOT NULL DEFAULT 'ACTIVO',
descripcion					VARCHAR(80),
fecha_registro 				TIMESTAMPTZ 		NOT NULL DEFAULT CURRENT_TIMESTAMP,
CONSTRAINT pk_activo_tecnologico PRIMARY KEY (id_activo),
CONSTRAINT uq_activo_codigo_inventario UNIQUE (codigo_inventario),
CONSTRAINT fk_activo_categoria FOREIGN KEY (id_cat) REFERENCES tab_cat_activos(id_cat),
CONSTRAINT fk_activo_ubicacion FOREIGN KEY (id_ubicacion) REFERENCES tab_ubicacion (id_ubicacion),
CONSTRAINT fk_activo_proveedor FOREIGN KEY (id_proveedor) REFERENCES tab_proveedor (id_proveedor),
CONSTRAINT ck_activo_estado CHECK (estado IN ('ACTIVO', 'INACTIVO', 'EN_MANTENIMIENTO', 'DADO_DE_BAJA', 'PERDIDO')),
CONSTRAINT ck_activo_fechas CHECK (fecha_fin_garantia IS NULL OR fecha_adquisicion IS NULL OR fecha_fin_garantia >= fecha_adquisicion)
);


--HISTORIAL DE ASIGNACION DE ACTIVOS
CREATE TABLE IF NOT EXISTS tab_asignacion_activo(
id_asignacion 				INT					GENERATED ALWAYS AS IDENTITY,
id_activo					INT					NOT NULL,
id_usuario					INT					NOT NULL,
fecha_asignacion			TIMESTAMPTZ			NOT NULL DEFAULT CURRENT_TIMESTAMP,
fecha_devolucion			TIMESTAMPTZ,
observaciones				VARCHAR (60),
CONSTRAINT pk_asignacion_activo PRIMARY KEY (id_asignacion),
CONSTRAINT fk_asignacion_activo FOREIGN KEY (id_activo) REFERENCES tab_activo_tecnologico (id_activo),
CONSTRAINT fk_asignacion_usuario FOREIGN KEY (id_usuario) REFERENCES tab_usuario (id_usuario),
CONSTRAINT ck_asignacion_fechas CHECK (fecha_devolucion IS NULL OR fecha_devolucion >=fecha_asignacion)
);


--Esto evita que un activo tenga dos asignaciones al mismo tiempo
CREATE UNIQUE INDEX IF NOT EXISTS uq_asignacion_activo_vigente ON tab_asignacion_activo (id_activo) WHERE fecha_devolucion IS NULL;