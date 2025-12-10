-- Crear nuestra base de datos
CREATE DATABASE bd_sistema_ventas4;
-- Usamos la base de datos
USE bd_sistema_ventas4;

-- Crear tabla usuarios
CREATE TABLE tb_usuario (
    idUsuario INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(30) NOT NULL,
    apellido VARCHAR(30) NOT NULL,
    usuario VARCHAR(15) NOT NULL,
    password VARCHAR(15) NOT NULL,
    telefono VARCHAR(15) NOT NULL,
    estado INT NOT NULL
);

-- Crear tabla cliente
CREATE TABLE tb_cliente (
    idCliente INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(30) NOT NULL,
    apellido VARCHAR(30) NOT NULL,
    cedula VARCHAR(15) NOT NULL,
    telefono VARCHAR(15) NOT NULL,
    direccion VARCHAR(100) NOT NULL,
    estado INT NOT NULL
);

-- Crear tabla categoria
CREATE TABLE tb_categoria (
    idCategoria INT AUTO_INCREMENT PRIMARY KEY,
    descripcion VARCHAR(200) NOT NULL,
    estado INT NOT NULL
);

-- Crear tabla producto
CREATE TABLE tb_producto (
    idProducto INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    cantidad INT NOT NULL,
    precio DOUBLE NOT NULL,
    descripcion VARCHAR(200) NOT NULL,
    porcentajeIva INT NOT NULL,
    idCategoria INT NOT NULL,
    estado INT NOT NULL
);

-- Crear tabla cabecera de venta
CREATE TABLE tb_cabecera_venta (
    idCabeceraVenta INT AUTO_INCREMENT PRIMARY KEY,
    idCliente INT NOT NULL,
    valorPagar DOUBLE NOT NULL,
    fechaVenta DATE NOT NULL,
    estado INT NOT NULL
);

-- Crear tabla detalle de venta
CREATE TABLE tb_detalle_venta (
    idDetalleVenta INT AUTO_INCREMENT PRIMARY KEY,
    idCabeceraVenta INT NOT NULL,
    idProducto INT NOT NULL,
    cantidad INT NOT NULL,
    precioUnitario DOUBLE NOT NULL,
    subtotal DOUBLE NOT NULL,
    descuento DOUBLE NOT NULL,
    iva DOUBLE NOT NULL,
    totalPagar DOUBLE NOT NULL,
    estado INT NOT NULL
);

INSERT INTO tb_usuario (nombre, apellido, usuario, password, telefono, estado) 
VALUES ('Jamil', 'Baca', 'jamil', 'admin', '970536959', 1);
SELECT * FROM tb_usuario
SELECT * FROM tb_cliente
SELECT * FROM tb_categoria
SELECT * FROM tb_producto