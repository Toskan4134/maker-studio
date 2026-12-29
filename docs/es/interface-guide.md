# Guía de la interfaz

[![Interfaz de Maker Studio con cuatro marcadores: 1 barra de herramientas, 2 árbol de mapas, 3 lienzo, 4 panel de capas.](../../docs-site/public/guide-media/editor-es.webp)](../../docs-site/public/guide-media/editor-es.webp)

**1.** Barra de herramientas · **2.** Árbol de mapas · **3.** Lienzo · **4.** Panel de capas

## Barra de menús

Cuando hay un proyecto abierto, el botón independiente **Git** abre la [integración con Git](git.md) para revisar cambios, explorar el grafo de commits, comparar archivos y gestionar ramas.

Cada elemento de menú muestra ahora un pequeño icono junto a su etiqueta para localizar comandos más rápido. Los menús, de izquierda a derecha, son **File, Edit, View, Map, Tools, Mods, Help**.

- **File**: Open Project, **Open Recent** (proyectos abiertos recientemente, más Clear Recent Projects), **Cerrar proyecto** (vuelve a la página de bienvenida), **Abrir carpeta del juego** (abre la carpeta de tu proyecto en el Explorador de Windows / Finder / tu gestor de archivos — práctico para meter gráficos o comprobar qué ha escrito el editor), **Abrir carpeta de partidas guardadas** (abre la carpeta donde el juego escribe sus archivos de guardado — ver [Gestión de mapas](map-management.md#abrir-la-carpeta-de-guardados)), **Live Share** (edita el proyecto con otras personas en tiempo real — ver [Live Share](live-share.md)), Save, Save All, **Crear archivo de proyecto** (crea un archivo `.mkst`; los archivos `.makerstudio` anteriores siguen siendo compatibles), Run Game, **Clear Proton Preference** (solo Linux — olvida tu elección recordada de lanzamiento Proton/Wine para que el diálogo de selección vuelva a aparecer la próxima vez que pulses Run; solo se muestra cuando hay una elección así que olvidar)
- **Edit**: Undo, Redo, Cut, Copy, Paste, **Advanced Clipboard** (Copy Visible Layers, Cut Visible Layers, Paste into Selected Layers, conmutador **Empty Cells Erase on Paste**, **Extra Copied Layers** (Ask Each Time / Use Layers Above / Create New Layers), conmutador **Cross-Project Clipboard** — ver abajo), Select All, Deselect, **Shadows** (Generate from Selection, Delete All Shadows)
  - El **Cross-Project Clipboard** está desactivado por defecto. Cuando está marcado, copiar tiles, eventos o comandos de evento también los coloca en el portapapeles del sistema para que una **segunda ventana de Maker Studio abierta** pueda pegarlos. Actívalo en *cada* ventana entre las que quieras compartir. (Borrar una selección de tiles sigue funcionando con la tecla **Supr**; solo se reemplazó la antigua entrada de menú por este conmutador.)
- **View**: submenú **Panels** (Maps, Tile Palette, Patrones de autotile, Layers, Tile Properties, Tile Info, Events, Minimap — al hacer clic en una entrada se **enfoca** ese panel, trayéndolo al frente o reabriéndolo como ventana flotante si estaba cerrado; nunca cierra un panel, y la marca de verificación sigue indicando qué paneles están abiertos), Show Grid, Show Collision, submenú **Events** (Show Events, **Mostrar casilla de los eventos** — ver abajo), Dim Inactive Layers, **Show MS-Exclusive Indicators** (ver abajo), Zoom In/Out/100%, Dark Mode, submenú **Language** (ver abajo), submenú **Layout** (Refresh Layout, Import/Export Configuration)
  - **Mostrar casilla de los eventos** está desactivado por defecto. Los eventos sin gráfico siempre muestran un recuadro en su tile; con esto activado, los eventos que **sí** tienen gráfico también se marcan — un borde fino alrededor de su casilla más un cuadradito en la esquina —, así se ve exactamente en qué tile está cada evento sin tapar su sprite. Se deshabilita mientras Show Events esté apagado. Tu elección se recuerda entre sesiones.
- **Map**: New Map, **Duplicate Map**, **Map Versions**, Resize / Shift Map, Change Tileset, **Change Battleback**, **Map Audio**, submenú **Orden de renderizado**, Import Map from JSON, submenú **Export Map** (Export as JSON / PNG / GIF / WebP)
  - **Orden de renderizado** decide cómo apila el editor de mapas los tiles y los eventos. **Por capas** (por defecto) dibuja las capas en orden e ignora la prioridad de los tiles: un tile de una capa superior siempre tapa al de debajo, y todos los eventos van encima. **Por prioridades** dibuja el mapa como se ve en el juego: los tiles con más prioridad tapan a los que tienen menos, sea cual sea su capa, y los tiles con prioridad mayor que 0, como copas de árboles y tejados, tapan a los eventos que pasarían por detrás. Los marcadores de eventos, el contorno de la selección y las imágenes de referencia situadas por encima de todos los tiles siguen visibles. Pulsa **P** o el botón **Capas / Prioridad** de la barra de herramientas para cambiar entre ambos. Tu elección se recuerda entre sesiones.
- **Tools**: **Funciones de Maker Studio**, selección de herramienta (Brush/Eraser/Borrador mágico/Fill/Rectangle/Elipse/Línea/Eyedropper/Select/Varita/Pan), Rotate CW/CCW, Flip Horizontal/Vertical, **Crear eventos con doble clic** (ver abajo), **Brush Editor**, Database, Scripts
  - **Crear eventos con doble clic** está activado por defecto, igual que en RPG Maker: con el Brush en la capa de eventos, un clic en un tile vacío lo selecciona y el **doble clic** crea ahí el evento. Desactívalo si prefieres que un solo clic cree el evento directamente.
- **Mods**: Mod Manager (+ cualquier elemento de menú y panel aportado por mods)
- **Help**: **Ajustes** (ver [Ajustes](#ajustes-ayuda--ajustes)), **Documentation** (abre esta documentación en línea en tu navegador), Keyboard Shortcuts, **Reset App** (reinicia Maker Studio en la página de bienvenida — se conserva la disposición de paneles; `Ctrl+R`), **Avisos de la aplicación** (activa o desactiva cada aviso o pregunta — ver abajo), Check for Updates (muestra la versión que tienes junto a la última publicada), Stats, About Maker Studio, **Alternar diagnóstico de renderizado** (superposición temporal del mapa con tiempos de renderizado; vuelve a pulsarlo para cerrarla), Toggle DevTools
  - Cada entrada es un interruptor: marcada significa que el aviso o la pregunta se mostrará, y el menú sigue abierto para que puedas cambiar varias seguidas (igual que los interruptores de ajustes de **Edit** y **View**). **Todos los avisos de la aplicación** los activa o desactiva todos. **Avisos de integración del juego** y **Avisos de dependencias de mods** (también **Mods → Show Dependency Warnings Again**) se pueden cambiar en ambos sentidos. **Preguntar dónde pegar capas sobrantes** es la pregunta de Ctrl+Shift+V; desactivada, las capas copiadas sobrantes van a capas nuevas, que nunca sobrescriben una capa. **Preguntar la elección de Proton** solo se puede volver a activar aquí, porque la elección se guarda desde su propio diálogo; **File → Clear Proton Preference** sigue borrándola para el proyecto abierto. Todo se aplica a todos los proyectos.

**Ver → Mostrar mapas vecinos** muestra los vecinos directos que hayas configurado en [Gestionar mapas vecinos](map-management.md#mapas-vecinos). La opción empieza activada y Maker Studio recuerda tu elección para cada proyecto en tu equipo. Cambia la profundidad para todos los proyectos en **Ayuda → Ajustes → Editor → Lienzo del mapa**.

## Idioma

La interfaz está disponible en **English** y **Español**, y los [mods](marketplace.md) instalados pueden añadir más idiomas — cualquier idioma que aporte un mod aparece automáticamente en el mismo menú (si el mod que aporta tu idioma elegido está desactivado, el editor vuelve a su idioma por defecto y cambia de nuevo cuando el mod regresa). Cambia en **View → Language** — el cambio se aplica al instante y se recuerda entre sesiones. En el primer arranque el editor elige el idioma de tu sistema (los sistemas en español empiezan en Español; el resto usa English por defecto). Toda la interfaz está traducida — menús, paneles, diálogos, el editor de eventos y sus formularios de comandos, el simulador y las notificaciones. Algunos términos técnicos se mantienen en inglés a propósito (por ejemplo *tile*, *tileset*, *autotile*, *script*, *mod*, y los tipos de audio como *BGM*/*SE*) para que coincidan con RPG Maker y la API de modding.

## Indicadores de funciones exclusivas de MS

Algunas funciones del editor van más allá de lo que admite RPG Maker XP estándar — solo funcionan en el juego en ejecución si tu proyecto tiene instalado el **plugin MakerStudio** (la integración que viene con el editor). Una pequeña insignia **MS** marca esas funciones por toda la interfaz para que siempre sepas cuáles dependen del plugin. Pasa el ratón sobre una insignia para recordar el motivo — la mayoría dice *"Maker Studio exclusive — requires the MakerStudio plugin in-game"*, mientras que algunas explican su razón concreta.

Verás la insignia, por ejemplo, en:

- Elementos de menú como **Edit → Shadows** y **Map → Map Versions** (también en las entradas correspondientes del menú contextual del Árbol de mapas).
- **Cambiar fondo de batalla** lleva la insignia cuando edita el ajuste de Maker Studio de un mapa o una versión.
- Las filas del panel de capas para los grupos de capa de fog/panorama (y cualquier grupo añadido por mods), los grupos de sombras y las capas de tiles extra (no nativas).
- La sección **Autotiles** de la Paleta de tiles — Maker Studio usa su propio sistema de autotiles que no está atado al tileset de un mapa, así que **todos** los autotiles pintados necesitan el plugin en el juego (el tooltip de la insignia lo indica). También una pequeña insignia sobre el cuadro de búsqueda de tilesets mientras exploras un tileset distinto al propio del mapa (pintado entre tilesets).
- La cabecera del panel **Tile Properties**, y los formularios de comandos de evento que dependen del plugin (Change Map Settings cuando su tipo es **Fog** o **Panorama**, color/opacidad de fog, la sección **Set Frame** de la ruta de movimiento). En espacios reducidos —como los campos Sheet Cols/Rows del selector de gráficos— la insignia aparece como un pequeño punto.

Si usas estas funciones en un juego que no tiene el plugin, el juego simplemente las ignora (o no están disponibles) en tiempo de ejecución — tus mapas siguen cargando bien en RPG Maker XP estándar.

Las insignias están activadas por defecto. Ocúltalas o muéstralas con **View → Show MS-Exclusive Indicators**; tu elección se recuerda entre sesiones.

## Barra de herramientas

La barra de herramientas está en la parte superior de la ventana y da acceso rápido a las acciones comunes:

De izquierda a derecha, los grupos de la barra son:

`Save · Run · Saves · Sim Map` | `Brush · Eraser/Borrador mágico · Fill · Rectangle/Elipse/Línea · Eyedropper · Select/Wand · Pan` | `opciones de herramienta` | `Zoom` | `Database · Scripts` | `Versions` | `Grid · Col · Dim` | `Theme`

- **Save, Run** — **Save** escribe el mapa actual (Shift+Click guarda todos los mapas abiertos); **Run** lanza el juego (en Linux, Shift+Click te deja elegir el prefijo Proton/Wine o, si está disponible, una build nativa de Linux). (Crear un mapa nuevo ahora está en la cabecera del panel Maps — ver el Árbol de mapas más abajo.)
- **Saves** — aparece tras el primer Run; abre la carpeta donde el juego guarda sus partidas. En Windows es la carpeta de guardado nativa; en macOS y Linux es la carpeta dentro del prefijo Wine/Proton en el que se ejecutó el juego, o — tras una ejecución con la build nativa de Linux — la propia carpeta de guardado de Linux del juego. Consulta [Ejecutar el juego](map-management.md#ejecutar-el-juego).
- **Sim Map** — abre el [Simulador de juego](game-simulator.md) en el mapa actual con la entrada del jugador activada.
- **Tools** — las herramientas de dibujo aparecen en botones del mismo ancho, con el icono centrado. Select/Wand y Eraser/Borrador mágico comparten un botón que conserva el icono de la herramienta elegida; un chevrón enmarcado junto al icono indica que hay más herramientas. Al pasar el cursor se abre un menú con el icono, nombre y atajo de cada opción. Brush también muestra un chevrón enmarcado para indicar sus opciones. El tamaño y las demás opciones aparecen junto a la herramienta activa. **Continuo** solo aparece con Fill, Wand y Borrador mágico.
- **Herramienta Brush** — su popover tiene un **conmutador rápido de pinceles** (presets guardados de Custom Shape Brush más Default/Custom) y un acceso **Brush Editor**. El control de tamaño de la herramienta activa aparece junto a las herramientas. Cuando hay un pincel personalizado activo, un indicador compacto junto a las herramientas muestra el nombre del pincel con una ✕ para limpiarlo. Consulta [Custom Shape Brush](tools.md#custom-shape-brush).
- **Zoom** — muestra el porcentaje de zoom actual; pasa el ratón para ver los controles de acercar/alejar.
- **Database / Scripts** — abren la ventana de [Database](database.md) y el [editor de Scripts](scripts.md). (También disponibles en el menú **Tools**.) Switches, Variables y Tilesets ya no tienen sus propios botones en la barra — ahora son pestañas **dentro de la Database** (donde aún puedes renombrar entradas en línea, añadir más ranuras y editar tilesets).
- **Versions** — muestra la [versión de mapa](map-versions.md) actual como una insignia (p. ej. `V2/3`) y abre el Version Manager. Relevante cuando un mapa tiene versiones extra.
- **Grid / Col / Dim** — botones conmutadores con icono + texto para Show Grid, Show Collision y Dim Inactive Layers.
- **Capas / Prioridad** — muestra el **Orden de renderizado** actual del mapa y lo cambia al hacer clic (**P**). Aparece resaltado mientras el mapa se dibuja Por prioridades.
- **Theme** — interruptor sol/luna. Pulgar a la izquierda = modo claro (☀ visible a la derecha); pulgar a la derecha = modo oscuro (☾ visible a la izquierda). Tu elección se recuerda entre sesiones. (Los temas y los colores individuales están en **Ayuda → Ajustes… → Apariencia**, más abajo.)
- **Refresh Layout** — disponible en View y luego Layout (restaura la disposición de paneles por defecto).

Si la ventana es demasiado estrecha para mostrar todos los grupos de la barra a la vez, los grupos que no caben se pliegan en un botón **"…" (More)** en el extremo derecho de la barra. Haz clic para revelar los grupos ocultos en un desplegable. Ensanchar la ventana los devuelve a la barra automáticamente.

## Árbol de mapas (panel izquierdo)

En el diálogo de mapa nuevo, coloca el cursor sobre el selector cerrado de mapa padre y usa la rueda para recorrer los mapas en el orden del árbol, empezando por la raíz.

El Árbol de mapas muestra una vista jerárquica de todos los mapas de tu proyecto. La cabecera tiene botones de **Añadir** y **Eliminar**; Eliminar usa la misma confirmación que el menú contextual. Borra los mapas seleccionados explícitamente y también el mapa activo si no estaba seleccionado. Si no hay selección explícita, solo borra el mapa activo. El botón solo se desactiva cuando no hay selección ni mapa activo. Puedes:

- Hacer doble clic en el nombre de un mapa para renombrarlo.
- Pulsar **F2** para renombrar en línea el único mapa seleccionado o el mapa activo si no hay filas seleccionadas. F2 no hace nada con varios mapas seleccionados, si no hay selección ni mapa activo o mientras editas el filtro.
- Clic derecho para un menú contextual: Open, Rename, Change Tileset, Resize/Shift, Delete.
- Usa **Ctrl+clic** para alternar filas del mapa o **Shift+clic** para seleccionar un rango visible. Arrastra una fila seleccionada para mover juntas todas las raíces seleccionadas y sus descendientes, conservando el orden.
- Borra los mapas seleccionados con Delete o desde el menú contextual. Si tienen descendientes, elige colocarlos en las posiciones de los mapas borrados o eliminar también los subárboles. La confirmación avisa de mapas abiertos con cambios sin guardar y se hacen copias de seguridad de los archivos borrados.
- Hacer clic en la flecha de un mapa con hijos para plegarlo. **Las carpetas plegadas siguen plegadas** la próxima vez que abras el proyecto, y el mapa que estabas editando se vuelve a abrir con él — consulta [Abrir mapas](map-management.md#abrir-mapas).

## Barra de pestañas

Cada mapa abierto tiene su propia pestaña en la parte superior del área del editor.

- Un punto indicador significa que el mapa tiene cambios sin guardar.
- El texto en cursiva significa que es una pestaña de vista previa que se cierra sola al abrir otro mapa.
- Haz doble clic en una pestaña de vista previa para hacerla permanente.
- Haz clic derecho en una pestaña para fijarla o desfijarla, o para usar las opciones de cierre. Las pestañas fijadas muestran una chincheta y se colocan al principio; puedes arrastrarlas para reordenar dentro del grupo fijado o normal. Fijar una vista previa la convierte en permanente.
- El menú contextual permite cerrar la pestaña pulsada, las demás, las pestañas a su derecha, las guardadas o todas las normales. Los cierres en grupo conservan las fijadas; puedes cerrar una fijada desde su propia pestaña.
- Haz clic en el botón x o clic central en una pestaña para cerrarla.
- **Arrastra una pestaña para reordenarla.** Una línea marca dónde va a caer, y la pestaña se coloca en esa posición.
- Al volver a abrir un proyecto, **vuelven las pestañas guardadas en orden**, incluidas las fijadas, y se activa el último mapa si todavía existe. Se omiten los mapas eliminados; si el mapa activo ya no existe, se activa la última pestaña recuperada. Si no se puede restaurar ninguna pestaña, se abre el primer mapa disponible. Una barra de pestañas que dejaste vacía sigue vacía. Las sesiones antiguas que solo guardaban el mapa activo siguen restaurándolo. (Abrir un archivo de mapa directamente —con doble clic desde el explorador de archivos— sigue abriendo solo ese mapa.) Esto se recuerda por proyecto y solo en este ordenador.

Mapas, Capas, Events, Paleta de tiles y Propiedades de tile usan cabeceras coherentes con botones de acción compactos y accesibles con el teclado. Las acciones de presets usan una estrella junto a la etiqueta **Presets**; en paneles estrechos puede quedar solo el icono. La cabecera de Mapas permite **Añadir** y **Eliminar**; Eliminar incluye el mapa activo junto con los mapas seleccionados explícitamente, o actúa solo sobre el mapa activo si no hay selección en el árbol. La cabecera de Capas permite **Añadir** y cada capa extendida que se pueda quitar tiene su propia acción para eliminarla. La cabecera de Events ofrece **Añadir**, **Presets**, **Deseleccionar** y **Eliminar** con el icono de papelera para los eventos seleccionados.

Pulsa **F2** para renombrar en línea una sola capa seleccionada.

## Barra de estado (inferior)

Coloca el cursor sobre el selector cerrado de versión del mapa y usa la rueda para pasar a la versión anterior o a la siguiente de la lista.

La barra de estado muestra contexto útil de un vistazo: coordenadas del cursor (X, Y), el nombre del evento bajo el cursor, la herramienta actual, el tamaño del pincel, el nombre de la capa activa, el nivel de zoom y si hay historial de deshacer disponible.

En mapas muy grandes o con muchas animaciones, los autotiles pueden bajar a 2 o 1 actualizaciones por segundo en zoom intermedio para mantener la respuesta del editor. Se mantienen a 4 actualizaciones por segundo con un zoom del 10% o menos y a partir del 200%. Si dibujar tiles directamente o reconstruir la imagen en caché tarda más de 20ms, la animación se pausa hasta que un repintado posterior tarde 10ms o menos; entonces la barra de estado muestra **"⏸ Animations paused (performance)"**. Se puede seguir desplazando, pintando y cambiando el zoom. (Las animaciones también se pausan, sin el indicador, mientras hay un diálogo abierto o el simulador en marcha.)

Elige **Help → Alternar diagnóstico de renderizado** para ver la frecuencia de repintado, las dimensiones del atlas y los tiempos de renderizado de JavaScript. Esos tiempos no incluyen el trabajo gráfico/compositor de macOS.

## Notificaciones

Los avisos aparecen por encima de los diálogos y normalmente se cierran a los 8 segundos. Si mantienes el puntero encima, el aviso sigue visible. La barra inferior muestra el tiempo restante. Se llena mientras el puntero está encima y comienza a vaciarse al retirarlo. Los errores y los avisos de recuperación de mapas siguen visibles hasta que los cierres o elijas una acción. En el aviso de recuperación, Restaurar usa el color de acento del tema y Descartar aparece en rojo.

## Paneles acoplables

Cada panel del editor se puede arrastrar, flotar como ventana aparte y reorganizar a tu gusto. Si alguna vez quieres empezar de cero, usa **View → Layout → Refresh Layout** para restaurar la disposición por defecto. (Para solo recargar el editor *conservando* tu disposición, usa **Help → Reset App** / `Ctrl+R`.)

- **Separar un panel**: clic derecho en una pestaña o en una zona vacía de la cabecera y elige **Detach to floating window**. El panel sale como una ventana flotante arrastrable y redimensionable dentro del editor.
- **Las ventanas flotantes se quedan en pantalla**: si una ventana flotante se arrastra o redimensiona más allá de los límites del editor, vuelve a encajar dentro al soltarla.
- **Reacoplar**: arrastra la pestaña de la ventana flotante de vuelta a una zona de acople, o cierra el panel.
- **Sacar a una ventana aparte**: clic derecho en una pestaña y elige **Pop out to window**, o arrastra una pestaña (o un grupo entero) y suéltala fuera de la ventana del editor. Los paneles se abren en su propia ventana sin barra de título, útil para un segundo monitor. Arrastra el icono de agarre o la zona vacía de la barra de pestañas para moverla, arrastra los bordes para redimensionar y usa la **✕** para cerrarla. Puedes arrastrar pestañas de vuelta al editor, o del editor a la ventana aparte (suelta sobre una pestaña o el centro; sus bordes no dividen). Map Editor permanece en la ventana principal.
- **Cerrar una ventana aparte**: sus paneles vuelven a donde estaban si ese lugar sigue existiendo; si no, se cierran (reábrelos desde **View → Panels**). Las ventanas aparte se guardan con tu disposición y se reabren en el mismo sitio al iniciar (las configuraciones importadas las mantienen acopladas).
- **En una ventana aparte**: los atajos funcionan igual; **F5** / **Ctrl+R** recargan todo el editor y **F12** abre las DevTools de esa ventana. El tema y los estilos de mods también se aplican.
- **Enfocar desde el menú**: **View → Panels** trae un panel al frente (o lo reabre flotando si lo cerraste) — nunca cierra paneles.

### Redimensionar diálogos

Todas las ventanas de diálogo — Event Editor, Database, Tileset Editor, los
selectores, todas — se pueden redimensionar arrastrando **cualquier borde o
esquina**, y mover arrastrando su barra de título. Hacer clic en la zona atenuada
de fuera cierra el diálogo, pero un clic que roza un borde cuenta como agarre de
redimensionado, no como cierre. **Esc** cierra solo el diálogo de encima, así que
cerrar un selector abierto sobre el Event Editor ya no cierra el editor de debajo.

### Campos numéricos

Todos los campos numéricos del editor — tamaños de mapa, valores de pincel, frames de animación,
ajustes del simulador — se pueden **dejar vacíos mientras escribes**. Selecciona el contenido,
bórralo, escribe el número que quieras y se aplica al salir del campo (o al pulsar Tab/Enter). Los
mínimos y máximos también se aplican en ese momento, así que escribir "160" en un campo cuyo mínimo
es 160 ya no te pelea desde el primer dígito. Un campo que se deja vacío cae al mínimo de ese campo.

### Paneles y disposiciones de mods

Los paneles añadidos por [mods](marketplace.md) mantienen su lugar en tu disposición. Si un mod está desactivado, desinstalado o recargándose, su hueco de panel se queda donde lo acoplaste y muestra un marcador de posición ("Panel provided by mod … — not loaded") hasta que el mod vuelva; cierra el marcador si no quieres conservar el hueco. Las configuraciones de disposición exportadas (**View → Layout → Export Configuration**) también registran qué mods aportaron qué paneles — importar una disposición que usa paneles de mods que no tienes instalados te avisa con la lista de mods que faltan y mantiene esos paneles como marcadores. Las configuraciones exportadas antiguas siguen importándose bien.

### Paleta de tiles

Con los resultados cerrados, coloca el cursor sobre el campo de tileset y usa la rueda para pasar al tileset anterior o al siguiente.

En modo por tileset, la sección **Autotiles** desplegada se ajusta al ancho del panel mientras arrastras el separador. Los cuadros del fondo mantienen su tamaño.

## Tile Info

Describe el tile seleccionado en la paleta: una vista previa, su nombre (los autotiles muestran el nombre del archivo de su gráfico) y una brújula de cuatro flechas que indica qué direcciones son transitables (verde) o están bloqueadas (rojo). Debajo: **Prioridad**, **Terreno**, el **Tileset** y, para tiles normales, el **Gráfico** del tileset y la **Posición** (columna, fila) del tile en esa imagen. **Arbusto** y **Mostrador** aparecen como etiquetas cuando están activos.

Al seleccionar varios tiles se añade una fila **Selección** (tamaño y número de tiles); cualquier valor que difiera entre ellos aparece como **Mixto**, y una flecha de la brújula se vuelve ámbar cuando solo algunos de los tiles bloquean esa dirección.

## Minimapa

Panel inferior derecho. Muestra una vista a escala de todo el mapa (todas las capas nativas + extendidas + sombras) con un rectángulo amarillo de viewport. Haz clic o arrastra para recentrar el lienzo principal.

- **Visualización de eventos**: cuando **View → Events** está activado, los eventos se dibujan en el minimapa con el gráfico de su página activa (personaje o tile). Los eventos sin gráfico en ninguna página se ocultan para que el minimapa quede limpio.

## Ajustes (Ayuda → Ajustes…)

Preferencias del editor, aparte de todo lo que se guarda en tu proyecto. Están repartidas en cinco
pestañas: **Editor** (el lienzo del mapa, Git y Discord), **Ventana** (cómo se abre la ventana de
Maker Studio), **Apariencia** (tema y colores),
**Juego** (dónde se abre la ventana del juego) y **Supporter** (tu licencia y los extras que desbloquea).

Los cambios solo se conservan si pulsas **Guardar**. Si cierras el diálogo con cambios sin guardar
—Cancelar, la ×, Esc o un clic fuera— Maker Studio te pregunta antes y te ofrece **Descartar** o
**Guardar y cerrar**. Al descartar también se restauran el tema y el modo oscuro tal y como estaban,
así que probar un tema y cambiar de idea no cuesta nada.

### Pestaña Editor

**Opacidad de las capas atenuadas**, en **Lienzo del mapa**, controla cuánto se ven las capas
inactivas con **Atenuar capas** activado. Puedes elegir entre 0 % y 100 % (40 % por defecto).
La capa activa conserva su opacidad habitual y el ajuste se aplica al guardar.

**Mostrar mi actividad en Discord** — activado por defecto. Mientras esté activado y la aplicación de
Discord está abierta, tu estado de Discord muestra el proyecto y el mapa que tengas abiertos. Con una
[licencia de Supporter](#pestaña-supporter) lleva además una pequeña insignia. La actividad también
está disponible durante la prueba gratuita. Sustituye al mod de ejemplo *Discord Rich Presence*; si lo
tenías instalado, desactívalo, porque los dos se sobrescriben entre sí.

### Pestaña Ventana

**Barra de título de Maker Studio** — para escritorios cuyo panel ya muestra el título y los botones
de la ventana activa, para no tener dos barras. **No ocultar** (por defecto) la mantiene. **Ocultar al
maximizar** la oculta mientras la ventana está maximizada. **Ocultar siempre** la quita y deja que el
sistema dibuje su propia barra de título.

**Tamaño de la ventana al arrancar** — déjalo en el valor por defecto (1400 × 900, centrada), recuerda
el tamaño y la posición de la última vez, ábrela siempre maximizada o en pantalla completa, o dale un
tamaño exacto.

**En qué pantalla** — en la que se lance Maker Studio (en la práctica, la pantalla donde está el
puntero), en la última en la que se cerró, o siempre en una concreta. Las pantallas se listan por
número y resolución, y se recuerdan por nombre: si esa no está conectada, la ventana se abre en la
que se lance en vez de aparecer en una pantalla que no existe.

Un tamaño concreto no puede bajar de **1280 × 720**, que es lo mínimo que mide la ventana.

Los tres ajustes se aplican la próxima vez que arranque Maker Studio.

### Pestaña Apariencia

**Tema** — **Por defecto** (el aspecto propio de Maker Studio) o cualquier tema añadido por un [mod](marketplace.md) instalado. La misma lista está en **Vista → Tema**; esta pestaña solo la pone al lado de los colores.

**Modo oscuro** — el mismo interruptor que el sol/luna de la barra de herramientas. Un tema que solo existe en un tono lo bloquea, y la pestaña te lo indica.

**Colores** — todos los colores que usa el editor, agrupados por lo que pintan: **Superficies** (fondos, paneles, bordes), **Texto**, **Acento**, **Estado** (peligro/aviso/éxito), **Lienzo del mapa**, **Comandos de evento** (el código de colores de la lista de comandos del editor de eventos), **Editor de scripts** (resaltado de sintaxis Ruby) y **Comandos individuales** (una fila por comando de evento).

- **Paleta RPG Maker XP**, el botón bajo **Comandos individuales**, pinta todos los comandos con la tinta clásica de RPG Maker XP: condiciones en azul marino, variables en verde azulado, comentarios en verde, comandos de batalla en granate. Viste el modo claro *y* el oscuro de una sola pulsación (los mismos colores, aclarados para que se lean sobre fondo oscuro), y todo lo que escribe son colores normales que luego puedes cambiar o restablecer fila a fila.
- **Comandos de evento** da un color por *tipo* de comando (todos los condicionales, todos los de audio…), y **Comandos individuales**, justo debajo, tiene una fila por cada comando concreto: Mostrar texto, Condiciones, Reproducir SE y los demás. Una fila que no toques muestra el color que hereda de su categoría, así que cambiar la categoría los sigue moviendo todos; cambia una fila y ese comando se sale del grupo él solo.
- Haz clic en una muestra para elegir un color, o escribe un valor en el campo de al lado: acepta cualquier cosa que entienda CSS, incluido `rgba(...)` si lo quieres semitransparente. (El selector de la muestra no tiene control de transparencia, y por eso está el campo de texto.)
- La flecha circular al final de una fila devuelve ese color al del tema; **Restablecer N cambios**, arriba, los devuelve todos. El campo de filtro acorta la lista cuando ya sabes más o menos qué buscas.
- **Los colores se guardan por tema y por modo claro/oscuro.** Retocar el tema oscuro no toca el claro, y cada tema de mod conserva los suyos: cambia de tema y vuelve, y tus colores siguen ahí. La cabecera sobre la lista te dice qué combinación estás editando.
- Tus colores se guardan en este ordenador, no en el proyecto, así que te acompañan entre proyectos y nunca acaban dentro de tu juego.

### Pestaña Juego

**Nombres del juego** — las dos únicas opciones de aquí que pertenecen al **proyecto** y no al
editor, así que cambian con el proyecto que tengas abierto y *Restaurar valores por defecto* no las
toca.

- **Nombre de la carpeta de partidas guardadas** — el título del juego en `Game.ini`. RPG Maker crea
  con él la carpeta de partidas guardadas (`%AppData%\<nombre>` en Windows), que es la que abre el
  botón **Partidas** de la barra de herramientas. Al cambiarlo, las partidas pasan a guardarse en
  otro sitio. No puede estar vacío ni contener `\ / : * ? " < > |`, porque tiene que valer como
  nombre de carpeta.
- **Título de la ventana** — el `windowTitle` de `mkxp.json`, el título de la ventana del juego. Es
  puramente estético: no afecta a las partidas guardadas y, a diferencia del nombre anterior, admite
  cualquier cosa, acentos incluidos. El campo aparece deshabilitado con *"(este proyecto no tiene
  mkxp.json)"* cuando el proyecto no incluye ese archivo.

Ambos se escriben directamente en `Game.ini` / `mkxp.json` al pulsar **Save**, dejando el resto de
esos archivos — comentarios incluidos — tal cual estaban. Se aplican en tu próximo Run.

**En qué pantalla se abre el juego** (solo Windows) — **La misma que el editor** (por defecto) abre
el juego en la pantalla en la que esté la ventana de Maker Studio al pulsar Run. Por su cuenta, RPG
Maker centra siempre el juego en la pantalla *principal*, trabajes donde trabajes: justo lo que esta
opción viene a arreglar. Elige **Siempre en esta pantalla** para fijarlo a una pantalla concreta
independientemente de dónde esté el editor. A diferencia de las dos opciones anteriores, esta se
aplica en tu **próximo Run Game**, no al siguiente arranque. Si la pantalla que elegiste no está
conectada, el juego se queda donde se haya abierto.

RPG Maker devuelve su propia ventana a la pantalla principal mientras el juego arranca, así que Maker
Studio la vuelve a colocar durante los primeros ~20 segundos. En un proyecto que tarde en cargar
puede que veas la ventana saltar de pantalla una o dos veces antes de asentarse: son los dos
peleándose, y gana Maker Studio mientras el juego termine de arrancar dentro de ese margen.

En macOS y en Linux la opción se muestra deshabilitada, y lo explica: ahí el juego se ejecuta a
través de Wine o Proton, que es quien controla su ventana, así que el editor no puede colocarla.

### Pestaña Supporter

Funciones como conectar un cliente de IA mediante MCP requieren una licencia. Sin ella, la pestaña
muestra el cuadro de activación: pega tu **Clave de licencia** y pulsa **Activar**, o usa **Probar
gratis 7 días** / **Comprar licencia de por vida**. Debajo, **Qué obtienes como supporter** enumera
todas las funciones con su descripción y estado de acceso. El grupo Free Trial (etiquetado **Prueba
gratuita** en español) y Supporter incluyen todas las funciones comunes, como MCP, icono de ventana,
barra de título personalizable, personalización de la pantalla de inicio y proyectos favoritos. Supporter
también incluye el título e insignias Supporter, la insignia de Discord, el rol de Discord e iniciar
una sesión de [Live Share](live-share.md).
Supporter puede recibir algunas funciones nuevas antes de que estén disponibles para todos.

Durante la prueba, la parte superior muestra **Prueba gratuita**, los días que quedan y la fecha de fin.
Una licencia de pago muestra la insignia **Supporter**, el plan con su fecha de caducidad (o **De por vida**)
al lado. El correo asociado aparece tanto en la prueba como en una licencia de pago, oculto por defecto con
el primer carácter antes de `@`, cinco asteriscos y luego `@dominio`; pulsa el botón del ojo para mostrar u
ocultar la dirección completa.
**Desactivar este equipo** libera la
activación para usar la clave en otro ordenador; el número de equipos por clave es limitado.

La activación necesita conexión a Internet una vez. Después el pase se renueva solo en segundo plano,
y las funciones incluidas en tu licencia siguen funcionando sin conexión hasta una semana entre
renovaciones. Si no puede renovarse a tiempo, conéctate a Internet y vuelve a abrir esta pestaña.

Debajo del estado, una lista vertical compacta mantiene visibles todas las funciones, incluidas las que
no incluye tu licencia. Selecciona una para ver su explicación y sus ajustes en el panel contiguo; la
lista indica si está **Incluida en esta licencia**, **No tienes acceso a esta función con esta licencia**
o **No disponible temporalmente**. Los estados incluidos aparecen en verde, la falta de acceso en rojo,
el acceso parcial en ámbar y los estados no disponibles quedan atenuados. Las flechas arriba y abajo
cambian de función. Discord muestra por
separado el acceso al rol del servidor y a la insignia Supporter de Rich Presence. Las opciones para
iniciar sesión y gestionar el rol solo aparecen si la licencia incluye esa función. El título y las
insignias Supporter comparten una entrada con sus estados de acceso por separado; el orden también se
usa en la lista de beneficios sin licencia. El panel de cada función mantiene el mismo encabezado,
descripción y tarjeta de acceso antes de mostrar sus controles; las funciones con varias prestaciones
también muestran el estado de cada una. La lista y el panel se desplazan por separado cuando su contenido
supera el alto disponible.

- **Discord** — añade el rol de Supporter en el servidor de Discord de Maker Studio; los supporters
  tienen prioridad al pedir ayuda allí. **Vincular cuenta de Discord** abre el navegador para que
  inicies sesión solo si tu licencia incluye el rol; si no, la pestaña muestra su descripción y estado de acceso.
  Una vez vinculada, el panel muestra tu nombre de Discord y si estás
  **En el servidor** (o **Unirse al servidor**) y tienes el **Rol de Supporter** (o **Obtener el
  rol**); el botón de actualizar vuelve a comprobarlo. Solo se puede vincular una cuenta de Discord
  por licencia: para usar otra, pulsa antes **Desvincular** (también retira el rol). El rol se retira
  además si la licencia se revoca o caduca.
- **Pantalla de inicio** — desmarca **Usar la pantalla de inicio personalizada** para volver a la pantalla de inicio normal. **Elegir fondo** pone una imagen detrás de la pantalla de inicio (la de
  **Abrir carpeta del juego** y los proyectos recientes); **Oscurecimiento del fondo** la oscurece para
  que el texto se siga leyendo y **Desenfoque** la suaviza. **Quitar** la elimina. La vista previa de
  encima de los botones muestra el resultado mientras mueves los controles, o *Sin fondo* si no hay
  ninguno.
- **Icono de ventana** — elige una de las variantes (Maker Studio, con los colores de acento de tu
  tema, y después Oro, Esmeralda, Zafiro, Rubí, Amatista y Escarcha), o **Elegir imagen** para
  usar cualquier imagen tuya; **Restablecer** vuelve al icono normal. Cambia a la vez el icono de la ventana y el de la barra de tareas, y también lo muestran
  la barra de título y la pantalla de inicio. Además cambia el icono fuera de Maker Studio: en Windows, los accesos directos del
  escritorio, del menú Inicio y anclados a la barra de tareas; en Linux, el menú de aplicaciones, los favoritos del dock y los
  lanzadores del escritorio; en macOS, el Dock y la aplicación en Finder. Si un icono no se actualiza al momento, lo hará al
  cerrar sesión y volver a entrar.
- **Barra de título personalizable** — **Aplicar el tema actual a la barra de título** hace que la
  barra de título tome los colores y la fuente de tu tema y los siga al cambiar de tema o de modo
  claro/oscuro; sin ella, la barra mantiene los colores y la fuente estándar. **Mostrar el patrón de la
  barra de título bajo el ratón** enseña el patrón de cuadros alrededor del puntero mientras está sobre la barra.
- **Título e insignias Supporter** — añade Supporter al título de la ventana de Maker Studio y a la
  pantalla de inicio, y muestra una insignia en la pantalla de inicio y en el cuadro Acerca de.
- **Proyectos favoritos** — marca proyectos en la pantalla de inicio con una estrella, arrástralos
  desde el tirador de seis puntos para ordenarlos y ábrelos desde la barra de tareas o Inicio de
  Windows, el menú de aplicaciones de Linux o el Dock de macOS. Está incluido tanto en Free Trial como
  en Supporter.
- **Servidor MCP** — funciona con aplicaciones de IA locales compatibles con servidores MCP stdio. El
  panel muestra el **Proyecto actual** (o **No hay un proyecto abierto**) y ofrece un comando de
  configuración de usuario, de un solo uso, para Codex o Claude Code, además de JSON para otros clientes
  locales stdio. Ejecuta el comando para Codex o Claude Code; pega el JSON en los ajustes MCP de usuario
  de otro cliente. El modo de proyecto activo requiere un proyecto abierto, sigue la ventana de Maker
  Studio enfocada e incluye cambios de mapa sin guardar; cambia el foco a otra ventana de Maker Studio
  para usar su proyecto. El modo fijo `--project <game-dir>` sigue disponible para fijar un proyecto y
  editar sus archivos con Maker Studio cerrado.

La prueba gratuita permite personalizar la pantalla de inicio y, cuando hay proyectos, usar el panel
**Continuar**, **Recientes** y **Más usados**. La función **Proyectos favoritos** está incluida tanto
en Free Trial como en Supporter: marca proyectos, arrástralos desde el tirador de seis puntos para
ordenarlos y ábrelos desde la Jump List de Windows (clic derecho en el icono de Maker Studio de la
barra de tareas o su entrada en Inicio), las acciones de la aplicación en Linux o el menú del Dock de
macOS. En Windows, cada
favorito usa el icono del launcher del proyecto si está disponible. Activa **Mostrar elementos
abiertos recientemente en Inicio, Jump Lists y el Explorador de archivos** en **Configuración →
Personalización → Inicio** para que aparezcan los favoritos. Las funciones de Supporter añaden el
título **Maker Studio Supporter** y sus insignias en la pantalla de inicio, **Acerca de** y el estado
de Discord.
