CREATE DATABASE IF NOT EXISTS stock_compras_3fn;
USE stock_compras_3fn;

CREATE TABLE Depositos (
    id_Deposito VARCHAR(30) PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    direccion VARCHAR(150) NOT NULL,
    cargo_responsable VARCHAR(80),
    telefono VARCHAR(40)
);

CREATE TABLE Productos (
    id_codigo_barra VARCHAR(40) PRIMARY KEY,
    descripcion VARCHAR(150) NOT NULL,
    peso VARCHAR(40),
    dimensiones VARCHAR(60),
    stock INT NOT NULL,
    id_Deposito VARCHAR(30) NOT NULL,
    CONSTRAINT fk_producto_deposito
        FOREIGN KEY (id_Deposito) REFERENCES Depositos(id_Deposito)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
);

CREATE TABLE Stock (
    id_codigo_barra VARCHAR(40) NOT NULL,
    id_Deposito VARCHAR(30) NOT NULL,
    cantidad_stock INT NOT NULL,
    ubicacion VARCHAR(80),
    fecha_actualizacion DATE NOT NULL,
    PRIMARY KEY (id_codigo_barra, id_Deposito),
    CONSTRAINT fk_stock_producto
        FOREIGN KEY (id_codigo_barra) REFERENCES Productos(id_codigo_barra)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT fk_stock_deposito
        FOREIGN KEY (id_Deposito) REFERENCES Depositos(id_Deposito)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
);

CREATE TABLE Proveedores (
    id_CUIT VARCHAR(30) PRIMARY KEY,
    razon_social VARCHAR(120) NOT NULL,
    pais_de_origen VARCHAR(80),
    persona_de_contacto VARCHAR(100),
    Correo_electronico VARCHAR(120)
);

CREATE TABLE Producto_Proveedor (
    id_codigo_barra VARCHAR(40) NOT NULL,
    id_CUIT VARCHAR(30) NOT NULL,
    cantidad_de_stock INT NOT NULL,
    precio_costo DECIMAL(12, 2) NOT NULL,
    condicion_de_pago VARCHAR(60),
    PRIMARY KEY (id_codigo_barra, id_CUIT),
    CONSTRAINT fk_prod_prov_producto
        FOREIGN KEY (id_codigo_barra) REFERENCES Productos(id_codigo_barra)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT fk_prod_prov_proveedor
        FOREIGN KEY (id_CUIT) REFERENCES Proveedores(id_CUIT)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
);

CREATE TABLE Ordenes_de_Compra (
    id_nroOrden VARCHAR(30) PRIMARY KEY,
    id_CUIT VARCHAR(30) NOT NULL,
    id_Deposito VARCHAR(30) NOT NULL,
    fecha_de_emision DATE NOT NULL,
    estado VARCHAR(40) NOT NULL,
    deposito_de_destino VARCHAR(100),
    CONSTRAINT fk_orden_proveedor
        FOREIGN KEY (id_CUIT) REFERENCES Proveedores(id_CUIT)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT fk_orden_deposito
        FOREIGN KEY (id_Deposito) REFERENCES Depositos(id_Deposito)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
);

CREATE TABLE Detalle_Orden_Compra (
    id_nroOrden VARCHAR(30) NOT NULL,
    id_codigo_barra VARCHAR(40) NOT NULL,
    cantidad_pedida INT NOT NULL,
    precioPactado DECIMAL(12, 2) NOT NULL,
    subtotal DECIMAL(12, 2) NOT NULL,
    PRIMARY KEY (id_nroOrden, id_codigo_barra),
    CONSTRAINT fk_detalle_orden
        FOREIGN KEY (id_nroOrden) REFERENCES Ordenes_de_Compra(id_nroOrden)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    CONSTRAINT fk_detalle_producto
        FOREIGN KEY (id_codigo_barra) REFERENCES Productos(id_codigo_barra)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
);

