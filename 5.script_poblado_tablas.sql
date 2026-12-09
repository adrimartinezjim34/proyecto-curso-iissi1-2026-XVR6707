INSERT INTO usuarios (correo, contrasena, nombre, telefono) VALUES
('adrian@etsiilados.es', 'hash_pass_1', 'Adrián Martínez', '600111222'),
('fidel@etsiilados.es', 'hash_pass_2', 'Fidel Moya', '600333444'),
('bar.sevilla@cliente.es', 'hash_pass_3', 'Bar La Campana', '954000111');

INSERT INTO empleados (usuarioId) VALUES (1), (2);
INSERT INTO clientes (usuarioId, metodoPago) VALUES (3, 'tarjeta');

INSERT INTO almacen (nombre) VALUES ('Almacén Central Sevilla');

INSERT INTO productos (stock, precioUnitario) VALUES
(50, 18.50),
(30, 24.00);

INSERT INTO recepcion (empleadoId, fecha) VALUES (1, '2026-12-01');

INSERT INTO lineasRecepcion (recepcionId, productoId, unidad) VALUES (1, 1, 50);

INSERT INTO inventario (numSerie, almacenId, lineaRecepcionId) VALUES
('SN-2026-0001', 1, 1),
('SN-2026-0002', 1, 1);

INSERT INTO pedidos (numeroReferencia, clienteId, fechaRealizacion, precio) VALUES
('PED-2026-001', 1, '2026-12-09', 42.50);

INSERT INTO lineasPedido (pedidoId, productoId, cantidad, precioUnitario) VALUES
(1, 1, 1, 18.50),
(1, 2, 1, 24.00);
