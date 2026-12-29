# Gestión de mapas

Las ramas del árbol de mapas se animan al plegarse y desplegarse. El selector de mapa padre y los menús contextuales se animan al abrirse.

## Crear un mapa nuevo

Elige Mapa y luego Nuevo mapa en el menú, o haz clic en el botón **+** de la **cabecera del panel Mapas** (junto a la lista de mapas, reflejando el **+** de añadir capa del panel Capas). Rellena los datos:

- **ID**: se rellena con el **ID libre más bajo empezando por 1**, así se reaprovechan los IDs que dejaron libres los mapas borrados en vez de que la numeración suba sin parar. Puedes escribir otro: cualquier ID entre 1 y 999 que no use ningún mapa existente. Si está ocupado, el campo lo indica y Crear queda deshabilitado.
- **Nombre**: el nombre visible del mapa.
- **Ancho / Alto**: dimensiones en tiles.
- **Tileset**: qué tileset usa el mapa para sus capas nativas.
- **Padre**: dónde se sitúa el mapa en el árbol de jerarquía. La lista está ordenada y sangrada igual que el árbol de mapas, y puedes filtrarla por **nombre o ID**: escribe `cueva` o `042`. Elige **(raíz)** para un mapa de primer nivel.

Haz clic en Crear para añadir el mapa a tu proyecto.

### Crear un mapa dentro de otro

Para anidar el mapa nuevo bajo uno existente, **haz clic derecho en ese mapa** en el árbol de mapas y elige **Nuevo mapa aquí**. El diálogo de nuevo mapa se abre con ese mapa ya puesto como **Padre**, y el mapa nuevo se crea como hijo suyo. (Puedes cambiar el padre antes de pulsar Crear.)

## Cambiar el ID de un mapa

Haz clic derecho en el mapa dentro del árbol de mapas y elige **Cambiar ID**, luego escribe un ID libre entre 1 y 999. Maker Studio renombra `Map###.rxdata`, mueve la entrada del mapa en `MapInfos.rxdata` (sus mapas hijos siguen colgando de él), reescribe **todos los comandos Transferir jugador del proyecto** que apuntaban al ID antiguo, sigue la **posición inicial del jugador** si estaba en ese mapa, y renombra las imágenes de sombra horneadas del mapa. El aviso te dice cuántos comandos Transferir jugador se actualizaron.

Los IDs de mapa escritos dentro de **scripts de Ruby** no se tocan: no hay forma fiable de encontrarlos, así que revísalos a mano. Los mapas sin guardar se guardan primero, porque la reescritura ocurre en disco.

## Abrir mapas

Haz doble clic en cualquier mapa del árbol de mapas para abrirlo en una pestaña nueva del editor.

Al volver a abrir un proyecto, Maker Studio restaura las pestañas guardadas en orden de izquierda a derecha, incluidas las fijadas, y activa el mapa que estabas editando si sigue disponible. Omite las pestañas de mapas que se hayan eliminado; si el mapa activo ya no existe, activa la última pestaña recuperada. Si no se puede restaurar ninguna, abre el primer mapa disponible. Si dejaste la barra vacía, seguirá vacía. Las sesiones antiguas que solo guardaban el último mapa activo siguen abriéndolo. (Abrir un archivo de mapa directamente —con doble clic desde el explorador de archivos— sigue teniendo prioridad y abre solo ese mapa.) El menú contextual de una pestaña permite fijarla o desfijarla; las fijadas permanecen al principio y los cierres en grupo las conservan. También puedes **arrastrar las pestañas de los mapas para reordenarlas dentro de su grupo fijado o normal**; el nuevo orden es el que se restaura la próxima vez. Las carpetas plegadas del árbol de mapas también vuelven tal y como las dejaste. Todo esto se recuerda por proyecto y solo en este ordenador: no se escribe nada dentro del proyecto.

Para renombrar un mapa, selecciona su fila en el Árbol de mapas y pulsa **F2**, o haz doble clic en su nombre. El nombre se edita en línea. F2 renombra el único mapa seleccionado o, si no hay filas seleccionadas explícitamente, el mapa activo. No hace nada con varias filas seleccionadas, si no hay selección ni mapa activo o si el árbol no tiene el foco.

Para volver al último estado guardado de un mapa, haz clic derecho en su pestaña, elige **Descartar cambios** y confirma. La pestaña sigue abierta.

## Mapas vecinos

