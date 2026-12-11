# Kogacat

## Miembros del grupo L3-ABS-6

1. García Cabeza, Lucía
1. Mao, Yanxi
1. Farahat, Amal
1. Gaitán Severo, Jorge

## 1. Introducción al problema

Cuando se trata de preservar historias, suele ser la fama de la propia obra la que se encarga de que no se olvide. Sin embargo, la cantidad de fanfics que pueden surgir a partir de una historia puede ser enorme, facilitando que muchos de ellos se pierdan en la abundancia de la nube. Nuestro objetivo es conservar todos y cada uno de ellos, aportando las herramientas suficientes para descubrir o encontrar justo el fanfic que uno está buscando.
Nuestros usuarios incluyen a cualquiera que disfrute con la lectura, escritura o discusión de fanfics.

**Prototipo de la Interfaz (estructura)**

<img width="700" alt="Proyecto IISSI1_page-0001" src="https://github.com/user-attachments/assets/d94e4d36-d1d6-4258-b2fb-a7035e35034a" />

Esperamos organizar los servicios ofrecidos en una barra vertical a la izquierda, con la siguiente jerarquía:

- Home: Apartado para descubrir fanfics
- Biblioteca: Espacio para visualizar los fanfics que el usuario:
  - quiere leer
  - está leyendo
  - ha terminado de leer
  - ha marcado como favoritos
- Comunidad: Contiene los espacios para acceder a:
  - Escritores
  - Fandoms
  - Hilos

<table>
  <tr>
    <th>Los fanfics que este ha escrito el usuario se guardan por separado:</th>
    <th>Interfaz esperada para la lectura de un fanfic:</th>
  </tr>
  <tr>
    <td><img width="600" alt="Proyecto IISSI1_page-0003" src="https://github.com/user-attachments/assets/fc91b561-c687-46a8-b115-68686795e44a" /></td>
    <td><img width="600" alt="Proyecto IISSI1_page-0009" src="https://github.com/user-attachments/assets/2cbfefcd-4a49-4fbb-b101-a7ffd3443f41" /></td>
  </tr>
</table>


## 2. Glosario de términos 

(Ordenados alfabéticamente)

- Comentario: Valoración u opinión sobre el capítulo de un fanfic.
- Crítico: Usuario que escribe comentarios o hilos y/o responde a ellos.
- Escritor: Usuario que publica fanfics.
- Fandom: Un tag de carácter obligatorio. Indica la comunidad de fans detrás de un fenómeno, obra, artista, serie, película, videojuego o personalidad específica.
- Fanfic (Fan-fiction): Historia ficticia escrita por fans sobre otra historia ficticia; ya sea sobre una serie, película, cómic, etc...
- Hilo: Espacio de discursión e intercambio de opiniones sobre un fanfic.
- Lector: Usuario que lee fanfics y/o publica comentarios e hilos.
- Tag: Etiqueta que identifica una característica de un fanfic.

## 3. Visión general del sistema

### 3.1. Requisitos generales

#### R.G.01. Gestión de Historias

Como usuario, 
quiero poder crear y publicar mis propias historias, 
enontrar y leer historias publicadas por otros usuarios, 
y guardar aquellas que me interesen.

#### R.G.02. Gestión de comentarios

Como lector,
quiero poder comentar las historias, 
para compartir mi opinión.

#### R.G.03. Gestión de usuarios

Como usuario,
quiero poder personalizar mi perfil y visualizar los perfiles de otros usuarios.

### 3.2. Usuarios del sistema

Tenemos solo un tipo de usuario, el cual puede adoptar distintos roles simultáneamente, dependiendo de lo que busque del servicio en ese momento.
- Lector:
Aquellos interesados en leer obras de otros usuarios.
- Escritor:
Aquellos interesados en crear y publicar sus propias obras.
- Crítico:
Aquellos interesados en la discusión de obras y en expresar su opinión sobre ellas.

Todos estos pueden ser un mismo usuario, aunque entendemos que un crítico también debe ser un lector a la fuerza.

## 4. Catálogo de requisitos

