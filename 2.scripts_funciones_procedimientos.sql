DELIMETER //

CREATE OR REPLACE PROCEDURE
  ValoracionMedia()
BEGIN
    SELECT fantic.fanficId, fantic.titulo, AVG(val.puntuacion)
    FROM Fanfics fantic
    LEFT JOIN Valoraciones val
        ON fantic.fanficId = val.fanficId 
    GROUP BY fantic.fanficId, fantic.titulo;
END//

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

----------------ESTAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA
CREATE OR REPLACE PROCEDURE
  PublicarFanfic(f INT)
BEGIN
    UPDATE Fanfic
    SET estado = 'completado'
    WHERE idFanfic = f;

    SELECT 'Fanfic publicado' AS mensaje;
END //

DELIMITER ;

----------------ESTAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA
CREATE OR REPLACE PROCEDURE
  ValorarFanfic(u INT, f INT, p DECIMAL(2,1), t TEXT)
BEGIN
    IF (fPuedeValorar(u, f) = 1) THEN
        INSERT INTO Valoracion(idUsuario, idFanfic, puntuacion, texto, fecha)
        VALUES(u, f, p, t, SYSDATE());

        SELECT 'Valoracion guardada' AS mensaje;
END//

CREATE OR REPLACE PROCEDURE
  GuardarBiblioteca(u INT, f INT, fav BOOLEAN)
BEGIN
    INSERT INTO ElemBiblios(idUsuario, idFanfic, fecha, progreso, favorito)
    VALUES(u, f, SYSDATE(), p , fav);

    SELECT 'Fanfic guardado en la biblioteca' AS mensaje;
END//

DELIMITER ;