Haz clic derecho sobre un mapa en el árbol o en cualquier punto del lienzo del mapa activo y elige **Gestionar mapas vecinos**. Añade un mapa vecino, elige el lado y ajusta el desfase en casillas. Un desfase positivo desplaza hacia la derecha a un vecino situado al norte o al sur, y hacia abajo a uno situado al este o al oeste. Comprueba el borde en la vista previa de tiles y pulsa **Guardar**. Usa Espacio+arrastrar o el botón central para desplazar la vista y Ctrl+rueda o los botones de zoom para inspeccionar el borde. **Ajustar vista** vuelve a mostrar la vista previa completa. Haz clic en una franja para seleccionarla o arrástrala por el borde para cambiar el desfase. Durante el arrastre, las zonas de borde discontinuo indican los otros tres lados. Arrastra la franja hacia otro borde para cambiarla de lado. Ctrl+arrastrar mueve el vecino seleccionado aunque haya franjas superpuestas. Cada conexión puede usar una profundidad propia en ambos sentidos. Escribe `0` para usar el ajuste global o `−1` para mostrar toda la profundidad. La conexión funciona en ambos sentidos. Puedes añadir varios vecinos en el mismo lado si cada uno toca el borde y los tramos compartidos no se solapan. Haz clic derecho en un vecino, en la lista o en la vista previa, para ver sus acciones. Ctrl+T añade vecinos, Supr quita el seleccionado, Ctrl+D lo deselecciona, y Ctrl+Z / Ctrl+Y deshacen o rehacen los cambios hasta que guardas. Ctrl+C, Ctrl+X y Ctrl+V copian, cortan y pegan un vecino con su lado y su desfase, también en el gestor de vecinos de otro mapa. Pegar un vecino que ya está añadido solo actualiza su lado y su desfase. Un mapa copiado con **Copiar mapa** en el árbol de mapas también se puede pegar aquí; se añade en el lado este.

**Ver → Mostrar mapas vecinos** está activado por defecto y muestra los tiles atenuados y de solo lectura por fuera del contorno del mapa activo. Por defecto se muestran cuatro casillas hacia el interior de cada vecino. En Ajustes, usa `−1` para ver toda la profundidad a lo largo del tramo compartido. Haz doble clic en la franja de un vecino para editarlo conservando el zoom y la posición del borde en pantalla. Las franjas aparecen cuando se cargan sus gráficos de tiles y reflejan los cambios sin guardar de los vecinos abiertos.

El proyecto guarda estas referencias del editor en `.maker-studio/project.json`, que puedes compartir mediante control de versiones. El juego usa sus propias conexiones. Si al redimensionar un mapa se pierde el contacto o aparece un solapamiento, abre el gestor para corregir el enlace marcado para revisión.

## Duplicar un mapa

Para hacer una copia completa de un mapa como un **mapa totalmente nuevo** (un `map_id` separado, no una versión):

- Haz clic derecho en un mapa del árbol y elige **Duplicate Map**,
- Abre el mapa y elige **Map → Duplicate Map** en el menú,
- Pulsa el botón **Duplicar mapa seleccionado** (el icono de copia) en la cabecera del panel Mapas, junto al botón de borrar, o
- Haz clic en el mapa en el panel Mapas para darle el foco y pulsa **Ctrl+J**.

La copia se llama *"<original> (copy)"*, se coloca bajo el mismo padre y se abre automáticamente. Es un clon fiel — tiles, eventos, capas, sombras/fog **y cualquier versión de mapa** vienen con ella. Si el mapa de origen tiene ediciones sin guardar, se guardan primero para que la copia esté al día. Esto es distinto de una **versión de mapa** (el mismo mapa, intercambiado en el juego); usa Duplicate Map cuando quieras un mapa independiente que puedas cambiar sin afectar al original.

## Copiar un mapa entre proyectos

Usa el menú contextual del panel Mapas para copiar un mapa entero, incluidas sus capas, eventos y versiones.

1. Activa **Edit → Cross-Project Clipboard** (está desactivado por defecto). Con él desactivado, copiar/pegar sigue funcionando **dentro de la misma ventana**, pero la copia no se refleja en el portapapeles del SO, así que una segunda ventana no puede verla.
2. Abre dos ventanas de Maker Studio en los dos proyectos (File → Open Project… en una segunda ventana).
3. En el proyecto de origen, haz clic derecho en el mapa y elige **Copiar mapa**.
4. En el proyecto de destino, haz clic derecho en un mapa y elige **Pegar mapa** para insertar el nuevo mapa justo debajo. Para pegar al final de la raíz, haz clic derecho en un espacio vacío de la lista. El mapa nuevo se abre automáticamente.

**Cortar mapa** pide confirmación, guarda una copia del mapa en el portapapeles y retira el original. Sus descendientes se conservan en el árbol. La copia de seguridad en disco contiene los cambios que ya estaban guardados.

Consejos:

