-- -----------------------------------------------------------------------------
-- R.F.01. Consultar Comentarios por Capítulo
-- Lista todos los comentarios de un capítulo concreto (numero, texto y fecha).
-- -----------------------------------------------------------------------------
SET @capituloId = 1;

SELECT cap.numero, c.contenido, c.fechaPublicacion
FROM Comentarios c
JOIN Usuarios u ON c.usuarioId = u.usuarioId
JOIN Capitulos cap ON c.capituloId = cap.capituloId
WHERE c.capituloId = @capituloId
ORDER BY cap.fechaPublicacion ASC;


-- -----------------------------------------------------------------------------
-- R.F.02. Consultar Escritores seguidos
-- Lista los usuarios a los que sigue el usuario indicado.
-- -----------------------------------------------------------------------------
SET @usuarioId = 1;

SELECT u.usuarioId, u.nombre, u.info
FROM Usuarios u
JOIN Seguidores s ON u.usuarioId = s.seguidoId
WHERE s.seguidorId = @usuarioId;


-- -----------------------------------------------------------------------------
-- R.F.03. Consultar Fanfics por Título o Descripción
-- Busca historias que contengan un texto en su título o en su sinopsis.
-- -----------------------------------------------------------------------------
SET @texto = '%amor%';

SELECT f.fanficId, f.titulo, f.sinopsis, f.estado, u.nombre AS autor
FROM Fanfics f
JOIN Usuarios u ON f.usuarioId = u.usuarioId
WHERE f.titulo LIKE @texto OR f.sinopsis LIKE @texto
ORDER BY f.titulo ASC;


-- -----------------------------------------------------------------------------
-- R.F.04. Consultar Fanfics por Tag
-- Obtiene los fanfics vinculados a un tag según su clave alternativa (sin ordenar).
-- -----------------------------------------------------------------------------
SET @nombreTag = 'comedia';
SET @tipoTag   = 'genero'; -- 'personaje', 'genero' o 'extra'

SELECT f.fanficId, f.titulo, f.sinopsis, t.nombre AS tag, t.tipoTag
FROM Fanfics f
JOIN FanficsTags ft ON f.fanficId = ft.fanficId
JOIN Tags t ON ft.tagId = t.tagId
WHERE t.nombre = @nombreTag AND t.tipoTag = @tipoTag;


-- -----------------------------------------------------------------------------
-- R.F.05. Consultar Fanfics por Fandom
-- Devuelve todos los fanfics clasificados bajo un tag de tipo 'fandom' (sin ordenar).
-- -----------------------------------------------------------------------------
SET @nombreFandom = 'Bad guys';

SELECT f.fanficId, f.titulo, f.sinopsis, u.nombre AS autor
FROM Fanfics f
JOIN Usuarios u ON f.usuarioId = u.usuarioId
JOIN FanficsTags ft ON f.fanficId = ft.fanficId
JOIN Tags t ON ft.tagId = t.tagId
WHERE t.tipoTag = 'fandom' AND t.nombre = @nombreFandom;


-- -----------------------------------------------------------------------------
-- R.F.06. Consultar Fanfics en la Biblioteca
-- Filtra la biblioteca según el estado de lectura, ordenado por fecha.
-- -----------------------------------------------------------------------------
SET @usuarioId = 1;
SET @progreso  = 'leyendo'; -- 'sinEmpezar', 'leyendo' o 'leido'

SELECT f.fanficId, f.titulo, eb.progreso, eb.fecha
FROM ElemBiblios eb
JOIN Fanfics f ON eb.fanficId = f.fanficId
WHERE eb.usuarioId = @usuarioId AND eb.progreso = @progreso
ORDER BY eb.fecha DESC;


-- -----------------------------------------------------------------------------
-- R.F.07. Consultar Fanfics Favoritos
-- Lista únicamente los fanfics marcados como favoritos, ordenados por fecha.
-- -----------------------------------------------------------------------------
SET @usuarioId = 1;

SELECT f.fanficId, f.titulo, f.sinopsis, eb.progreso, eb.fecha
FROM ElemBiblios eb
JOIN Fanfics f ON eb.fanficId = f.fanficId
WHERE eb.usuarioId = @usuarioId AND eb.favorito = TRUE
ORDER BY eb.fecha DESC;


-- -----------------------------------------------------------------------------
-- R.F.08. Consultar Fanfics por Escritor
-- Muestra todos los fanfics creados por un escritor, ordenados por nota media.
-- -----------------------------------------------------------------------------
SET @usuarioId = 2;

SELECT f.fanficId, f.titulo, f.estado, AVG(v.puntuacion) AS notaMedia
FROM Fanfics f
LEFT JOIN Valoraciones v ON f.fanficId = v.fanficId
WHERE f.usuarioId = @usuarioId
GROUP BY f.fanficId, f.titulo, f.estado
ORDER BY notaMedia DESC;


-- -----------------------------------------------------------------------------
-- R.F.09. Consultar Tags de un Fanfic
-- Lista todos los tags de un fanfic agrupados/ordenados por el tipo de tag.
-- -----------------------------------------------------------------------------
SET @fanficId = 1;

SELECT t.tipoTag, t.nombre AS nombreTag
FROM Tags t
JOIN FanficsTags ft ON t.tagId = ft.tagId
WHERE ft.fanficId = @fanficId
ORDER BY t.tipoTag ASC, t.nombre ASC;


-- -----------------------------------------------------------------------------
-- R.F.10. Consultar Tags más populares de un Fandom
-- Tags no-fandom más repetidos en un fandom que superen un número mínimo de fanfics.
-- -----------------------------------------------------------------------------
SET @nombreFandom = 'Bad guys';
SET @minimo = 2;

SELECT t.nombre AS tag, COUNT(*) AS totalApariciones
FROM Tags t
JOIN FanficsTags ft ON t.tagId = ft.tagId
WHERE ft.fanficId IN (
    SELECT ft2.fanficId
    FROM FanficsTags ft2
    JOIN Tags t2 ON ft2.tagId = t2.tagId
    WHERE t2.tipoTag = 'fandom' AND t2.nombre = @nombreFandom
)
AND t.tipoTag <> 'fandom'
GROUP BY t.tagId, t.nombre
HAVING COUNT(*) >= @minimo
ORDER BY totalApariciones DESC;


-- -----------------------------------------------------------------------------
-- R.F.11. Consultar Hilos de un fanfic
-- Muestra los hilos de un fanfic ordenados descendentemente por total de respuestas.
-- -----------------------------------------------------------------------------
SET @fanficId = 1;

SELECT h.hiloId, h.contenido, h.fecha, u.nombre AS autor, COUNT(c.comentarioId) AS numRespuestas
FROM Hilos h
JOIN Usuarios u ON h.usuarioId = u.usuarioId
LEFT JOIN Comentarios c ON h.hiloId = c.hiloId
WHERE h.fanficId = @fanficId
GROUP BY h.hiloId, h.contenido, h.fecha, u.nombre
ORDER BY numRespuestas DESC;


-- -----------------------------------------------------------------------------
-- R.F.12. Consultar Hilos de un Usuario
-- Muestra los hilos creados por un usuario y el fanfic al que hacen referencia.
-- -----------------------------------------------------------------------------
SET @usuarioId = 1;

SELECT h.hiloId, f.titulo AS fanficRelacionado, h.contenido, h.fecha
FROM Hilos h
JOIN Fanfics f ON h.fanficId = f.fanficId
WHERE h.usuarioId = @usuarioId
ORDER BY h.fecha DESC;