### 4.1. Requisitos funcionales

#### R.F.01. Consultar Comentarios por Capítulo

Como usuario,
quiero leer todos los comentarios que se hayan dejado en un capítulo concreto de un fanfic.

**Prueba de aceptación**
- Se selecciona un capítulo con comentarios y se listan todos indicando autor, texto y fecha.
- Se selecciona un capítulo sin comentarios y la lista se muestra vacía.

#### R.F.02. Consultar Escritores seguidos

Como usuario,
quiero poder consultar la lista de los usuarios a los que estoy siguiendo.

**Prueba de aceptación**
- El sistema muestra el listado de usuarios a los que el usuario activo sigue.
- Si el usuario no sigue a nadie, el listado aparece vacío.

#### R.F.03. Consultar Fanfics por Título o Descripción

Como lector,
quiero buscar fanfics introduciendo una palabra o fragmento que coincida con el título o la descripción del fanfic.

**Prueba de aceptación**
- Se busca con un texto y aparecen solo los fanfics que lo contengan en su título o descripción.
- Se busca con el texto vacío y aparecen todos los fanfics.

#### R.F.04. Consultar Fanfics por Tag

Como lector,
quiero obtener el listado de fanfics asociados a un tag específico (personaje, género o extra).

**Prueba de aceptación**
- Se selecciona un tag y se muestran todos los fanfics vinculados a él.
- Si ningún fanfic tiene ese tag asignado, el resultado es vacío.

#### R.F.05. Consultar Fanfics por Fandom

Como lector,
quiero obtener el listado de fanfics asociados a un tag de tipo fandom.

**Prueba de aceptación**
- Se selecciona un fandom y se devuelven todos los fanfics clasificados bajo el mismo.

#### R.F.06. Consultar Fanfics en la Biblioteca
Como lector,  
quiero consultar las historias de mi biblioteca filtrando según su estado ("sinEmpezar", "leyendo", "leido"),  
para organizar mis lecturas pendientes y completadas.

**Prueba de aceptación:**
- Se aplica el filtro de estado y se devuelven exclusivamente los fanfics de la biblioteca del usuario con ese estado asignado.
- Si el usuario ha marcado ningún fanfic como favorito, la lista estará vacía.

#### R.F.07. Consultar Fanfics Favoritos

Como lector,
quiero consultar la lista de historias que he marcado como favoritas,
para acceder rápidamente a ellas.

**Prueba de aceptación**
- Se listan únicamente los fanfics añadidos a la biblioteca del usuario que se han marcado como favoritos.

#### R.F.08. Consultar Fanfics por Escritor

Como lector,
quiero poder acceder a todos los fanfics que haya hecho un único usuario, cada fanfic junto con la media de todas las valoraciones que tenga.

**Prueba de aceptación**
- Se listan los fanfics cuyo autor sea el usuario seleccionado.
- En caso de seleccionar un usuario sin fanfics, la lista se muestra vacía.

#### R.F.09. Consultar Tags de un Fanfic

Como usuario,
quiero poder visualizar todos los tags de un fanfic, agrupados por el tipo de tag.

**Prueba de aceptación**
- Se consulta un fanfic y sus etiquetas se muestran agrupadas y diferenciadas por tipo.

#### R.F.10. Consultar Tags más populares de un Fandom

Como lector,
quiero poder consultar los tags que más se repitan en un mismo fandom (usados en un mínimo de historias).

**Prueba de aceptación:**
- Se seleccionan los tags asociados a fanfics de un fandom cuyas apariciones superen el mínimo fijado.

#### R.F.11. Consultar Hilos de un fanfic

Como usuario,
quiero poder ver todos los hilos que se han hecho a partir de un fanfic, ordenados por el número de respuestas que tengan.

**Prueba de aceptación**
- Se listan los hilos asociados a un fanfic mostrando el total de respuestas de cada uno, ordenados descendentemente por dicho total.
- Si el fanfic no tiene hilos, se muestra una lista vacía.

#### R.F.12. Consultar Hilos de un Usuario