- Copiar entre ventanas necesita **Cross-Project Clipboard** activado. Dentro de una sola ventana el conmutador no importa — usa **Duplicate Map** para un clon en el mismo proyecto.
- La copia pasa por el portapapeles del SO (cuando el conmutador está activado), así que sobrevive a cerrar la ventana de origen. Sin embargo, es grande — pega pronto para no dejar un payload grande en el portapapeles.
- El mapa pegado cae justo debajo del mapa seleccionado; arrástralo a otro sitio después si quieres anidarlo bajo un padre distinto (o usa **Nuevo mapa aquí** para un mapa nuevo anidado).
- El tileset del mapa se referencia por los gráficos de tile que usa; si al proyecto de destino le faltan esos tilesets/autotiles, los tiles se pegan con sus ids originales pero se renderizarán mal hasta que añadas los gráficos ausentes. Los tiles de capas extendidas conservan su referencia original al tileset.

## Redimensionar y desplazar mapas

Abre **Mapa → Redimensionar / desplazar mapa**. También puedes hacer clic derecho en el mapa del árbol y elegir la misma opción.

### Redimensionar

Introduce el nuevo ancho y alto. Un **panel de anclaje de 9 posiciones** decide dónde cae el contenido existente en el nuevo lienzo — elige el centro para mantener el mapa centrado al crecer o encoger, o una esquina/borde para anclar ahí. El diálogo calcula automáticamente el desplazamiento a partir de tu elección de anclaje.

### Wrap

La opción **Envolver** (*Wrap* en inglés) está activada por defecto y controla qué ocurre con el contenido que cae fuera de los nuevos límites:

- **Envolver activado**: los tiles, eventos y sombras que salen de un borde reaparecen en el lado opuesto.
- **Envolver desactivado**: todo lo que queda fuera de los nuevos límites se descarta.

También puedes desplazar el contenido manualmente sobrescribiendo los valores de desplazamiento calculados.

### Vista previa y deshacer

Una vista previa SVG muestra dónde quedará tu contenido dentro del nuevo lienzo antes de confirmar. La redimensión es un solo paso de deshacer — pulsa Ctrl+Z después para restaurar el tamaño y el contenido originales.

[![Diálogo Redimensionar mapa con la vista previa de un mapa de 16 × 11 reducido a 12 × 10, con anclaje central y Envolver activado.](../../docs-site/public/guide-media/map-resize-es.webp)](../../docs-site/public/guide-media/map-resize-es.webp)

## Cambiar el tileset de un mapa

Haz clic derecho en un mapa del árbol y elige Change Tileset, o usa Map y luego Change Tileset en el menú. Elige de la lista con búsqueda y haz clic en Apply — el mapa se repinta con los gráficos del nuevo tileset al momento, sin recargar. Si el mapa está activo, la paleta de tiles también cambia al nuevo tileset; al cambiar otro mapa, la paleta se mantiene como estaba. El cambio solo afecta a las capas nativas y no remapea los IDs de tile (los tiles existentes conservan sus números, así que pueden verse distintos con el nuevo tileset). Las capas extendidas pueden seguir usando tiles de cualquier tileset.

## Capas de panorama y battleback

Usa **Herramientas → Funciones de Maker Studio** o el interruptor de la paleta de autotiles para elegir cómo editas los fondos. El ajuste se guarda por proyecto. Al desactivarlo, aparece un aviso sobre el contenido existente que puede requerir la integración en el juego.

Con el ajuste desactivado, la niebla y el panorama pertenecen al tileset. Usa **Cambiar niebla** o **Cambiar panorama** en el menú Mapa, o edita la entrada nativa del panel Capas. Aplicar guarda el cambio enseguida para todos los mapas que usan ese tileset. **Mapa → Cambiar fondo de batalla** cambia el gráfico del tileset en RPG Maker XP estándar o los metadatos `BattleBack` del mapa en Pokémon Essentials y sus derivados. Dejar la selección vacía recupera el fondo predeterminado del motor. Si el editor indica que el cambio de PBS está pendiente, compila los datos PBS en Essentials antes de probarlo.

Con el ajuste activado, usa las opciones siguientes para editar varias capas y configurar fondos de batalla por mapa o versión.

### Panoramas — el grupo "Panorama Layers"

En modo agrupado, edita los panoramas en el grupo **Panorama Layers** del panel Capas.

