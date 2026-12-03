DELIMETER //

CREATE OR REPLACE PROCEDURE
  pValoracionMedia()
BEGIN
    SELECT f.fanficId, f.titulo,
           AVG(v.puntuacion) AS valoracionMedia
    FROM Fanfics f
    LEFT JOIN Valoraciones v
        ON f.fanficId = v.fanficId
    GROUP BY f.fanficId, f.titulo;
END//

CREATE OR REPLACE PROCEDURE
  pCrearFanfic(u INT, t VARCHAR(200), s TEXT,  e ENUM('enProceso', 'completado'))
BEGIN
    INSERT INTO Fanfics(titulo, sinopsis, estado,
                       visitas, fechaInicio, fechaActualizacion)
    VALUES(t, s, e, 0, SYSDATE(), SYSDATE());

    SELECT 'Fanfic creado correctamente' AS mensaje;
END//

CREATE OR REPLACE PROCEDURE
  pBorrarFanfic(IN u INT, IN f INT)
BEGIN
    DELETE FROM Fanfics WHERE fanficId = f;
    SELECT 'Fanfic borrado' AS mensaje;
END//

CREATE OR REPLACE PROCEDURE
  pCrearUsuario(n VARCHAR(100), e VARCHAR(150), c VARCHAR(100))
BEGIN
    DECLARE cantidad INT;

    SELECT COUNT(*) INTO cantidad
    FROM Usuarios
    WHERE email = e;

    IF (cantidad > 0) THEN
        SELECT 'Ese correo ya está registrado' AS mensaje;
    ELSE
        INSERT INTO Usuario(nombre, email, contrasena)
        VALUES(n, e, c);

        SELECT 'Usuario creado correctamente' AS mensaje;
    END IF;
END//

CREATE OR REPLACE PROCEDURE
  pAnadirCapitulo(f INT, n INT, t VARCHAR(200), c TEXT)
BEGIN
    DECLARE cantidad INT;

    SELECT COUNT(*) INTO cantidad
    FROM Capitulo
    WHERE idFanfic = f;

    IF (n = cantidad + 1) THEN
        IF (c IS NOT NULL AND c <> '') THEN
            INSERT INTO Capitulo(idFanfic, numero, titulo,
                                 contenido, fechaPublicacion)
            VALUES(f, n, t, c, SYSDATE());

            SELECT 'Capitulo añadido correctamente' AS mensaje;
        ELSE
            SELECT 'El capitulo no puede estar vacio' AS mensaje;
        END IF;
    ELSE
        SELECT 'El numero del capitulo no es correcto' AS mensaje;
    END IF;
END//
  
CREATE OR REPLACE PROCEDURE
  pEditarCapitulo(c INT, t VARCHAR(200), co TEXT)
BEGIN
    IF (co IS NOT NULL AND co <> '') THEN
        UPDATE Capitulo
        SET titulo = t,
            contenido = co
        WHERE idCapitulo = c;

        SELECT 'Capitulo modificado' AS mensaje;
    ELSE
        SELECT 'No se puede dejar el capitulo vacio' AS mensaje;
    END IF;
END//


/* RN.06 y RN.05: publicar un fanfic. */
CREATE OR REPLACE PROCEDURE
  pPublicarFanfic(f INT)
BEGIN
    IF (fPuedePublicar(f) = 1) THEN
        UPDATE Fanfic
        SET estado = 'completado',
            fechaActualizacion = SYSDATE()
        WHERE idFanfic = f;

        SELECT 'Fanfic publicado' AS mensaje;
    ELSE
        SELECT 'El fanfic no cumple los requisitos para publicarse' AS mensaje;
    END IF;
END//


CREATE OR REPLACE PROCEDURE
  pValorarFanfic(u INT, f INT, p DECIMAL(2,1), t TEXT)
BEGIN
    IF (fPuedeValorar(u, f) = 1) THEN
        INSERT INTO Valoracion(idUsuario, idFanfic, puntuacion, texto, fecha)
        VALUES(u, f, p, t, SYSDATE());

        SELECT 'Valoracion guardada' AS mensaje;
    ELSE
        SELECT 'No puedes valorar este fanfic' AS mensaje;
    END IF;
END//

CREATE OR REPLACE PROCEDURE
  pGuardarBiblioteca(u INT, f INT, fav BOOLEAN)
BEGIN
    INSERT INTO ElemBiblios(idUsuario, idFanfic, fecha, progreso, favorito)
    VALUES(u, f, SYSDATE(), 'sinEmpezar', fav);

    SELECT 'Fanfic guardado en la biblioteca' AS mensaje;
END//




DELIMITER ;