Como usuario,
quiero poder acceder a todos los hilos escritos por un único usuario,
para ver su opinión sobre varios fanfics.

**Prueba de aceptación**
- Se listan los hilos cuyo autor sea el usuario seleccionado.
- En caso de seleccionar un usuario sin hilos, la lista se muestra vacía.


#### 4.1.1. Requisitos de información

##### R.I.01. Información fanfics 

Como lector, 
quiero disponer de la siguiente información sobre los fanfics:

- Título del fanfic
- Descripción
- Autor
- Fandom al que pertenece
- Tags asociados (personajes, género y tags adicionales)
- Fecha de publicación
- Estado del fanfic (en curso o finalizado)
- Número de capítulos actual
- Capítulos que contenga

**Prueba de aceptación**
- Se abre un fanfic y aparecen su título, autor, descripción, fandom y tags asociados, seguido de sus capítulos.
- Se crea un fanfic y automáticamente aparece en la lista de fanfics creados por ese usuario y en la lista de fanfics que pertenecen a su fandom asociado.
- Se añaden tags a un fanfic y el fanfic aparece en la lista de fanfics con ese tag.
- Se elimina algún tag del fanfic y este desaparece de la lista de fanfics con ese tag.
- Se comprueba que aparecen la fecha de publicación, el número de capítulos y si el fanfic está en curso o finalizado.

##### R.I.02. Información usuarios 

Como usuario, 
quiero disponer de la siguiente información relacionada con mi cuenta:

- Nombre de usuario
- Contraseña
- Fanfics publicados por mí
- Fanfics de mi biblioteca
- Por cada fanfic de mi biblioteca:
  - Si está sin empezar la lectura, en proceso, o leído
  - Si está marcado como favorito o no
- Escritores seguidos
- Hilos guardados

**Prueba de aceptación**
- Se crea una cuenta y se comprueba que aparecen correctamente el nombre de usuario y la contraseña.
- Se publican y se marcan fanfics como favoritos y aparecen en la información del usuario.
- Se sigue a un escritor y se guarda un hilo, y ambos aparecen en la información del usuario.

##### R.I.03. Información capítulos de un fanfic

Como lector, 
quiero disponer de la siguiente información sobre los capítulos de un fanfic:

- Título del capítulo
- Número de capítulo
- Contenido
- Fecha de publicación
- Comentarios realizados en el capítulo

**Prueba de aceptación**
- Se crea un capítulo y aparecen su título, número, contenido y fecha de publicación.
- Se añaden comentarios a un capítulo y aparecen asociados a ese capítulo.
- Se modifican los datos de un capítulo y se comprueba que la información mostrada se actualiza correctamente.

##### R.I.04. Información de los hilos

Como lector, 
quiero disponer de la siguiente información sobre los hilos de un fanfic:

- Título del hilo
- Usuario que lo ha creado
- Fanfic relacionado
- Contenido
- Fecha de creación
- Respuestas de otros usuarios

**Prueba de aceptación**
- Se crea un hilo y aparecen su título, usuario que lo creó, fanfic relacionado, contenido y fecha.
- Se añaden respuestas a un hilo y aparecen correctamente.
- Se consulta un hilo y se comprueba que toda la información aparece asociada al fanfic correspondiente.

##### R.I.05. Información de los comentarios

Como lector,
quiero disponer de la siguiente información sobre los comentarios de un capítulo:

- Usuario que lo ha escrito
- Contenido
- Fanfic del capítulo asociado
- Si ha sido editado o no

**Prueba de aceptación**
- Se crea un comentario y aparece en la lista de comentarios escritos por ese usuario.
- Se elimina un comentario y deja de aparecer la lista de comentarios escritos por ese usuario y la lista de comentarios del capítulo.
- Se edita un comentario y aparece como editado

##### R.I.06. Información de los tags

Como usuario,
quiero disponer de la siguiente información sobre un tag:

 - Tipo (fandom, personaje, genero o extra)
 - Nombre del tag

##### R.I.07. Información de las valoraciones

