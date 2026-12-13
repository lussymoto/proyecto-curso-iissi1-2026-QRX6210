DELIMETER //

-- FUNCIONES

CREATE OR REPLACE FUNCTION fValoracionMedia(p_fanficId INT) RETURNS DECIMAL(4,2)
BEGIN
    RETURN (SELECT AVG(puntuacion) FROM Valoraciones WHERE fanficId = p_fanficId);
END //

-- R.F.11. Total de respuestas de un hilo, incluidas las respuestas a respuestas.
-- WITH RECURSIVE parte de los comentarios del hilo y va bajando por sus respuestas.
CREATE OR REPLACE FUNCTION fNumRespuestasHilo(p_hiloId INT) RETURNS INT
BEGIN
    RETURN (
        WITH RECURSIVE Respuestas AS (
            SELECT comentarioId FROM Comentarios WHERE hiloId = p_hiloId
            UNION ALL
            SELECT c.comentarioId
            FROM Comentarios c
            JOIN Respuestas r ON c.comentarioRespondidoId = r.comentarioId
        )
        SELECT COUNT(*) FROM Respuestas
    );
END //

-- R.I.01. Número de capítulos actual de un fanfic
CREATE OR REPLACE FUNCTION fNumCapitulos(p_fanficId INT) RETURNS INT
BEGIN
    RETURN (SELECT COUNT(*) FROM Capitulos WHERE fanficId = p_fanficId);
END //

--PROCEDIMIENTOS


-- R.F.01. Comentarios de un capítulo (incluye las respuestas a esos comentarios)
CREATE OR REPLACE PROCEDURE pComentariosCapitulo(p_capituloId INT)
BEGIN
    WITH RECURSIVE ComentariosCap AS (
        SELECT comentarioId FROM Comentarios WHERE capituloId = p_capituloId
        UNION ALL
        SELECT c.comentarioId
        FROM Comentarios c
        JOIN ComentariosCap cc ON c.comentarioRespondidoId = cc.comentarioId
    )
    SELECT u.nombre AS autor, c.contenido, c.fechaPublicacion
    FROM ComentariosCap cc
    JOIN Comentarios c ON c.comentarioId = cc.comentarioId
    LEFT JOIN Usuarios u ON c.usuarioId = u.usuarioId  -- LEFT: autor borrado
    ORDER BY c.fechaPublicacion;
END //

  -- R.F.02. Escritores a los que sigue un usuario
CREATE OR REPLACE PROCEDURE pEscritoresSeguidos(p_usuarioId INT)
BEGIN
    SELECT u.usuarioId, u.nombre, u.info
    FROM Seguimientos s
    JOIN Usuarios u ON u.usuarioId = s.seguidoId
    WHERE s.seguidorId = p_usuarioId
    ORDER BY u.nombre;
END //
 
-- R.F.03. Fanfics por título o sinopsis (con texto vacío salen todos)
CREATE OR REPLACE PROCEDURE pBuscarFanfics(p_texto VARCHAR(100))
BEGIN
    SELECT f.fanficId, f.titulo, f.sinopsis, f.estado, u.nombre AS autor
    FROM Fanfics f
    LEFT JOIN Usuarios u ON f.usuarioId = u.usuarioId
    WHERE f.titulo LIKE CONCAT('%', p_texto, '%')
       OR f.sinopsis LIKE CONCAT('%', p_texto, '%')
    ORDER BY f.titulo;
END //
 
-- R.F.04 y R.F.05. Fanfics con un tag concreto
-- (para un fandom, se llama con el tipo 'fandom')
CREATE OR REPLACE PROCEDURE pFanficsPorTag(
    p_nombre VARCHAR(80), p_tipo ENUM('fandom','personaje','genero','extra'))
BEGIN
    SELECT f.fanficId, f.titulo, f.sinopsis, u.nombre AS autor
    FROM Fanfics f
    JOIN FanficsTags ft ON f.fanficId = ft.fanficId
    JOIN Tags t ON ft.tagId = t.tagId
    LEFT JOIN Usuarios u ON f.usuarioId = u.usuarioId
    WHERE t.nombre = p_nombre AND t.tipoTag = p_tipo;
END //
 
-- R.F.06. Fanfics de la biblioteca según el progreso
CREATE OR REPLACE PROCEDURE pBibliotecaPorProgreso(
    p_usuarioId INT, p_progreso ENUM('leido','leyendo','sinEmpezar'))
BEGIN
    SELECT f.fanficId, f.titulo, e.progreso, e.fecha
    FROM ElemsBiblios e
    JOIN Fanfics f ON e.fanficId = f.fanficId
    WHERE e.usuarioId = p_usuarioId AND e.progreso = p_progreso
    ORDER BY e.fecha DESC;
END //
 
-- R.F.07. Fanfics favoritos
CREATE OR REPLACE PROCEDURE pFavoritos(p_usuarioId INT)
BEGIN
    SELECT f.fanficId, f.titulo, f.sinopsis, e.progreso, e.fecha
    FROM ElemsBiblios e
    JOIN Fanfics f ON e.fanficId = f.fanficId
    WHERE e.usuarioId = p_usuarioId AND e.favorito = TRUE
    ORDER BY e.fecha DESC;
END //
 
