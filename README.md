<div align="center">
# Proyecto 3 – Bases de Datos 2

### Solución de Inteligencia de Negocios sobre **BikeStores**

[SQL Server](https://img.shields.io/badge/SQL%20Server-CC2927?style=for-the-badge&logo=microsoftsqlserver&logoColor=white)
[SSIS](https://img.shields.io/badge/SSIS-ETL-CC2927?style=for-the-badge&logo=microsoftsqlserver&logoColor=white)
[SSAS](https://img.shields.io/badge/SSAS-Cubo-CC2927?style=for-the-badge&logo=microsoftsqlserver&logoColor=white)
[Visual Studio](https://img.shields.io/badge/Visual%20Studio-5C2D91?style=for-the-badge&logo=visualstudio&logoColor=white)
[Power BI](https://img.shields.io/badge/Power%20BI-F2C811?style=for-the-badge&logo=powerbi&logoColor=black)

</div>
## Datos del proyecto


## Datos del proyecto

## Datos del proyecto

|            Dato            |           Detalle           |
| :------------------------: | :-------------------------: |
|     **Profesor**     | Cristian Paz Campos Agüero |
| **Fecha de entrega** |   6 de diciembre de 2026   |

### Integrantes

|          Nombre          |   Carné   |
| :----------------------: | :---------: |
|   Alice Arias Salazar   | 20231904639 |
| Heldyis Agüero Espinoza | 2023296812 |

---

## Descripción general

Solución de **Inteligencia de Negocios** para la cadena de tiendas de bicicletas  **BikeStores** , construida completamente con herramientas  **Microsoft** . Toma los datos de ventas e inventario de la base original, los ordena en un **Almacén de Datos** (Data Warehouse) y los muestra en **dashboards** para la toma de decisiones.

La solución tiene cinco partes que trabajan juntas:

|          Parte          |        Tecnología        |                           Para qué sirve                           |
| :----------------------: | :-----------------------: | :------------------------------------------------------------------: |
| **Base de origen** |  SQL Server (BikeStores)  | Guarda las ventas, clientes, productos e inventario del día a día. |
| **Data Warehouse** | SQL Server (BikeStoresDW) |  Guarda los datos ordenados en un modelo estrella para analizarlos.  |
|      **ETL**      |   SSIS (Visual Studio)   | Extrae los datos de BikeStores, los transforma y los carga en el DW. |
|  **Orquestador**  |     SQL Server Agent     |  Ejecuta el ETL y procesa el cubo automáticamente todos los días.  |
|      **Cubo**      |   SSAS multidimensional   |      Guarda los totales ya calculados para consultas rápidas.      |
|   **Dashboards**   |     Power BI Desktop     |     Muestra las ventas y el inventario con gráficos y filtros.     |

```text
 BikeStores  ->  ETL (SSIS)  ->  BikeStoresDW  ->  Cubo (SSAS)  ->  Dashboards (Power BI)
 (origen)        transforma       (almacén)         resúmenes
                     ^                                  ^
                     +------ Job de SQL Server Agent ---+
                             (todos los días, 2:00 a. m.)
```

> [!IMPORTANT]
> Los dashboards leen los datos del  **Data Warehouse (BikeStoresDW)** , no de la base original BikeStores.

---

## Objetivos alcanzados

* Diseño de un Data Warehouse con  **modelo estrella** : 6 dimensiones y 2 tablas de hechos.
* Implementación de **2 dimensiones SCD Tipo 2** (`DimCliente` y `DimEmpleado`) y el resto  **SCD Tipo 1** .
* Dimensión de tiempo `DimFecha` con unidad mínima de  **día** .
* Nombres de clientes y empleados en formato **"nombre apellidos"** (ej. "Debra Burks").
* Medidas de ventas:  **cantidad vendida, total vendido, total de descuentos y cantidad de facturas** .
* Fechas de **orden, requerida y envío** en cada venta.
* ETL con  **8 paquetes SSIS** : transformaciones, búsquedas de llaves (Lookup) y cálculo de montos.
* Publicación del ETL en el catálogo **SSISDB** del servidor.
* **Orquestador** con SQL Server Agent: ejecuta el ETL y procesa el cubo todos los días a las 2:00 a. m.
* **Cubo multidimensional** en Analysis Services con medidas de ventas, inventario y facturas.
* **Dashboard de Ventas** con totales generales, gráficos y filtros por cliente, marca y rango de fechas.
* **Dashboard de Inventario** con totales por categoría, marca y sucursal, y filtros por sucursal y categoría.
* Prueba del historial **SCD Tipo 2** (cambio de ciudad de un cliente).
* Trabajo en equipo con **ramas y Pull Requests** en GitHub.

# Manual de Usuario

## Índice

1. [Requisitos previos](https://claude.ai/chat/79c7e031-a44c-4b0c-8143-a720b035528f#1-requisitos-previos)
2. [Estructura del proyecto](https://claude.ai/chat/79c7e031-a44c-4b0c-8143-a720b035528f#2-estructura-del-proyecto)
3. [Descargar el proyecto desde GitHub](https://claude.ai/chat/79c7e031-a44c-4b0c-8143-a720b035528f#3-descargar-el-proyecto-desde-github)
4. [Crear la base de origen BikeStores](https://claude.ai/chat/79c7e031-a44c-4b0c-8143-a720b035528f#4-crear-la-base-de-origen-bikestores)
5. [Crear el Data Warehouse](https://claude.ai/chat/79c7e031-a44c-4b0c-8143-a720b035528f#5-crear-el-data-warehouse)
6. [Publicar el ETL](https://claude.ai/chat/79c7e031-a44c-4b0c-8143-a720b035528f#6-publicar-el-etl)
7. [Implementar el cubo](https://claude.ai/chat/79c7e031-a44c-4b0c-8143-a720b035528f#7-implementar-el-cubo)
8. [Crear el orquestador](https://claude.ai/chat/79c7e031-a44c-4b0c-8143-a720b035528f#8-crear-el-orquestador)
9. [Abrir los dashboards](https://claude.ai/chat/79c7e031-a44c-4b0c-8143-a720b035528f#9-abrir-los-dashboards)
10. [Modelo del Data Warehouse](https://claude.ai/chat/79c7e031-a44c-4b0c-8143-a720b035528f#10-modelo-del-data-warehouse)
11. [Paquetes del ETL](https://claude.ai/chat/79c7e031-a44c-4b0c-8143-a720b035528f#11-paquetes-del-etl)
12. [Cubo de Analysis Services](https://claude.ai/chat/79c7e031-a44c-4b0c-8143-a720b035528f#12-cubo-de-analysis-services)
13. [Dashboards](https://claude.ai/chat/79c7e031-a44c-4b0c-8143-a720b035528f#13-dashboards)
14. [Cómo se actualizan los datos](https://claude.ai/chat/79c7e031-a44c-4b0c-8143-a720b035528f#14-c%C3%B3mo-se-actualizan-los-datos)
15. [Glosario](https://claude.ai/chat/79c7e031-a44c-4b0c-8143-a720b035528f#15-glosario)
16. [Problemas comunes](https://claude.ai/chat/79c7e031-a44c-4b0c-8143-a720b035528f#16-problemas-comunes)

---

## 1. Requisitos previos

|              Requisito              |                                                                  Detalle                                                                  |
| :---------------------------------: | :----------------------------------------------------------------------------------------------------------------------------------------: |
| **SQL Server 2022 Developer** | Con los componentes**Motor de base de datos** ,**Analysis Services**(modo multidimensional) e **Integration Services** . |
|     **SQL Server Agent**     |                            Encendido (viene con SQL Server Developer;**no**está en la versión Express).                            |
|           **SSMS**           |                                           SQL Server Management Studio, para correr los scripts.                                           |
|    **Visual Studio 2022**    |     Con las extensiones**SQL Server Integration Services Projects 2022**y **Microsoft Analysis Services Projects 2022** .     |
|     **Power BI Desktop**     |                                                       Gratis en la Microsoft Store.                                                       |
|      **Código fuente**      |                                                     Descargado o clonado desde GitHub.                                                     |

> [!NOTE]
> Al instalar SQL Server, en **Analysis Services Configuration** se debe elegir **Multidimensional Mode** y agregar el usuario actual como administrador.

## 2. Estructura del proyecto

|                    Carpeta                    |                                Contenido                                |
| :--------------------------------------------: | :----------------------------------------------------------------------: |
| **`Base_De_Datos_Origen_BikeStores`** |     Scripts para crear, cargar y borrar la base original BikeStores.     |
|  **`Almacen_De_Datos_DataWarehouse`**  | Scripts para crear el Data Warehouse BikeStoresDW y llenar `DimFecha`. |
|    **`ETL_Transformaciones_SSIS`**    |       Proyecto SSIS `ETL_BikeStores`con los 8 paquetes del ETL.       |
| **`Orquestador_Job_SQL_Server_Agent`** |                  Script del job `Job_ETL_BikeStores`.                  |
|   **`Cubo_Analysis_Services_SSAS`**   | Proyecto `Cubo_BikeStores`y script de permisos para Analysis Services. |
|       **`Dashboards_Power_BI`**       |         Dashboards de ventas e inventario en formato `.pbip`.         |
|          **`Documentacion`**          |           Diagrama del Data Warehouse y capturas de evidencia.           |

## 3. Descargar el proyecto desde GitHub

1. Abra el enlace del repositorio en su navegador:
   **[https://github.com/Alice-Arias/Proyecto3-Inteligencia-De-Negocios-BikeStores](https://github.com/Alice-Arias/Proyecto3-Inteligencia-De-Negocios-BikeStores)**
2. Haga clic en el botón verde **`<> Code`** →  **`Download ZIP`** .
3. Extraiga el ZIP: clic derecho → **Extraer todo…** →  **Extraer** .
4. Entre a la carpeta: debe ver las 7 carpetas de la sección anterior.

> [!WARNING]
> No ejecute el proyecto desde dentro del ZIP. Siempre extráigalo primero.

## 4. Crear la base de origen BikeStores

1. Abra **SSMS** y conéctese a su servidor.
2. Clic derecho a **Databases** → **New Database...** → nombre: `BikeStores` →  **OK** .
3. Ejecute los scripts de **`Base_De_Datos_Origen_BikeStores`** en este orden:

| Orden |              Script              |                         Qué hace                         |
| :---: | :------------------------------: | :--------------------------------------------------------: |
|   1   | `Crear_Tablas_BikeStores.sql` | Crea los esquemas `sales`y `production`y sus 9 tablas. |
|   2   | `Cargar_Datos_BikeStores.sql` |         Llena las tablas con los datos de ejemplo.         |
|  —  | `Borrar_Tablas_BikeStores.sql` |      Borra todo (solo si se quiere empezar de cero).      |

> [!TIP]
> Antes de ejecutar, revise que en la lista desplegable de arriba diga **BikeStores** y no `master`.

## 5. Crear el Data Warehouse

Ejecute los scripts de **`Almacen_De_Datos_DataWarehouse`**  **en este orden** :

| Orden |              Script              |                      Qué crea                      |
| :---: | :------------------------------: | :--------------------------------------------------: |
|   1   |  `Crear_Base_De_Datos_DW.sql`  |          La base de datos `BikeStoresDW`.          |
|   2   | `Crear_Tablas_Dimensiones.sql` |             Las 6 tablas de dimensiones.             |
|   3   |   `Crear_Tablas_Hechos.sql`   |         `FactVentas`y `FactInventario`.         |
|   4   |  `Llenar_Dimension_Fecha.sql`  | Un registro por día de 2016 a 2030 en `DimFecha`. |

> [!IMPORTANT]
> El paso 4 es obligatorio: si `DimFecha` está vacía, el ETL de ventas falla porque las fechas no existen.

## 6. Publicar el ETL

1. Abra `ETL_Transformaciones_SSIS/ETL_BikeStores/ETL_BikeStores.sln` en  **Visual Studio 2022** .
2. Si el nombre del servidor es distinto, cambie las conexiones `BikeStores` y `BikeStoresDW` en  **Administradores de conexiones** . Use el proveedor  **Microsoft OLE DB Driver for SQL Server** .
3. En SSMS cree el catálogo: **Integration Services Catalogs** → clic derecho → **Create Catalog...** → marque **Enable CLR Integration** y ponga una contraseña.
4. En Visual Studio: clic derecho al proyecto `ETL_BikeStores` → **Implementar** → destino: `/SSISDB/BikeStores/ETL_BikeStores`.

Para probarlo sin el job: clic derecho a `Paquete_Principal.dtsx` →  **Ejecutar paquete** .

## 7. Implementar el cubo

1. En SSMS, ejecute `Cubo_Analysis_Services_SSAS/Dar_Permiso_SSAS.sql`. Le da permiso de lectura sobre el DW al usuario de Analysis Services.
2. Abra `Cubo_Analysis_Services_SSAS/Cubo_BikeStores/Cubo_BikeStores.sln` en Visual Studio.
3. Clic derecho al proyecto → **Propiedades** → **Implementación** → servidor y base `Cubo_BikeStores`.
4. Clic derecho al proyecto →  **Implementar** .

## 8. Crear el orquestador

1. Para que el job pueda procesar el cubo, en SSMS conéctese a **Analysis Services** → clic derecho al servidor → **Properties** → **Security** → **Add...** → `NT SERVICE\SQLSERVERAGENT` →  **OK** .
2. Ejecute `Orquestador_Job_SQL_Server_Agent/Crear_Job_ETL_BikeStores.sql`.
3. Revise que **SQL Server Agent** esté encendido (flecha verde).

El job `Job_ETL_BikeStores` tiene dos pasos:

| Paso |                Nombre                |                   Qué hace                   |
| :--: | :----------------------------------: | :--------------------------------------------: |
|  1  | **Ejecutar Paquete Principal** |     Corre el ETL y actualiza BikeStoresDW.     |
|  2  |       **Procesar Cubo**       | Procesa completo el cubo con los datos nuevos. |

Se ejecuta **todos los días a las 2:00 a. m.** Para probarlo: clic derecho al job → **Start Job at Step...** →  **Start** . El resultado se ve en  **View History** .

## 9. Abrir los dashboards

1. Abra `Dashboards_Power_BI/Dashboards_BikeStores.pbip` con  **Power BI Desktop** .
2. Si su servidor tiene otro nombre: **Inicio** → **Transformar datos** → **Configuración de origen de datos** → **Cambiar origen...** → escriba su servidor →  **Aceptar** .
3. Si aparece el aviso de cifrado, presione  **Aceptar** .
4. Presione  **Actualizar** .

---

## 10. Modelo del Data Warehouse

Modelo  **estrella** : las tablas de hechos en el centro y las dimensiones alrededor.

|       Tabla       |              Tipo              |          Origen en BikeStores          | Filas |
| :----------------: | :----------------------------: | :------------------------------------: | :---: |
|  `DimSucursal`  |     Dimensión SCD Tipo 1     |            `sales.stores`            |   3   |
|  `DimProducto`  |     Dimensión SCD Tipo 1     | `products`+`brands`+`categories` |  321  |
|    `DimOrden`    |     Dimensión SCD Tipo 1     |            `sales.orders`            | 1 615 |
|   `DimCliente`   | Dimensión**SCD Tipo 2** |          `sales.customers`          | 1 445 |
|  `DimEmpleado`  | Dimensión**SCD Tipo 2** |   `sales.staffs`+`sales.stores`   |  10  |
|    `DimFecha`    |  Dimensión de tiempo (día)  |          Se genera con script          | 5 480 |
|   `FactVentas`   |        Hechos de ventas        |       `order_items`+`orders`       | 4 722 |
| `FactInventario` |      Hechos de inventario      |         `production.stocks`         |  939  |

> [!NOTE]
> El inventario se modeló como **tabla de hechos** (`FactInventario`), porque guarda cantidades que se suman. Se relaciona con las dimensiones de producto, sucursal y fecha.

### Columnas del historial (SCD Tipo 2)

|     Columna     |                        Significado                        |
| :-------------: | :--------------------------------------------------------: |
| `FechaInicio` |    Desde cuándo es válida esa versión del registro.    |
|  `FechaFin`  |     Hasta cuándo fue válida.`NULL`= sigue vigente.     |
|  `EsActual`  | `1`= versión vigente,`0`= versión vieja (historial). |

**Prueba realizada:** se cambió la ciudad de la clienta 1 (Debra Burks) y se volvió a correr el ETL:

|    Ciudad    |     FechaFin     |      EsActual      |
| :----------: | :--------------: | :-----------------: |
| Orchard Park | 2026-11-29 20:59 | 0 (versión vieja) |
|   San Jose   |       NULL       | 1 (versión actual) |

### Medidas de ventas

|             Medida             |                      Fórmula                      |   Resultado   |
| :----------------------------: | :------------------------------------------------: | :-----------: |
|   **Cantidad vendida**   |                 `SUM(Cantidad)`                 |     7 078     |
|    **Total vendido**    | `Cantidad × PrecioUnitario × (1 − Descuento)` | $7 689 109,71 |
| **Total de descuentos** |    `Cantidad × PrecioUnitario × Descuento`    |  $889 835,84  |
| **Cantidad de facturas** |            `COUNT(DISTINCT OrdenKey)`            |     1 615     |

`DimFecha` usa `FechaKey` con formato `AAAAMMDD` (ej. `20170315`). El valor `0` significa **"sin fecha"** y se usa para las órdenes que todavía no se han enviado.

## 11. Paquetes del ETL

|          Paquete          |       Qué hace       |              Transformación principal              |
| :-----------------------: | :-------------------: | :--------------------------------------------------: |
|  `Cargar_DimSucursal`  |   Carga las tiendas   |                      SCD Tipo 1                      |
|  `Cargar_DimProducto`  |  Carga los productos  |           Une producto, marca y categoría           |
|    `Cargar_DimOrden`    |  Carga las órdenes  |         Traduce el estado: 4 = "Completada"         |
|   `Cargar_DimCliente`   |  Carga los clientes  |        Nombre completo +**SCD Tipo 2**        |
|  `Cargar_DimEmpleado`  |  Carga los empleados  | Nombre completo, tienda y jefe +**SCD Tipo 2** |
|   `Cargar_FactVentas`   |   Carga las ventas   |      Calcula montos y busca las llaves (Lookup)      |
| `Cargar_FactInventario` |  Carga el inventario  |       Guarda una "foto" diaria del inventario       |
|   `Paquete_Principal`   | Ejecuta todo en orden |    Primero las dimensiones y después los hechos    |

> [!TIP]
> `Cargar_FactVentas` vacía la tabla antes de cargarla y `Cargar_FactInventario` borra solo la "foto" del día. Así el ETL se puede correr varias veces sin duplicar datos.

## 12. Cubo de Analysis Services

|            Elemento            |                       Detalle                       |
| :-----------------------------: | :--------------------------------------------------: |
|         **Cubo**         |              `Cubo_Ventas_BikeStores`              |
|   **Grupo Fact Ventas**   | Cantidad, Monto Bruto, Monto Descuento, Total Venta |
|    **Grupo Facturas**    |  Cantidad Facturas (recuento distinto de órdenes)  |
| **Grupo Fact Inventario** |                       Cantidad                       |
|      **Dimensiones**      | Cliente, Empleado, Producto, Sucursal, Orden y Fecha |

Las tres fechas de la venta (orden, requerida y envío) usan la misma `DimFecha`. A esto se le llama  **dimensión de rol** .

## 13. Dashboards

### Dashboard de Ventas

|          Elemento          |                                              Contenido                                              |
| :-------------------------: | :-------------------------------------------------------------------------------------------------: |
| **Totales generales** |             Total vendido, cantidad vendida, cantidad de facturas, total de descuentos             |
|     **Gráficos**     | Top 10 productos, top 10 clientes, ventas por categoría, por sucursal, por empleado y en el tiempo |
|      **Filtros**      |                           Cliente, marca y rango de fechas (inicio y fin)                           |

### Dashboard de Inventario

|        Elemento        |                                    Contenido                                    |
| :---------------------: | :-----------------------------------------------------------------------------: |
| **Total general** |                                Inventario actual                                |
|   **Gráficos**   | Inventario por categoría, por marca y por sucursal, más una matriz de detalle |
|    **Filtros**    |                              Sucursal y categoría                              |

## 14. Cómo se actualizan los datos

1. La tienda registra ventas nuevas en  **BikeStores** .
2. A las **2:00 a. m.** el job ejecuta el ETL y actualiza  **BikeStoresDW** .
3. En el mismo job se procesa el  **cubo** .
4. En **Power BI** se presiona **Actualizar** para ver los datos nuevos.

Las dimensiones SCD solo agregan lo nuevo o lo que cambió, así que  **no se duplican datos** .

## 15. Glosario

| Término                     | Significado                                                                                            |
| :--------------------------- | :----------------------------------------------------------------------------------------------------- |
| **Data Warehouse**     | Base de datos ordenada para analizar información, no para registrar el día a día.                   |
| **Modelo estrella**    | Diseño con una tabla de hechos en el centro y las dimensiones alrededor.                              |
| **Dimensión**         | Tabla que describe quién, qué, dónde y cuándo (cliente, producto, fecha...).                       |
| **Tabla de hechos**    | Tabla con los números que se suman (cantidad, montos).                                                |
| **SCD Tipo 1**         | Si un dato cambia, el viejo se reemplaza. No queda historial.                                          |
| **SCD Tipo 2**         | Si un dato cambia, se crea una fila nueva y la vieja queda como historial.                             |
| **ETL**                | Extraer, transformar y cargar los datos de una base a otra.                                            |
| **Lookup (Búsqueda)** | Traduce el id original (ej. cliente 1) a la llave del DW (`ClienteKey`).                             |
| **Orquestador**        | Job que ejecuta el ETL automáticamente en un horario.                                                 |
| **Cubo**               | Estructura que guarda los totales ya calculados para responder rápido.                                |
| **Dimensión de rol**  | Una misma dimensión usada varias veces con distinto significado (fecha de orden, requerida y envío). |

## 16. Problemas comunes

|                        Problema                        |                                               Posible solución                                               |
| :-----------------------------------------------------: | :-----------------------------------------------------------------------------------------------------------: |
|    `El proveedor 'SQLNCLI11' no está registrado`    |         En la conexión elija**Microsoft OLE DB Driver for SQL Server** , no el Native Client.         |
|     El ETL de ventas falla con error `0x80040E2F`     |                       `DimFecha`está vacía. Ejecute `Llenar_Dimension_Fecha.sql`.                       |
|   `cannot convert between unicode and non-unicode`   |           En la columna derivada use `(DT_STR,512,1252)`antes de la fórmula del nombre completo.           |
|               No aparece SQL Server Agent               |                 Se está usando SQL Server Express. Instale la versión**Developer** .                 |
|        No se puede conectar a Analysis Services        |             Analysis Services no está instalado o el servicio está detenido (`services.msc`).             |
|       El paso**Procesar Cubo**del job falla       |              Falta agregar `NT SERVICE\SQLSERVERAGENT`como administrador de Analysis Services.              |
|                Power BI no muestra datos                | El servidor es otro. Cámbielo en**Configuración de origen de datos**y presione **Actualizar** . |
| Aviso de**Compatibilidad con cifrado**en Power BI |                          Es normal en un servidor local. Presione**Aceptar** .                          |

---

<div align="center">
**Alice Arias Salazar** · **Heldyis Agüero Espinoza**

Bases de Datos 2 · 2026

</div>
