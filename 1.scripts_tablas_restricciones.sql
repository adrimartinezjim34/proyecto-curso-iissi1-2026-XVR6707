DROP TABLE IF EXISTS lineasPedido;
DROP TABLE IF EXISTS pedidos;
DROP TABLE IF EXISTS inventario;
DROP TABLE IF EXISTS lineasRecepcion;
DROP TABLE IF EXISTS recepcion;
DROP TABLE IF EXISTS productos;
DROP TABLE IF EXISTS almacen;
DROP TABLE IF EXISTS clientes;
DROP TABLE IF EXISTS empleados;
DROP TABLE IF EXISTS usuarios;

CREATE TABLE usuarios (
	id INT PRIMARY KEY AUTO_INCREMENT,
	correo VARCHAR(255) UNIQUE NOT NULL,
	contraseña VARCHAR(255) NOT NULL,
	nombre VARCHAR(255) NOT NULL,
	telefono VARCHAR(255) UNIQUE NOT NULL
);

CREATE TABLE empleados (
	id INT PRIMARY KEY AUTO_INCREMENT,
	usuarioId INT NOT NULL,
	FOREIGN KEY (usuarioId) REFERENCES usuarios(id)
		ON DELETE CASCADE
		ON UPDATE CASCADE
);

CREATE TABLE clientes (
	id INT PRIMARY KEY AUTO_INCREMENT,
	usuarioId INT NOT NULL,
	metodoPago VARCHAR(255) NOT NULL CHECK (metodoPago IN ('efectivo', 'tarjeta')),
	FOREIGN KEY (usuarioId) REFERENCES usuarios(id)
		ON DELETE CASCADE
		ON UPDATE CASCADE
);

CREATE TABLE almacen (
	id INT PRIMARY KEY AUTO_INCREMENT,
	nombre VARCHAR(255) UNIQUE NOT NULL
);

CREATE TABLE productos (
	id INT PRIMARY KEY AUTO_INCREMENT,
	stock INT CHECK (stock >= 0),
	precioUnitario DECIMAL(10,2) NOT NULL CHECK(precioUnitario > 0)
);

CREATE TABLE recepcion (
	id INT PRIMARY KEY AUTO_INCREMENT,
	empleadoId INT, 
	fecha DATE,
	FOREIGN KEY (empleadoId) REFERENCES empleados(id)
		ON DELETE SET NULL
		ON UPDATE SET NULL
);

CREATE TABLE lineasRecepcion (
	id INT PRIMARY KEY AUTO_INCREMENT,
	recepcionId INT NOT NULL,
	productoId INT NOT NULL,
	unidad INT NOT NULL CHECK(unidad >= 0),
	FOREIGN KEY (recepcionId) REFERENCES recepcion(id)
		ON DELETE RESTRICT
		ON UPDATE RESTRICT,
	FOREIGN KEY (productoId) REFERENCES productos(id)
		ON DELETE RESTRICT
		ON UPDATE RESTRICT
);

CREATE TABLE inventario (
	id INT PRIMARY KEY AUTO_INCREMENT,
	almacenId INT NOT NULL,
	lineaRecepcionId INT NOT NULL,
	numSerie VARCHAR(255) UNIQUE NOT NULL,
	FOREIGN KEY (almacenId) REFERENCES almacen(id)
		ON DELETE RESTRICT
		ON UPDATE RESTRICT,
	FOREIGN KEY (lineaRecepcionId) REFERENCES lineasRecepcion(id)
		ON DELETE RESTRICT
		ON UPDATE RESTRICT
);

CREATE TABLE pedidos (
	id INT PRIMARY KEY AUTO_INCREMENT,
	clienteId INT NOT NULL,
	numeroReferencia VARCHAR(255) UNIQUE NOT NULL,
	fechaRealizacion DATE,
	precio DECIMAL(10, 2) CHECK(precio >= 20),
	FOREIGN KEY (clienteId) REFERENCES clientes(id)
		ON DELETE RESTRICT 
		ON UPDATE RESTRICT 
);

CREATE TABLE lineasPedido (
	id INT PRIMARY KEY AUTO_INCREMENT,
	pedidoId INT NOT NULL,
	productoId INT NOT NULL,
	cantidad INT NOT NULL CHECK(cantidad >= 0),
	precioUnitario DECIMAL(10, 2) CHECK(precioUnitario > 0),
	FOREIGN KEY (pedidoId) REFERENCES pedidos(id)
		ON DELETE RESTRICT 
		ON UPDATE RESTRICT,
	FOREIGN KEY (productoId) REFERENCES productos(id)
		ON DELETE RESTRICT 
		ON UPDATE RESTRICT, 
	UNIQUE (pedidoId, productoId)
);