Como usuario, 
quiero disponer de la siguiente información sobre una valoración:

  - Puntuación
  - Descripción (si contiene)
  - Fecha
  - Usuario asociado
  - Fanfic asociado 

#### 4.1.2. Reglas de negocio

##### R.N.01. Permisos sin registrarse

Como desarrollador de la página,
quiero que un usuario que no esté registrado sólo pueda actuar como lector,
para que no se puedan publica fanfics, hilos y comentarios sin asociarlos a una cuenta.

**Prueba de aceptación**
- Un usuario se registra y puede publicar fanfics, crear hilos, hacer valoraciones y comentarios, y guardar fanfics en su biblioteca.
- Un usuario no registrado únicamente puede leer fanfics, capítulos, hilos y comentarios.

##### R.N.02. Número de cuentas por correo

Como desarrollador de la página,
quiero que un mismo correo electrónico no pueda crear más de una cuenta.

**Prueba de aceptación**
- Un usuario puede registrarse con un correo electrónico que no esté registrado.
- El sistema no permite registrar una cuenta con un correo electrónico ya utilizado.
- Si se intenta utilizar un correo ya registrado, el sistema muestra un mensaje de error.

##### R.N.03. Creación de capítulos consecutivos

Como desarrollador de la página,
quiero que el número de un capítulo no pueda ser mayor a la cantidad de capítulos que tiene el fanfic,
para que todos los capítulos publicados sean consecutivos.

**Prueba de aceptación**
- El primer capítulo de un fanfic se publica con el número 1.
- El sistema permite publicar capítulos siguiendo el orden consecutivo.
- El sistema impide publicar un capítulo si su número salta uno o varios capítulos anteriores.

##### R.N.04. Conservación de fanfics

Como desarrollador de la página,
quiero que un usuario sólo pueda borrar un fanfic que ha escrito si ese fanfic no se encuentra en la biblioteca de ningún otro usuario,
para evitar que los usuarios pierdan acceso a fanfics que ya conocían.

**Prueba de aceptación**
- Un usuario puede borrar un fanfic propio si ningún otro usuario lo tiene en su biblioteca.
- El sistema impide borrar un fanfic si otro usuario lo tiene en su biblioteca.
- Si se intenta borrar un fanfic que está en otra biblioteca, el sistema muestra un mensaje de error.

##### R.N.05. Capítulos vacíos

Como desarrollador de la página,
quiero que no se puedan publicar fanfics con capítulos vacíos, ni editar un capítulo para vaciarlo.

**Prueba de aceptación**
- El sistema permite publicar capítulos que contienen texto.
- El sistema impide publicar capítulos vacíos o que solo contengan espacios en blanco.
- El sistema impide guardar la edición de un capítulo si su contenido queda vacío.

##### R.N.06. Requisitos para Publicar Fanfics

Como desarrollador de la página,
quiero que un fanfic no pueda publicarse sin tener un título y al menos un fandom asociado.

**Prueba de aceptación**
- El sistema permite publicar un fanfic que tenga título y al menos un fandom asociado.
- El sistema impide publicar un fanfic sin título.
- El sistema impide publicar un fanfic sin ningún fandom asociado.

##### R.N.07. Valorar Fanfics Ajenos

Como desarrollador de la página,
quiero que un usuario solo pueda valorar fanfics que no ha creado.

**Prueba de aceptación**
- Un usuario trata de valorar un fanfic de otro usuario y el sistema se lo permite.
- Un usuario trata de hacer una valoración de su propio fanfic y el sistema no le deja.

##### R.N.08. Valorar Fanfics Ajenos

Como desarrollador de la página,
quiero que un comentario no pueda responder a más de una entidad (hilo, capítulo, comentario) a la vez.

**Prueba de aceptación**
- Un usuario no es capaz de asignar el mismo comentario a dos hilos, o a un hilo y un comentario, etc...
- Un usuario trata de escribir un comentario asignado a sólo una entidad y puede.
- Un usuario trata de escribir dos comentarios con el mismo texto y puede.

### 4.2. Mapa de historias de usuario (opcional)

### 4.3. Requisitos no funcionales (opcional)

