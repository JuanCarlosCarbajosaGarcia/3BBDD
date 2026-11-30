SELECT v.titulo, v.visitas
FROM videos v 
WHERE v.likes > 10000;

-- 1. mostrar id_comentario, texto,
-- id_video y titulo del video
-- para todos los comentarios

SELECT c.id_comentario, c.texto, c.id_video, v.id_video, v.titulo
FROM comentarios c, videos v
WHERE c.id_video = v.id_video;

SELECT c.id_comentario, c.texto, c.id_video, v.id_video, v.titulo
FROM comentarios c JOIN videos v ON c.id_video = v.id_video;

SELECT c.id_comentario, c.texto, c.id_video, v.id_video, v.titulo
FROM comentarios c JOIN videos v USING(id_video);

-- lista el titulo y fecha de los comentarios en febrero junto al usuario

--SELECT v.titulo c.

SELECT SUBSTR(c.texto,1,10), 
    c.id_comentario,
    v.titulo
FROM comentarios c
JOIN videos v USING(id_video);

-- listar categorias sin videos

SELECT u.id_usuario, u.username, v.id_usuario, v.id_video
FROM usuarios u
LEFT JOIN videos v ON u.id_usuario = v.id_usuario;

-- 3 usuarios sin videos

SELECT u.id_usuario, u.username, v.id_usuario, v.id_video
FROM usuarios u
LEFT JOIN videos v ON u.id_usuario = v.id_usuario
WHERE v.id_usuario IS NULL;

-- 4 videos sin usuario

SELECT v.id_video
FROM videos v
WHERE v.id_usuario IS NULL;

-- 5 videos sin categoria

SELECT v.id_video, v.titulo, c.id_categoria
FROM videos v
left join categorias c ON v.id_categoria = c.id_categoria
WHERE v.id_categoria IS NULL

-- 6 categorias sin videos

SELECT v.id_video, v.titulo, c.id_categoria
FROM videos v
RIGHT JOIN categorias c ON v.id_categoria = c.id_categoria
WHERE v.id_video IS NULL

-- 7 full join vodeos y categorias

SELECT v.id_video, c.id_categoria
FROM videos v
LEFT JOIN categorias c USING(id_categoria)
UNION 
SELECT v.id_video, c.id_categoria
FROM videos v 
RIGHT JOIN categorias c USING(id_categoria);

-- 8 self join 

SELECT u.id_usuario, u.id_padrino, w.id_usuario, w.id_padrino 'Padrino del Padrino'
FROM usuarios u JOIN usuarios w ON u.id_padrino = w.id_usuario;

-- 9. SELF JOIN: Mostrar los usuarios y sus padrinos.
SELECT u.id_usuario, u.id_padrino, w.id_usuario
FROM usuarios u JOIN usuarios w ON u.id_padrino = w.id_usuario;
-- No puedo usar USING porque la PK se llama diferente que la FK.

-- Cuidado con sacar la clave foránea de la tabla referenciada.
SELECT u.id_usuario, u.id_padrino, 
       w.id_usuario, w.id_padrino 'Padrino del padrino'
FROM usuarios u JOIN usuarios w ON u.id_padrino = w.id_usuario;

-- ===============
-- JOINS MÚLTIPLES
 
-- 10. Listar id y texto de comentarios junto con el nombre de la categoría del video 
-- al que comenta.
SELECT c.id_comentario, c.texto, ca.nombre_categoria
FROM comentarios c
JOIN videos v USING(id_video)
JOIN categorias ca USING(id_categoria);
 
-- 11. Listar id y texto de comentarios de la categoria de Cocina.
SELECT c.id_comentario, c.texto, ca.nombre_categoria
FROM comentarios c
JOIN videos v USING(id_video)
JOIN categorias ca USING(id_categoria)
WHERE ca.nombre_categoria = "Cocina";
 
-- 12. Lista de usuarios que han realizado comentarios en el mes de febrero.
SELECT u.username, c.texto, c.fecha_comentario
FROM usuarios u
JOIN comentarios c USING(id_usuario)
WHERE MONTH(c.fecha_comentario) = 2;
 
 
-- 13. Nombres de las categorías de vídeos que tienen comentarios con más de 
-- 15 caracteres. Los nombres de las categorías no deben estar repetidos.
SELECT DISTINCT ca.nombre_categoria
FROM categorias ca
INNER JOIN videos v USING(id_categoria)
INNER JOIN  comentarios co USING(id_video)
WHERE LENGTH(co.texto) > 15;
 
