-- ===============
-- AGRUPACIONES

-- 1.a) Lista de usuarios que han realizado algún comentario. Sin repetidos.
SELECT DISTINCT id_usuario
FROM usuarios u
JOIN comentarios c USING(id_usuario);

-- 1.b) Cantidad de usuarios que han realizado algún comentario. Sin repetidos.
SELECT COUNT(DISTINCT id_usuario)
FROM usuarios u
JOIN comentarios c USING(id_usuario);

SELECT COUNT(id_usuario)
FROM usuarios u
JOIN comentarios c USING(id_usuario);

-- 2.a) Lista de la duracion de los videos de categoría Cocina.
SELECT v.duracion_seg
FROM videos v
JOIN categorias c USING(id_categoria)
WHERE c.nombre_categoria = "Cocina";

-- 2.a) Suma total de la duracion de los videos de categoría Cocina.
SELECT SUM(v.duracion_seg)
FROM videos v
JOIN categorias c USING(id_categoria)
WHERE c.nombre_categoria = "Cocina";

-- ERROR! No puedo poner columnas sin sentido dentro de una función de agregación.
SELECT SUM(v.duracion_seg, v.id_video)
FROM videos v
JOIN categorias c USING(id_categoria)
WHERE c.nombre_categoria = "Cocina";

-- 3. Numero máximo de visitas que ha tenido un vídeo.
SELECT MAX(visitas) FROM videos;

-- 4. Promedio de visitas de los videos de Cocina

-- Podemos pensar primero la consulta sin función de agrupación.
SELECT v.visitas
FROM videos v JOIN categorias c USING(id_categoria)
WHERE c.nombre_categoria = "Cocina";

-- Y luego le añadimos la función correspondiente:
SELECT AVG(v.visitas) 
FROM videos v JOIN categorias c USING(id_categoria)
WHERE c.nombre_categoria = "Cocina";

-- También podemos hacer cálculos complejos con diferentes funciones de agrupación.
SELECT SUM(v.visitas),
       COUNT(v.visitas),
	   SUM(v.visitas) / COUNT(v.visitas) AS Promedio
FROM videos v JOIN categorias c USING(id_categoria)
WHERE c.nombre_categoria = "Cocina";


-- 5. Numero mínimo de caracteres entre los username de usuarios con más de 30 likes en un comentario.

-- Puede convenir pensar en hacer la consulta sin función de agrupación:
SELECT LENGTH(username)
FROM usuarios u
JOIN comentarios c ON c.id_usuario = u.id_usuario
WHERE likes_comentario > 30;
-- Luego le aplicamos la función, en este caso MIN
SELECT MIN(LENGTH(username))
FROM usuarios u
JOIN comentarios c ON c.id_usuario = u.id_usuario
WHERE likes_comentario > 30;

-- 6. Mostrar para los videos y sus comentarios:
--    - numero mínimo de visitas
--    - máximo de likes de vídeo
--    - promedio de likes de comentario
--    - suma del maximo de likes de videos y de comentarios.
SELECT min(v.visitas) AS "Num. min visitas",
       MAX(likes) as "Likes videos",
	   AVG(likes_comentario) AS "Media comentario",
	   MAX(v.likes) + MAX(c.likes_comentario) AS "Suma max. likes totales"
FROM videos v
JOIN comentarios c ON v.id_video = c.id_video;


-- =================
-- GROUP BY: agrupaciones multi-columna

-- 7. Número de vídeos agrupados por categorías.
SELECT COUNT(v.id_video), c.nombre_categoria
FROM videos v 
JOIN categorias c USING(id_categoria)
GROUP BY c.id_categoria;

-- 7. Número de vídeos agrupados por categorías, incluyendo las categrorías que no tienen vídeos.
-- Resolvemos sin agrupaciones
SELECT v.id_video, c.nombre_categoria
FROM videos v 
RIGHT JOIN categorias c USING(id_categoria);

-- Consulta final:
SELECT COUNT(v.id_video), c.nombre_categoria
FROM videos v 
RIGHT JOIN categorias c USING(id_categoria)
GROUP BY c.id_categoria;

-- 8. Para cada usuario, contar su número de vídeos de cada categoría.

-- Cuando agrupamos con GROUP BY, en el SELECT
-- puedo usar lo mismo que he puesto en GROUP BY
-- y si es una PK, también puedo poner el resto de
-- columnas de su tabla. También puedo poner funciones
-- de agregación.
SELECT u.id_usuario, u.username,
       c.id_categoria, c.nombre_categoria,
	   COUNT(v.id_video)
FROM usuarios u
JOIN videos v USING(id_usuario)
JOIN categorias c USING(id_categoria)
GROUP BY u.id_usuario, c.id_categoria;


-- =========================
-- SUBQUERIES - SUBCONSULTAS

-- 9. Vídeos que duran más de la media.
-- Paso 1: calcular la media de duración
SELECT AVG(duracion_seg)
FROM videos; -- Resultado: 1736

-- Paso 2: videos con duración mayor que PASO_1
SELECT id_video
FROM videos
WHERE duracion_seg > 1736;

-- Paso 3: juntar en SUBCONSULTAS
SELECT id_video
FROM videos
WHERE duracion_seg > (
   SELECT AVG(duracion_seg) FROM videos
   );
   
-- 10. Usuarios registrados después del tercer usuario registrado.
-- Paso 1: obtener fecha de registro del tercer usuario (ordenar por fecha_registro).
SELECT fecha_registro
FROM usuarios
ORDER BY fecha_registro ASC
LIMIT 1 OFFSET 2;

-- Paso 2: usuarios con fecha_registro > PASO_1
SELECT username
FROM usuarios
WHERE fecha_registro > (
	SELECT fecha_registro
	FROM usuarios
	ORDER BY fecha_registro ASC
	LIMIT 1 OFFSET 2
);