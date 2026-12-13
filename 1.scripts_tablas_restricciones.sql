----------VAMOS A CREAR TABLAS ---------

--Borramos las tablas si ya existen

DROP TABLE IF EXISTS ElemsBiblios;
DROP TABLE IF EXISTS Seguimientos;
DROP TABLE IF EXISTS Comentarios;
DROP TABLE IF EXISTS Valoraciones;
DROP TABLE IF EXISTS Hilos;
DROP TABLE IF EXISTS Usuarios;
DROP TABLE IF EXISTS Capitulos;
DROP TABLE IF EXISTS FanficsTags;
DROP TABLE IF EXISTS Fanfics;
DROP TABLE IF EXISTS Tags;


-- Tabla Usuarios
CREATE TABLE Usuarios (
    usuarioId INT NOT NULL AUTO_INCREMENT,
    nombre VARCHAR(64) NOT NULL,
    email VARCHAR(64) NOT NULL,
    contrasena VARCHAR(32) NOT NULL,
    info TEXT,
    foto VARCHAR(500), -- Guarda el URL de la imagen
    PRIMARY KEY (usuarioId),
    UNIQUE (email)  -- RN.02. Un mismo correo electronico no puede crear más de una cuenta.
  
);

--Tabla Fanfics
CREATE TABLE Fanfics (
    fanficId INT NOT NULL AUTO_INCREMENT,
    usuarioId INT,
    titulo VARCHAR(100) NOT NULL,
    sinopsis TEXT,
    fecha_inicio DATE NOT NULL,
    fecha_actualizacion DATE,
    estado ENUM('enProceso' ,'completado', 'cancelado'),
    visitas INT NOT NULL,
  
    PRIMARY KEY (fanficId),
    FOREIGN KEY (usuarioId)
        REFERENCES Usuarios (usuarioId)
        ON DELETE SET NULL
        ON UPDATE CASCADE
);

--Tabla Tags
CREATE TABLE Tags(
    tagId INT NOT NULL AUTO_INCREMENT,
    nombre VARCHAR(80) NOT NULL,
    tipoTag ENUM('fandom','personaje','genero','extra'),
    
    PRIMARY KEY (tagId)
);


-- Tabla FanficsTags
-- Implementa la relación N:M entre Fanfics y Tags.
CREATE TABLE FanficsTags(
  fanficTagId INT NOT NULL AUTO_INCREMENT,
  fanficId INT NOT NULL,
  tagId INT NOT NULL,
  
  PRIMARY KEY (fanficTagId),
    
  FOREIGN KEY (fanficId)
      REFERENCES Fanfics (fanficId)
      ON DELETE CASCADE
      ON UPDATE CASCADE,

  
  FOREIGN KEY (tagId)
      REFERENCES Tags (tagId),
      ON DELETE RESTRICT
      ON UPDATE CASCADE,
  UNIQUE (fanficId, tagId)
  );

--Tabla Valoraciones--
--Es una Clase Relacion q se ve como una relacion N:M --
CREATE TABLE Valoraciones(
    valoracionId INT NOT NULL AUTO_INCREMENT,
    fanficId INT NOT NULL,
    usuarioId INT NOT NULL,
    puntuacion DECIMAL(3,1) NOT NULL,
    texto TEXT,
    fecha DATE NOT NULL,

    PRIMARY KEY (valoracionId),
    FOREIGN KEY (fanficId)
        REFERENCES Fanfics (fanficId)
        ON DELETE CASCADE
        ON UPDATE CASCADE,

    FOREIGN KEY (usuarioId)
        REFERENCES Usuarios(usuarioId)
        ON DELETE CASCADE
        ON UPDATE CASCADE,
    UNIQUE (fanficId,usuarioId),
    CHECK (puntuacion >= 0 AND puntuacion <= 10) --PUNTUACION ENTRE 0 Y 10
  );

--Tabla ElemsBiblios--
--Es una Clase Relacion q se ve como una relacion N:M --

