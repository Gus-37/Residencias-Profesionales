USE TiendaDB;
GO
--------------------------------------
SELECT Nombre, Salario
FROM Empleados
WHERE Departamento = 'Ventas';
GO
--------------------------------------
SELECT AVG(Salario) AS PromedioSalario
FROM Empleados;
GO
--------------------------------------
INSERT INTO Productos (ProductoID, Nombre, Precio)
VALUES (4, 'Gorra', 15.00);
GO
--------------------------------------
UPDATE Productos
SET Precio = 65.00
WHERE Nombre = 'Zapatos';
GO
--------------------------------------------
DELETE FROM DetallesPedido
WHERE ProductoID = 1;

DELETE FROM Productos
WHERE Nombre = 'Camiseta';
GO
--------------------------------------------

SELECT Clientes.Nombre, Pedidos.Fecha
FROM Clientes
INNER JOIN Pedidos
ON Clientes.ClienteID = Pedidos.ClienteID;

SELECT Clientes.Nombre,
COUNT(Pedidos.PedidoID) AS TotalPedidos
FROM Clientes
INNER JOIN Pedidos
ON Clientes.ClienteID = Pedidos.ClienteID
GROUP BY Clientes.Nombre;
GO
-----------------------------------------------------------
CREATE PROCEDURE ObtenerEmpleadosPorDepartamento
@Departamento VARCHAR(255)
AS
BEGIN
    SELECT *
    FROM Empleados
    WHERE Departamento = @Departamento;
END;
GO

EXEC ObtenerEmpleadosPorDepartamento 'Ventas';
GO
-----------------------------------------------------------

SELECT Clientes.Nombre,
SUM(Productos.Precio * DetallesPedido.Cantidad) AS TotalGastado
FROM Clientes
INNER JOIN Pedidos
ON Clientes.ClienteID = Pedidos.ClienteID
INNER JOIN DetallesPedido
ON Pedidos.PedidoID = DetallesPedido.PedidoID
INNER JOIN Productos
ON DetallesPedido.ProductoID = Productos.ProductoID
GROUP BY Clientes.Nombre;
GO
-----------------------------------------------------------
SELECT TOP 1 Productos.Nombre,
SUM(DetallesPedido.Cantidad) AS TotalVendido
FROM Productos
INNER JOIN DetallesPedido
ON Productos.ProductoID = DetallesPedido.ProductoID
GROUP BY Productos.Nombre
ORDER BY TotalVendido DESC;
GO
------------------------------------------------------------
SELECT 
YEAR(Fecha) AS Año,
MONTH(Fecha) AS Mes,
SUM(Monto) AS TotalVentas
FROM RegistroDeVentas
GROUP BY YEAR(Fecha), MONTH(Fecha)
ORDER BY Año, Mes;
GO
--------------------------------------------------------------------------
CREATE TRIGGER TriggerEliminarCliente
ON Clientes
AFTER DELETE
AS
BEGIN
    INSERT INTO AuditoriaClientes (ClienteID, FechaEliminacion)
    SELECT ClienteID, GETDATE()
    FROM deleted;
END;
GO

SELECT *
FROM Pedidos
WHERE ClienteID = 1;
GO

SELECT *
FROM DetallesPedido
WHERE PedidoID IN (
    SELECT PedidoID
    FROM Pedidos
    WHERE ClienteID = 1
);
GO

DELETE FROM DetallesPedido
WHERE PedidoID IN (
    SELECT PedidoID
    FROM Pedidos
    WHERE ClienteID = 1
);
GO

DELETE FROM Envios
WHERE PedidoID IN (
    SELECT PedidoID
    FROM Pedidos
    WHERE ClienteID = 1
);
GO

DELETE FROM Pedidos
WHERE ClienteID = 1;
GO

DELETE FROM Clientes
WHERE ClienteID = 1;
GO

SELECT * FROM AuditoriaClientes;
GO
--------------------------------------------------------------------------

DELETE FROM Ventas
WHERE MONTH(Fecha) = 9
AND YEAR(Fecha) = 2023
AND Monto > 50;









