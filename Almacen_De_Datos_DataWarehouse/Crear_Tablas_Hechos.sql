/*
Descripcion: Crea las dos tablas que guardan los datos numericos de las ventas y el inventario.
Objetivo: Permitir analizar las ventas y las cantidades de productos disponibles.
Entrada: Base de datos BikeStoresDW con sus tablas de dimensiones creadas.
Salida: Tablas FactVentas y FactInventario listas para recibir informacion.
Restricciones: Debe ejecutarse despues de Crear_Tablas_Dimensiones.sql.
*/
USE BikeStoresDW;


GO
/* Elimina las tablas anteriores si ya existen. */
DROP TABLE IF EXISTS dbo.FactVentas;

DROP TABLE IF EXISTS dbo.FactInventario;


GO
/* Guarda los datos de cada producto vendido en una orden. */
CREATE TABLE dbo.FactVentas (
  VentaKey            BIGINT          IDENTITY (1, 1) NOT NULL PRIMARY KEY,
  -- Relaciona la venta con sus datos de dimensiones.
  OrdenKey            INT             NOT NULL FOREIGN KEY REFERENCES dbo.DimOrden (OrdenKey),
  ClienteKey          INT             NOT NULL FOREIGN KEY REFERENCES dbo.DimCliente (ClienteKey),
  EmpleadoKey         INT             NOT NULL FOREIGN KEY REFERENCES dbo.DimEmpleado (EmpleadoKey),
  SucursalKey         INT             NOT NULL FOREIGN KEY REFERENCES dbo.DimSucursal (SucursalKey),
  ProductoKey         INT             NOT NULL FOREIGN KEY REFERENCES dbo.DimProducto (ProductoKey),
  FechaOrdenKey       INT             NOT NULL FOREIGN KEY REFERENCES dbo.DimFecha (FechaKey),
  FechaRequeridaKey   INT             NOT NULL FOREIGN KEY REFERENCES dbo.DimFecha (FechaKey),
  FechaEnvioKey       INT             NOT NULL FOREIGN KEY REFERENCES dbo.DimFecha (FechaKey), -- 0  todavia no se envia
  -- Indica el numero de producto dentro de la orden.
  NumeroLinea         INT             NOT NULL,
  -- Guarda las cantidades y los montos de cada venta.
  Cantidad            INT             NOT NULL,
  PrecioUnitario      DECIMAL (10, 2) NOT NULL,
  PorcentajeDescuento DECIMAL (4, 2)  NOT NULL,
  MontoBruto          DECIMAL (12, 2) NOT NULL,
  MontoDescuento      DECIMAL (12, 2) NOT NULL,
  TotalVenta          DECIMAL (12, 2) NOT NULL,
  -- Evita guardar dos veces el mismo producto de una orden.
  CONSTRAINT UQ_FactVentas_OrdenLinea UNIQUE (OrdenKey, NumeroLinea)
);


GO
/* Guarda la cantidad disponible de cada producto en cada sucursal. */
CREATE TABLE dbo.FactInventario (
  InventarioKey BIGINT IDENTITY (1, 1) NOT NULL PRIMARY KEY,
  SucursalKey   INT    NOT NULL FOREIGN KEY REFERENCES dbo.DimSucursal (SucursalKey),
  ProductoKey   INT    NOT NULL FOREIGN KEY REFERENCES dbo.DimProducto (ProductoKey),
  FechaKey      INT    NOT NULL FOREIGN KEY REFERENCES dbo.DimFecha (FechaKey),
  Cantidad      INT    NOT NULL,
  -- Evita repetir el mismo producto en una sucursal y fecha.
  CONSTRAINT UQ_FactInventario UNIQUE (SucursalKey, ProductoKey, FechaKey)
);


GO
PRINT 'Tablas de hechos creadas correctamente.';