SELECT DISTINCT ca.nombre_categoria, co.texto
FROM categorias ca
INNER JOIN videos v USING(id_categoria)
INNER JOIN  comentarios co USING(id_video)
WHERE LENGTH(co.texto) > 15;
 
 
-- 14. Emails diferentes en mayúsculas de los usuarios que tienen comentarios con 
-- mas de 10 likes en videos de más de 500 segundos de duración, 
-- ordenados descendentemente. 
SELECT DISTINCT UPPER(u.email) correo
FROM usuarios u
JOIN comentarios c USING(id_usuario)
JOIN videos v USING(id_video)
WHERE c.likes_comentario > 10
      AND v.duracion_seg > 500
ORDER BY correo DESC;
 
 
-- 15. Username y días transcurridos desde la fecha de registro de los padrinos de 
-- usuarios que han publicado videos de menos de 2000 visitas en la categoría de Cocina.
 
-- Esta consulta no es la que queremos.
-- Nos da los usuarios con videos publicados con las condiciones que queremos, 
-- PERO la consulta pide nombres de usuarios CUYOS PADRINOS hayan publicado vídeos 
-- con esas condiciones.
SELECT username, 
       DATEDIFF(CURDATE(), fecha_registro) AS diferencia_dias
FROM videos v
JOIN usuarios u ON v.id_usuario = u.id_usuario
JOIN categorias c ON v.id_categoria = c.id_categoria
WHERE visitas < 2000 AND nombre_categoria = "Cocina";
 
-- Consulta que queremos. Usuarios cuyos padrinos tengan los vídeos pedidos.
SELECT padrino.username, 
       DATEDIFF(CURDATE(), padrino.fecha_registro) AS diferencia_dias
FROM usuarios u
JOIN usuarios padrino ON u.id_padrino = padrino.id_usuario
JOIN videos v ON padrino.id_usuario = v.id_usuario
JOIN categorias c ON v.id_categoria = c.id_categoria
WHERE visitas < 2000 AND nombre_categoria = "Cocina"

-- =============
-- OPERADORES DE CONJUNTOS

-- 1. Mostrar en una columna todos los nombres de las categorías unidos a todos los 
-- títulos de las peliculas, en una misma columna con titulo "Todo pegado".

-- Un JOIN permite ampliar horizontalmente las columnas de varias tablas.
SELECT c.nombre_categoria, v.titulo
FROM videos v JOIN categorias c USING(id_categoria);

-- Un UNION permite ampliar verticalmente las filas de varias tablas.
SELECT nombre_categoria AS "Todo pegado"
FROM categorias
UNION
SELECT titulo
FROM videos;

-- 2. Mostrar una columna que indique 'Tipo de dato' que será 'Categoria' o 'Video', 
-- y otra columna con los titulos de las categorias y de los videos.
SELECT 'Categoria' AS 'Tipo de dato', 
       nombre_categoria FROM categorias
UNION
SELECT 'Video', titulo FROM videos;


-- 3. Mostrar en una sola tabla los dos primeros comentarios junto a los dos últimos, 
-- mostranto texto y fecha.

-- Los dos mas antiguos
SELECT fecha_comentario, texto FROM comentarios
ORDER BY fecha_comentario ASC LIMIT 2;

-- Los dos mas recientes
SELECT fecha_comentario, texto FROM comentarios
ORDER BY fecha_comentario DESC LIMIT 2;

-- Todos juntos. Si Mysql da algun problema de sintaxis se puede solucionar poniendo 
-- parentesis en cada consulta por separado.
(SELECT fecha_comentario, texto FROM comentarios
ORDER BY fecha_comentario ASC LIMIT 2)
UNION
(SELECT fecha_comentario, texto FROM comentarios
ORDER BY fecha_comentario DESC LIMIT 2);



-- Usuarios que suben vídeos MENOS usuarios que comentan
SELECT id_usuario FROM videos
EXCEPT
SELECT id_usuario FROM comentarios;

SELECT id_usuario FROM videos
INTERSECT
SELECT id_usuario FROM comentarios;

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


-- 5. Numero mínimo de caracteres entre los username de usuarios con más de 30 likes 
-- en un comentario.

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

-- 7. Número de vídeos agrupados por categorías, 
-- incluyendo las categrorías que no tienen vídeos.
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

-- =========================
-- GROUP BY - HAVING

-- Ejemplos group by:
-- 1 Para saber cuántos vídeos ha subido cada usuario:
SELECT u.username, COUNT(v.id_video) AS total_videos
FROM usuarios u
INNER JOIN videos v ON u.id_usuario = v.id_usuario
GROUP BY u.id_usuario, u.username;