INSERT INTO Depositos (id_Deposito, nombre, direccion, cargo_responsable, telefono) VALUES
    ('DEP-1', 'Central', 'Ruta 7 Km 10', 'Encargado', '261-4001'),
    ('DEP-2', 'Norte', 'Las Heras 450', 'Encargado', '261-4002');

INSERT INTO Productos (id_codigo_barra, descripcion, peso, dimensiones, stock, id_Deposito) VALUES
    ('779000111', 'Monitor 24 IPS', '4.5kg', '54x32x18cm', 35, 'DEP-1'),
    ('779000222', 'Teclado Mecanico', '0.9kg', '44x14x4cm', 60, 'DEP-2');

INSERT INTO Stock (id_codigo_barra, id_Deposito, cantidad_stock, ubicacion, fecha_actualizacion) VALUES
    ('779000111', 'DEP-1', 20, 'Pasillo A-1', '2026-12-01'),
    ('779000222', 'DEP-1', 60, 'Pasillo C-2', '2026-12-03');

INSERT INTO Proveedores (id_CUIT, razon_social, pais_de_origen, persona_de_contacto, Correo_electronico) VALUES
    ('30-70112222-0', 'TechDistribuidora SA', 'Argentina', 'Martin Paz', 'ventas@techdist.com'),
    ('30-70333444-0', 'Perifericos Sur SRL', 'Chile', 'Carla Ruiz', 'contacto@perisur.cl');

INSERT INTO Producto_Proveedor (id_codigo_barra, id_CUIT, cantidad_de_stock, precio_costo, condicion_de_pago) VALUES
    ('779000111', '30-70112222-0', 50, 150000.00, '30 dias'),
    ('779000222', '30-70333444-0', 120, 45000.00, 'Contado');

INSERT INTO Ordenes_de_Compra (id_nroOrden, id_CUIT, id_Deposito, fecha_de_emision, estado, deposito_de_destino) VALUES
    ('OC-100', '30-70112222-0', 'DEP-1', '2026-11-25', 'Recibida', 'Central'),
    ('OC-102', '30-70333444-0', 'DEP-1', '2026-12-03', 'Emitida', 'Central');

INSERT INTO Detalle_Orden_Compra (id_nroOrden, id_codigo_barra, cantidad_pedida, precioPactado, subtotal) VALUES
    ('OC-100', '779000111', 10, 150000.00, 1500000.00),
    ('OC-102', '779000222', 20, 45000.00, 900000.00);

SELECT * FROM Productos;

SELECT
    id_nroOrden AS orden_compra,
    fecha_de_emision AS fecha,
    estado,
    deposito_de_destino AS destino
FROM Ordenes_de_Compra;

SELECT DISTINCT pais_de_origen
FROM Proveedores;

SELECT id_codigo_barra, id_Deposito, cantidad_stock, ubicacion
FROM Stock
WHERE cantidad_stock >= 20 AND id_Deposito = 'DEP-1';

SELECT id_CUIT, razon_social, Correo_electronico
FROM Proveedores
WHERE Correo_electronico LIKE '%@%';

SELECT id_nroOrden, id_CUIT, fecha_de_emision, estado
FROM Ordenes_de_Compra
WHERE deposito_de_destino IS NOT NULL;

SELECT id_codigo_barra, descripcion, stock
FROM Productos
ORDER BY stock DESC, id_codigo_barra ASC;

SELECT id_nroOrden, id_codigo_barra, cantidad_pedida, subtotal
FROM Detalle_Orden_Compra
ORDER BY subtotal DESC;

UPDATE Ordenes_de_Compra
SET estado = 'Recibida'
WHERE id_nroOrden = 'OC-102';

UPDATE Stock
SET cantidad_stock = cantidad_stock + 20, fecha_actualizacion = '2026-12-04'
WHERE id_codigo_barra = '779000222' AND id_Deposito = 'DEP-1';

DELETE FROM Detalle_Orden_Compra
WHERE id_nroOrden = 'OC-102' AND id_codigo_barra = '779000222';