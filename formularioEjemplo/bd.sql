
-- Crear BD
CREATE DATABASE IF NOT EXISTS biblioteca_joins
  DEFAULT CHARACTER SET utf8mb4
  DEFAULT COLLATE utf8mb4_general_ci;
USE biblioteca_joins;

-- Maestros
CREATE TABLE editoriales (
  id_editorial INT AUTO_INCREMENT PRIMARY KEY,
  nombre       VARCHAR(120) NOT NULL UNIQUE
) ENGINE=InnoDB;

CREATE TABLE generos (
  id_genero INT AUTO_INCREMENT PRIMARY KEY,
  nombre    VARCHAR(80) NOT NULL UNIQUE
) ENGINE=InnoDB;

CREATE TABLE autores (
  id_autor INT AUTO_INCREMENT PRIMARY KEY,
  nombre   VARCHAR(160) NOT NULL
) ENGINE=InnoDB;

-- Libros (1:N con editorial)
CREATE TABLE libros (
  id_libro     INT AUTO_INCREMENT PRIMARY KEY,
  titulo       VARCHAR(200) NOT NULL,
  anio         INT NOT NULL,
  id_editorial INT NOT NULL,
  isbn         VARCHAR(32) UNIQUE,
  paginas      INT,
  idioma       VARCHAR(10),
  CONSTRAINT fk_lib_editorial
    FOREIGN KEY (id_editorial) REFERENCES editoriales(id_editorial)
    ON UPDATE CASCADE ON DELETE RESTRICT
) ENGINE=InnoDB;
CREATE INDEX idx_lib_editorial ON libros(id_editorial);

-- N:M libro-autor
CREATE TABLE libro_autor (
  id_libro INT NOT NULL,
  id_autor INT NOT NULL,
  PRIMARY KEY (id_libro, id_autor),
  CONSTRAINT fk_la_libro FOREIGN KEY (id_libro) REFERENCES libros(id_libro)
    ON UPDATE CASCADE ON DELETE CASCADE,
  CONSTRAINT fk_la_autor FOREIGN KEY (id_autor) REFERENCES autores(id_autor)
    ON UPDATE CASCADE ON DELETE RESTRICT
) ENGINE=InnoDB;

-- N:M libro-género
CREATE TABLE libro_genero (
  id_libro INT NOT NULL,
  id_genero INT NOT NULL,
  PRIMARY KEY (id_libro, id_genero),
  CONSTRAINT fk_lg_libro FOREIGN KEY (id_libro) REFERENCES libros(id_libro)
    ON UPDATE CASCADE ON DELETE CASCADE,
  CONSTRAINT fk_lg_genero FOREIGN KEY (id_genero) REFERENCES generos(id_genero)
    ON UPDATE CASCADE ON DELETE RESTRICT
) ENGINE=InnoDB;

-- Sucursales y ejemplares físicos
CREATE TABLE sucursales (
  id_sucursal INT AUTO_INCREMENT PRIMARY KEY,
  nombre      VARCHAR(80) NOT NULL,
  direccion   VARCHAR(160) NOT NULL
) ENGINE=InnoDB;

CREATE TABLE ejemplares (
  id_ejemplar     INT AUTO_INCREMENT PRIMARY KEY,
  id_libro        INT NOT NULL,
  id_sucursal     INT NOT NULL,
  codigo_interno  VARCHAR(32) NOT NULL UNIQUE,
  estado          ENUM('DISP','PRESTADO','MANT') NOT NULL DEFAULT 'DISP',
  CONSTRAINT fk_ej_libro FOREIGN KEY (id_libro) REFERENCES libros(id_libro)
    ON UPDATE CASCADE ON DELETE RESTRICT,
  CONSTRAINT fk_ej_sucursal FOREIGN KEY (id_sucursal) REFERENCES sucursales(id_sucursal)
    ON UPDATE CASCADE ON DELETE RESTRICT
) ENGINE=InnoDB;
CREATE INDEX idx_ej_libro ON ejemplares(id_libro);
CREATE INDEX idx_ej_suc   ON ejemplares(id_sucursal);

-- Socios, préstamos, reservas, empleados, multas
CREATE TABLE socios (
  id_socio   INT AUTO_INCREMENT PRIMARY KEY,
  nombre     VARCHAR(160) NOT NULL,
  email      VARCHAR(160) UNIQUE,
  fecha_alta DATE NOT NULL DEFAULT (CURRENT_DATE)
) ENGINE=InnoDB;

CREATE TABLE prestamos (
  id_prestamo      INT AUTO_INCREMENT PRIMARY KEY,
  id_ejemplar      INT NOT NULL,
  id_socio         INT NOT NULL,
  fecha_prestamo   DATE NOT NULL,
  fecha_devolucion DATE NOT NULL,
  fecha_devuelta   DATE NULL,
  CONSTRAINT fk_pr_ej FOREIGN KEY (id_ejemplar) REFERENCES ejemplares(id_ejemplar)
    ON UPDATE CASCADE ON DELETE RESTRICT,
  CONSTRAINT fk_pr_socio FOREIGN KEY (id_socio) REFERENCES socios(id_socio)
    ON UPDATE CASCADE ON DELETE RESTRICT
) ENGINE=InnoDB;
CREATE INDEX idx_pr_ej    ON prestamos(id_ejemplar);
CREATE INDEX idx_pr_socio ON prestamos(id_socio);