**R.N.F.01. Tiempo de respuesta**

Como lector, 
quiero que la página cargue rápidamente,
para no tener que esperar demasiado al buscar o leer fanfics.

**R.N.F.02. Disponibilidad**

Como escritor, 
quiero que la página esté disponible la mayor parte del tiempo, 
para poder publicar y actualizar mis fanfics cuando quiera.

**R.N.F.03. Seguridad**

Como usuario,
quiero que mi cuenta y contraseña estén protegidas, 
para evitar que otras personas puedan acceder a mi cuenta.

**R.N.F.04. Compatibilidad**

Como lector, 
quiero poder utilizar la página desde diferentes navegadores, 
para poder leer fanfics independientemente del navegador que utilice.

-- fin entregable 1 --

## 5. Modelo conceptual

### 5.1. Diagramas de clases UML

<img width="1291" height="1064" alt="Diagrama de clases UML" src="assets/Diagrama de clases UML.png" />


### 5.2. Escenarios de prueba

#### 5.2.1 Diagrama de objetos UML

<img width="2200" height="1431" alt="Diagrama de objetos UML" src="assets/Diagrama de objetos UML.png" />


#### 5.2.2 Descripción textual

En este escenario de prueba, tenemos a tres usuarios: u1 (snail_snake), u2 (Sh4kesp3are) y u3 (AmanteProsa). Los tres tienen su nombre, email y contraseña.

- u1 y u2 tienen un fanfic creado (f1 y f2). u3 no ha creado ninguno.
- u1 sigue a u2.
- u1 y u3 tienen un fanfic almacenado en su biblioteca, que resulta ser f2. u2 no ha leído ni guardado ninguno.
- El fanfic de u1 (f1) tiene:
  - 1 capítulo
  - Su tag obligatorio de tipo Fandom ("Bad guys")
  - Un tag de tipo Personaje ("Mr. Snake")
  - Un tag de tipo Género ("comedia")
- El fanfic de u2 (f2) tiene:
  - 2 capítulos
  - Su tag obligatorio de tipo Fandom ("Hamlet")
  - El mismo tag de tipo Género ("comedia"), ambos fanfics comparten el tag
  - Un tag de tipo Extra ("en prosa")
- u3 ha dejado un comentario en el Capítulo 1 (c1) de f2 y ha dejado una valoración en el fanfic con una puntuación de 7,8.
- u1 ha empezado un hilo (h1) sobre f2.
- u2 ha dejado un comentario en el hilo h1 sobre su fanfic, y u1 le ha contestado con un nuevo comentario.


## 6. Matrices de trazabilidad

- Matriz de trazabilidad entre los elementos del modelo conceptual y los requisitos.

|          | Usuario    | Fanfic     | Valoración | Comentario | Tag        | ElemBiblio | Capitulo   | Hilo       |
|:---------|:-----------|:-----------|:-----------|:-----------|:-----------|:-----------|:-----------|:-----------|
| R.I.01   | X           | X          |           |            | X          |            | X          |            |
| R.I.02   | X           |X            |            |            |            |X            |            |X            |
| R.I.03   |             |X            |            | X          |            |            | X          |            |
| R.I.04   |X            |X            |            |            |            |            |            | X          |
| R.I.05   |X            | X           |            | X          |            |            |X            |            |
| R.I.06   |             |             |            |            | X          |            |            |            |
| R.I.07   |X            |X            | X          |            |            |            |            |            |
| R.F.01   |            |X            |            | X           |            |            | X           |            |
| R.F.02   | X           |            |            |            |            |            |            |            |
| R.F.03   |            |X            |            |            |            |            |            |            |
| R.F.04   |            |X            |            |            | X           |            |            |            |
| R.F.05   |            |X            |            |            |X            |            |            |            |
| R.F.06   |X            |X            |            |            |            |X            |            |            |
| R.F.07   |X            |X            |            |            |            |X            |            |            |
| R.F.08   |X            |            |X            |            |            |            |            |            |
| R.F.09   |            |X            |            |            |X            |            |            |            |
| R.F.10   |            |X            |            |            |X            |            |            |            |
| R.F.11   |            |X            |            |X            |            |            |            |X            |
| R.F.12   |X             |            |            |            |            |            |            |X            |
| R.N.01   | X           |  X          |X            |X            |            |X            | X           |  X          |
| R.N.02   | X           |            |            |            |            |            |            |            |
| R.N.03   |             |  X          |            |            |            |            | X           |            |
| R.N.04   | X           | X           |            |            |            | X           |            |            |
| R.N.05   |             |            |            |            |            |            | X           |            |
| R.N.06   |X            | X           |            |            | X           |            |            |            |
| R.N.07   |X            | X           | X           |            |            |            |            |            |
| R.N.08   |            |            |            | X           |            |            | X           | X           |


