-- 1. Lista de nombres de productos y precios truncados sin decimales.
SELECT nombre,
       FLOOR(precio)
FROM producto;

-- 2. Lista de ids de atributo_extendido y los primeros 7 caracteres de la columna `atributo` para crear etiquetas abreviadas en un informe.
SELECT id,
       LEFT(atributo, 7)
FROM atributo_extendido;
SELECT id,
       SUBSTRING(atributo, 1, 7)
FROM atributo_extendido;

-- 3. Muestra la columna `atributo` reemplazando todos los guiones bajos (`_`) por espacios en blanco para que sea más fácil de leer.
SELECT REPLACE(atributo, "_", " ")
FROM atributo_extendido;

-- 4. Calcula el `precio` de los productos aplicando un IVA del 21% (`precio * 1.21`) y redondea el resultado a 2 decimales.
-- Devuelve 3 columnas con nombre: nombre, precio e IVA.
SELECT nombre, precio,
       ROUND(precio*1.21, 2) AS IVA
FROM producto;

-- 5. Queremos empaquetar el `stock` de cada producto en cajas de 6 unidades. 
-- Muestra el `nombre`, el `stock` y cuántas unidades quedarían 
-- sueltas sin completar una caja.
SELECT nombre, stock,
       MOD(stock, 6) AS unidades_sueltas
FROM producto;

-- 6. Muestra el `nombre` y el `precio` de los productos junto con un el precio_descuento de aplicar descuento aleatorio de entre 3 y 8 euros.

-- Descuento con decimales
SELECT nombre, precio,
       precio-RAND()*5+3 AS precio_descuento
FROM producto;
-- Descuento con enteros
SELECT nombre, precio,
       precio-FLOOR(RAND()*6+3) AS precio_descuento
FROM producto;

-- FLOOR(RAND()*6+3)
-- vs
-- FLOOR(RAND()*6)+3   !!!!!!!!

-- 7. Calcula la fecha de fin de garantía de cada producto sumando 2 años (`INTERVAL 2 YEAR`) a su `fecha_lanzamiento`.
SELECT DATE_ADD(fecha_lanzamiento,
	            INTERVAL 2 YEAR)
FROM producto;

-- 8. Calcula cuántos días han pasado desde la `fecha_lanzamiento` de cada producto hasta el día de hoy.
SELECT fecha_lanzamiento, 
  DATEDIFF(CURDATE(), fecha_lanzamiento)
FROM producto;

-- 9. Muestra el `nombre` de productos y formatea la columna `ultima_actualizacion` para que muestre en una columna la fecha en formato `MES del AÑO, dia DIA` y en otra columna únicamente la hora y los minutos en formato `HORA:MINUTOS`.
SELECT nombre,
    DATE_FORMAT(ultima_actualizacion,
	            '%m del %Y, dia %d') AS mes_dia,
    DATE_FORMAT(ultima_actualizacion,
				'%H:%i') AS hora_min
FROM producto;

-- COALESCE
SELECT COALESCE(codigo_pais, 'Sin codigo') FROM producto;

-- 10. Lista los primeros 10 caracteres de la columna descripcion de productos, y en el caso de no haber descripción, muestra el texto 'Sin descripción'.
SELECT COALESCE(
         SUBSTRING(descripcion,1,10),
		 'Sin descripción') AS COAL_SUB
FROM producto;

-- Esto sería incorrecto.
SELECT SUBSTRING(
         COALESCE(descripcion,'Sin descripción'),
		 1,10) AS SUB_COAL
FROM producto;