- Haz clic en el **+** del grupo para añadir una capa de panorama; usa la sub-fila de una capa para editarla o borrarla. El icono de ojo del grupo muestra/oculta todas las capas de panorama a la vez.
- El popup de edición elige la imagen de `Graphics/Panoramas/` con el mismo selector de imágenes usado en todas partes (vista previa en vivo, favoritos, Browse), y ofrece por capa **hue**, **opacidad**, **modo de mezcla**, **zoom**, velocidades de **scroll**, **Follow camera** y un deslizador **Parallax** (0–1): `1` se mueve 1:1 con el mapa, `0.5` iguala el clásico desplazamiento de panorama a media velocidad de RPG Maker XP, y `0` queda fijo en pantalla. El deslizador se oculta mientras **Follow camera** está marcado (eso ya significa totalmente fijado a pantalla). Las nuevas capas de panorama usan por defecto opacidad completa y parallax `0.5`.
- Puedes apilar **varias capas de panorama** en un mapa. Se dibujan en el lienzo del editor debajo de tus tiles, así que ves exactamente cómo quedan mientras mapeas, y en el juego los panoramas de cada mapa se recortan a ese mapa (no se mezclan con los mapas conectados).
- Cada [versión de mapa](map-versions.md) conserva sus propias capas de panorama — una versión "destruida" puede tener un cielo distinto al normal. Pulsa **Ctrl+S** para guardarlas con el mapa.

Si un mapa ya tiene un panorama de su tileset (o una sustitución por versión guardada con una build antigua), el editor lo muestra automáticamente como una sola capa de panorama. Mientras dejes esa capa intacta, nada cambia en disco — el mapa sigue usando el panorama de tileset estándar, con o sin plugin. En cuanto editas las capas de panorama (cambias, añades o borras una), pasan a formar parte del mapa: el plugin MakerStudio las renderiza en el juego y discretamente impide que el propio panorama del tileset se dibuje dos veces (el tileset en sí nunca se modifica). Como las capas de fog, las capas de panorama editadas necesitan el plugin para verse en el juego, así que el grupo lleva la insignia MS.

> Los mods también pueden registrar sus propios **grupos de capa personalizados** — grupos extra de capa de imagen como Panorama Layers o Fog Layers, dibujados debajo o encima de los tiles a una prioridad que el mod elige. Aparecen como grupos adicionales en el panel de capas y se guardan con el mapa, así que siguen funcionando en el juego incluso sin el mod instalado.

### Battleback

Hay tres formas de cambiar el battleback, todas abriendo el mismo selector de imágenes:

- **Barra de menús → Map → Change Battleback** (junto a Change Tileset).
- **Clic derecho en un mapa** del árbol → **Change Battleback**.
- Cuando editas una [versión de mapa](map-versions.md), el submenú de clic derecho de la versión tiene **Change Battleback (this version)**.

Elige un battleback de `Graphics/Battlebacks/`. Los battlebacks vienen en familias de archivos que comparten un nombre: `<nombre>_bg`, `<nombre>_base0`, `<nombre>_base1`, `<nombre>_message` en Pokémon Essentials 19.1 y posteriores (y LBDS), o `battlebg<Nombre>`, `playerbase<Nombre>`, `enemybase<Nombre>` en Essentials 17.1 y BES. En ambos casos el selector lista **una entrada por familia** y guarda ese nombre compartido, no un archivo individual. Déjalo en blanco para quitarlo.

Solo eliges el fondo: **las bases sobre las que están los combatientes vienen con él.** Elige `cave1` y los combates en ese mapa usan `cave1_base0` / `cave1_base1`, afinadas al entorno en el que estés siempre que exista esa variante — `cave1_water_base0` sobre agua, `cave1_ice_base0` sobre hielo. Si tu battleback no trae bases propias, se usan las habituales del entorno, así que nunca te quedas sin ninguna.

> **Necesita el plugin.** Por su cuenta, Pokémon Essentials 19.1 y posteriores nombran las bases según el *entorno*, no según tu battleback — un battleback de cueva en un mapa con hierba muestra bases de hierba. El plugin de MakerStudio es el que pone tu battleback por delante. Essentials 17.1 y BES ya funcionaban así.

**El battleback pertenece al mapa, no al tileset.** Un mapa en el que nunca has puesto uno simplemente muestra el battleback que trae su tileset — así que un proyecto nuevo se comporta exactamente como RPG Maker XP. En cuanto eliges uno, ese mapa se queda con el suyo: los demás mapas del mismo tileset no se tocan, y los cambios posteriores del tileset dejan de llegarle. Las versiones de mapa funcionan igual, cada una con la suya.

Es la misma idea que las capas de fog y de panorama: partes de lo que te da el tileset y te separas de él por mapa la primera vez que cambias algo.

Elegir un battleback es una edición normal — pulsa **Ctrl+S** para conservarla. Lo aplica en el juego el plugin MakerStudio, y por eso los tres elementos de menú llevan la insignia MS: los juegos Pokémon Essentials / LBDS leen el fondo desde los metadatos del mapa, y el plugin puentea el valor a ese campo en todas las bases soportadas (Essentials 17.1, 19.1, 20.1, 21.1, LBDS y BES), cada una de las cuales guarda esos metadatos en un sitio distinto.

El **battleback no se muestra en el lienzo del mapa** — solo aparece en las batallas en el juego — pero se guarda y se puede editar aquí.

