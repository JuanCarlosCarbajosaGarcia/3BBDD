-- =============
-- OPERADORES DE CONJUNTOS

-- 1. Mostrar en una columna todos los nombres de las categorías unidos a todos los títulos de las peliculas, en una misma columna con titulo "Todo pegado".

-- Un JOIN permite ampliar horizontalmente las columnas de varias tablas.
SELECT c.nombre_categoria, v.titulo
FROM videos v JOIN categorias c USING(id_categoria);

-- Un UNION permite ampliar verticalmente las filas de varias tablas.
SELECT nombre_categoria AS "Todo pegado"
FROM categorias
UNION
SELECT titulo
FROM videos;

-- 2. Mostrar una columna que indique 'Tipo de dato' que será 'Categoria' o 'Video', y otra columna con los titulos de las categorias y de los videos.
SELECT 'Categoria' AS 'Tipo de dato', 
       nombre_categoria FROM categorias
UNION
SELECT 'Video', titulo FROM videos;


-- 3. Mostrar en una sola tabla los dos primeros comentarios junto a los dos últimos, mostranto texto y fecha.

-- Los dos mas antiguos
SELECT fecha_comentario, texto FROM comentarios
ORDER BY fecha_comentario ASC LIMIT 2;

-- Los dos mas recientes
SELECT fecha_comentario, texto FROM comentarios
ORDER BY fecha_comentario DESC LIMIT 2;

-- Todos juntos. Si Mysql da algun problema de sintaxis se puede solucionar poniendo parentesis en cada consulta por separado.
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