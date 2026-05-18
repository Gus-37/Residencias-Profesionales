USE TiendaDB;
GO
--------------------------------------
SELECT Empleados.Nombre AS Empleado,
Departamentos.Nombre AS Departamento
FROM Empleados
INNER JOIN Departamentos
ON Empleados.Departamento = Departamentos.Nombre;
GO
-------------------------------------
SELECT Clientes.Nombre,
Pedidos.PedidoID,
Pedidos.Fecha
FROM Clientes
LEFT JOIN Pedidos
ON Clientes.ClienteID = Pedidos.ClienteID;
GO
-------------------------------------
SELECT Pedidos.PedidoID,
Clientes.Nombre
FROM Pedidos
RIGHT JOIN Clientes
ON Pedidos.ClienteID = Clientes.ClienteID;
GO
-------------------------------------
SELECT Empleados.Nombre AS Empleado,
Proyectos.Nombre AS Proyecto
FROM Empleados
FULL OUTER JOIN Proyectos
ON Empleados.Departamento = Proyectos.Departamento;
GO
--------------------------------------
SELECT Empleados.Nombre AS Empleado,
Proyectos.Nombre AS Proyecto
FROM Empleados
INNER JOIN Asignaciones
ON Empleados.EmpleadoID = Asignaciones.EmpleadoID
INNER JOIN Proyectos
ON Asignaciones.ProyectoID = Proyectos.ProyectoID
WHERE Proyectos.Departamento = 'TI';
GO
-------------------------------------
SELECT Clientes.Nombre,
Pedidos.PedidoID,
Pedidos.Fecha
FROM Clientes
LEFT JOIN Pedidos
ON Clientes.ClienteID = Pedidos.ClienteID
WHERE Pedidos.Fecha > '2023-01-01';
GO
-------------------------------------
SELECT Pedidos.PedidoID,
Clientes.Nombre,
Clientes.Ciudad
FROM Pedidos
RIGHT JOIN Clientes
ON Pedidos.ClienteID = Clientes.ClienteID
WHERE Clientes.Ciudad = 'Madrid';
GO
-------------------------------------
SELECT Empleados.Nombre AS Empleado,
Proyectos.Nombre AS Proyecto
FROM Empleados
FULL OUTER JOIN Proyectos
ON Empleados.Departamento = Proyectos.Departamento
WHERE Empleados.Nombre <> 'Juan';
GO
-------------------------------------
SELECT Empleados.Nombre AS Empleado,
Proyectos.Nombre AS Proyecto
FROM Empleados
INNER JOIN Asignaciones
ON Empleados.EmpleadoID = Asignaciones.EmpleadoID
INNER JOIN Proyectos
ON Asignaciones.ProyectoID = Proyectos.ProyectoID;
GO
--------------------------------------
SELECT Clientes.Nombre,
Pedidos.PedidoID,
Envios.EnvioID
FROM Clientes
LEFT JOIN Pedidos
ON Clientes.ClienteID = Pedidos.ClienteID
LEFT JOIN Envios
ON Pedidos.PedidoID = Envios.PedidoID;
GO
---------------------------------------
SELECT Envios.EnvioID,
Pedidos.PedidoID,
Clientes.Nombre
FROM Pedidos
RIGHT JOIN Envios
ON Pedidos.PedidoID = Envios.PedidoID
LEFT JOIN Clientes
ON Pedidos.ClienteID = Clientes.ClienteID;
GO
-----------------------------------------
SELECT Empleados.Nombre AS Empleado,
Proyectos.Nombre AS Proyecto
FROM Empleados
FULL OUTER JOIN Asignaciones
ON Empleados.EmpleadoID = Asignaciones.EmpleadoID
FULL OUTER JOIN Proyectos
ON Asignaciones.ProyectoID = Proyectos.ProyectoID;
GO
------------------------------------------
SELECT Productos.Nombre,
Categorias.Nombre AS Categoria
FROM Productos
CROSS JOIN Categorias;
GO
-------------------------------------------
ALTER TABLE Empleados
ADD JefeID INT;
GO
UPDATE Empleados SET JefeID = 2 WHERE EmpleadoID = 1;
UPDATE Empleados SET JefeID = 4 WHERE EmpleadoID = 3;
GO
SELECT E.Nombre AS Empleado,
J.Nombre AS Jefe
FROM Empleados E
LEFT JOIN Empleados J
ON E.JefeID = J.EmpleadoID;
GO
-------------------------------------------
SELECT Clientes.Nombre
FROM Clientes
LEFT JOIN Pedidos
ON Clientes.ClienteID = Pedidos.ClienteID
WHERE Pedidos.PedidoID IS NULL;
GO
--------------------------------------------
SELECT DISTINCT Clientes.Nombre
FROM Clientes
WHERE EXISTS (
    SELECT *
    FROM Pedidos
    WHERE Clientes.ClienteID = Pedidos.ClienteID
);
GO
--------------------------------------------
ALTER TABLE Ventas
ADD EmpleadoID INT;
GO
UPDATE Ventas
SET EmpleadoID = 1
WHERE VentaID = 1;
GO
UPDATE Ventas
SET EmpleadoID = 1
WHERE VentaID = 2;
GO
UPDATE Ventas
SET EmpleadoID = 2
WHERE VentaID = 3;
GO
SELECT Empleados.Nombre,
SUM(Ventas.Monto) AS TotalVentas
FROM Empleados
INNER JOIN Ventas
ON Empleados.EmpleadoID = Ventas.EmpleadoID
GROUP BY Empleados.Nombre;
GO
--------------------------------------------
SELECT Clientes.Nombre,
Pedidos.PedidoID
FROM Clientes
LEFT JOIN Pedidos
ON Clientes.ClienteID = Pedidos.ClienteID;
GO
--------------------------------------------
SELECT Pedidos.PedidoID,
Clientes.Nombre
FROM Pedidos
RIGHT JOIN Clientes
ON Pedidos.ClienteID = Clientes.ClienteID;
GO
---------------------------------------------
SELECT Empleados.Nombre AS Empleado,
Proyectos.Nombre AS Proyecto
FROM Empleados
FULL OUTER JOIN Asignaciones
ON Empleados.EmpleadoID = Asignaciones.EmpleadoID
FULL OUTER JOIN Proyectos
ON Asignaciones.ProyectoID = Proyectos.ProyectoID;

-------------------------------------------------