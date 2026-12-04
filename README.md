<img width="263" height="76" alt="8" src="https://github.com/user-attachments/assets/dbe143e8-7b97-4334-8cc8-bd68d637eed2" />


# Gestion de Stock, Proveedores y Ordenes de Compra en SQL (3FN)

Este repositorio contiene el script **SQL (DDL y DML)** elaborado a partir del proceso de normalizacion (0FN, 1FN, 2FN y 3FN) aplicado a un sistema de inventario y compras que administra depositos, productos, existencias por ubicacion, proveedores, costos/condiciones de abastecimiento, ordenes de compra y detalle de pedidos.

## En Que Consiste el Trabajo

El trabajo consiste en transformar el modelo de datos desnormalizado en un esquema relacional en **Tercera Forma Normal (3FN)** e implementarlo en SQL para definir la estructura y manipular los registros del sistema:

- **Definicion de estructura (DDL):** Creacion de la base de datos `stock_compras_3fn` y de sus 7 tablas (`Depositos`, `Productos`, `Stock`, `Proveedores`, `Producto_Proveedor`, `Ordenes_de_Compra` y `Detalle_Orden_Compra`), estableciendo claves primarias simples y compuestas, claves foraneas (`FK`), restricciones `NOT NULL` y reglas `ON UPDATE` y `ON DELETE` para resguardar la integridad referencial.
- **Carga de registros (INSERT):** Insercion de datos iniciales respetando el orden de dependencia entre tablas y las relaciones entre depositos, productos, stock por pasillo, proveedores, condiciones comerciales, ordenes de compra y subtotales del detalle.
- **Consultas, filtros y ordenamientos (`SELECT`, `WHERE`, `DISTINCT`, `ORDER BY`):** Recuperacion de registros con seleccion de columnas, alias (`AS`), valores unicos (`DISTINCT`), condiciones lógicas (`AND`), busqueda por patrones (`LIKE`), comprobacion de nulos (`IS NOT NULL`) y ordenamiento ascendente (`ASC`) y descendente (`DESC`).
- **Actualizacion y eliminacion de datos (`UPDATE`, `DELETE`):** Modificacion controlada del estado de ordenes de compra y cantidades de stock, y eliminacion puntual de registros en `Detalle_Orden_Compra` manteniendo la coherencia del modelo.


