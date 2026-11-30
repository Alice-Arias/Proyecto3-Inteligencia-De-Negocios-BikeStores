/*
Descripcion: Crea las seis tablas que guardan la informacion organizada del almacen de datos.
Objetivo: Preparar las tablas que se usaran para consultar y analizar las ventas.
Entrada: Base de datos BikeStoresDW creada anteriormente.
Salida: Seis tablas de dimensiones listas para recibir informacion.
Restricciones: Debe ejecutarse despues de Crear_Base_De_Datos_DW.sql y borra las tablas existentes junto con sus datos.
*/
USE BikeStoresDW;


GO
/* Borra las tablas anteriores para crearlas nuevamente. */
DROP TABLE IF EXISTS dbo.FactVentas;

DROP TABLE IF EXISTS dbo.FactInventario;

DROP TABLE IF EXISTS dbo.DimCliente;

DROP TABLE IF EXISTS dbo.DimEmpleado;

DROP TABLE IF EXISTS dbo.DimProducto;

DROP TABLE IF EXISTS dbo.DimSucursal;

DROP TABLE IF EXISTS dbo.DimOrden;

DROP TABLE IF EXISTS dbo.DimFecha;


GO
/* Guarda las fechas y sus datos para analizar las ventas por tiempo. */
CREATE TABLE dbo.DimFecha (
    FechaKey        INT          NOT NULL PRIMARY KEY,
    Fecha           DATE         NOT NULL,
    Anio            INT          NOT NULL,
    Trimestre       INT          NOT NULL,
    NombreTrimestre VARCHAR (20) NOT NULL,
    NumeroMes       INT          NOT NULL,
    NombreMes       VARCHAR (20) NOT NULL,
    AnioMes         VARCHAR (7)  NOT NULL, -- ejemplo: 2017-03
    Dia             INT          NOT NULL,
    NumeroDiaSemana INT          NOT NULL, -- 1 = lunes y 7 = domingo
    NombreDia       VARCHAR (20) NOT NULL,
    EsFinDeSemana   BIT          NOT NULL
);


GO
/* Guarda los datos de los clientes y permite conservar sus cambios anteriores. */
CREATE TABLE dbo.DimCliente (
    ClienteKey     INT           IDENTITY (1, 1) NOT NULL PRIMARY KEY, -- llave del DW
    ClienteId      INT           NOT NULL, -- id original en BikeStores
    NombreCompleto VARCHAR (512) NOT NULL,
    Telefono       VARCHAR (25)  NULL,
    Correo         VARCHAR (255) NOT NULL,
    Calle          VARCHAR (255) NULL,
    Ciudad         VARCHAR (50)  NULL,
    Estado         VARCHAR (25)  NULL,
    CodigoPostal   VARCHAR (5)   NULL,
    -- Datos que permiten guardar el historial del cliente.
    FechaInicio    DATETIME      NOT NULL,
    FechaFin       DATETIME      NULL,
    EsActual       BIT           DEFAULT 1 NOT NULL
);


GO
/* Guarda los datos de los empleados y permite conservar sus cambios anteriores. */
CREATE TABLE dbo.DimEmpleado (
    EmpleadoKey    INT           IDENTITY (1, 1) NOT NULL PRIMARY KEY,
    EmpleadoId     INT           NOT NULL, -- id original en BikeStores
    NombreCompleto VARCHAR (512) NOT NULL,
    Correo         VARCHAR (255) NOT NULL,
    Telefono       VARCHAR (25)  NULL,
    Activo         BIT           NOT NULL, -- 1  trabaja, 0  ya no trabaja
    SucursalId     INT           NOT NULL,
    NombreSucursal VARCHAR (255) NOT NULL,
    GerenteId      INT           NULL,
    NombreGerente  VARCHAR (512) NULL,
    -- Datos que permiten guardar el historial del empleado.
    FechaInicio    DATE          NOT NULL,
    FechaFin       DATE          NULL,
    EsActual       BIT           DEFAULT 1 NOT NULL
);


GO
/* Guarda los productos junto con sus marcas y categorias y actualiza los datos anteriores. */
CREATE TABLE dbo.DimProducto (
    ProductoKey     INT             IDENTITY (1, 1) NOT NULL PRIMARY KEY,
    ProductoId      INT             NOT NULL UNIQUE, -- id original en BikeStores
    NombreProducto  VARCHAR (255)   NOT NULL,
    MarcaId         INT             NOT NULL,
    NombreMarca     VARCHAR (255)   NOT NULL,
    CategoriaId     INT             NOT NULL,
    NombreCategoria VARCHAR (255)   NOT NULL,
    AnioModelo      SMALLINT        NOT NULL,
    PrecioLista     DECIMAL (10, 2) NOT NULL
);


GO
/* Guarda los datos de las sucursales de la tienda. */
CREATE TABLE dbo.DimSucursal (
    SucursalKey    INT           IDENTITY (1, 1) NOT NULL PRIMARY KEY,
    SucursalId     INT           NOT NULL UNIQUE, -- id original en BikeStores
    NombreSucursal VARCHAR (255) NOT NULL,
    Telefono       VARCHAR (25)  NULL,
    Correo         VARCHAR (255) NULL,
    Calle          VARCHAR (255) NULL,
    Ciudad         VARCHAR (255) NULL,
    Estado         VARCHAR (10)  NULL,
    CodigoPostal   VARCHAR (5)   NULL
);


GO
/* Guarda las ordenes y el nombre de su estado. */
CREATE TABLE dbo.DimOrden (
    OrdenKey     INT          IDENTITY (1, 1) NOT NULL PRIMARY KEY,
    OrdenId      INT          NOT NULL UNIQUE, -- numero de orden o factura original
    CodigoEstado TINYINT      NOT NULL,
    NombreEstado VARCHAR (20) NOT NULL
);


GO
PRINT 'Tablas de dimensiones creadas correctamente.';