CREATE INDEX idx_libros_autor ON libros(id_autor);
CREATE INDEX idx_libros_categoria ON libros(id_categoria);
CREATE INDEX idx_libros_editorial ON libros(id_editorial);
CREATE INDEX idx_ventas_cliente ON ventas(id_cliente);
CREATE INDEX idx_ventas_empleado ON ventas(id_empleado);
CREATE INDEX idx_inventario_libro ON inventario(id_libro);