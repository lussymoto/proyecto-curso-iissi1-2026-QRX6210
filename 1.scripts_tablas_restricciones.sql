----------VAMOS A CREAR TABLAS YUPI---------

--Borramos las tablas si ya existen

DROP TABLE IF EXISTS Usuarios;
DROP TABLE IF EXISTS Fanfics;
DROP TABLE IF EXISTS Tags;
DROP TABLE IF EXISTS FanficsTags;
DROP TABLE IF EXISTS Valoraciones;
DROP TABLE IF EXISTS ElemsBiblios;
DROP TABLE IF EXISTS Hilos;
DROP TABLE IF EXISTS Comentarios;
DROP TABLE IF EXISTS Capitulos;
DROP TABLE IF EXISTS Seguimientos;

-- Tabla Usuarios
CREATE TABLE Usuarios (
    usuario_id INT NOT NULL AUTO_INCREMENT,
    nombre VARCHAR(64) NOT NULL,
    email VARCHAR(64) NOT NULL,
    contrasena VARCHAR(32) NOT NULL,
    info TEXT,
    foto VARCHAR(500), -- Guarda el URL de la imagen
    PRIMARY KEY (usuario_id),
    UNIQUE (email)  -- RN.02. Un mismo correo electronico no puede crear más de una cuenta.
  --HAY Q HACER CONTRAINT?????????????
);

--Tabla Fanfics
CREATE TABLE Fanfics (
  fanfic_id INT NOT NULL AUTO_INCREMENT,
  usuario_id INT,
  titulo VARCHAR(100) NOT NULL,
  sinopsis TEXT,
  fecha_inicio DATE NOT NULL,
  fecha_actualizacion DATE,
  estado ENUM('enProceso' ,'completado', 'cancelado')
  visitas INT NOT NULL,
  
  PRIMARY KEY (fanfic_id),
  FOREIGN KEY (usuario_id)
      REFERENCES Usuarios (usuario_id)
      ON DELETE SET NULL
      ON UPDATE CASCADE
);

--Tabla Tags
CREATE TABLE Tags(
  tag_id INT NOT NULL AUTO_INCREMENT,
  nombre VARCHAR(80) NOT NULL,
  tipoTag ENUM('fandom','personaje','genero','extra')
);


-- Tabla FanficsTags
-- Implementa la relación N:M entre Fanfics y Tags.
CREATE TABLE FanficsTags(
  fanficTag_id INT NOT NULL AUTO_INCREMENT,
  fanfic_id INT NOT NULL,
  tag_id INT NOT NULL,
  
  PRIMARY KEY fanficTag_id,
  FOREIGN KEY (fanfic_id)
      REFERENCES Fanfics (fanfic_id),

  
  FOREIGN KEY (tag_id)
      REFERENCES Tags (tag_id)

  UNIQUE (fanfic_id, tag_id)
  );

--Tabla Valoraciones--
--Es una Clase Relacion q se ve como una relacion N:M --
CREATE TABLE Valoraciones(
  valoracion_id INT NOT NULL AUTO_INCREMENT,
  fanfic_id INT NOT NULL,
  usuario_id INT NOT NULL,
  puntuacion DECIMAL(3,2) NOT NULL,
  texto TEXT,
  fecha DATE NOT NULL,

  PRIMARY KEY (valoracion_id),
  FOREIGN KEY (fanfic_id)
      REFERENCES Fanfics (fanfic_id),

  FOREIGN KEY (usuario_id)
      REFERENCES Usuarios(usuario_id),

  UNIQUE (fanfic_id,usuario_id)
  );

--Tabla ElemsBiblios--
--Es una Clase Relacion q se ve como una relacion N:M --

CREATE TABLE ElemsBiblios(
  elembiblio_id INT NOT NULL AUTO_INCREMENT,
  fanfic_id INT NOT NULL,
  usuario_id INT NOT NULL,
  fecha DATE NOT NULL,
  progreso ENUM('leido','leyendo','sinEmpezar'),
  favorito BOOLEAN NOT NULL,
  
  PRIMARY KEY (elembiblio_id),

  FOREIGN KEY (fanfic_id)
      REFERENCES Fanfics (fanfic_id),

  FOREIGN KEY (usuario_id)
      REFERENCES Usuarios(usuario_id),

  UNIQUE (fanfic_id,usuario_id)
  );

--Tabla Capitulos--
CREATE TABLE Capitulos(
  capitulo_id INT NOT NULL AUTO_INCREMENT,
  fanfic_id INT NOT NULL,
  numero INT NOT NULL,
  titulo VARCHAR(80) NOT NULL,
  contenido LONGTEXT NOT NULL,
  fechaPublicacion DATE NOT NULL,

  PRIMARY KEY (capitulo_id),

  FOREIGN KEY (fanfic_id)
      REFERENCES Fanfics (fanfic_id)
      ON DELETE CASCADE
      ON UPDATE CASCADE
  );

--Tabla Hilos--
CREATE TABLE Hilos(
  hilo_id INT NOT NULL AUTO_INCREMENT,
  usuario_id INT,
  fanfic_id INT NOT NULL,
  fecha DATETIME NOT NULL,
  contenido TEXT NOT NULL,
  inicioCita INT, -- (Opcional) El número del caracter del contenido donde empieza la cita
  finCita INT, -- (Opcional) El número del caracter donde acaba la cita
  texto TEXT,
  PRIMARY KEY (hilo_id),
    FOREIGN KEY (fanficId) REFERENCES Fanfics(fanfic_id)
        ON DELETE CASCADE -- Aunque esto no debería ocurrir nunca porque no se puede borrar un fanfic que esté en la biblioteca de alguien.
        ON UPDATE CASCADE,
    FOREIGN KEY (usuarioId) REFERENCES Usuarios(id)
        ON DELETE SET NULL
        ON UPDATE CASCADE
);

--Tabla Comentarios--
CREATE TABLE Comentarios(
  comentario_id INT NOT NULL AUTO_INCREMENT,
  usuario_id INT,
  hilo_id INT NOT NULL,
  capitulo_id NOT NULL,
  comentarioRespondido_id NOT NULL,
  contenido TEXT,
  fechaPublicacion DATETIME NOT NULL,
  
  PRIMARY KEY (comentario_id),
    FOREIGN KEY (usuario_id) REFERENCES Usuarios(usuario_id)
        ON DELETE SET NULL
        ON UPDATE CASCADE,
    FOREIGN KEY (capitulo_id) REFERENCES Capitulos(capitulo_id)
        ON DELETE CASCADE
        ON UPDATE CASCADE,
    FOREIGN KEY (hilo_id) REFERENCES Hilos(hilo_id)
        ON DELETE CASCADE
        ON UPDATE CASCADE,
    FOREIGN KEY (comentarioRespondidoId) REFERENCES Comentarios(comentario_id)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);
  
--Tabla Seguimientos--
-- Implementa la relación reflexiva N:M de Usuarios que siguen a Usuarios.