> El mismo plugin en el juego también impide que el propio fog del tileset se dibuje dos veces cuando un mapa usa capas de fog de Maker Studio.

## Audio del mapa (Auto-Change BGM / BGS)

Cada mapa puede llevar su propia música y sonido de fondo, que suenan automáticamente al entrar el jugador — los mismos campos **Auto-Change BGM / BGS** que RPG Maker XP pone en Map Properties. Abre el diálogo desde:

- **Barra de menú → Map → Map Audio**, o
- **Clic derecho en un mapa** del árbol → **Map Audio**

El diálogo tiene una fila por pista:

- Marca **Auto-Change BGM** (o **Auto-Change BGS**) para activar esa pista en este mapa. Mientras la casilla está desmarcada el selector aparece atenuado y el mapa sigue reproduciendo lo que ya sonaba.
- Haz clic en el botón **…** para elegir el archivo de la carpeta `Audio/BGM/` (o `Audio/BGS/`) de tu proyecto, con los habituales deslizadores de volumen y tono y un botón de reproducción para escucharlo.

Haz clic en **OK** para escribir el cambio **directamente en el archivo del mapa** — no hay un paso de guardado aparte ni marca de cambios sin guardar, así que **no hace falta Ctrl+S**. **Cancel** lo descarta.

Estos son **campos nativos de RPG Maker XP**, así que la música suena en cualquier juego sin plugin instalado — por eso los elementos de menú no llevan insignia MS.

> **Un ajuste por mapa, compartido por todas las versiones.** El audio del mapa se guarda en el archivo del mapa base, así que todas las [versiones](map-versions.md) de un mapa reproducen el mismo BGM/BGS — no hay sustitución por versión (la misma limitación que Change Tileset). Para cambiar la música en una situación concreta, usa los comandos de evento **Play BGM** / **Play BGS**.

## Borrar un mapa

Pulsa **Eliminar** en la cabecera del Árbol de mapas o haz clic derecho en un mapa y elige **Delete Map**; después, confirma. El botón elimina los mapas seleccionados explícitamente y también el mapa activo si no estaba seleccionado. Si no hay una selección explícita, solo elimina el mapa activo. El botón se desactiva cuando no hay selección ni mapa activo. La confirmación muestra el nombre si se va a borrar un solo mapa y enumera los nombres si son varios. Si un mapa seleccionado tiene descendientes, puedes borrar solo los mapas seleccionados y colocar sus hijos en sus posiciones, o borrar los mapas seleccionados junto con todos sus descendientes. La confirmación avisa si borrar los mapas elegidos descartará cambios sin guardar en pestañas abiertas. Antes de borrar se hacen copias de seguridad de los archivos de mapa.

Usa **Ctrl+clic** para alternar filas en la selección, o **Shift+clic** para seleccionar el rango visible. Arrastra cualquier fila seleccionada para mover juntas las raíces seleccionadas; cada raíz lleva sus descendientes y se conserva el orden. Un filtro o una carpeta plegada limita las filas que entran en un rango de Shift.

También puedes **borrar los mapas seleccionados desde el teclado**: con el panel Mapas enfocado, pulsa **Delete**. Aparece la misma confirmación; al terminar se cierran las pestañas de esos mapas y se limpia su caché.

## Exportar mapas

El editor admite cuatro formatos de exportación. Todas las exportaciones procesan su trabajo en segundo plano — la barra de estado inferior muestra una barra de progreso mientras los frames se renderizan y codifican, y aparece un toast cuando la exportación termina con un botón **Open folder** que revela el archivo de salida en el explorador de archivos de tu SO.

### Exportar como JSON

Map y luego Export Map y luego Export as JSON guarda un volcado completo del mapa incluyendo capas extendidas y datos de sombra. Es útil para copias de seguridad, compartir o reimportar.

### Exportar como PNG

Map y luego Export Map y luego Export as PNG renderiza todo el mapa a una imagen PNG a resolución completa. El diálogo de guardado sugiere un nombre con el ID del mapa y la fecha y hora local, por ejemplo `Map001_2026-09-26_18-30-45-123.png`, lo que ayuda a evitar sobrescribir exportaciones hechas en distintos momentos. Puedes editar el nombre antes de guardar.

### Exportar como GIF (animado)

Map y luego Export Map y luego Export as GIF crea un GIF animado mostrando las animaciones de autotile y sombra en movimiento. El GIF se limita a una paleta de 256 colores, así que los mapas muy sombreados pueden verse posterizados — prefiere WebP para esos.

### Exportar como WebP (animado)

Map y luego Export Map y luego Export as WebP crea un WebP animado. WebP admite el espacio de color completo de 24 bits, así que conserva los degradados de sombra y los colores de fog que el GIF no puede. Antes de guardar, el editor pregunta si la animación debe repetirse para siempre o reproducirse una vez y parar — elige "Play once" si piensas incrustar el archivo en algún sitio que no deba repetir. La salida es sin pérdida por defecto.

