INSERT INTO autores (nombre, apellido, nacionalidad) VALUES
('Gabriel', 'Garcia Marquez', 'Colombiana'),
('Isabel', 'Allende', 'Chilena'),
('Jorge Luis', 'Borges', 'Argentina');

INSERT INTO editoriales (nombre, pais, email) VALUES
('Planeta', 'Colombia', 'contacto@planeta.com'),
('Alfaguara', 'España', 'contacto@alfaguara.com'),
('Norma', 'Colombia', 'contacto@norma.com');

INSERT INTO categorias (nombre, descripcion) VALUES
('Novela', 'Obras de ficcion narrativa extensa'),
('Ciencia Ficcion', 'Obras basadas en avances cientificos'),
('Historia', 'Obras sobre hechos historicos'),
('Poesia', 'Obras en verso');

INSERT INTO proveedores (nombre, contacto, telefono, email, ciudad) VALUES
('Distribuidora Nacional', 'Carlos Ruiz', '3001234567', 'ventas@disnacional.com', 'Bogota'),
('Libros y Mas', 'Ana Torres', '3109876543', 'contacto@librosymas.com', 'Medellin');

INSERT INTO libros (titulo, isbn, precio, anio_publicacion, id_autor, id_editorial, id_categoria) VALUES
('Cien Anos de Soledad', '978-0-06-088328-7', 45000, 1967, 1, 1, 1),
('La Casa de los Espiritus', '978-0-14-243674-3', 38000, 1982, 2, 2, 1),
('Ficciones', '978-0-8021-3010-6', 32000, 1944, 3, 3, 1);

INSERT INTO clientes (nombre, apellido, email, telefono, ciudad) VALUES
('Sofia', 'Ramirez', 'sofia@correo.com', '3001112233', 'Bogota'),
('Andres', 'Mora', 'andres@correo.com', '3104445566', 'Cali'),
('Valentina', 'Castro', 'valentina@correo.com', '3207778899', 'Medellin');

INSERT INTO empleados (nombre, apellido, cargo, email, salario) VALUES
('Laura', 'Perez', 'Cajera', 'laura@libreria.com', 1800000),
('Juan', 'Gomez', 'Asesor', 'juan@libreria.com', 1600000);

INSERT INTO inventario (id_libro, id_proveedor, stock, stock_minimo) VALUES
(1, 1, 20, 5),
(2, 1, 15, 5),
(3, 2, 4, 5);