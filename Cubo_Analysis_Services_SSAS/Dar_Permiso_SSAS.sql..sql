/*
Descripcion: Da permiso de lectura sobre BikeStoresDW al usuario de Analysis Services.
Objetivo: Permitir que el cubo lea los datos del almacen al procesarse.
Entrada: Base de datos BikeStoresDW creada y servicio de Analysis Services instalado.
Salida: Usuario NT SERVICE\MSSQLServerOLAPService con permiso de solo lectura.
Restricciones: Debe ejecutarse antes de implementar o procesar el cubo.
*/
USE master;
GO

/* Crea el inicio de sesion del servicio de Analysis Services, si no existe. */
IF NOT EXISTS (SELECT 1 FROM sys.server_principals
               WHERE name = 'NT SERVICE\MSSQLServerOLAPService')
    CREATE LOGIN [NT SERVICE\MSSQLServerOLAPService] FROM WINDOWS;
GO

USE BikeStoresDW;
GO

/* Crea el usuario en el almacen de datos, si no existe. */
IF NOT EXISTS (SELECT 1 FROM sys.database_principals
               WHERE name = 'NT SERVICE\MSSQLServerOLAPService')
    CREATE USER [NT SERVICE\MSSQLServerOLAPService]
        FOR LOGIN [NT SERVICE\MSSQLServerOLAPService];
GO

/* Le da permiso de solo lectura sobre todas las tablas. */
ALTER ROLE db_datareader ADD MEMBER [NT SERVICE\MSSQLServerOLAPService];
GO