CREATE TABLE ElemsBiblios(
    elembiblioId INT NOT NULL AUTO_INCREMENT,
    fanficId INT NOT NULL,
    usuarioId INT NOT NULL,
    fecha DATE NOT NULL,
    progreso ENUM('leido','leyendo','sinEmpezar'),
    favorito BOOLEAN NOT NULL,
  
    PRIMARY KEY (elembiblioId),

    FOREIGN KEY (fanficId)
        REFERENCES Fanfics (fanficId),
        ON DELETE CASCADE
        ON UPDATE CASCADE,
    FOREIGN KEY (usuarioId)
        REFERENCES Usuarios(usuarioId),
        ON DELETE CASCADE
        ON UPDATE CASCADE,
    UNIQUE (fanficId,usuarioId)
);

--Tabla Capitulos--
CREATE TABLE Capitulos(
    capituloId INT NOT NULL AUTO_INCREMENT,
    fanficId INT NOT NULL,
    numero INT NOT NULL,
    titulo VARCHAR(80) NOT NULL,
    contenido LONGTEXT NOT NULL,
    fechaPublicacion DATE NOT NULL,

    PRIMARY KEY (capituloId),

    FOREIGN KEY (fanficId)
        REFERENCES Fanfics (fanficId)
        ON DELETE CASCADE
        ON UPDATE CASCADE,
    CHECK (CHAR_LENGTH(TRIM(contenido)) > 0),  --RN 05 No se pueden publicar fanfics con capítulos vacíos
    CHECK (numero > 0)
);

--Tabla Hilos--
CREATE TABLE Hilos(
    hiloId INT NOT NULL AUTO_INCREMENT,
    usuarioId INT,
    fanficId INT NOT NULL,
    contenido TEXT NOT NULL,
    fecha DATETIME NOT NULL,
    inicioCita INT, -- (Opcional) El número del caracter del contenido donde empieza la cita
    finCita INT, -- (Opcional) El número del caracter donde acaba la cita
    
    PRIMARY KEY (hiloId),
    FOREIGN KEY (fanficId) REFERENCES Fanfics(fanficId)
        ON DELETE CASCADE  -- Aunque esto no debería ocurrir nunca porque no se puede borrar un fanfic que esté en la biblioteca de alguien.
        ON UPDATE CASCADE,
    FOREIGN KEY (usuarioId) REFERENCES Usuarios(usuarioId)
        ON DELETE SET NULL
        ON UPDATE CASCADE,

    CHECK (inicioCita < finCita)
);

--Tabla Comentarios--
CREATE TABLE Comentarios(
    comentarioId INT NOT NULL AUTO_INCREMENT,
    usuarioId INT,
    hiloId INT,
    capituloId INT,
    comentarioRespondidoId INT,
    contenido TEXT NOT NULL,
    fechaPublicacion DATETIME NOT NULL,
  
    PRIMARY KEY (comentarioId),
    FOREIGN KEY (usuarioId) REFERENCES Usuarios(usuarioId)
        ON DELETE SET NULL
        ON UPDATE CASCADE,
    FOREIGN KEY (capituloId) REFERENCES Capitulos(capituloId)
        ON DELETE CASCADE
        ON UPDATE CASCADE,
    FOREIGN KEY (hiloId) REFERENCES Hilos(hiloId)
        ON DELETE CASCADE
        ON UPDATE CASCADE,
    FOREIGN KEY (comentarioRespondidoId) REFERENCES Comentarios(comentarioId)
        ON DELETE CASCADE
        ON UPDATE CASCADE,

    CHECK ((hiloId IS NOT NULL) + (capituloId IS NOT NULL) + (comentarioRespondidoId IS NOT NULL) = 1), -- Solo puede ser no nulo uno de los tres
);
  
--Tabla Seguimientos--
-- Implementa la relación reflexiva N:M de Usuarios que siguen a Usuarios.
CREATE TABLE Seguimientos (
    seguidorId INT NOT NULL, --usuario
    seguidoId INT NOT NULL,  --escritor

    PRIMARY KEY (seguidorId, seguidoId),
   
        FOREIGN KEY (seguidorId)
        REFERENCES Usuarios(usuarioId)
        ON DELETE CASCADE
        ON UPDATE CASCADE,
    
        FOREIGN KEY (seguidoId)
        REFERENCES Usuarios(usuarioId)
        ON DELETE CASCADE
        ON UPDATE CASCADE,

) ;
