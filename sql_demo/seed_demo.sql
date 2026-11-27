-- Demo SWA: datos FICTICIOS (sin informacion de la empresa).
-- Se ejecuta despues del esquema (v1..v3) en el init de MySQL.
USE almacen_db_demo;

INSERT IGNORE INTO roles (id_rol, nombre, descripcion) VALUES
 (1,'ADMINISTRADOR','Acceso total'),
 (2,'SUPERVISOR','Supervisa surtido'),
 (3,'MATERIALISTA','Gestiona materiales'),
 (4,'PRODUCCION','Plan de produccion'),
 (5,'SURTIDOR','Surtido y escaneo'),
 (6,'CONSULTA','Solo lectura');

-- Usuario demo: usuario "demo", contrasena "demo123".
INSERT IGNORE INTO usuarios (id_usuario, nombre, usuario, password_hash, id_rol, activo) VALUES
 (1,'Usuario Demo','demo','AQAAAAIAAYagAAAAEFVhdtFm8ppjLhlL29W/bgtM2FKuWsixcnJp4uYbh4XKPWH2J/tbWmmABRwencC6WQ==',1,1);

INSERT IGNORE INTO proyectos (id_proyecto, nombre, descripcion, activo) VALUES
 (1,'DEMO-A','Proyecto de demostracion A',1),
 (2,'DEMO-B','Proyecto de demostracion B',1);

INSERT IGNORE INTO familias (id_familia, id_proyecto, nombre, descripcion, activo) VALUES
 (1,1,'FAMILIA-1','Familia demo 1',1),
 (2,1,'FAMILIA-2','Familia demo 2',1),
 (3,2,'FAMILIA-3','Familia demo 3',1);

INSERT IGNORE INTO estaciones (id_estacion, id_familia, nombre, activo) VALUES
 (1,1,'ESTACION-1',1),
 (2,1,'ESTACION-2',1),
 (3,2,'ESTACION-3',1);

INSERT IGNORE INTO materiales (id_material, numero_parte_material, descripcion, unidad_medida, generic_code, activo) VALUES
 (1,'NP-DEMO-001','Material demo 1','PZA','S',1),
 (2,'NP-DEMO-002','Material demo 2','PZA','S',1),
 (3,'NP-DEMO-003','Material demo 3','PZA','S',1);

INSERT IGNORE INTO arneses (id_arnes, id_familia, numero_parte_arnes, descripcion, nivel_diseno, activo) VALUES
 (1,1,'ARN-DEMO-001','Arnes demo 1','N1',1),
 (2,2,'ARN-DEMO-002','Arnes demo 2','N1',1);



