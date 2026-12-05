<div align="center">

# Proyecto 3 – Bases de Datos II

**Diseño e implementación de una solución de Inteligencia de Negocios sobre BikeStores**

Instituto Tecnológico de Costa Rica · 2026

</div>

---

## Datos del proyecto

| Dato | Detalle |
|:---|:---|
| Curso | Bases de Datos II |
| Profesor | Cristian Paz Campos Agüero |
| Fecha de entrega | 6 de diciembre de 2026 |
| Repositorio | <https://github.com/Alice-Arias/Proyecto3-Inteligencia-De-Negocios-BikeStores> |

### Integrantes

| Nombre | Carné |
|:---|:---|
| Alice Arias Salazar | 20231904639 |
| Heldyis Agüero Espinoza | 2023296812 |

---

## Descripción general

Solución de **Inteligencia de Negocios** para la cadena de tiendas de bicicletas **BikeStores**, construida completamente con herramientas **Microsoft**. Toma los datos de ventas e inventario de la base original, los organiza en un **Almacén de Datos** (Data Warehouse) y los presenta en **dashboards** para apoyar la toma de decisiones.

| Componente | Tecnología | Función |
|:---|:---|:---|
| Base de origen | SQL Server (`BikeStores`) | Registra las ventas, clientes, productos e inventario. |
| Data Warehouse | SQL Server (`BikeStoresDW`) | Almacena los datos en un modelo estrella para su análisis. |
| ETL | SQL Server Integration Services (SSIS) | Extrae, transforma y carga los datos en el Data Warehouse. |
| Orquestador | SQL Server Agent | Ejecuta el ETL y procesa el cubo automáticamente cada día. |
| Cubo | SQL Server Analysis Services (SSAS) | Almacena los totales precalculados para consultas rápidas. |
| Dashboards | Power BI Desktop | Presenta las ventas y el inventario con gráficos y filtros. |

### Flujo de los datos

```text
BikeStores  ->  ETL (SSIS)  ->  BikeStoresDW  ->  Cubo (SSAS)  ->  Dashboards (Power BI)
                    ^                                  ^
                    +------ Job de SQL Server Agent ---+
                            (diariamente, 2:00 a. m.)
```

Los dashboards consultan el **Data Warehouse (`BikeStoresDW`)**, no la base de origen.

---

## Objetivos alcanzados

- Diseño de un Data Warehouse con **modelo estrella**: seis dimensiones y dos tablas de hechos.
- Dos dimensiones **SCD Tipo 2** (`DimCliente` y `DimEmpleado`) y el resto **SCD Tipo 1**.
- Dimensión de tiempo `DimFecha` con unidad mínima de **día**.
- Nombres de clientes y empleados en formato **"nombre apellidos"**.
- Medidas de **cantidad vendida, total vendido, total de descuentos y cantidad de facturas**.
- Fechas de **orden, requerida y envío** en cada venta.
- ETL con **ocho paquetes SSIS** publicados en el catálogo **SSISDB** del servidor.
- **Orquestador** que ejecuta el ETL y procesa el cubo todos los días a las 2:00 a. m.
- **Cubo multidimensional** en Analysis Services con medidas de ventas, inventario y facturas.
- **Dashboard de Ventas** con filtros por cliente, marca y rango de fechas.
- **Dashboard de Inventario** con filtros por sucursal y categoría.

## Objetivos no alcanzados

Ninguno. Se cumplieron todos los requerimientos del enunciado.

---

## Índice

