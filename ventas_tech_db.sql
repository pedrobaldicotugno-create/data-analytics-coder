create database Ventas_Tech_DB

-- SECCION 1 DROP 
DROP TABLE IF EXISTS ventas;
DROP TABLE IF EXISTS productos;
DROP TABLE IF EXISTS clientes;
DROP TABLE IF EXISTS categorias;

-- SECCION 2 CREATE TABLES

create table categorias(
IDCategoria int primary key identity (1,1),
NombreCategoria varchar (50) not null,
Descripcion varchar (200)
); 

create table clientes(
IDCliente int primary key,
Nombre Varchar (50) not null,
Email varchar (200) Unique,
Ciudad varchar (50), 
FechaRegistro date not null
);

create table productos(
IDProducto int primary key,
NombreProducto varchar (100) not null,
IDCategoria int foreign key references categorias (IDCategoria),
Precio decimal (10,2) not null,
Stock int default 0,
Activo bit default 1
);

create table ventas (
IDVenta int primary key,
IDCliente int foreign key references Clientes (IDCliente),
IDProducto int foreign key references Productos (IDProducto),
Cantidad int not null,
PrecioUnitario decimal (10,2) not null,
FechaVenta date not null
);

-- SECCION 3 INSERT INTO 

INSERT INTO categorias (NombreCategoria, Descripcion) VALUES
(1, 'Computación',    'Laptops, PCs y monitores'),
(2, 'Accesorios',     'Periféricos y complementos'),
(3, 'Audio',          'Auriculares y parlantes'),
(4, 'Almacenamiento', 'Discos y memorias');

INSERT INTO clientes (IDCliente, Nombre, Email, Ciudad, FechaRegistro) VALUES
(1, 'María López',  'maria@mail.com',  'Buenos Aires', '2024-01-05'),
(2, 'Carlos Ruiz',  'carlos@mail.com', 'Córdoba',      '2024-01-10'),
(3, 'Ana Gómez',    'ana@mail.com',    'Rosario',      '2024-02-01'),
(4, 'Pedro Sanz',   'pedro@mail.com',  'Mendoza',      '2024-02-15'),
(5, 'Laura Torres', 'laura@mail.com',  'Tucumán',      '2024-03-01');

INSERT INTO productos (IDProducto, NombreProducto, IDCategoria, Precio, Stock, Activo) VALUES
(1, 'Laptop Pro 15',      1, 1200.00, 15, 1),
(2, 'Mouse Inalámbrico',  2,   28.00, 80, 1),
(3, 'Monitor 4K 27',      1,  450.00, 12, 1),
(4, 'Auriculares BT Pro', 3,  120.00, 35, 1),
(5, 'SSD Externo 1TB',    4,  130.00, 18, 1),
(6, 'Teclado Mecánico',   2,   95.00, 40, 1);

INSERT INTO ventas (IDVenta, IDCliente, IDProducto, Cantidad, PrecioUnitario, FechaVenta) VALUES
  ( 1, 1, 1, 2, 1200.00, '2024-03-05'),
  ( 2, 2, 2, 5,   28.00, '2024-03-06'),
  ( 3, 3, 3, 1,  450.00, '2024-03-07'),
  ( 4, 1, 4, 2,  120.00, '2024-03-08'),
  ( 5, 4, 5, 3,  130.00, '2024-03-10'),
  ( 6, 2, 6, 4,   95.00, '2024-03-11'),
  ( 7, 5, 1, 1, 1200.00, '2024-03-12'),
  ( 8, 3, 2, 8,   28.00, '2024-03-13'),
  ( 9, 4, 4, 1,  120.00, '2024-03-14'),
  (10, 5, 3, 2,  450.00, '2024-03-15');

-- SECCION 4 VALIDACION 

SELECT * FROM categorias;   
SELECT * FROM clientes;     
SELECT * FROM productos;   
SELECT * FROM ventas;

