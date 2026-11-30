/*
Descripcion: Agrega las fechas desde el año 2016 hasta el año 2030.
Objetivo: Tener un calendario para relacionar las ventas y el inventario con sus fechas.
Entrada: Tabla DimFecha creada anteriormente.
Salida: Tabla DimFecha llena con los dias y sus datos correspondientes.
Restricciones: Debe ejecutarse despues de Crear_Tablas_Hechos.sql y reemplaza los datos anteriores de DimFecha.
*/
USE BikeStoresDW;


GO
SET DATEFIRST 1; -- La semana desde el lunes.

SET NOCOUNT ON;

DELETE dbo.DimFecha;

/* Agrega un registro especial para las ordenes que no tienen fecha de envio. */
INSERT  INTO dbo.DimFecha (
    FechaKey,
    Fecha,
    Anio,
    Trimestre,
    NombreTrimestre,
    NumeroMes,
    NombreMes,
    AnioMes,
    Dia,
    NumeroDiaSemana,
    NombreDia,
    EsFinDeSemana
)
VALUES                    (0, '1900-01-01', 1900, 0, 'Sin fecha', 0, 'Sin fecha', 'N/A', 0, 0, 'Sin fecha', 0);

DECLARE @Fecha AS DATE = '2016-01-01';

DECLARE @FechaFin AS DATE = '2030-12-31';

WHILE @Fecha <= @FechaFin
    BEGIN
        INSERT  INTO dbo.DimFecha (
            FechaKey,
            Fecha,
            Anio,
            Trimestre,
            NombreTrimestre,
            NumeroMes,
            NombreMes,
            AnioMes,
            Dia,
            NumeroDiaSemana,
            NombreDia,
            EsFinDeSemana
        )
        VALUES                    (CONVERT (INT, FORMAT(@Fecha, 'yyyyMMdd')), @Fecha, YEAR(@Fecha), DATEPART(QUARTER, @Fecha), 'Trimestre ' + CAST (DATEPART(QUARTER, @Fecha) AS VARCHAR (1)), MONTH(@Fecha), CASE MONTH(@Fecha) WHEN 1 THEN 'Enero' WHEN 2 THEN 'Febrero' WHEN 3 THEN 'Marzo' WHEN 4 THEN 'Abril' WHEN 5 THEN 'Mayo' WHEN 6 THEN 'Junio' WHEN 7 THEN 'Julio' WHEN 8 THEN 'Agosto' WHEN 9 THEN 'Septiembre' WHEN 10 THEN 'Octubre' WHEN 11 THEN 'Noviembre' ELSE 'Diciembre' END, FORMAT(@Fecha, 'yyyy-MM'), DAY(@Fecha), DATEPART(WEEKDAY, @Fecha), CASE DATEPART(WEEKDAY, @Fecha) WHEN 1 THEN 'Lunes' WHEN 2 THEN 'Martes' WHEN 3 THEN 'Miercoles' WHEN 4 THEN 'Jueves' WHEN 5 THEN 'Viernes' WHEN 6 THEN 'Sabado' ELSE 'Domingo' END, CASE WHEN DATEPART(WEEKDAY, @Fecha) IN (6, 7) THEN 1 ELSE 0 END);
        SET @Fecha = DATEADD(DAY, 1, @Fecha);
    END

DECLARE @Total AS INT = (SELECT COUNT(*)
                         FROM   dbo.DimFecha);

PRINT 'DimFecha llenada. Total de dias: ' + CAST (@Total AS VARCHAR (10));


GO
/* Muestra los primeros 10 dias guardados en la tabla. */
SELECT   TOP 10 *
FROM     dbo.DimFecha
ORDER BY FechaKey;