CREATE DATABASE TiendaDB;
GO

USE TiendaDB;
GO

CREATE TABLE Empleados (
    EmpleadoID INT PRIMARY KEY,
    Nombre VARCHAR(255),
    Departamento VARCHAR(255),
    Salario DECIMAL(10,2)
);

CREATE TABLE Departamentos (
    DepartamentoID INT PRIMARY KEY,
    Nombre VARCHAR(255)
);

CREATE TABLE Clientes (
    ClienteID INT PRIMARY KEY,
    Nombre VARCHAR(255),
    Ciudad VARCHAR(255)
);

CREATE TABLE Pedidos (
    PedidoID INT PRIMARY KEY,
    ClienteID INT,
    Fecha DATE,
    FOREIGN KEY (ClienteID) REFERENCES Clientes(ClienteID)
);

CREATE TABLE Productos (
    ProductoID INT PRIMARY KEY,
    Nombre VARCHAR(255),
    Precio DECIMAL(10,2)
);

CREATE TABLE DetallesPedido (
    DetalleID INT PRIMARY KEY,
    PedidoID INT,
    ProductoID INT,
    Cantidad INT,
    FOREIGN KEY (PedidoID) REFERENCES Pedidos(PedidoID),
    FOREIGN KEY (ProductoID) REFERENCES Productos(ProductoID)
);

CREATE TABLE Proyectos (
    ProyectoID INT PRIMARY KEY,
    Nombre VARCHAR(255),
    Departamento VARCHAR(255)
);

CREATE TABLE Asignaciones (
    AsignacionID INT PRIMARY KEY,
    EmpleadoID INT,
    ProyectoID INT,
    FOREIGN KEY (EmpleadoID) REFERENCES Empleados(EmpleadoID),
    FOREIGN KEY (ProyectoID) REFERENCES Proyectos(ProyectoID)
);

CREATE TABLE Envios (
    EnvioID INT PRIMARY KEY,
    PedidoID INT,
    Fecha DATE,
    FOREIGN KEY (PedidoID) REFERENCES Pedidos(PedidoID)
);

CREATE TABLE RegistroDeVentas (
    VentaID INT PRIMARY KEY,
    Fecha DATE,
    Monto DECIMAL(10,2)
);


CREATE TABLE AuditoriaClientes (
    AuditoriaID INT IDENTITY(1,1) PRIMARY KEY,
    ClienteID INT,
    FechaEliminacion DATETIME
);

CREATE TABLE Ventas (
	VentaID INT PRIMARY KEY,
	Fecha DATE,
	Monto DECIMAL(10,2)
);

CREATE TABLE Categorias (
    CategoriaID INT PRIMARY KEY,
    Nombre VARCHAR(255)
);


INSERT INTO Empleados VALUES
(1, 'Juan', 'Ventas', 50000),
(2, 'Maria', 'Finanzas', 55000),
(3, 'Carlos', 'Ventas', 48000),
(4, 'Laura', 'Recursos Hum.', 60000),
(5, 'Ana', 'Recursos Hum.', 55000),
(6, 'Pedro', 'TI', 60000),
(7, 'Luisa', 'Ventas', 48000),
(8, 'Elena', 'Finanzas', 52000),
(9, 'Antonio', 'TI', 61000),
(10, 'Isabel', 'Recursos Hum.', 57000);

INSERT INTO Departamentos VALUES
(1, 'Ventas'),
(2, 'Finanzas'),
(3, 'Recursos Hum.'),
(4, 'TI'),
(5, 'Logistica'),
(6, 'Marketing');

INSERT INTO Clientes VALUES
(1, 'Cliente A', 'Madrid'),
(2, 'Cliente B', 'Barcelona'),
(3, 'Cliente C', 'Valencia'),
(4, 'Cliente D', 'Sevilla'),
(5, 'Cliente E', 'Valencia'),
(6, 'Cliente F', 'Barcelona');

INSERT INTO Productos VALUES
(1, 'Camiseta', 20),
(2, 'Pantalon', 40),
(3, 'Zapatos', 60),
(4, 'Gorra', 15),
(5, 'Bufanda', 12),
(6, 'Botas', 75);

INSERT INTO Pedidos VALUES
(101, 1, '2023-09-01'),
(102, 2, '2023-09-02'),
(103, 1, '2023-09-03'),
(104, 2, '2023-09-05'),
(105, 3, '2023-09-06'),
(106, 4, '2023-09-07');

INSERT INTO DetallesPedido VALUES
(1, 101, 1, 2),
(2, 101, 2, 1),
(3, 102, 3, 4),
(4, 103, 2, 2),
(5, 103, 3, 1),
(6, 104, 4, 3),
(7, 104, 5, 2),
(8, 105, 6, 1),
(9, 105, 2, 5),
(10, 106, 1, 2);

INSERT INTO Proyectos VALUES
(1, 'Proyecto A', 'TI'),
(2, 'Proyecto B', 'Ventas'),
(3, 'Proyecto C', 'Recursos Hum.'),
(4, 'Proyecto D', 'Marketing'),
(5, 'Proyecto E', 'Ventas'),
(6, 'Proyecto F', 'TI');

INSERT INTO Asignaciones VALUES
(1, 1, 1),
(2, 2, 1),
(3, 3, 2),
(4, 4, 3),
(5, 1, 4),
(6, 2, 5),
(7, 3, 6),
(8, 4, 4),
(9, 5, 5),
(10, 6, 6);

INSERT INTO Envios VALUES
(1, 101, '2023-09-02'),
(2, 102, '2023-09-03'),
(3, 103, '2023-09-04'),
(4, 104, '2023-09-03'),
(5, 105, '2023-09-04'),
(6, 106, '2023-09-05');

INSERT INTO RegistroDeVentas
VALUES
(1, '2023-09-01', 100),
(2, '2023-09-15', 250),
(3, '2023-10-05', 300),
(4, '2023-10-20', 400);

INSERT INTO Ventas
VALUES
(1, '2023-09-01', 100),
(2, '2023-09-02', 200),
(3, '2023-09-03', 150);
GO

INSERT INTO Categorias
VALUES
(1, 'Ropa'),
(2, 'Calzado'),
(3, 'Accesorios');

