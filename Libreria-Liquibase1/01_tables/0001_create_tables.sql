CREATE TABLE autores (
    id SERIAL PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    apellido VARCHAR(100) NOT NULL,
    nacionalidad VARCHAR(80),
    fecha_nacimiento DATE,
    creado_en TIMESTAMP DEFAULT NOW()
);

CREATE TABLE editoriales (
    id SERIAL PRIMARY KEY,
    nombre VARCHAR(150) NOT NULL UNIQUE,
    pais VARCHAR(80),
    email VARCHAR(150),
    telefono VARCHAR(20),
    creado_en TIMESTAMP DEFAULT NOW()
);

CREATE TABLE categorias (
    id SERIAL PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL UNIQUE,
    descripcion TEXT,
    creado_en TIMESTAMP DEFAULT NOW()
);

CREATE TABLE proveedores (
    id SERIAL PRIMARY KEY,
    nombre VARCHAR(150) NOT NULL,
    contacto VARCHAR(100),
    telefono VARCHAR(20),
    email VARCHAR(150),
    ciudad VARCHAR(80),
    creado_en TIMESTAMP DEFAULT NOW()
);

CREATE TABLE libros (
    id SERIAL PRIMARY KEY,
    titulo VARCHAR(200) NOT NULL,
    isbn VARCHAR(20) NOT NULL UNIQUE,
    precio NUMERIC(10,2) NOT NULL,
    anio_publicacion INTEGER,
    id_autor INTEGER NOT NULL REFERENCES autores(id),
    id_editorial INTEGER NOT NULL REFERENCES editoriales(id),
    id_categoria INTEGER NOT NULL REFERENCES categorias(id),
    creado_en TIMESTAMP DEFAULT NOW()
);

CREATE TABLE clientes (
    id SERIAL PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    apellido VARCHAR(100) NOT NULL,
    email VARCHAR(150) NOT NULL UNIQUE,
    telefono VARCHAR(20),
    ciudad VARCHAR(80),
    creado_en TIMESTAMP DEFAULT NOW()
);

CREATE TABLE empleados (
    id SERIAL PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    apellido VARCHAR(100) NOT NULL,
    cargo VARCHAR(80) NOT NULL,
    email VARCHAR(150) NOT NULL UNIQUE,
    salario NUMERIC(10,2),
    creado_en TIMESTAMP DEFAULT NOW()
);

CREATE TABLE ventas (
    id SERIAL PRIMARY KEY,
    id_cliente INTEGER NOT NULL REFERENCES clientes(id),
    id_empleado INTEGER NOT NULL REFERENCES empleados(id),
    fecha TIMESTAMP DEFAULT NOW(),
    total NUMERIC(12,2) NOT NULL DEFAULT 0,
    estado VARCHAR(20) NOT NULL DEFAULT 'pendiente'
);

CREATE TABLE detalle_ventas (
    id SERIAL PRIMARY KEY,
    id_venta INTEGER NOT NULL REFERENCES ventas(id),
    id_libro INTEGER NOT NULL REFERENCES libros(id),
    cantidad INTEGER NOT NULL,
    precio_unit NUMERIC(10,2) NOT NULL
);

CREATE TABLE inventario (
    id SERIAL PRIMARY KEY,
    id_libro INTEGER NOT NULL REFERENCES libros(id),
    id_proveedor INTEGER NOT NULL REFERENCES proveedores(id),
    stock INTEGER NOT NULL DEFAULT 0,
    stock_minimo INTEGER NOT NULL DEFAULT 5,
    ultima_actualizacion TIMESTAMP DEFAULT NOW()
);