-- CONSULTAS CON JOIN

SELECT v.titulo, v.visitas
FROM videos v
WHERE v.likes > 10000;

SELECT v.titulo, c.nombre_categoria
FROM videos v, categorias c
WHERE v.id_categoria = c.id_categoria;

-- 1. Mostrar id_comentario, texto, 
-- id_video y titulo del video 
-- para todos los comentarios.
SELECT c.id_comentario, c.texto,
       c.id_video, v.id_video,
       v.titulo 
FROM comentarios c, videos v
WHERE c.id_video = v.id_video;

SELECT c.id_comentario, c.texto,
       c.id_video, v.id_video,
       v.titulo 
FROM comentarios c JOIN videos v ON c.id_video = v.id_video;

SELECT c.id_comentario, c.texto,
       c.id_video, v.id_video,
       v.titulo 
FROM comentarios c JOIN videos v USING(id_video);

-- 2. Lista el titulo y fecha de los comentarios realizados en febrero 
-- junto al username del usuario que los realizó
SELECT c.texto, c.fecha_comentario,
       u.username
FROM comentarios c JOIN usuarios u USING(id_usuario)
WHERE MONTH(c.fecha_comentario) = 2;







