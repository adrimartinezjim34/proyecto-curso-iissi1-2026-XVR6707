DELIMITER //

CREATE OR REPLACE TRIGGER productoMinimo
BEFORE INSERT ON lineasPedido
FOR EACH ROW 
BEGIN 
	IF (NEW.cantidad <= 0) THEN
		SIGNAL SQLSTATE '45000'
		SET MESSAGE_TEXT = 'Debe haber al menos un producto';
	END IF;
END //

CREATE OR REPLACE TRIGGER dualidadEmpleadosInsert
BEFORE INSERT ON empleados
FOR EACH ROW
BEGIN 
	DECLARE n INT;
	SET n = (SELECT COUNT(*) FROM clientes WHERE usuarioId = NEW.usuarioId);
	IF (n > 0) THEN
		SIGNAL SQLSTATE '45000'
		SET MESSAGE_TEXT = 'Usuario no puede ser empleado y cliente a la vez';
	END IF;
END //

CREATE OR REPLACE TRIGGER dualidadEmpleadosUpdate
BEFORE UPDATE ON empleados
FOR EACH ROW
BEGIN 
	DECLARE n INT;
	SET n = (SELECT COUNT(*) FROM clientes WHERE usuarioId = NEW.usuarioId);
	IF (n > 0) THEN
		SIGNAL SQLSTATE '45000'
		SET MESSAGE_TEXT = 'Usuario no puede ser empleado y cliente a la vez';
	END IF;
END //

CREATE OR REPLACE TRIGGER dualidadClientesInsert
BEFORE INSERT ON clientes
FOR EACH ROW
BEGIN 
	DECLARE n INT;
	SET n = (SELECT COUNT(*) FROM empleados WHERE usuarioId = NEW.usuarioId);
	IF (n > 0) THEN
		SIGNAL SQLSTATE '45000'
		SET MESSAGE_TEXT = 'Usuario no puede ser empleado y cliente a la vez';
	END IF;
END //

CREATE OR REPLACE TRIGGER dualidadClientesUpdate
BEFORE UPDATE ON clientes
FOR EACH ROW
BEGIN 
	DECLARE n INT;
	SET n = (SELECT COUNT(*) FROM empleados WHERE usuarioId = NEW.usuarioId);
	IF (n > 0) THEN
		SIGNAL SQLSTATE '45000'
		SET MESSAGE_TEXT = 'Usuario no puede ser empleado y cliente a la vez';
	END IF;
END //

DELIMITER ;
