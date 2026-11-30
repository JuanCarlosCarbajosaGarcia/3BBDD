-- Mostrar los videos con su categoría
SELECT v.id_video, v.titulo, c.nombre_categoria 
FROM videos v 
INNER JOIN categorias c ON v.id_categoria = c.id_categoria;

-- INNER JOIN es lo mismo que JOIN
SELECT v.id_video, v.titulo, c.nombre_categoria 
FROM videos v 
JOIN categorias c ON v.id_categoria = c.id_categoria;

-- Podemos mostrar el id de categoria de cualquier tabla (será el mismo)
SELECT v.id_video, v.titulo, c.nombre_categoria, v.id_categoria, c.id_categoria
FROM videos v 
JOIN categorias c ON v.id_categoria = c.id_categoria;

-- Las tres sintaxis de JOIN
-- Sintaxis WHERE
SELECT v.id_video, v.titulo, c.nombre_categoria 
FROM videos v, categorias c WHERE v.id_categoria = c.id_categoria;

-- Sintaxis JOIN...ON
SELECT v.id_video, v.titulo, c.nombre_categoria 
FROM videos v 
INNER JOIN categorias c ON v.id_categoria = c.id_categoria;

-- Sintaxis JOIN...USING
SELECT v.id_video, v.titulo, c.nombre_categoria 
FROM videos v 
INNER JOIN categorias c USING (id_categoria);

-- =============================
-- OUTER JOINS
SELECT v.id_video, v.titulo, c.nombre_categoria 
FROM videos v 
INNER JOIN categorias c USING (id_categoria);

-- LEFT JOIN
SELECT v.id_video, v.titulo, c.nombre_categoria, v.id_categoria, c.id_categoria
FROM videos v 
LEFT JOIN categorias c USING (id_categoria);

-- RIGHT JOIN
SELECT v.id_video, v.titulo, c.nombre_categoria, v.id_categoria, c.id_categoria
FROM videos v 
RIGHT JOIN categorias c USING (id_categoria);


-- 1. Dame la lista de los primeros 10 caracteres del texto de los comentarios junto al id y titulo su video correspondiente.
SELECT SUBSTR(c.texto,1,10),
  c.id_comentario,
  v.titulo
FROM comentarios c
JOIN videos v USING(id_video);

SELECT SUBSTR(c.texto,1,10),
  c.id_comentario,
  v.titulo
FROM comentarios c
JOIN videos v ON c.id_video = v.id_video;

SELECT SUBSTR(c.texto,1,10),
  c.id_comentario,
  v.titulo
FROM comentarios c
JOIN videos v
WHERE c.id_video = v.id_video;

-- 2. Lo mismo de antes pero incluye los videos que no tienen ningún comentario.
SELECT SUBSTR(c.texto,1,10),
  c.id_comentario,
  v.titulo
FROM comentarios c
RIGHT JOIN videos v USING(id_video);

-- Tengo que usar left o right join dependiendo del orden en el que escriba las tablas en el join.
SELECT SUBSTR(c.texto,1,10),
  c.id_comentario,
  v.titulo
FROM videos v
LEFT JOIN comentarios c USING(id_video);


-- 3. Listar usuarios que no tienen ningún video.

SELECT u.id_usuario, u.username, v.id_usuario, v.id_video
FROM usuarios u
LEFT JOIN videos v ON u.id_usuario = v.id_usuario
WHERE v.id_usuario IS NULL;

-- 4. Listar videos que no tienen ningun usuario.
-- Cuando queremos hacer el anti-join de la tabla que tiene la clave foranea no es imprescindible hacer el join porque simplemente tenemos que validar que la FK sea nulo.
SELECT v.id_video
FROM videos v
WHERE v.id_usuario IS NULL;

-- Podemos hacerlo también con el join:
SELECT v.id_video, v.id_usuario
FROM usuarios u
RIGHT JOIN videos v USING(id_usuario)
WHERE v.id_usuario IS NULL;

-- 5. Listar videos que no tienen categoria.
SELECT id_video
FROM videos
WHERE id_categoria IS NULL;

SELECT v.id_video, v.titulo, c.id_categoria
FROM videos v
LEFT JOIN categorias c
ON v.id_categoria = c.id_categoria
WHERE v.id_categoria IS NULL;

-- 6. Listar categorias que no tienen video.
SELECT v.id_video, v.titulo, c.id_categoria
FROM videos v
RIGHT JOIN categorias c  -- CORREGIR: había LEFT y es RIGHT
ON v.id_categoria = c.id_categoria
WHERE v.id_video IS NULL;


-- 7. FULL JOIN de videos y categorias
-- Left join aislado
SELECT v.id_video, c.id_categoria
FROM videos v
LEFT JOIN categorias c USING(id_categoria);
-- Right join aislado
SELECT v.id_video, c.id_categoria
FROM videos v
RIGHT JOIN categorias c USING(id_categoria);

-- Full join. OBLIGATORIO Y MUY IMPORTANTE: mismas columnas exactas en SELECT
SELECT v.id_video, c.id_categoria
FROM videos v
LEFT JOIN categorias c USING(id_categoria) -- Aquí no hay punto y coma
UNION
SELECT v.id_video, c.id_categoria
FROM videos v
RIGHT JOIN categorias c USING(id_categoria); -- Punto y coma al final total de la consulta

-- La liamos y ponemos SELECTs diferentes. CUIDADO CON ESTO: error invisible
SELECT v.id_video, c.id_categoria
FROM videos v
LEFT JOIN categorias c USING(id_categoria) -- Aquí no hay punto y coma
UNION
SELECT c.id_categoria, v.id_video
FROM videos v
RIGHT JOIN categorias c USING(id_categoria); -- Punto y coma al final total de la consulta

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

-- 10. Listar id y texto de comentarios junto con el nombre de la categoría del video al que comenta.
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