-- 2 Queremos saber cuántos usuarios hay por cada país
-- y según si tienen cuenta premium o no:
SELECT pais, es_premium, COUNT(*) AS total_usuarios
FROM usuarios
GROUP BY pais, es_premium
ORDER BY pais, es_premium;

-- 3 Para saber cuántos comentarios ha escrito cada usuario en cada vídeo:
SELECT v.titulo, u.username, COUNT(*) AS num_comentarios
FROM comentarios c
INNER JOIN videos v ON c.id_video = v.id_video
INNER JOIN usuarios u ON c.id_usuario = u.id_usuario
GROUP BY v.id_video, v.titulo, u.id_usuario, u.username;

-- si queremos ver solo las categorías que acumulan más de 100.000 visitas en total:
SELECT c.nombre_categoria AS categoria, SUM(v.visitas) AS total_visitas
FROM videos v
INNER JOIN categorias c ON v.id_categoria = c.id_categoria
WHERE v.visitas >= 50000
GROUP BY c.id_categoria, c.nombre_categoria
HAVING SUM(v.visitas) > 100000;

-- Ejemplos:
-- 1 Obtener los usuarios de España o México que hayan publicado más de 1 vídeo, 
-- ordenados por su total de likes de mayor a menor:
SELECT u.username,
       u.pais,
       COUNT(v.id_video) AS total_videos,
       SUM(v.likes) AS total_likes
FROM usuarios u
INNER JOIN videos v ON u.id_usuario = v.id_usuario
WHERE u.pais IN ('España', 'México')
GROUP BY u.id_usuario, u.username, u.pais
HAVING COUNT(v.id_video) > 1
ORDER BY total_likes DESC;

-- 2 Muestra el nombre de usuario (username) y el número total de vídeos publicados por 
-- cada creador, teniendo en cuenta únicamente los vídeos publicados a partir del 1 de 
-- enero de 2023, y mostrando solo aquellos creadores que hayan subido 2 o más 
-- vídeos en ese periodo:
SELECT u.username, COUNT(v.id_video) AS total_videos
FROM usuarios u
INNER JOIN videos v ON u.id_usuario = v.id_usuario
WHERE v.fecha_publicacion >= '2023-01-01 00:00:00'
GROUP BY u.id_usuario, u.username
HAVING COUNT(v.id_video) >= 2;

-- 3 Obtén el nombre de cada categoría y la media de likes de sus vídeos (redondeada a 2 
-- decimales), considerando únicamente los vídeos que duren más de 15 minutos 
-- (900 segundos) y mostrando solo las categorías cuya media de likes supere los 
-- 8.000 likes:
SELECT c.nombre_categoria,
       ROUND(AVG(v.likes), 2) AS media_likes
FROM categorias c
INNER JOIN videos v ON c.id_categoria = v.id_categoria
WHERE v.duracion_seg > 900
GROUP BY c.id_categoria, c.nombre_categoria
HAVING AVG(v.likes) > 8000;

-- 4 Muestra el nombre de usuario (username), el país y la suma total de likes recibidos 
-- en sus comentarios (likes_comentario), filtrando únicamente a los usuarios Premium 
-- (es_premium = TRUE) y mostrando solo aquellos que acumulen más de 30 likes en 
-- total entre sus comentarios:
SELECT u.username, u.pais,
       SUM(c.likes_comentario) AS total_likes_comentarios
FROM usuarios u
INNER JOIN comentarios c ON u.id_usuario = c.id_usuario
WHERE u.es_premium = TRUE
GROUP BY u.id_usuario, u.username, u.pais
HAVING SUM(c.likes_comentario) > 30;

-- 11 Listar usuarios que hayan publicado mas de 2 videos 
-- con al menos 20 visitas cada uno. Mostrar username, numero de video
-- y numero total de visitas.
SELECT u.username, COUNT(v.id_video), SUM(v.visitas)
FROM usuarios u
JOIN videos v USING (id_usuario)
WHERE v.visitas >= 20
GROUP BY u.id_usuario
HAVING COUNT(v.titulo)>2;

-- 12 Mostrar el nombre de la categoria y el promedio de los likes de sus videos
-- redondeando a 1 decimal, considerando los videos que suran mas de 500 segundos,
-- y mostrando solo las categorias que tengan una media de likes superior a 800
-- y que tengan mas de 5 videos.
SELECT c.nombre_categoria, ROUND(AVG(v.likes), 1)
FROM categorias c
JOIN videos v USING(id_categoria)
WHERE v.duracion_seg > 500
GROUP BY c.id_categoria 
HAVING AVG(v.likes) > 800 AND COUNT(v.id_video) > 5;