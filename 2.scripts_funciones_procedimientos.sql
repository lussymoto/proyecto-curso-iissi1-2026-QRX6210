DELIMITER //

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

-- PROCEDIMIENTOS

CREATE OR REPLACE PROCEDURE pCrearFanfic(u INT, t VARCHAR(100), s TEXT,  e ENUM('enProceso', 'completado'))
BEGIN
    INSERT INTO Fanfics(p_usuarioId, titulo, sinopsis, estado,visitas, fechaInicio, fechaActualizacion)
    VALUES(u, t, s, e, 0, SYSDATE(), SYSDATE());

    SELECT 'Fanfic se ha creado' AS mensaje;
END//

CREATE OR REPLACE PROCEDURE
  BorrarFanfic(u INT,  f INT)
BEGIN
    DELETE FROM Fanfics WHERE fanficId = f;
    SELECT 'Fanfic borrado' AS mensaje;
END//

CREATE OR REPLACE PROCEDURE pCrearUsuario(n VARCHAR(64), e VARCHAR(64), c VARCHAR(32))
BEGIN
    INSERT INTO Usuarios(nombre, email, contraseña)
    VALUES(n, e, c);

    SELECT 'Usuario registrado correctamente' AS mensaje;
END//


CREATE OR REPLACE PROCEDURE
  AnadirCapitulo(f INT, n INT, t VARCHAR(80), c TEXT)
BEGIN
    INSERT INTO Capitulo(fanficId, numero, titulo, contenido, fechaPublicacion)
    VALUES(f, n, t, c, SYSDATE());

    SELECT 'Capitulo añadido correctamente' AS mensaje;
END//
  
CREATE OR REPLACE PROCEDURE
  EditarCapitulo(c INT, t VARCHAR(80), cont TEXT)
BEGIN
    IF (cont IS NOT NULL) THEN
        UPDATE Capitulo
        SET titulo = t,contenido = cont
        WHERE capituloId = c;

        SELECT 'Capitulo modificado' AS mensaje;
    END IF;
END//

CREATE OR REPLACE PROCEDURE pValorarFanfic(
    p_usuarioId INT, p_fanficId INT, p_puntuacion DECIMAL(3,1), p_texto TEXT)
BEGIN
    INSERT INTO Valoraciones (usuarioId, fanficId, puntuacion, texto, fecha)
    VALUES (p_usuarioId, p_fanficId, p_puntuacion, p_texto, CURDATE());
END //

CREATE OR REPLACE PROCEDURE pGuardarBiblioteca(u INT, f INT, p ENUM('leido', 'leyendo', 'sinEmpezar'), fav BOOLEAN)
BEGIN
    INSERT INTO ElemBiblios(usuarioId, fanficId, fecha, progreso, favorito)
    VALUES(u, f, SYSDATE(), p , fav);

    SELECT 'Fanfic guardado en la biblioteca' AS mensaje;
END//

DELIMITER ;