-- R.F.08. Fanfics de un escritor con su nota media
CREATE OR REPLACE PROCEDURE pFanficsEscritor(p_usuarioId INT)
BEGIN
    SELECT fanficId, titulo, estado,
           fNumCapitulos(fanficId) AS numCapitulos,
           fValoracionMedia(fanficId) AS notaMedia
    FROM Fanfics
    WHERE usuarioId = p_usuarioId
    ORDER BY notaMedia DESC;
END //
 
-- R.F.09. Tags de un fanfic agrupados por tipo
CREATE OR REPLACE PROCEDURE pTagsFanfic(p_fanficId INT)
BEGIN
    SELECT t.tipoTag, GROUP_CONCAT(t.nombre ORDER BY t.nombre SEPARATOR ', ') AS tags
    FROM FanficsTags ft
    JOIN Tags t ON ft.tagId = t.tagId
    WHERE ft.fanficId = p_fanficId
    GROUP BY t.tipoTag
    ORDER BY t.tipoTag;
END //
 
-- R.F.10. Tags más repetidos en un fandom, con un mínimo de apariciones
CREATE OR REPLACE PROCEDURE pTagsPopularesFandom(p_fandom VARCHAR(80), p_minimo INT)
BEGIN
    SELECT t.tipoTag, t.nombre AS tag, COUNT(*) AS apariciones
    FROM Tags tf
    JOIN FanficsTags ftf ON tf.tagId = ftf.tagId   -- fanfics del fandom
    JOIN FanficsTags ft ON ft.fanficId = ftf.fanficId  -- sus demás tags
    JOIN Tags t ON t.tagId = ft.tagId
    WHERE tf.nombre = p_fandom AND tf.tipoTag = 'fandom'
      AND t.tipoTag <> 'fandom'
    GROUP BY t.tagId, t.tipoTag, t.nombre
    HAVING COUNT(*) >= p_minimo
    ORDER BY apariciones DESC, t.nombre;
END //
 
-- R.F.11. Hilos de un fanfic ordenados por número de respuestas
CREATE OR REPLACE PROCEDURE pHilosFanfic(p_fanficId INT)
BEGIN
    SELECT h.hiloId, u.nombre AS autor, h.contenido, h.fecha,
           fNumRespuestasHilo(h.hiloId) AS numRespuestas
    FROM Hilos h
    LEFT JOIN Usuarios u ON h.usuarioId = u.usuarioId
    WHERE h.fanficId = p_fanficId
    ORDER BY numRespuestas DESC;
END //
 
-- R.F.12. Hilos de un usuario
CREATE OR REPLACE PROCEDURE pHilosUsuario(p_usuarioId INT)
BEGIN
    SELECT h.hiloId, f.titulo AS fanfic, h.contenido, h.fecha
    FROM Hilos h
    JOIN Fanfics f ON h.fanficId = f.fanficId
    WHERE h.usuarioId = p_usuarioId
    ORDER BY h.fecha DESC;
END //

CREATE OR REPLACE PROCEDURE
  CrearFanfic(u INT, t VARCHAR(100), s TEXT,  e ENUM('enProceso', 'completado'))
BEGIN
    INSERT INTO Fanfics(titulo, sinopsis, estado,visitas, fechaInicio, fechaActualizacion)
    VALUES(t, s, e, 0, SYSDATE(), SYSDATE());

    SELECT 'Fanfic se ha creado' AS mensaje;
END//

CREATE OR REPLACE PROCEDURE
  BorrarFanfic(u INT,  f INT)
BEGIN
    DELETE FROM Fanfics WHERE fanficId = f;
    SELECT 'Fanfic borrado' AS mensaje;
END//

CREATE OR REPLACE PROCEDURE
  CrearUsuario(n VARCHAR(64), e VARCHAR(64), c VARCHAR(32))
BEGIN
    INSERT INTO Usuarios(nombre, email, contrasena)
    VALUES(n, e, c);

    SELECT 'Usuario registrado correctamente' AS mensaje;
END//


CREATE OR REPLACE PROCEDURE
  AnadirCapitulo(f INT, n INT, t VARCHAR(80), c TEXT)
BEGIN
    INSERT INTO Capitulo(idFanfic, numero, titulo,contenido, fechaPublicacion)
    VALUES(f, n, t, c, SYSDATE());

    SELECT 'Capitulo añadido correctamente' AS mensaje;
END//
  
CREATE OR REPLACE PROCEDURE
  EditarCapitulo(c INT, t VARCHAR(80), cont TEXT)
BEGIN
    IF (cont IS NOT NULL) THEN
        UPDATE Capitulo
        SET titulo = t,contenido = cont
        WHERE idCapitulo = c;

        SELECT 'Capitulo modificado' AS mensaje;
END//

CREATE OR REPLACE PROCEDURE pValorarFanfic(
    p_usuarioId INT, p_fanficId INT, p_puntuacion DECIMAL(3,1), p_texto TEXT)
BEGIN
    INSERT INTO Valoraciones (usuarioId, fanficId, puntuacion, texto, fecha)
    VALUES (p_usuarioId, p_fanficId, p_puntuacion, p_texto, CURDATE());
END //

CREATE OR REPLACE PROCEDURE GuardarBiblioteca(u INT, f INT, fav BOOLEAN)
BEGIN
    INSERT INTO ElemBiblios(idUsuario, idFanfic, fecha, progreso, favorito)
    VALUES(u, f, SYSDATE(), p , fav);

    SELECT 'Fanfic guardado en la biblioteca' AS mensaje;
END//

DELIMITER ;
