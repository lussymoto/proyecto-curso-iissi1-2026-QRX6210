-- --------------------------------------------------------------------
-- TRIGGER 1: R.N.07 (Valorar Fanfics Ajenos)
-- Comprueba que un usuario no pueda valorar su propio fanfic.
-- --------------------------------------------------------------------
DELIMITER //
CREATE OR REPLACE TRIGGER tNoAutoValoracion
BEFORE INSERT ON Valoraciones FOR EACH ROW
BEGIN
    DECLARE autorFanficId INT;

    SET autorFanficId = (SELECT usuarioId
                         FROM Fanfics
                         WHERE fanficId = new.fanficId);

    IF (new.usuarioId = autorFanficId) THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 
            'R.N.07: Un usuario no puede valorar su propio fanfic';
    END IF;
END //
DELIMITER ;


-- --------------------------------------------------------------------
-- TRIGGER 2: R.N.04 (Conservación de fanfics)
-- Impide borrar un fanfic si está en la biblioteca de otro usuario.
-- --------------------------------------------------------------------
DELIMITER //
CREATE OR REPLACE TRIGGER tConservacionFanfics
BEFORE DELETE ON Fanfics FOR EACH ROW
BEGIN
    DECLARE totalBibliotecas INT;

    SET totalBibliotecas = (SELECT COUNT(*)
                            FROM ElemBiblio
                            WHERE fanficId = old.fanficId AND usuarioId != old.usuarioId);

    IF (totalBibliotecas > 0) THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 
            'R.N.04: No se puede borrar el fanfic porque esta en la biblioteca de otros usuarios';
    END IF;
END //
DELIMITER ;


-- --------------------------------------------------------------------
-- TRIGGER 3: R.N.03 (Creación de capítulos consecutivos)
-- Obliga a que los números de capítulos se creen en orden consecutivo.
-- --------------------------------------------------------------------
DELIMITER //
CREATE OR REPLACE TRIGGER tCapitulosConsecutivos
BEFORE INSERT ON Capitulos FOR EACH ROW
BEGIN
    DECLARE totalCapitulos INT;

    SELECT COUNT(*) INTO totalCapitulos
    FROM Capitulos
    WHERE fanficId = new.fanficId;

    IF (new.numero != totalCapitulos + 1) THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 
            'R.N.03: El capitulo debe ser consecutivo al ultimo publicado';
    END IF;
END //
DELIMITER ;


-- --------------------------------------------------------------------
-- TRIGGER 4: Fecha de actualización
-- Actualiza automáticamente la fecha del fanfic al añadir un capítulo.
-- --------------------------------------------------------------------
DELIMITER //
CREATE OR REPLACE TRIGGER tActualizarFechaFanfic
AFTER INSERT ON Capitulos FOR EACH ROW
BEGIN
    UPDATE Fanfics
    SET fechaActualizacion = SYSDATE()
    WHERE fanficId = new.fanficId;
END //
DELIMITER ;


-- --------------------------------------------------------------------
-- TRIGGER 5: Impedir Auto-Seguimiento de usuarios
-- Comprueba que un usuario no intente seguirse a sí mismo.
-- --------------------------------------------------------------------
DELIMITER //
CREATE OR REPLACE TRIGGER tNoAutoSeguimiento
BEFORE INSERT ON Seguidores FOR EACH ROW
BEGIN
    IF (new.seguidorId = new.seguidoId) THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 
            'Un usuario no puede seguirse a si mismo';
    END IF;
END //
DELIMITER ;