-- fin entregable 2 --

## 7. Modelo relacional en 3FN

- Relaciones obtenidas al aplicar la transformación del modelo conceptual.

```
Usuarios(usuarioId, nombre, email, contrasena, info, foto) 
	PK (usuarioId)
	AK (nombre)
	AK (email)
```
```
Fanfics(fanficId, titulo, sinopsis, fechaInicio, fechaActualizacion, estado, visitas, usuarioId)
	PK (fanficId)
	FK (usuarioId)/Usuarios
```
```
Tags(tagId, nombre, tipoTag)
	PK (tagId)
	AK (nombre, tipoTag)
```
```
FanficsTags(fanficTagId, fanficId, tagId)
	PK (fanficTagId)
	FK (fanficId)/Fanfics
	FK (tagId)/Tags
	AK (fanficId, tagId)
```
```
Hilos(hiloId, fecha, contenido, inicioCita, finCita, fanficId, usuarioId)
	PK (hiloID)
	FK (fanficId)/Fanfics
	FK (usuarioId)/Usuarios
```
```
Capitulos(capituloId, numero, titulo, contenido, fechaPublicacion, fanficId)
	PK (capituloId)
	FK (fanficId)/Fanfics
	AK (numero, fanficId)
```
```
Comentarios(comentarioId, fechaPublicacion, usuarioId, capituloId, hiloId, comentarioRespondidoId)
	PK (comentarioId)
	FK (usuarioId)/Usuarios
	FK (capituloId)/Capitulos
	FK (hiloId)/Hilos
	FK (comentarioRespondidoId)/Comentarios
```

```
Valoraciones(valoracionId, usuarioId, fanficId, puntuacion, texto, fecha)
	PK (valoracionId)
	FK (usuarioId)/Usuarios
	FK (fanficId)/Fanfics
```
```
ElemBiblios(elemBiblioId, usuarioId, fanficId, fecha, progreso, favorito)
	PK (elemBiblioId)
	FK (usuarioId)/Usuarios
	FK (fanficId)/Fanfics
```


### 7.1.  Justificación de la estrategia de transformación de jerarquías

- si se identificaron jerarquías en el MC.


### 8. Matriz de trazabilidad MC/SQL (opcional):

- Restricciones sobre el MC / Elementos del modelo tecnológico (SQL) (Triggers, checks, etc.)
- Incluir Reglas de negocio — Constraints/Triggers en las matrices de trazabilidad para el entregable 3

|       | EntidadX   | AsociaciónX  | RestricciónX  | Entidad2 ...   | 
|:-------|:-------|:-------|:-------|:-------|
| TABLA-1 |        |        |        |        |
| TABLA-2 |        |        |        |        |
| TABLA-3 |        |        |        |        |
| TABLA-4 |        |        |        |        |
| TRIG-1 |        |        |        |        |
| TRIG-2 | X      | X      |        | X      |
| TRIG-3 |        | X      |        | X      |
| TRIG-4 |        |        | X      |        |
| CONST-1 |        |        |        |        |
| CONST-2 | X      | X      |        | X      |
| CONST-3 |        | X      |        | X      |
| CONST-4 |        |        | X      |        |

Se consideran todo tipo de constraints declarativas (aquellas definidas durante el CREATE TABLE).
-- fin entregable 3 --

## Referencias