### Eventos en las imágenes exportadas

PNG, GIF y WebP hacen la misma pregunta antes de guardar, con tres respuestas:

- **Eventos visibles** — dibuja cada evento con el gráfico de su página activa, y nada en absoluto para los que un jugador nunca vería: los que no tienen gráfico y aquellos cuyo archivo de gráfico falta. Esto es lo que el mapa se ve de verdad.
- **Todos los eventos** — lo mismo, más un recuadro naranja sobre cada evento invisible. Útil cuando quieres que la imagen sirva además de mapa de dónde están tus eventos.
- **Sin eventos** — solo el escenario.

Los gráficos de evento se dibujan de atrás hacia delante según su profundidad, con la ID como desempate. El cálculo tiene en cuenta los gráficos altos; el lienzo y el simulador usan el mismo orden.

## Importar mapas

Map y luego Import Map from JSON carga un archivo JSON exportado previamente como un mapa nuevo en tu proyecto.

## Establecer la posición de inicio del jugador

La posición de inicio del jugador es donde aparece el jugador cuando empieza una partida nueva. Para establecerla:

1. Haz clic derecho en cualquier tile del mapa en el que quieras que empiece el juego.
2. Elige **Set as Player Start** en el menú.

Un marcador verde **Start** aparece en ese tile, y la posición se guarda en tu proyecto al instante (sin necesidad de guardar el mapa). Solo hay una posición de inicio por proyecto — establecer una nueva la mueve. El marcador solo se dibuja en el mapa al que pertenece. Para moverla, haz clic derecho en otro tile (en cualquier mapa) y elige Set as Player Start de nuevo.

## Ejecutar el juego

Pulsa **Ejecutar juego** en la barra de herramientas o elige **Archivo → Ejecutar juego** para iniciar el proyecto en modo depuración. La detección automática busca `Game.exe`, `mkxp-z.exe` y `mkxp.exe`.

En **Ayuda → Ajustes → Juego**, escribe una ruta relativa en **Ejecutable del juego** o pulsa **…** para buscar desde la carpeta del proyecto. Déjala en blanco para usar la detección automática. El cambio se aplica en la próxima ejecución.

Si algún mapa abierto tiene cambios sin guardar, primero te pregunta — el editor ya no los guarda por su cuenta:

- **Guardar y ejecutar** — guarda todos los mapas con cambios sin guardar y luego lanza el juego.
- **Ejecutar sin guardar** — lanza el juego tal y como están los archivos en disco, dejando tus cambios sin guardar abiertos en el editor. Útil cuando quieres comprobar cómo se comporta el mapa *antes* de tus últimos cambios.
- **Cancelar** — no se guarda nada y el juego no se lanza.

Si no hay nada sin guardar no aparece ningún aviso: Run lanza el juego directamente.

### Si el juego ya está abierto

Si pulsas Run mientras sigue abierto un juego que lanzó el editor, te pregunta qué quieres hacer, con tres opciones:

- **Cancelar** — deja las cosas como están.
- **Cerrar y volver a abrir** — cierra el juego en marcha y arranca uno nuevo. Útil cuando has cambiado algo que un juego ya iniciado no va a recoger (solo cierra el juego que lanzó *el editor*, nunca uno que hayas abierto tú).
- **Abrir igualmente** — arranca una segunda copia junto a la primera.

La pregunta aparece siempre. Las dos respuestas hacen algo que no se puede deshacer — una cierra el juego que estás jugando y la otra deja dos copias escribiendo sobre los mismos archivos de guardado —, así que no hay ningún «no volver a avisar».

### Elegir en qué pantalla se abre el juego