CREATE TABLE reservas (
  id_reserva    INT AUTO_INCREMENT PRIMARY KEY,
  id_libro      INT NOT NULL,
  id_socio      INT NOT NULL,
  fecha_reserva DATE NOT NULL,
  estado        ENUM('ACTIVA','CANCELADA','ATENDIDA') NOT NULL DEFAULT 'ACTIVA',
  CONSTRAINT fk_res_libro FOREIGN KEY (id_libro) REFERENCES libros(id_libro)
    ON UPDATE CASCADE ON DELETE RESTRICT,
  CONSTRAINT fk_res_socio FOREIGN KEY (id_socio) REFERENCES socios(id_socio)
    ON UPDATE CASCADE ON DELETE RESTRICT
) ENGINE=InnoDB;
CREATE INDEX idx_res_libro ON reservas(id_libro);
CREATE INDEX idx_res_socio ON reservas(id_socio);

CREATE TABLE empleados (
  id_empleado INT AUTO_INCREMENT PRIMARY KEY,
  nombre      VARCHAR(160) NOT NULL,
  id_sucursal INT NOT NULL,
  cargo       VARCHAR(80) NOT NULL,
  CONSTRAINT fk_emp_suc FOREIGN KEY (id_sucursal) REFERENCES sucursales(id_sucursal)
    ON UPDATE CASCADE ON DELETE RESTRICT
) ENGINE=InnoDB;
CREATE INDEX idx_emp_suc ON empleados(id_sucursal);

CREATE TABLE multas (
  id_multa    INT AUTO_INCREMENT PRIMARY KEY,
  id_prestamo INT NOT NULL,
  monto       DECIMAL(10,2) NOT NULL,
  motivo      VARCHAR(200),
  fecha       DATE NOT NULL,
  CONSTRAINT fk_mul_pr FOREIGN KEY (id_prestamo) REFERENCES prestamos(id_prestamo)
    ON UPDATE CASCADE ON DELETE RESTRICT
) ENGINE=InnoDB;

-- ============================================================
-- Datos de ejemplo
-- ============================================================

INSERT INTO editoriales (nombre) VALUES
('Planeta'),('Penguin Random House'),('Anagrama');

INSERT INTO generos (nombre) VALUES
('Novela'),('Ciencia'),('Infantil'),('Historia'),('Tecnología');

INSERT INTO autores (nombre) VALUES
('Gabriel García Márquez'),
('Isabel Allende'),
('Yuval Noah Harari'),
('J.K. Rowling'),
('Robert C. Martin');

INSERT INTO libros (titulo, anio, id_editorial, isbn, paginas, idioma) VALUES
('Cien años de soledad', 1967, 1, '978-1', 417, 'ES'),
('La casa de los espíritus', 1982, 3, '978-2', 400, 'ES'),
('Sapiens', 2011, 2, '978-3', 498, 'EN'),
('Harry Potter y la piedra filosofal', 1997, 2, '978-4', 320, 'ES'),
('Clean Code', 2008, 2, '978-5', 464, 'EN');

INSERT INTO libro_autor VALUES
(1,1),(2,2),(3,3),(4,4),(5,5);

INSERT INTO libro_genero VALUES
(1,1),(2,1),(3,2),(3,4),(4,3),(5,5);

INSERT INTO sucursales (nombre, direccion) VALUES
('Central','Av. Principal 123'),
('Norte','Calle 50 #10-20'),
('Sur','Carrera 80 #25-40');

INSERT INTO ejemplares (id_libro, id_sucursal, codigo_interno, estado) VALUES
(1,1,'CEN-001','PRESTADO'),
(1,2,'NOR-002','DISP'),
(2,1,'CEN-003','DISP'),
(3,1,'CEN-004','DISP'),
(3,3,'SUR-005','MANT'),
(4,2,'NOR-006','DISP'),
(5,1,'CEN-007','DISP');

INSERT INTO socios (nombre, email) VALUES
('Ana Gómez','ana@ejemplo.com'),
('Luis Pérez','luis@ejemplo.com'),
('María Rojas','maria@ejemplo.com'),
('Carlos Díaz','carlos@ejemplo.com');

-- Préstamo: Ana tomó CEN-001 (Cien años...)
INSERT INTO prestamos (id_ejemplar, id_socio, fecha_prestamo, fecha_devolucion, fecha_devuelta)
SELECT e.id_ejemplar, s.id_socio, '2025-09-10','2025-09-20', NULL
FROM ejemplares e CROSS JOIN socios s
WHERE e.codigo_interno='CEN-001' AND s.email='ana@ejemplo.com';

-- Reserva: Luis reservó 'Sapi
