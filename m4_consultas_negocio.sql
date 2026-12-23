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

-- CONSIGNA 1 DE PREENTREGA 4 

SELECT
MONTH(FechaVenta) AS Mes,
COUNT(*) AS CantidadPedidos,
SUM(Cantidad * PrecioUnitario) AS TotalFacturado,
AVG(Cantidad * PrecioUnitario) AS TicketPromedio
FROM ventas
GROUP BY MONTH(FechaVenta)
ORDER BY Mes;

-- EN MARZO SE REGISTRO UNA FACTURACION TOTAL DE $6444, CON UN TICKET PROMEDIO DE $644.40 PESOS. 

-- CONSIGNA 2 DE PREENTREGA 4

SELECT TOP 5
IDProducto,
SUM(Cantidad) AS UnidadesVendidas,
SUM(Cantidad * PrecioUnitario) AS TotalFacturado
FROM ventas
GROUP BY IDProducto
ORDER BY TotalFacturado DESC;

-- EL PRODUCTO "Laptop Pro 15" (IDProducto = 1) FUE EL QUE MAS FACTURO CON UN TOTAL DE $3600 (LO QUE EQUIVALE A 3 UNIDADES VENDIDAS)

--CONSIGNA 3 DE PREENTREGA 4 

SELECT
IDCliente,
COUNT(*) AS CantidadPedidos,
SUM(Cantidad * PrecioUnitario) AS TotalGastado
FROM ventas
GROUP BY IDCliente
HAVING COUNT(*) > 1;

-- TODOS LOS CLIENTES REGISTRADOS REALIZARON 2 COMPRAS, DESTACANDOSE "María López" (IDCliente = 1) SIENDO LA QUE MAS GASTO.

-- CONSIGNA 4 DE PREENTREGA 4

WITH VentasPorProducto AS (
SELECT IDProducto,
SUM(Cantidad * PrecioUnitario) AS TotalFacturado
FROM ventas
GROUP BY IDProducto)

SELECT IDProducto,
TotalFacturado,
CASE
WHEN TotalFacturado > (SELECT AVG(TotalFacturado) FROM VentasPorProducto)
THEN 'Por encima'
ELSE 'Por debajo'
END AS Comparacion
FROM VentasPorProducto
ORDER BY TotalFacturado DESC;