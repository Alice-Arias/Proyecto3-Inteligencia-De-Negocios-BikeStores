/*
Descripcion: Elimina las tablas y las secciones de la base de datos BikeStores.
Objetivo: Dejar limpia la base de datos para crearla nuevamente.
Entrada: Base de datos donde se encuentra BikeStores.
Salida: Tablas y secciones eliminadas.
Restricciones: Se pierden los datos guardados en las tablas.
*/
-- Elimina las tablas si existen.
DROP TABLE IF EXISTS sales.order_items;

DROP TABLE IF EXISTS sales.orders;

DROP TABLE IF EXISTS production.stocks;

DROP TABLE IF EXISTS production.products;

DROP TABLE IF EXISTS production.categories;

DROP TABLE IF EXISTS production.brands;

DROP TABLE IF EXISTS sales.customers;

DROP TABLE IF EXISTS sales.staffs;

DROP TABLE IF EXISTS sales.stores;

-- Elimina las secciones si existen.
DROP SCHEMA IF EXISTS sales;

DROP SCHEMA IF EXISTS production;