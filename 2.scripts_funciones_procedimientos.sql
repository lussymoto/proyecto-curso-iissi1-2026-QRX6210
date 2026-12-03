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
