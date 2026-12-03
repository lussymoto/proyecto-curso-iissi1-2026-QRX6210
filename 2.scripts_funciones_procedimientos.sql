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
  pCrearFanfic(d INT, t VARCHAR(100), s TEXT, fi DATE, fa DATE, e ENUM('enProceso', 'completado', 'cancelado'))
BEGIN
  IF (fi IS NULL) THEN
    SET fi = SYSDATE();
  END IF;
  SET fa = SYSDATE();
  INSERT INTO Fanfics (fanficId, titulo, sinopsis, fechaInicio,
  fechaActualizacion, estado, visitas)
  VALUES (t, s, fi, fa, e, 0);
END //


    
DELIMITER;



/* 1. FUNCIONES */

/* RN.07: comprobar si un usuario puede valorar un fanfic. */
CREATE OR REPLACE FUNCTION
  fPuedeValorar(u INT, f INT)
RETURNS INT
BEGIN
    DECLARE propietario INT;

    SELECT idUsuario INTO propietario
    FROM Fanfic
    WHERE idFanfic = f;

    IF (propietario IS NULL) THEN
        RETURN 0;
    ELSE
        IF (propietario = u) THEN
            RETURN 0;
        ELSE
            RETURN 1;
        END IF;
    END IF;
END//


/* RN.04: comprobar si un usuario puede borrar un fanfic. */
CREATE OR REPLACE FUNCTION
  fPuedeBorrarFanfic(u INT, f INT)
RETURNS INT
BEGIN
    DECLARE propietario INT;
    DECLARE cantidad INT;

    SELECT idUsuario INTO propietario
    FROM Fanfic
    WHERE idFanfic = f;

    SELECT COUNT(*) INTO cantidad
    FROM ElemBiblio
    WHERE idFanfic = f
      AND idUsuario <> u;

    IF (propietario = u AND cantidad = 0) THEN
        RETURN 1;
    ELSE
        RETURN 0;
    END IF;
END//


/* RN.06 y RN.05: comprobar si un fanfic puede publicarse. */
CREATE OR REPLACE FUNCTION
  fPuedePublicar(f INT)
RETURNS INT
BEGIN
    DECLARE tituloFanfic VARCHAR(200);
    DECLARE cantidadTags INT;
    DECLARE cantidadCapitulos INT;

    SELECT titulo INTO tituloFanfic
    FROM Fanfic
    WHERE idFanfic = f;

    SELECT COUNT(*) INTO cantidadTags
    FROM FanficTag, Tag
    WHERE FanficTag.idTag = Tag.idTag
      AND FanficTag.idFanfic = f
      AND Tag.tipoTag = 'fandom';

    SELECT COUNT(*) INTO cantidadCapitulos
    FROM Capitulo
    WHERE idFanfic = f
      AND contenido IS NOT NULL
      AND contenido <> '';

    IF (tituloFanfic IS NOT NULL
        AND tituloFanfic <> ''
        AND cantidadTags >= 1
        AND cantidadCapitulos >= 1) THEN
        RETURN 1;
    ELSE
        RETURN 0;
    END IF;
END//


/* 2. PROCEDIMIENTOS */

/* RN.02: crear un usuario. */
CREATE OR REPLACE PROCEDURE
  pCrearUsuario(n VARCHAR(100), e VARCHAR(150), c VARCHAR(100))
BEGIN
    DECLARE cantidad INT;

    SELECT COUNT(*) INTO cantidad
    FROM Usuario
    WHERE email = e;

    IF (cantidad > 0) THEN
        SELECT 'Ese correo ya está registrado' AS mensaje;
    ELSE
        INSERT INTO Usuario(nombre, email, contrasena)
        VALUES(n, e, c);

        SELECT 'Usuario creado correctamente' AS mensaje;
    END IF;
END//


/* Crear un fanfic. */
CREATE OR REPLACE PROCEDURE
  pCrearFanfic(u INT, t VARCHAR(200), s TEXT)
BEGIN
    INSERT INTO Fanfic(idUsuario, titulo, sinopsis, estado,
                       visitas, fechaInicio, fechaActualizacion)
    VALUES(u, t, s, 'enProceso', 0, SYSDATE(), SYSDATE());

    SELECT 'Fanfic creado correctamente' AS mensaje;
END//


/* RN.03: añadir un capítulo. */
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


/* RN.05: editar un capítulo. */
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


/* RN.07: valorar un fanfic. */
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


/* Guardar un fanfic en la biblioteca. */
CREATE OR REPLACE PROCEDURE
  pGuardarBiblioteca(u INT, f INT, fav INT)
BEGIN
    INSERT INTO ElemBiblio(idUsuario, idFanfic, fecha, progreso, favorito)
    VALUES(u, f, SYSDATE(), 'sinEmpezar', fav);

    SELECT 'Fanfic guardado en la biblioteca' AS mensaje;
END//


/* RN.04: borrar un fanfic. */
CREATE OR REPLACE PROCEDURE
  pBorrarFanfic(u INT, f INT)
BEGIN
    IF (fPuedeBorrarFanfic(u, f) = 1) THEN
        DELETE FROM Fanfic
        WHERE idFanfic = f;

        SELECT 'Fanfic borrado' AS mensaje;
    ELSE
        SELECT 'No puedes borrar este fanfic' AS mensaje;
    END IF;
END//

DELIMITER ;
