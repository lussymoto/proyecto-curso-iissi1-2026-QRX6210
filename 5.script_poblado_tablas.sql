INSERT INTO Usuarios (nombre, email, contraseña, info, foto) VALUES
  -- Usuario con info y foto
  ('Yuri', 'yuri67@gmail.com', 'scissors#1F4n', 'lvl 19 || Escritora amateur', 'https://github.com/lussymoto/proyecto-curso-iissi1-2026-QRX6210/blob/main/assets/madokapfp.jpg'),
  -- Usuario solo con info
  ('Vegeta777' , 'vegetareal@gmail.com', 'M1n3Cr4Ft', 'Hey, muy buenas a todos, guapísimos, aquí Vegetta777', NULL),
  -- Usuario solo con foto
  ('Tuxx', 'archlinux@gmail.com', 'camb1ate4LinuX', NULL, 'https://github.com/lussymoto/proyecto-curso-iissi1-2026-QRX6210/blob/main/assets/archpfp.jpg?raw=true'),
  -- Usuarios sin foto ni info
  ('Troll', 'troll999@gmail.com', 'C0nTr4S3ñ4', NULL, NULL),
  ('Finn', 'finn@gmail.com', 'elF1n4l', NULL, NULL);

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
  (1, 3), (1, 8), (2, 9),
  -- f2: My Hero Academia, drama, romance
  (2, 3), (2, 7), (2, 8),
  -- f3: Green yuri, Mitsuki Koga, romance, slow burn
  (3, 1), (3, 5), (3, 8), (1, 10),
  -- f4: Sistemas Operativos, comedia, drama, romance
  (4, 2), (4, 6), (4, 7), (4, 8),
  -- f5: solo el fandom Sistemas Operativos
  (5, 2),
  -- f6: My hero academia, Bakugo Katsuki, drama
  (6, 3), (6, 4), (6, 7);

INSERT INTO Capitulos (fanficId, numero, titulo, contenido, fechaPublicacion) VALUES
  -- id=1. f1, capítulo 1
  (1, 1, 'Conociéndote', 'Ochako miró por su ventana, allí estaba su nueva vecina, sintió algo extraño que no sabía describir, y decidió que debía conocerla.', '2026-09-01'),
  -- id=2 y id=3. f2, capítulos 1 y 2 (el capítulo id=3 no tiene comentarios: prueba de R.F.01 con resultado vacío)
  (2, 1, 'Entre arcos y columnas', 'Todoroki se acababa de graduar como arquitecto e iba de camino a un puesto de trabajo que un amigo le recomendó, a conocer a su jefe.', '2026-09-05'),
  (2, 2, 'Los ladrillos rotos', 'La primera impresión que se llevó Todoroki de su jefe fue bastante mala, solo llevaba un día trabajando y ya habían discutido.', '2026-09-12'),
  -- id=4, id=5 e id=6. f3, capítulos 1, 2 y 3
  (3, 1, 'Unidas por un hilo', 'Mitsuki y Aya se conocían desde que eran pequeñas, y siempre habían estado la una al lado de la otra.', '2026-09-10'),
  (3, 2, 'Lo que me dice el corazón', 'Mitsuki agarró la mano de su mejor amiga, pero se sentía extraño, esta vez era distinto.', '2026-09-17'),
  (3, 3, 'La melodía que nos une', 'Ambas escuchaban aquel album que descubrieron hace años juntas, pero esta vez, la distacia se acortaba con cada nota.', '2026-09-24'),
  -- id=7. f4, capítulo 1
  (4, 1, 'Cortocircuitos', 'Entré a clase el primer dia y me senté al lado de un chico que estaba usando windows, que ingenuo.', '2026-09-20'),
  -- id=8. f6, capítulo 1
  (6, 1, 'Disfraces', 'Bakugo se encontraba en una situación complicada, sus amigos le picaban diciendole que nunca le había gustado ninguna chica, pero él sólo pensaba en sus amigos furros, en secreto.', '2026-08-15');

INSERT INTO Hilos (usuarioId, fanficId, contenido, fecha, inicioCita, finCita) VALUES
  -- id=1. Yuri sobre f2, con cita
  (1, 2, 'Me encanta la mecánica jefe-empleado que hay, primer capítulo y ya engancha.', '2026-09-13 18:30:00', 1, 38),
  -- id=2. Troll sobre f1, sin cita
  (4, 1, '¿Para cuándo el siguiente capítulo? Necesito de vuelta a mis lesbianas YA.', '2026-09-14 10:15:00', NULL, NULL),
  -- id=3. Finn sobre f2, sin cita (hilo sin respuestas)
  (5, 2, 'Pregunta tonta: ¿Cuántos capítulos hacen falta para que acaben la casa? xd.', '2026-09-15 20:00:00', NULL, NULL),
  -- id=4. Sin autor (usuario borrado) sobre f1 (hilo sin respuestas)
  (NULL, 1, 'Hilo antiguo: recopilación de teorías sobre la pareja final', '2026-09-02 09:00:00', NULL, NULL),
  -- id=5. Yuri sobre f3, con cita
  (1, 3, 'Estoy pensando en escribir otro fanfic similar, depende del apoyo que reciba este.', '2026-10-01 12:00:00', 4, 30);

