SET NAMES utf8mb4;
CREATE TABLE festivales (
    id INT UNSIGNED PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;
CREATE TABLE salas (
    codigo CHAR(4) PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    aforo INT UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;
CREATE TABLE funciones (
    id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    festival_id INT UNSIGNED NOT NULL,
    sala_codigo CHAR(4) NOT NULL,
    titulo VARCHAR(100) NOT NULL,
    fecha DATETIME NOT NULL,
    tarifa DECIMAL(8,2) NOT NULL CHECK (tarifa >= 0),
    CONSTRAINT fk_funcion_festival FOREIGN KEY (festival_id) REFERENCES festivales(id)
        ON DELETE CASCADE ON UPDATE CASCADE,
    CONSTRAINT fk_funcion_sala FOREIGN KEY (sala_codigo) REFERENCES salas(codigo)
        ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;
INSERT INTO festivales (id,nombre) VALUES (1,'Escena Abierta'),(2,'Teatro en Ruta'),(3,'Miradas'),(4,'Voces del Barrio'),(5,'Órbita Escénica');
INSERT INTO salas (codigo,nombre,aforo) VALUES ('S001','Auditorio Principal',300),('S002','Sala Norte',90),('S003','Sala Sur',75),('S004','Espacio Taller',40),('S005','Aula Escénica',25);
INSERT INTO funciones (festival_id,sala_codigo,titulo,fecha,tarifa) VALUES
    (1,'S001','Luz de abril','2027-03-10 18:00:00',12.50),
    (2,'S002','Taller de sombras','2027-03-11 19:00:00',8.00),
    (3,'S003','El hilo azul','2027-03-12 18:30:00',0.00),
    (4,'S004','Bajo el puente','2027-03-13 17:00:00',10.00),
    (5,'S005','Escena circular','2027-03-14 20:00:00',14.00);
