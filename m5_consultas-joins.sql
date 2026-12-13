USE Ventas_Tech_DB;

-- Consulta 1: Vista base del proyecto.
SELECT
V.id_venta, 
V.fecha_venta,
C.id_cliente,
C.nombre AS nombre_cliente,
C. ciudad,
P.nombre_producto,
CAT.nombre_categoria,
V.cantidad,
V.precio_unitario,
(V.cantidad * V.precio_unitario) AS Total_venta
FROM ventas AS V
INNER JOIN clientes AS C
ON V.id_cliente=C.id_cliente
INNER JOIN productos AS P
ON V.id_producto=P.id_producto
INNER JOIN categorias AS CAT
ON P.id_producto=CAT.id_categoria
ORDER BY V.fecha_venta;

--Consulta 2: Clientes sin ventas.
SELECT 
C.id_cliente,
C.nombre,
C.email,
C.fecha_registro
FROM clientes AS C
LEFT JOIN ventas AS V
ON C.id_cliente=V.id_cliente
WHERE V.id_venta IS NULL; 

--Consulta 3: Productos sin ventas.
SELECT
P.id_producto,
P.nombre_producto,
CAT.nombre_categoria,
P.precio
FROM productos AS P
LEFT JOIN ventas AS V
ON P.id_producto=V.id_producto
LEFT JOIN categorias AS CAT
ON P.id_categoria=CAT.id_categoria
WHERE V.id_venta  IS NULL;

--Consulta 4: Consolidado por canal.
SELECT canal,
SUM (total_venta) AS total_ventas
FROM (SELECT
V.fecha_venta,
(V.cantidad * V.precio_unitario) AS total_venta,
'online' AS canal
FROM ventas AS V
WHERE V.fecha_venta BETWEEN '2024-03-05' AND '2024-03-10'
UNION ALL
SELECT
V.fecha_venta,
(V.cantidad * V.precio_unitario) AS total_venta,
'presencial' AS canal
FROM ventas AS V
WHERE V.fecha_venta BETWEEN '2024-03-11' AND '2024-03-15' 
) AS consolidado
GROUP BY canal;