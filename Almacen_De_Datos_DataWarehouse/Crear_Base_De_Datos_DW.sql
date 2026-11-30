/*
Descripcion: Crea la base de datos BikeStoresDW si no existe.
Objetivo: Preparar la base de datos donde se guardara la informacion.
Entrada: No necesita datos de entrada.
Salida: Base de datos BikeStoresDW creada o confirmacion de que ya existe.
Restricciones: Debe ejecutarse primero antes de los demas archivos.
*/
USE master;


GO
IF DB_ID('BikeStoresDW') IS NULL
    BEGIN
        CREATE DATABASE BikeStoresDW;
        PRINT 'Base de datos BikeStoresDW creada.';
    END
ELSE
    PRINT 'La base de datos BikeStoresDW ya existe.';