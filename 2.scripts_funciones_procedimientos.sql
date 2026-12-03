DELIMETER //
CREATE OR REPLACE PROCEDURE
  pValoracionMedia()
BEGIN
    SELECT f.fanficId, f.titulo,
           AVG(v.puntuacion) AS valoracionMedia
    FROM Fanfic f
    LEFT JOIN Valoracion v
        ON f.fanficId = v.fanficId
    GROUP BY f.fanficId, f.titulo;
END//
DELIMITER;
