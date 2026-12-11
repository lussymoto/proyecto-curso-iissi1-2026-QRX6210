-- -----------------------------------------------------------------------------
-- R.F.01. Consultar Comentarios por Capítulo
-- Lista todos los comentarios de un capítulo concreto (autor, texto y fecha).
-- -----------------------------------------------------------------------------
SET @capituloId = 1;

SELECT u.nombre AS autor, c.contenido, c.fechaPublicacion
FROM Comentarios c
JOIN Usuarios u ON c.usuarioId = u.usuarioId
WHERE c.capituloId = @capituloId
ORDER BY c.fechaPublicacion ASC;


-- -----------------------------------------------------------------------------
-- R.F.02. Consultar Escritores seguidos
-- Lista los usuarios a los que sigue el usuario indicado.
-- -----------------------------------------------------------------------------
SET @usuarioId = 1;

SELECT u.usuarioId, u.nombre, u.info
FROM Usuarios u
JOIN Seguidores s ON u.usuarioId = s.seguidoId
WHERE s.seguidorId = @usuarioId
ORDER BY u.nombre ASC;


-- -----------------------------------------------------------------------------
-- R.F.03. Consultar Fanfics por Título o Descripción
-- Busca historias que contengan un texto en su título o en su sinopsis.
-- -----------------------------------------------------------------------------
SET @texto = '%amor%';

SELECT f.fanficId, f.titulo, f.sinopsis, f.estado, u.nombre AS autor
FROM Fanfics f
JOIN Usuarios u ON f.usuarioId = u.usuarioId
WHERE f.titulo LIKE @texto OR f.sinopsis LIKE @texto
ORDER BY f.titulo -- ASC; ??
