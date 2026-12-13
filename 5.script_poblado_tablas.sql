INSERT INTO Usuarios (nombre, email, contraseña, info, foto) VALUES
  -- Usuario con info y foto
  ('Yuri', 'yuri67@gmail.com', 'scissors#1F4n', 'lvl 19 || Escritora amateur', 'https://github.com/lussymoto/proyecto-curso-iissi1-2026-QRX6210/blob/main/assets/madokapfp.jpg')
  -- Usuario solo con info
  ('Vegeta777' , 'vegetareal@gmail.com', 'M1n3Cr4Ft', 'Hey, muy buenas a todos, guapísimos, aquí Vegetta777', NULL)
  -- Usuario solo con foto
  ('Tuxx', 'archlinux@gmail.com', 'camb1ate4LinuX', NULL, 'https://github.com/lussymoto/proyecto-curso-iissi1-2026-QRX6210/blob/main/assets/archpfp.jpg?raw=true')
  --Usuarios sin foto ni info
  ('Troll', 'troll999@gmail.com', 'C0nTr4S3ñ4', NULL, NULL)
  ('Finn', 'finn@gmail.com', 'elF1n4l', NULL, NULL)

INSERT INTO Fanfics (usuarioId, titulo, sinopsis, fechaInicio, fechaActualizacion, estado, visitas) VALUES
  -- id=1. De Yuri, enProceso, 1 capítulo
  (1, 'Lo que esconden las persianas', 'Una chica con un novio feliz se siente vacía y se da cuenta de que quien realmente le llena es su vecina nueva, tras la persiana.', '2026-09-01', NULL, 'enProceso', 120),
  -- id=2. De Vegeta777, completado, 2 capítulos (la sinopsis contiene "amor": prueba de R.F.03)
  (2, 'La casa 777', 'Un arquitecto novato debe construir su primera casa, y su estricto jefe le hace ver que del amor al odio hay un paso.', '2026-09-05', NULL, 'completado', 340),
  -- id=3. De Yuri, completado, 3 capítulos
  (1, 'Fuera del armario, dentro de tu corazón', 'Dos mejores amigas se dan cuenta de que su amistad no es como las demás, y poco a poco se van enamorando.', '2026-09-10', NULL, 'completado', 85),
  -- id=4. De Tuxx, cancelado, 1 capítulo (el título contiene "amor": prueba de R.F.03)
  (3, 'El Windows de mi linux', 'Usuario de arch y usuario de windows tienen discusiones acaloradas por cual es mejor sistema operativo, pero el amor se mete en medio.', '2026-09-20', NULL, 'cancelado', 15),
  -- id=5. De Tuxx, enProceso, sin capítulos ni sinopsis
  (3, 'Archventuras', NULL, '2026-10-02', NULL, 'enProceso', 0),
  -- id=6. Sin autor (su autor borró la cuenta: usuarioId NULL), 1 capítulo
  (NULL, 'Alfa en secreto', 'De día, es un chico normal con una vida normal, de noche esconde un gran secreto, es el mayor furro de su ciudad.', '2026-08-15', NULL, 'completado', 42);

INSERT INTO Tags (nombre, tipoTag) VALUES
  -- Fandoms
  ('Green yuri', 'fandom'),        -- id=1
  ('Sistemas Operativos', 'fandom'),          -- id=2
  ('My hero academia', 'fandom'),   -- id=3
  -- Personajes
  ('Bakugo Katsuki', 'personaje'),    -- id=4
  ('Mitsuki Koga', 'personaje'),       -- id=5
  -- Géneros
  ('comedia', 'genero'),         -- id=6
  ('drama', 'genero'),           -- id=7
  ('romance', 'genero'),         -- id=8
  -- Extras
  ('girls love', 'extra'),         -- id=9
  ('slow burn', 'extra'),        -- id=10
  -- Tag que ningún fanfic usa (prueba de R.F.04 con resultado vacío)
  ('terror', 'genero');        -- id=11

INSERT INTO FanficsTags (fanficId, tagId) VALUES
  -- f1: My hero academia, romance, girls love
  (1, 3), (1, 8), (2, 9)
  -- f2: My Hero Academia, drama, romance
  (2, 3), (2, 7), (2, 8) 
  -- f3: Green yuri, Mitsuki Koga, romance, slow burn
  (3, 1), (3, 5), (3, 8), (1, 10)
  -- f4: Sistemas Operativos, comedia, drama, romance
  (4, 2), (4, 6), (4, 7), (4, 8)
  -- f5: solo el fandom Sistemas Operativos
  (5, 2)
  -- f6: My hero academia, Bakugo Katsuki, drama
  (6, 3), (6, 4), (6, 7)
