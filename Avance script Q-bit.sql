--Q-BIT



--USUARIOS----
---Limpieza de tablas
DROP TABLE IF EXISTS tab_asignacion_activo;
DROP TABLE IF EXISTS tab_activo_tecnologico;
DROP TABLE IF EXISTS tab_proveedor;
DROP TABLE IF EXISTS tab_ubicacion;
DROP TABLE IF EXISTS tab_cat_activos;
DROP TABLE IF EXISTS tab_usuario;
DROP TABLE IF EXISTS tab_dpto;
DROP TABLE IF EXISTS tab_rol;


--ROL

CREATE TABLE tab_rol(
id_rol 				INT 			GENERATED ALWAYS AS IDENTITY,
nombre				VARCHAR(20)		NOT NULL,
descripcion			VARCHAR(100)	NOT NULL,
estado				BOOLEAN			NOT NULL DEFAULT TRUE,
PRIMARY KEY (id_rol)
);



--DEPARTAMENTO

CREATE TABLE tab_dpto(
id_dpto				INT				GENERATED ALWAYS AS IDENTITY,
nombre				VARCHAR(40)		NOT NULL,
descripcion			VARCHAR(100)	NOT NULL,
estado				BOOLEAN 		NOT NULL DEFAULT TRUE,
PRIMARY KEY (id_dpto)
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
password_hash		VARCHAR(255)	NOT NULL,
telefono			VARCHAR(12)		NOT NULL,
estado				VARCHAR(12)		NOT NULL DEFAULT 'ACTIVO',
fecha_creacion		TIMESTAMPTZ		NOT NULL DEFAULT CURRENT_TIMESTAMP,
fecha_ultimo_acceso	TIMESTAMPTZ,
PRIMARY KEY (id_usuario),
UNIQUE (correo),
UNIQUE (nombre_usuario),
FOREIGN KEY (id_rol) REFERENCES tab_rol (id_rol),
FOREIGN KEY (id_dpto) REFERENCES tab_dpto (id_dpto),
CHECK (estado IN ('ACTIVO', 'INACTIVO','BLOQUEADO'))
);



------INVENTARIO DE ACTIVOS TECNOLOGICOS-----


--CATEGORIA DE ACTIVOS
CREATE TABLE tab_cat_activos(
id_cat						INT					GENERATED ALWAYS AS IDENTITY,
nombre						VARCHAR(30)			NOT NULL,
descripcion 				VARCHAR(100)		NOT NULL,
estado						BOOLEAN				NOT NULL DEFAULT TRUE,
PRIMARY KEY (id_cat)  
);


--UBICACION
CREATE TABLE tab_ubicacion(
id_ubicacion				INT					GENERATED ALWAYS AS IDENTITY,
nombre						VARCHAR(40)			NOT NULL,
descripcion					VARCHAR(100),
edificio					VARCHAR(30),
piso						VARCHAR(10),
area						VARCHAR(20),
PRIMARY KEY (id_ubicacion)
);

--PROVEEDORES
CREATE TABLE tab_proveedor(
id_proveedor				INT					GENERATED ALWAYS AS IDENTITY,
nombre						VARCHAR(30)			NOT NULL,
nit							VARCHAR(15)			NOT NULL,
telefono					VARCHAR(14)			NOT NULL,
correo						VARCHAR(100)		NOT NULL,
direccion					VARCHAR(50)			NOT NULL,
estado						BOOLEAN				NOT NULL DEFAULT TRUE,
PRIMARY KEY (id_proveedor)
);


--ACTIVOS TECNOLOGICOS
CREATE TABLE tab_activo_tecnologico(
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
estado						VARCHAR(40)			NOT NULL DEFAULT 'ACTIVO',
descripcion					VARCHAR(80),
fecha_registro 				TIMESTAMPTZ 		NOT NULL DEFAULT CURRENT_TIMESTAMP,
PRIMARY KEY (id_activo),
FOREIGN KEY (id_cat) REFERENCES tab_cat_activos(id_cat),
FOREIGN KEY (id_ubicacion) REFERENCES tab_ubicacion (id_ubicacion),
FOREIGN KEY (id_proveedor) REFERENCES tab_proveedor (id_proveedor),
CHECK (estado IN ('ACTIVO', 'INACTIVO', 'EN_MANTENIMIENTO', 'DADO_DE_BAJA', 'PERDIDO')),
CHECK (fecha_fin_garantia IS NULL OR fecha_adquisicion IS NULL OR fecha_fin_garantia >= fecha_adquisicion)
);


--HISTORIAL DE ASIGNACION DE ACTIVOS
CREATE TABLE tab_asignacion_activo(
id_asignacion 				INT					GENERATED ALWAYS AS IDENTITY,
id_activo					INT					NOT NULL,
id_usuario					INT					NOT NULL,
fecha_asignacion			TIMESTAMPTZ			NOT NULL DEFAULT CURRENT_TIMESTAMP,
fecha_devolucion			TIMESTAMPTZ,
observaciones				VARCHAR (60),
PRIMARY KEY (id_asignacion),
FOREIGN KEY (id_activo) REFERENCES tab_activo_tecnologico (id_activo),
FOREIGN KEY (id_usuario) REFERENCES tab_usuario (id_usuario),
CHECK (fecha_devolucion IS NULL OR fecha_devolucion >=fecha_asignacion)
);


