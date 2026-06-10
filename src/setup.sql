/*

==========================================DISCLAMER:====================================================
Este archivo sql no tiene alguna fumncion especifica para la lectura y ejecucion en la base de datos 
ni en el codugo de la aplicacion, es simplemente un script para crear la base de datos y sus tablas, 
con sus respectivas relaciones y tipos de dato.
========================================================================================================
*/


-- enumerados de misa y pedidos
-- ==========================================
CREATE TYPE estado_mesa AS ENUM ('disponible', 'ocupada', 'reservada');
CREATE TYPE estado_pedido AS ENUM ('recibido', 'en preparación', 'listo', 'entregado');

-- autenticacion de datos

CREATE TABLE Roles (
    id SERIAL PRIMARY KEY,
    nombre VARCHAR(50) NOT NULL UNIQUE
);

CREATE TABLE Usuarios (
    id SERIAL PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    correo VARCHAR(100) NOT NULL UNIQUE,
    password_hash VARCHAR(255) NOT NULL,
    foto_perfil VARCHAR(255),
    rol_id INT NOT NULL,
    FOREIGN KEY (rol_id) REFERENCES Roles(id) ON DELETE RESTRICT
);

--tablas manu

CREATE TABLE Categorias (
    id SERIAL PRIMARY KEY,
    nombre VARCHAR(50) NOT NULL UNIQUE
);

CREATE TABLE Platillos (
    id SERIAL PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    descripcion TEXT,
    precio DECIMAL(10, 2) NOT NULL,
    imagen_url VARCHAR(255),
    activo BOOLEAN DEFAULT TRUE,
    categoria_id INT NOT NULL,
    FOREIGN KEY (categoria_id) REFERENCES Categorias(id) ON DELETE RESTRICT
);

-- gestion mesas
CREATE TABLE Mesas (
    id SERIAL PRIMARY KEY,
    numero_mesa INT NOT NULL UNIQUE,
    estado estado_mesa DEFAULT 'disponible',
    mesero_id INT,
    FOREIGN KEY (mesero_id) REFERENCES Usuarios(id) ON DELETE SET NULL
);

-- gestion pedidos

CREATE TABLE Pedidos (
    id SERIAL PRIMARY KEY,
    mesa_id INT,
    cliente_id INT,
    mesero_id INT,
    estado estado_pedido DEFAULT 'recibido',
    total DECIMAL(10, 2) DEFAULT 0.00,
    fecha_hora TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (mesa_id) REFERENCES Mesas(id) ON DELETE SET NULL,
    FOREIGN KEY (cliente_id) REFERENCES Usuarios(id) ON DELETE SET NULL,
    FOREIGN KEY (mesero_id) REFERENCES Usuarios(id) ON DELETE SET NULL
);

CREATE TABLE Detalle_Pedidos (
    id SERIAL PRIMARY KEY,
    pedido_id INT NOT NULL,
    platillo_id INT NOT NULL,
    cantidad INT NOT NULL,
    precio_unitario DECIMAL(10, 2) NOT NULL,
    subtotal DECIMAL(10, 2) NOT NULL,
    FOREIGN KEY (pedido_id) REFERENCES Pedidos(id) ON DELETE CASCADE,
    FOREIGN KEY (platillo_id) REFERENCES Platillos(id) ON DELETE RESTRICT
);

-- control de inventario

CREATE TABLE Proveedores (
    id SERIAL PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    contacto VARCHAR(100),
    telefono VARCHAR(20),
    correo VARCHAR(100)
);

CREATE TABLE Insumos (
    id SERIAL PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    unidad_medida VARCHAR(20) NOT NULL,
    stock_actual DECIMAL(10, 2) NOT NULL DEFAULT 0.00,
    stock_minimo DECIMAL(10, 2) NOT NULL DEFAULT 0.00,
    proveedor_id INT,
    FOREIGN KEY (proveedor_id) REFERENCES Proveedores(id) ON DELETE SET NULL
);


-- Tabla puente para las recetas (relación muchos a muchos entre Platillos e Insumos)
CREATE TABLE Platillo_Insumos (
    platillo_id INT NOT NULL,
    insumo_id INT NOT NULL,
    cantidad_necesaria DECIMAL(10, 2) NOT NULL,
    PRIMARY KEY (platillo_id, insumo_id),
    FOREIGN KEY (platillo_id) REFERENCES Platillos(id) ON DELETE CASCADE,
    FOREIGN KEY (insumo_id) REFERENCES Insumos(id) ON DELETE CASCADE
);