INSERT INTO Comentarios (usuarioId, hiloId, capituloId, comentarioRespondidoId, contenido, fechaPublicacion) VALUES
  -- Comentarios en capítulos
  -- id=1. Vegeta777 en el capítulo 1 (f1)
  (2, NULL, 1, NULL, 'Me ha encantado el arranque, ¡quiero más!', '2026-09-02 08:00:00'),
  -- id=2. Finn en el capítulo 1 (f1)
  (5, NULL, 1, NULL, 'Necesito más sobre la mecánica de estas dos.', '2026-09-03 17:45:00'),
  -- id=3. Sin autor (usuario borrado) en el capítulo 1 (f1)
  (NULL, NULL, 1, NULL, 'Le falta drama.', '2026-09-04 11:20:00'),
  -- id=4. Tuxx en el capítulo 2 (f2, capítulo 2)
  (3, NULL, 2, NULL, 'Todoroki me recuerda a mí en mi primer trabajo, yo también me llevaba así con mi jefe y ahora es mi marido jajaja.', '2026-09-06 19:10:00'),
  -- id=5. Troll en el capítulo 4 (f3, capítulo 4)
  (4, NULL, 4, NULL, 'Primero.', '2026-09-11 07:30:00'),
  -- Comentarios en hilos
  -- id=6. Vegeta777 en el hilo 1
  (2, 1, NULL, NULL, 'Gracias por el apoyo, Yuri. Me alegra que te guste.', '2026-09-13 20:00:00'),
  -- id=7. Tuxx en el hilo 2
  (3, 2, NULL, NULL, 'Real, necesitamos que las lesbianas vuelvan YA.', '2026-09-14 12:00:00'),
  -- id=8. Finn en el hilo 2
  (5, 2, NULL, NULL, 'Ojalá lo actualice pronto.', '2026-09-14 13:30:00'),
  -- Respuestas a otros comentarios
  -- id=9. Yuri responde al comentario 6 (que a su vez está en el hilo 1)
  (1, NULL, NULL, 6, 'De nada, ¡sigo esperando tu siguiente capítulo!', '2026-09-13 21:15:00'),
  -- id=10. Vegeta777 responde al comentario 9 (respuesta a una respuesta)
  (2, NULL, NULL, 9, 'Prometido, lo subo este fin de semana.', '2026-09-13 22:00:00'),
  -- id=11. Yuri responde al comentario 1 (que está en un capítulo)
  (1, NULL, NULL, 1, 'Muchas gracias, Vegeta. Ahora mismo estoy escribiendo el siguiente capítulo.', '2026-09-02 10:00:00'),
  -- id=12. Troll responde al comentario 7 (que está en el hilo 2)
  (4, NULL, NULL, 7, 'No sé cómo vivía antes de leer este fanfic, necesitamos la continuación', '2026-09-14 14:00:00');

INSERT INTO Valoraciones (fanficId, usuarioId, puntuacion, texto, fecha) VALUES
  -- f1 (autora: Yuri)
  (1, 2, 8.5, 'Muy buen desarrollo de personaje', '2026-09-03'),
  (1, 3, 7.0, NULL, '2026-09-04'),
  (1, 5, 10.0, 'El mejor fanfic de togachako que he leído en mi vida.', '2026-09-05'),
  -- f2 (autor: Vegeta777)
  (2, 3, 7.8, 'Muy creativo.', '2026-09-14'),
  (2, 1, 8.0, NULL, '2026-09-15'),
  -- f3 (autora: Yuri)
  (3, 4, 9.5, 'Es maravilloso.', '2026-09-25'),
  (3, 5, 10.0, 'Una obra maestra.', '2026-09-26'),
  -- f4 (autor: Tuxx)
  (4, 2, 4.0, 'Se queda a medias, una pena que esté cancelado.', '2026-10-03'),
  -- f6 (sin autor)
  (6, 2, 5.5, NULL, '2026-09-30'),
  (6, 1, 7.5, 'Entretenido para ser anónimo.', '2026-10-01');
  -- f5 (autor: Tuxx) no tiene valoraciones: su nota media es NULL (prueba de R.F.08)

INSERT INTO ElemBiblios (fanficId, usuarioId, fecha, progreso, favorito) VALUES
  -- Biblioteca de Yuri (usuario 1): leyendo (favorito), leído, sin empezar
  (2, 1, '2026-09-13', 'leyendo', TRUE),
  (4, 1, '2026-09-28', 'leido', FALSE),
  (5, 1, '2026-10-05', 'sinEmpezar', FALSE),
  -- Biblioteca de Vegeta777 (usuario 2): leyendo f1 y f4
  (1, 2, '2026-09-02', 'leyendo', FALSE),
  (4, 2, '2026-09-21', 'leyendo', TRUE),
  -- Biblioteca de Tuxx (usuario 3): leído f2 (favorito), leyendo f1
  (2, 3, '2026-09-06', 'leido', TRUE),
  (1, 3, '2026-09-04', 'leyendo', FALSE),
  -- Biblioteca de Finn (usuario 5): leído f1 (favorito), sin empezar f4
  (1, 5, '2026-09-03', 'leido', TRUE),
  (4, 5, '2026-10-02', 'sinEmpezar', FALSE);
  -- Troll (usuario 4) no tiene nada en su biblioteca (prueba de R.F.06 y R.F.07 con resultado vacío)

INSERT INTO Seguidores (seguidorId, seguidoId) VALUES
  (1, 2),  -- Yuri sigue a Vegeta777
  (1, 3),  -- Yuri sigue a Tuxx
  (3, 1),  -- Tuxx sigue a Yuri
  (5, 1),  -- Finn sigue a Yuri
  (5, 2);  -- Finn sigue a Vegeta777
  -- Troll (usuario 4) no sigue a nadie (prueba de R.F.02 con resultado vacío)