1. [Requisitos previos](#1-requisitos-previos)
2. [Estructura del repositorio](#2-estructura-del-repositorio)
3. [Instalación y ejecución](#3-instalación-y-ejecución)
4. [Modelo del Data Warehouse](#4-modelo-del-data-warehouse)
5. [Proceso ETL](#5-proceso-etl)
6. [Orquestador](#6-orquestador)
7. [Cubo de Analysis Services](#7-cubo-de-analysis-services)
8. [Dashboards](#8-dashboards)
9. [Actualización de los datos](#9-actualización-de-los-datos)
10. [Glosario](#10-glosario)
11. [Problemas comunes](#11-problemas-comunes)

---

## 1. Requisitos previos

| Requisito | Detalle |
|:---|:---|
| SQL Server 2022 Developer | Con Motor de base de datos, Analysis Services (modo multidimensional) e Integration Services. |
| SQL Server Agent | Debe estar en ejecución. No está disponible en la edición Express. |
| SQL Server Management Studio | Para ejecutar los scripts y administrar el servidor. |
| Visual Studio 2022 | Con las extensiones *SQL Server Integration Services Projects 2022* y *Microsoft Analysis Services Projects 2022*. |
| Power BI Desktop | Disponible de forma gratuita en Microsoft Store. |

## 2. Estructura del repositorio

| Carpeta | Contenido |
|:---|:---|
| `Base_De_Datos_Origen_BikeStores` | Scripts para crear, cargar y borrar la base de origen. |
| `Almacen_De_Datos_DataWarehouse` | Scripts para crear el Data Warehouse y llenar `DimFecha`. |
| `ETL_Transformaciones_SSIS` | Proyecto SSIS `ETL_BikeStores` con los paquetes del ETL. |
| `Orquestador_Job_SQL_Server_Agent` | Script del job `Job_ETL_BikeStores`. |
| `Cubo_Analysis_Services_SSAS` | Proyecto `Cubo_BikeStores` y script de permisos. |
| `Dashboards_Power_BI` | Dashboards de ventas e inventario en formato `.pbip`. |
| `Documentacion` | Diagrama del Data Warehouse. |

## 3. Instalación y ejecución

Los pasos deben seguirse en orden.

### 3.1 Base de origen

1. En SSMS, crear la base de datos `BikeStores`.
2. Ejecutar `Crear_Tablas_BikeStores.sql`.
3. Ejecutar `Cargar_Datos_BikeStores.sql`.

### 3.2 Data Warehouse

| Orden | Script | Resultado |
|:---:|:---|:---|
| 1 | `Crear_Base_De_Datos_DW.sql` | Crea la base `BikeStoresDW`. |
| 2 | `Crear_Tablas_Dimensiones.sql` | Crea las seis dimensiones. |
| 3 | `Crear_Tablas_Hechos.sql` | Crea `FactVentas` y `FactInventario`. |
| 4 | `Llenar_Dimension_Fecha.sql` | Llena `DimFecha` con un registro por día de 2016 a 2030. |

> **Nota:** el paso 4 es obligatorio. Si `DimFecha` está vacía, la carga de ventas falla.

### 3.3 ETL

1. Abrir `ETL_BikeStores.sln` en Visual Studio 2022.
2. Si el servidor tiene otro nombre, actualizar las conexiones `BikeStores` y `BikeStoresDW` con el proveedor *Microsoft OLE DB Driver for SQL Server*.
3. En SSMS, crear el catálogo: **Integration Services Catalogs → Create Catalog**.
4. Publicar el proyecto: **clic derecho → Implementar** en `/SSISDB/BikeStores/ETL_BikeStores`.

### 3.4 Cubo

1. Ejecutar `Dar_Permiso_SSAS.sql` en SSMS.
2. Abrir `Cubo_BikeStores.sln` en Visual Studio 2022.
3. Configurar el servidor de destino en **Propiedades → Implementación**.
4. Publicar el cubo: **clic derecho → Implementar**.

### 3.5 Orquestador

1. En Analysis Services, agregar `NT SERVICE\SQLSERVERAGENT` como administrador (**Properties → Security**).
2. Ejecutar `Crear_Job_ETL_BikeStores.sql` en SSMS.
3. Verificar que SQL Server Agent esté en ejecución.

### 3.6 Dashboards

1. Abrir `Dashboards_BikeStores.pbip` con Power BI Desktop.
2. Si el servidor tiene otro nombre: **Transformar datos → Configuración de origen de datos → Cambiar origen**.
3. Presionar **Actualizar**.

---

## 4. Modelo del Data Warehouse

El almacén `BikeStoresDW` sigue un **modelo estrella**.

| Tabla | Tipo | Origen | Registros |
|:---|:---|:---|---:|
| `DimSucursal` | Dimensión SCD Tipo 1 | `sales.stores` | 3 |
| `DimProducto` | Dimensión SCD Tipo 1 | `products`, `brands`, `categories` | 321 |
| `DimOrden` | Dimensión SCD Tipo 1 | `sales.orders` | 1 615 |
| `DimCliente` | Dimensión SCD Tipo 2 | `sales.customers` | 1 445 |
| `DimEmpleado` | Dimensión SCD Tipo 2 | `sales.staffs`, `sales.stores` | 10 |
| `DimFecha` | Dimensión de tiempo | Generada por script | 5 480 |
| `FactVentas` | Hechos de ventas | `order_items`, `orders` | 4 722 |
| `FactInventario` | Hechos de inventario | `production.stocks` | 939 |

El inventario se modeló como tabla de hechos porque contiene cantidades que se suman y se analizan por producto, sucursal y fecha.

### Historial en las dimensiones SCD Tipo 2

| Columna | Descripción |
|:---|:---|
| `FechaInicio` | Inicio de la vigencia de la versión del registro. |
| `FechaFin` | Fin de la vigencia. `NULL` indica que la versión está vigente. |
| `EsActual` | `1` para la versión vigente y `0` para las versiones históricas. |

Prueba realizada al cambiar la ciudad del cliente 1 y volver a ejecutar el ETL:

| Ciudad | FechaFin | EsActual |
|:---|:---|:---:|
| Orchard Park | 2026-11-29 20:59 | 0 |
| San Jose | `NULL` | 1 |

### Medidas de ventas

| Medida | Cálculo | Resultado |
|:---|:---|---:|
| Cantidad vendida | `SUM(Cantidad)` | 7 078 |
| Total vendido | `Cantidad × PrecioUnitario × (1 − Descuento)` | $7 689 109,71 |
| Total de descuentos | `Cantidad × PrecioUnitario × Descuento` | $889 835,84 |
| Cantidad de facturas | `COUNT(DISTINCT OrdenKey)` | 1 615 |

`DimFecha` utiliza la llave `FechaKey` con formato `AAAAMMDD`. El valor `0` representa una fecha inexistente, como el envío de una orden pendiente.

## 5. Proceso ETL

| Paquete | Función | Transformación principal |
|:---|:---|:---|
| `Cargar_DimSucursal` | Carga las sucursales | SCD Tipo 1 |
| `Cargar_DimProducto` | Carga los productos | Integra producto, marca y categoría |
| `Cargar_DimOrden` | Carga las órdenes | Traduce el código de estado a texto |
| `Cargar_DimCliente` | Carga los clientes | Nombre completo y SCD Tipo 2 |
| `Cargar_DimEmpleado` | Carga los empleados | Nombre completo, sucursal, gerente y SCD Tipo 2 |
| `Cargar_FactVentas` | Carga las ventas | Cálculo de montos y búsqueda de llaves |
| `Cargar_FactInventario` | Carga el inventario | Registro diario de existencias |
| `Paquete_Principal` | Ejecuta el proceso completo | Dimensiones primero y hechos después |

El ETL puede ejecutarse varias veces sin duplicar datos: las dimensiones solo agregan o actualizan registros, `FactVentas` se recarga por completo y `FactInventario` reemplaza únicamente el registro del día.

## 6. Orquestador

El job `Job_ETL_BikeStores` se ejecuta **todos los días a las 2:00 a. m.**

| Paso | Nombre | Función |
|:---:|:---|:---|
| 1 | Ejecutar Paquete Principal | Ejecuta el ETL y actualiza `BikeStoresDW`. |
| 2 | Procesar Cubo | Procesa el cubo con los datos actualizados. |

Para ejecutarlo manualmente: **SQL Server Agent → Jobs → Job_ETL_BikeStores → Start Job at Step**. El resultado se consulta en **View History**.

## 7. Cubo de Analysis Services

| Elemento | Detalle |
|:---|:---|
| Base de datos | `Cubo_BikeStores` |
| Cubo | `Cubo_Ventas_BikeStores` |
| Grupo de medidas Fact Ventas | Cantidad, Monto Bruto, Monto Descuento, Total Venta |
| Grupo de medidas Facturas | Cantidad Facturas (recuento distinto de órdenes) |
| Grupo de medidas Fact Inventario | Cantidad |
| Dimensiones | Cliente, Empleado, Producto, Sucursal, Orden y Fecha |

Las fechas de orden, requerida y envío utilizan la misma dimensión `DimFecha` como dimensiones de rol.

## 8. Dashboards

### Dashboard de Ventas

| Elemento | Contenido |
|:---|:---|
| Totales generales | Total vendido, cantidad vendida, cantidad de facturas y total de descuentos |
| Gráficos | Top 10 productos, top 10 clientes, ventas por categoría, por sucursal, por empleado y en el tiempo |
| Filtros | Cliente, marca y rango de fechas |

### Dashboard de Inventario

| Elemento | Contenido |
|:---|:---|
| Total general | Inventario actual |
| Gráficos | Inventario por categoría, marca y sucursal, y matriz de detalle |
| Filtros | Sucursal y categoría |

## 9. Actualización de los datos

1. Las ventas nuevas se registran en `BikeStores`.
2. A las 2:00 a. m. el job ejecuta el ETL y actualiza `BikeStoresDW`.
3. En el mismo job se procesa el cubo.
4. En Power BI Desktop, el botón **Actualizar** carga los datos nuevos en los dashboards.

## 10. Glosario

| Término | Definición |
|:---|:---|
| Data Warehouse | Base de datos diseñada para el análisis de información histórica. |
| Modelo estrella | Diseño con tablas de hechos en el centro y dimensiones a su alrededor. |
| Dimensión | Tabla que describe el contexto de los hechos: quién, qué, dónde y cuándo. |
| Tabla de hechos | Tabla que contiene las medidas numéricas del negocio. |
| SCD Tipo 1 | Ante un cambio, el valor anterior se reemplaza sin guardar historial. |
| SCD Tipo 2 | Ante un cambio, se crea una nueva versión y la anterior se conserva como historial. |
| ETL | Proceso de extracción, transformación y carga de datos. |
| Lookup | Búsqueda que traduce el identificador de origen a la llave del Data Warehouse. |
| Orquestador | Proceso que ejecuta tareas automáticamente según un horario. |
| Cubo | Estructura multidimensional con totales precalculados. |
| Dimensión de rol | Dimensión utilizada varias veces con distinto significado. |

## 11. Problemas comunes

| Problema | Solución |
|:---|:---|
| El proveedor `SQLNCLI11` no está registrado | Usar el proveedor *Microsoft OLE DB Driver for SQL Server*. |
| La carga de ventas falla con el error `0x80040E2F` | `DimFecha` está vacía. Ejecutar `Llenar_Dimension_Fecha.sql`. |
| Error *cannot convert between unicode and non-unicode* | Convertir el nombre completo con `(DT_STR,512,1252)`. |
| No aparece SQL Server Agent | Se está usando la edición Express. Instalar la edición Developer. |
| No es posible conectarse a Analysis Services | Verificar que el servicio esté instalado y en ejecución. |
| Falla el paso *Procesar Cubo* | Agregar `NT SERVICE\SQLSERVERAGENT` como administrador de Analysis Services. |
| Power BI no muestra datos | Cambiar el servidor en la configuración del origen de datos y actualizar. |
| Aviso de compatibilidad con cifrado en Power BI | Es esperado en un servidor local. Presionar **Aceptar**. |

---

<div align="center">

Alice Arias Salazar · Heldyis Agüero Espinoza

Bases de Datos II · Instituto Tecnológico de Costa Rica · 2026

</div>