En **Windows**, la pestaña **Juego** de **Help → Settings…** tiene la opción **En qué pantalla se abre el juego**. Por defecto, **La misma que el editor** abre el juego en la pantalla en la que estés trabajando; sin esto RPG Maker centra siempre el juego en la pantalla principal. También puedes fijarlo a una pantalla concreta con **Siempre en esta pantalla**. Se aplica en el siguiente Run, y la ventana puede dar uno o dos saltos mientras el juego arranca antes de asentarse. En macOS y Linux la opción está, pero deshabilitada — la ventana del juego la controla Wine/Proton. Ver [Ajustes](interface-guide.md#ajustes-ayuda--ajustes).

### Ejecutar en macOS (Wine)

`Game.exe` es un ejecutable de Windows, así que en macOS el editor lo lanza a través de **Wine**. Necesitas una instalación de Wine que funcione: Wine normal en Macs con Intel, o **Game Porting Toolkit / Whisky** en Apple Silicon (ambos exponen el comando `wine`/`wine64` que el editor busca). El editor crea su propio prefijo de Wine dedicado la primera vez que pulsas Run, separado del `~/.wine` por defecto, y suprime los avisos habituales de instalación de Mono/Gecko del primer arranque. Si Wine no está instalado, Run se detiene con un error pidiéndote que lo instales y reintentes.

### Ejecutar en Linux (Proton / Wine / Nativo)

`Game.exe` es un ejecutable de Windows, así que en Linux el editor normalmente lo ejecuta a través de **Proton** o **Wine**. Si tu proyecto también tiene una build nativa de Linux (una carpeta `Game_Linux` junto a `Game.exe`, de una build nativa de mkxp-z), el editor la detecta y también la ofrece como opción. La primera vez que pulsas Run, un diálogo te deja elegir cómo lanzar:

- **Proton**: elige una versión de Proton instalada (y, si hace falta, el id de app de Steam a usar). El editor configura un prefijo de Wine dedicado para tu juego la primera vez.
- **Wine**: lanza a través del Wine de tu sistema en su lugar.
- **Build nativa de Linux** (cuando está disponible): ejecuta `Game_Linux` directamente, sin Proton ni Wine de por medio. Si ya se está ejecutando, el editor simplemente enfoca su ventana en vez de abrir una segunda copia; si no, abre tu emulador de terminal y lo lanza ahí en modo depuración.

Tu elección se recuerda por proyecto, así que las ejecuciones posteriores lanzan directo sin volver a preguntar. Para que el diálogo vuelva a aparecer más adelante — por ejemplo, para cambiar entre Proton y la build nativa — usa **File → Clear Proton Preference**. Esa entrada solo aparece cuando hay realmente una elección de Proton/Wine que olvidar: en Linux, con un proyecto abierto y solo si lo lanzaste con Proton o Wine (un proyecto que ejecutas con la build nativa de Linux no tiene nada que limpiar).

### Ver los cambios del mapa después de reiniciar

Después de guardar datos nativos del mapa —tiles, eventos, el tileset o el audio
de un mapa—, cierra y vuelve a abrir el juego y continúa la misma partida para
ver los cambios en el mapa en el que ya estabas. También se actualizan los
diálogos de los eventos, aunque no tengas instalado el plugin de integración de
Maker Studio.

Esto se aplica a los datos de mapa que admite el propio motor. Las versiones de
mapa y las funciones extendidas que dependen del plugin siguen requiriéndolo.
Para recargar cambios sin cerrar el juego, usa la Recarga en caliente de abajo;
esa función sí requiere el plugin de integración.

### Recarga en caliente con el juego abierto

Con el plugin de Maker Studio instalado no hace falta reiniciar el juego para ver un cambio. Al
guardar cualquier cosa — tiles, capas, eventos, tilesets, la base de datos, el árbol de mapas — el
editor deja una marca en la carpeta del plugin, y el juego en marcha la detecta en menos de un
segundo y vuelve a aplicar el mapa en el que estés. Tiles, eventos, colisiones y las capas extendidas
se recargan.

**Los gráficos también cuentan.** Repinta un tileset, un autotile o una hoja de personaje en Photoshop
(o donde dibujes) y guárdalo sobre el archivo: la paleta y el editor de mapas se actualizan solos, y el
juego en marcha recarga esos bitmaps en su siguiente comprobación — sin reiniciar ni volver a entrar al
mapa.

Solo puede ocurrir con el editor abierto en ese proyecto (es el editor quien escribe la marca), y
puedes desactivarlo por proyecto con `LIVE_RELOAD = false` en
`Plugins/MakerStudio/000_Settings.rb` — o, sin salir del juego, desde el menú de depuración en
**Maker Studio… → Live Reload (on save)**, que lo cambia para esa sesión.

### Abrir la carpeta de guardados

**File → Abrir carpeta de partidas guardadas** abre la carpeta donde el juego escribe sus archivos de guardado. Tras tu primer Run, el botón **Saves** de la barra hace lo mismo. En ambos casos, la carpeta depende de cómo se lanzó el juego:

- **Windows**: abre la carpeta de guardado nativa, `%AppData%\<Game>`.
- **macOS**: abre la carpeta de guardado dentro del prefijo Wine en el que se ejecutó el juego — macOS ejecuta `Game.exe` a través de Wine, así que el juego escribe en el `AppData\Roaming` de Wine, no en `~/Library/Application Support`.
- **Linux, Proton/Wine**: abre la carpeta correspondiente dentro del prefijo Proton/Wine en el que se ejecutó el juego.
- **Linux, build nativa**: abre `~/.local/share/<GameTitle>/`, donde las builds nativas de Linux guardan sus datos de guardado.

Esto facilita respaldar o limpiar archivos de guardado mientras pruebas.

## Autoguardado y recuperación tras fallos

Sigues guardando con **Ctrl+S** como siempre, pero el editor protege discretamente el trabajo sin guardar en segundo plano:

- Cada **5 minutos**, cualquier mapa abierto con cambios sin guardar se captura en una carpeta de autoguardado privada en tu perfil de usuario. Tus archivos de mapa reales **nunca** son tocados por un autoguardado — no hay nada que limpiar y nada cambia en tu proyecto.
- Guardar un mapa normalmente descarta su captura (ya no se necesita).
- Si el editor (o tu PC) se cae con cambios sin guardar, la próxima vez que abras ese proyecto una notificación lista los mapas con trabajo autoguardado y ofrece dos opciones. La notificación permanece hasta que elijas una:
  - **Restore** — escribe los cambios autoguardados en los archivos de mapa y recarga cualquiera de esos mapas que tengas abiertos. El estado previo a la restauración se conserva en el historial habitual `Data/map-backups/`, así que aún puedes volver atrás si no querías la restauración.
  - **Discard** — descarta el trabajo autoguardado y quita la captura, así la notificación no volverá por él.
- Cerrar la notificación con la **✕** sin elegir deja la captura en su sitio, así se te ofrecerá la recuperación de nuevo la próxima sesión. Usa **Discard** para detener el aviso definitivamente.
- Descartar los cambios sin guardar de un mapa (al cerrar una pestaña, cambiar de proyecto o salir) también descarta la captura de ese mapa, así que el trabajo descartado nunca se ofrece para recuperación más tarde.

Los guardados en sí también son a prueba de fallos: el editor escribe en un archivo temporal y lo intercambia solo una vez que está totalmente en disco, así que un fallo o corte de luz a mitad de guardado nunca puede dejar un archivo de mapa a medio escribir. Además, cada guardado primero copia el archivo anterior en `Data/map-backups/` (se conservan las 10 copias más recientes por archivo).

## Abrir el mismo proyecto en dos ventanas

Ejecutar dos ventanas de Maker Studio en proyectos **distintos** está totalmente soportado (así funciona el [Cross-Project Clipboard](interface-guide.md)). Abrir el **mismo** proyecto en dos ventanas es arriesgado, sin embargo: ambas ventanas escriben los mismos archivos de mapa, y la última en guardar gana en silencio. El editor lo detecta y muestra una advertencia cuando una segunda ventana abre un proyecto que ya está abierto en otro sitio. Puedes seguir editando, pero es mejor cerrar una de las ventanas.

## Confirmación de cierre

Haz clic derecho en una pestaña para cerrarla, cerrar las demás, cerrar las pestañas a su derecha, cerrar las guardadas o cerrar todas las normales. Estas acciones en grupo conservan las pestañas fijadas; también puedes cerrar una fijada desde su propia pestaña. Si el grupo incluye mapas sin guardar, una sola confirmación cubre el grupo:

- **Save**: guarda todos los mapas con cambios y cierra las pestañas solicitadas cuando hayan terminado todos los guardados.
- **Discard**: cierra las pestañas solicitadas sin guardar y elimina las capturas de recuperación de los cambios descartados.
- **Cancel**: vuelve al editor y conserva abiertas todas las pestañas solicitadas.

## Cambiar de proyecto con cambios sin guardar

Si eliges **File → Open Project…**, eliges un proyecto de **File → Open Recent**, seleccionas **File → Close Project** o usas **Help → Reset App** / **Ctrl+R** mientras algún mapa abierto tiene cambios sin guardar, el editor abre un diálogo Save All / Discard / Cancel antes de salir del proyecto:

- **Save All**: guarda todos los mapas modificados y luego cambia al proyecto elegido o vuelve a la página de bienvenida.
- **Discard**: sale sin guardar — se pierden los cambios sin guardar.
- **Cancel**: se queda en el proyecto actual.

Si falla algún guardado o queda algún mapa modificado, el proyecto permanece abierto para que puedas resolver el problema e intentarlo de nuevo. Si no hay mapas modificados, **Close Project** y **Reset App** vuelven directamente a la página de bienvenida. Reset App conserva la disposición de paneles; **View → Layout → Refresh Layout** sigue pidiendo confirmación antes de descartar cambios sin guardar y restaura la disposición por defecto.

## Diálogo "Not a Project Folder"

Cuando apuntas el editor a una carpeta que no parece un proyecto de RPG Maker XP (sin `Data/MapInfos.rxdata` dentro), muestra un diálogo **Not a Project Folder** con dos botones:

- **Choose Another…**: reabre el selector de carpetas para que pruebes otra carpeta.
- **Go Back**: vuelve a tu proyecto anterior (o a la pantalla de bienvenida si era el primer arranque).

Esto reemplaza el comportamiento anterior donde elegir una carpeta sin juego dejaba el editor en un estado vacío / atascado.
