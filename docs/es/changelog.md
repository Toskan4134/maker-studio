# Registro de cambios

Cambios de cara al usuario en la app de Maker Studio y su plugin del lado del juego.

## v1.12.2

Una versión de correcciones y mejoras: las versiones de mapa se mantienen aplicadas mientras el juego está en marcha y ya no cortan el evento en curso, la Varita, el Relleno y el Borrador mágico distinguen los bordes y las esquinas de un autotile, y los eventos se reabren en la página donde los dejaste. Los mods se pueden abrir desde un enlace en una página web, y el servidor MCP puede editar cualquier parte de un evento.

### Novedades
- 🪄 **Varita, Relleno y Borrador mágico reconocen las formas de autotile** — un clic en un autotile selecciona, rellena o borra solo la forma de borde o esquina en la que haces clic; **Ctrl+clic** abarca el autotile entero. **Shift+clic** con Relleno y Borrador mágico deja sin cambios los autotiles vecinos, y el botón **Controles** de la barra de herramientas muestra los gestos con Ctrl y Shift de la herramienta activa.
- 👁️ **Ocultar eventos con o sin gráfico** — **Ctrl+clic** en el ojo de la capa de Eventos oculta solo los eventos con gráfico, y otro Ctrl+clic solo los que no tienen.
- 📑 **Los eventos se reabren en su última página** — al abrir un evento vuelves a la última página que tenías abierta en él, hasta que cierres Maker Studio.
- 🧩 **Fragmentos en Rama condicional** — la condición **Script** tiene el botón **Fragmentos** y el editor de código.
- 🔗 **Enlaces al Marketplace** — `maker-studio://marketplace/<id del mod>` en una página web abre el Marketplace con ese mod en el buscador. Instalarlo sigue pidiendo tu permiso.
- 🖼️ **El icono de ventana llega a todo el sistema** (Supporter) — también se ve en la barra de título y en los accesos directos de Windows, el menú de aplicaciones de Linux y el Dock de macOS.
- 🤖 **El servidor MCP edita cualquier parte de un evento** — páginas, campos y comandos sueltos, condiciones avanzadas y rutas de movimiento. También trabaja con versiones de mapa y cambia el tileset, la música, el panorama y el fondo de batalla de un mapa.

### Correcciones
- 🎮 **Correcciones en el juego** — un evento que se está ejecutando cuando el mapa cambia de versión sigue hasta el final, en vez de pararse a medias o fallar en La Base de Sky 1.3; el mapa conserva su versión tras una recarga en vivo y al volver a él desde un mapa conectado; los eventos con un gráfico de tile más allá del final de su tileset ya no cierran el juego; los mapas con muchos eventos van más fluidos; y exportar un mapa desde el menú de depuración de La Base de Sky 1.3 incluye las capas extendidas, los efectos y las sombras. Actualiza la integración (**Ayuda → Comprobar integración del juego…**) para recibir estas correcciones.
- 🎵 **Guardar una versión de mapa conserva su música y sus encuentros.**
- 📁 **Un proyecto movido o borrado ya no reaparece como una carpeta vacía** al abrirlo desde un favorito o un acceso directo.
- 🔄 **Los eventos que usan un tile como gráfico se actualizan** cuando cambia el archivo del tileset.
- 🧭 **Dibujar ruta empieza en la casilla correcta** cuando la ruta tiene antes pasos hacia delante o hacia atrás, y dibuja esos pasos.
- 🕹️ **En el Simulador de juego, los eventos con Atravesar no salen del mapa.**
- 🌍 **Las opciones de los comandos de evento y los nombres de los botones están traducidos al español.**

## v1.12.1

Una versión de corrección: los proyectos con muchos tilesets se abren en menos de un segundo y usan mucha menos memoria, los archivos que cambia otro programa se recargan en el editor en vez de sobrescribirse, los tiles quedan alineados al píxel y los puentes en capas extendidas funcionan con los puentes automáticos de La Base de Sky 1.3.2. Además, el editor puede dibujar el mapa por prioridades, como se ve en el juego.

### Novedades
- 🧭 **Orden de renderizado** — **Mapa → Orden de renderizado** (o **P**, o el botón **Capas / Prioridad** de la barra de herramientas) cambia el editor de mapas entre **Por capas**, que dibuja las capas en orden con todos los eventos encima, y **Por prioridades**, que dibuja el mapa como se ve en el juego. Tu elección se recuerda.
- 🔄 **Los archivos cambiados fuera de Maker Studio se recargan** — los mapas, tilesets y la base de datos que escribe otro programa, un script o el servidor MCP se recargan en el editor abierto en vez de sobrescribirse en el siguiente guardado. Si tienes cambios sin guardar en ellos, Maker Studio pregunta si cargar la versión del disco o quedarte con la tuya.
- 🎯 **Ir al mapa actual** — un botón nuevo en el árbol de mapas muestra el mapa abierto.
- 🧩 **Shift+borrar conserva los autotiles vecinos** — igual que Shift+pintar, borrar con Shift pulsado deja sin cambios los autotiles de alrededor.
- 💶 **Supporter Lifetime desde 10 €** — el precio mínimo baja de 15 € a 10 €.

### Correcciones
- ⚡ **Los proyectos se abren más rápido y usan menos memoria** — los gráficos de tileset se cargan al abrir cada mapa en vez de todos a la vez al abrir el proyecto, así que un proyecto con 89 tilesets se abre en menos de un segundo en vez de cinco y usa cientos de MB menos.
- 🧱 **Los tiles quedan alineados al píxel** — los tiles ya no saltan un píxel en el editor de mapas, y la vista previa de mapas vecinos no muestra costuras entre tiles, conserva cada píxel al hacer zoom y se abre sin saltos.
- 🎮 **Correcciones en el juego** — los puentes pintados en capas extendidas funcionan con los puentes automáticos de La Base de Sky 1.3.2, y los eventos marcados para ir por encima de un puente se dibujan encima mientras el jugador pasa por debajo; el plugin carga en juegos de La Base de Sky que no incluyen la librería JSON de Ruby; los eventos de Botón de acción con un gráfico de tile de otro tileset se activan al hablarles; y la recarga en vivo aplica los cambios de paso, prioridad y terreno a los tiles de otros tilesets. Actualiza la integración (**Ayuda → Comprobar integración del juego…**) para recibir estas correcciones.
- 🕹️ **El Simulador de juego dibuja los eventos de tile** con el tileset del mapa en vez de un marcador provisional.
- 🗂️ **Los desplegables de prioridad y terreno del Editor de tilesets** muestran solo los valores predefinidos, con nombre y en uso, en vez de cientos de números sueltos cuando un mod añade uno alto.
- 👁️ **Un segundo Alt+clic en el ojo de una capa vuelve a mostrar las demás.**
- 📜 **La paleta de tiles conserva su desplazamiento** tras **Editar tileset**.
- 🔽 **Los desplegables se quedan dentro de su panel**, y el selector de interruptor local ocupa toda su fila.
- 🔧 **El diálogo de Git ya no se queda colgado** cuando git deja de responder, y se puede cerrar mientras carga.
- 🖼️ **El servidor MCP vuelve a leer un gráfico cuando cambia en el disco**, así que las vistas previas de mapas ya no dibujan tiles equivocados tras reconstruir un tileset.

## v1.12.0

Maker Studio 1.12.0 añade Live Share (beta) para editar un proyecto con otras personas en tiempo real, prioridad, terreno y paso por tile, nieblas y panoramas animados con presets, interruptores locales con nombre y un Explorador de audio que sigue sonando al cerrarlo. Las capas se pueden ocultar solo en el editor, las sombras cubren los tiles bloqueados, los ajustes ocupan menos archivos y las licencias Supporter pasan a una tienda nueva.

### Novedades
- 🤝 **Live Share (beta)** (Supporter para abrir la sesión, gratis para unirse) — edita un proyecto con otras personas en tiempo real desde **Archivo → Live Share (beta)**. El anfitrión comparte un código de sesión y admite a cada invitado; todos ven los cursores de los demás, pueden seguir la vista de alguien y reciben los cambios de los mapas al momento, y los datos, scripts, plugins, gráficos y audio en cuanto se guardan. Los mods del proyecto solo se instalan si aceptas cada uno. El anfitrión puede expulsar o banear participantes. Todos necesitan el mismo proyecto abierto, por ejemplo un clon del mismo repositorio Git, y la misma versión de Maker Studio. Consulta [Live Share](live-share.md).
- 🧱 **Prioridad, terreno y paso por tile** — **Prioridad**, **Terreno** y **Paso** en **Propiedades de tile** sustituyen lo que dice el Editor de tilesets para los tiles que pintas, y solo para ellos. Cada dirección, **Arbusto** y **Mostrador** alternan **Auto → Activado → Desactivado** por separado, y **Auto** sigue al tileset. **Información de tile** muestra si los valores que vas a pintar son **Por defecto** o **Personalizado**. Actualiza la integración para verlos en el juego.
- 🌫️ **Nieblas y panoramas animados** — las capas de niebla y panorama reproducen imágenes GIF y WebP animadas en bucle, en el editor y en el juego con motores mkxp-z (Essentials v20+ y La Base de Sky). El selector de gráficos también las reproduce.
- ⭐ **Preajustes de niebla y panorama** — **Preajustes** en las ventanas de niebla, panorama y grupos personalizados guarda la imagen y todos los ajustes con un nombre, con vista previa, y los aplica con un clic.
- 🔘 **Interruptores locales con nombre** — cada lista de interruptores locales tiene **Añadir nuevo** para crear los tuyos además de A–D. Pon nombre, renombra y borra como las etiquetas de Terreno; los que tus eventos ya usan aparecen solos.
- 🎞️ **Vista previa de animación** — en una hoja de personaje, **Previsualizar animación** en el selector de gráficos reproduce una fila, una columna o todos los fotogramas a la velocidad de la página del evento, con zoom y desplazamiento.
- 🔁 **Modos de repetición y música de fondo en el Explorador de audio** — el botón de repetición alterna **Repetir una**, **Repetir todas** y **Sin repetición**, y **Seguir reproduciendo al cerrar** (también en **Herramientas**) mantiene la pista mientras trabajas. Las subcarpetas de audio aparecen como carpetas en el explorador y en todos los selectores de audio, y un nombre guardado en varios formatos tiene una fila por archivo.
- 🏠 **Reemplazar un sello en el mapa** — **Reemplazar en el mapa** en la fila de un sello vuelve a pintar todas sus copias exactas en el mapa abierto, con la sombra actual del sello, en un solo paso de deshacer.
- 🧩 **Imagen original del autotile** — el panel Patrones de autotile alterna entre los 48 patrones y la imagen original, que admite zoom; al hacer clic en un tile se elige el patrón que muestra.
- 🗺️ **Gráficos de tile nativos para eventos** — un tile del tileset del propio mapa usado como gráfico de una página se guarda al estilo de RPG Maker XP, así que funciona sin el plugin. Con **Herramientas → Funciones de Maker Studio** desactivado, el selector de gráficos funciona como en RPG Maker XP.
- 🛒 **Tienda nueva** — las licencias Supporter se venden en la tienda nueva, enlazada desde **Acerca de** y la página de bienvenida: paga lo que quieras desde 15 €, usa códigos de descuento y de regalo, y encuentra tus claves o libera un ordenador en **Mis licencias**.
- 🧪 **Los mods pueden instalar archivos del proyecto** — la API de mods 1.0.5 permite a los mods escribir y borrar imágenes, audio y plugins en el proyecto.

### Correcciones
- 🌫️ **Las nieblas se quedan en su sitio tras un traslado** — una niebla ya no se desplaza ni se repite al llegar desde otro mapa. El modo de fusión de resta se dibuja como en el juego, y ocultar una niebla, panorama o sombra ya no oculta todo su grupo.
- 👣 **Tocar jugador funciona en los tiles transitables del selector**, y las sombras de Overworld Shadows EX siguen visibles sobre ellos.
- 🔄 **Un reinicio suave ya no cierra el juego** con la integración instalada.
- ↩️ **Q y W giran como los botones de rotar** sin mover la selección.
- 📊 **Tus estadísticas globales ya no se reinician** al volver a abrir la app.
- 🪟 **Los diálogos se abren y se quedan bajo la barra de título** al arrastrarlos o redimensionarlos.
- 🖥️ **Git ya no abre ventanas de consola** en Windows.

### Cambios
- 👁️ **Ocultar una capa solo en el editor** — un clic en el ojo de una capa ahora la oculta en Maker Studio mientras se sigue viendo en el juego. **Ctrl+clic** (el ojo se vuelve rojo) u **Ocultar en el juego** en su menú contextual también la ocultan en el juego.
- 🌳 **Las sombras cubren los tiles bloqueados** — una sombra cubre ahora agua, muros, vallas y cualquier otro tile intransitable que cruce, en lugar de dejar un hueco del tamaño de un tile en cada uno. Solo quedan por delante los tiles que proyectan una sombra, los tiles elevados y las capas extendidas. El editor, el Simulador de juego, la exportación de imagen y el juego coinciden. Actualiza la integración (**Ayuda → Comprobar integración del juego…**) para recibirlo en el juego.
- 🗃️ **Ajustes en un solo archivo** — los ajustes del editor, las estadísticas, los proyectos recientes y favoritos, las preferencias de ventana y de marca y los presets globales están ahora en un único `settings.json` en la carpeta de datos de la app. Cada proyecto guarda dos archivos en `.maker-studio/`: `project.json`, con los mapas vecinos, los presets del proyecto y el ejecutable del juego, que compartes mediante control de versiones, y `local.json`, con tus estadísticas personales, que Git ignora. Tus archivos actuales se trasladan a ellos automáticamente la primera vez que abres la nueva versión. Los demás archivos del editor del proyecto también pasan de `Plugins/MakerStudio/003_Editor/` a `.maker-studio/`.
- 🧠 **Condiciones avanzadas rediseñadas** — las filas se apilan en columnas estrechas, **ON / OFF** y las comparaciones son pares de botones, el botón verde **Añadir** abre un menú de tipos de fila, y quitar una fila pide confirmación mientras resalta lo que se borra.
- 💧 **Mantener Alt muestra el cuentagotas** — sobre el mapa, el cursor se convierte en el cuentagotas mientras mantienes Alt, así sabes que Alt+clic elige un tile en lugar de pintar. El icono y el cursor del cuentagotas también tienen un nuevo dibujo de pipeta cerrada.
- ⌨️ **K reproduce y pausa el Simulador de juego**, así Espacio queda libre para desplazar la vista.
- 🔑 **Solo cuentan los días que usas la app sin conexión** — la licencia se comprueba en cada inicio y permite 14 días de uso sin conexión desde la última comprobación; los días con la app cerrada ya no cuentan.
- 🏷️ **Autotiles y efectos de Maker Studio ahora se llama Funciones de Maker Studio** en el menú **Herramientas**.

## v1.11.1

Una versión de corrección: los tilesets enormes se dibujan tan rápido como los pequeños, desaparece un cierre en Linux al desplazarse por los tilesets, los eventos copiados se pegan tras cambiar de mapa y Maker Studio dibuja su propia barra de título, que puedes ocultar en escritorios que ya muestran una.

### Novedades
- 🪟 **Barra de título de Maker Studio** — Windows y Linux tienen una barra de título dibujada por Maker Studio, que elimina la barra duplicada en algunos escritorios Wayland. **Ayuda → Ajustes → Ventana** elige si mantenerla, ocultarla al maximizar o usar siempre la barra de título del sistema.
- 🎨 **Barra de título personalizable** (Supporter) — sustituye al color de la barra de título: **Aplicar el tema actual a la barra de título** hace que siga los colores y la fuente de tu tema, y **Mostrar el patrón de la barra de título bajo el ratón** enseña su patrón de cuadros al pasar el ratón.
- 📚 **Una barra inferior para todas las pestañas de la Base de datos** — la ayuda de atajos, deshacer/rehacer y **Aplicar** están en la misma barra en todas las pestañas. Interruptores y Variables se pueden deshacer y rehacer, también al renombrar, y **F2** renombra la entrada seleccionada en cualquier pestaña.

### Correcciones
- 🧱 **Los tilesets enormes se dibujan rápido** — los tilesets muy grandes se dibujan por franjas, así que cualquier tileset que RPG Maker XP pueda direccionar se redibuja tan rápido como uno pequeño. El límite es el máximo de RPG Maker XP, 32384 tiles, y desaparece el aviso de tileset grande.
- 🐧 **Sin cierres al recorrer los tilesets en Linux** — girar la rueda del ratón sobre la paleta de tiles ya no cierra el editor.
- 📋 **Los eventos copiados se pegan tras cambiar de mapa.**
- 🖱️ **La rueda del ratón se ignora mientras desplazas con el botón central**, así que ya no desplaza ni hace zoom en mitad del arrastre.
- 🗂️ **El botón de controles de la Base de datos se queda a la derecha** de la barra de pestañas.

## v1.11.0

Maker Studio 1.11.0 añade sellos reutilizables de varias capas, imágenes de referencia y mapas vecinos en el lienzo, editores para toda la base de datos de RPG Maker XP con prueba de batalla, las herramientas Línea y Elipse, copiar y pegar por capas y un diálogo de Git rediseñado que resuelve conflictos de fusión. También añade integraciones para Pokémon Essentials v22 y La Base de Sky 1.3.

### Novedades
- 🏠 **Sellos** — guarda un árbol, una casa o una valla como un sello reutilizable con tiles en varias capas y su propia sombra, tomado de la paleta o del mapa. Elígelo en la nueva pestaña **Sellos** de la **Paleta de tiles** y úsalo con el **Pincel**, **Relleno**, **Rectángulo**, **Elipse** o **Línea**: cada pieza va a su propia capa, cada copia proyecta su propia sombra y cada acción es un único paso de deshacer. Las **Propiedades de tile** (girar con Q/W, voltear, tono, saturación, iluminación, opacidad) se aplican al sello que estás pintando sin cambiar el guardado. Los sellos son globales, así que todos tus proyectos pueden usarlos.
- 🖼️ **Imágenes de referencia** — trae un boceto PNG, JPEG o WebP a un mapa con **+** en **Capas de referencia**. Muévelo, redimensiónalo, gíralo, voltéalo y ajusta su opacidad en el lienzo. Las referencias se guardan por mapa, se actualizan cuando cambia la imagen original y solo aparecen en el editor.
- 🧭 **Mapas vecinos** — **Gestionar mapas vecinos** (clic derecho en un mapa del árbol o en el lienzo) conecta mapas por lado y desplazamiento con una vista previa en vivo del borde compartido. **Vista → Mostrar mapas vecinos** dibuja atenuados los bordes de los vecinos alrededor del mapa activo; haz doble clic en uno para abrirlo.
- 📚 **Toda la base de datos de RPG Maker XP** — Actores, Clases, Habilidades, Objetos, Armas, Armaduras, Enemigos, Tropas, Estados y Sistema tienen ahora editor: gráficas de parámetros y **Curva de experiencia** para los actores, un editor de **Formación** para las tropas y **Prueba de batalla** como en RPG Maker XP. Eliminar un registro cierra el hueco de IDs y actualiza las referencias en todo el proyecto. Las pestañas de la **Base de datos** se pueden reordenar y ocultar.
- 📏 **Herramientas Línea y Elipse** — **Línea** (L) dibuja una línea recta de un tile de grosor, diagonales incluidas, y **Elipse** (O) rellena la caja arrastrada. **Rectángulo** y **Elipse** tienen la opción **Relleno**, y Shift las mantiene cuadradas o redondas. Las formas pueden empezar o terminar fuera del mapa, y Esc cancela un arrastre.
- 📋 **Copiar y pegar por capas** — una copia de varias capas pega cada una en su propia capa y crea las que falten en el mismo paso de deshacer. **Ctrl+Shift+V** pega en las capas seleccionadas, **Ctrl+Shift+C** / **Ctrl+Shift+X** copian o cortan todas las capas visibles, y las casillas vacías copiadas solo borran con **Edición → Portapapeles avanzado → Las casillas vacías borran al pegar**.
- 🔀 **Diálogo de Git rediseñado** — barra de herramientas compacta, recuento de líneas en los archivos de texto, vistas previas de antes y después de mapas e imágenes con desplazamiento y zoom, acciones de copiar en los commits y comprobaciones de estado más rápidas. Cuando **Traer** encuentra un conflicto, la fusión queda abierta: compara cada archivo, elige **Conservar el mío** o **Usar el entrante** y luego **Completar fusión** o **Cancelar fusión**.
- 🎮 **Pokémon Essentials v22 y La Base de Sky 1.3** — nuevas integraciones. Cambia una integración instalada a otra versión desde **Ayuda → Comprobar integración del juego…**.
- 🧩 **Autotiles y efectos nativos** — desactiva **Herramientas → Autotiles y efectos de Maker Studio** para trabajar solo con lo que admite RPG Maker XP: los autotiles propios del tileset, la niebla, el panorama y el fondo de batalla, y sus comandos de evento nativos. Los autotiles también se pueden agrupar en una sola lista, y **Patrones de autotile** es ahora un panel acoplable.
- 🧱 **Mejoras en los tilesets** — gráficos de tileset de cualquier ancho, animaciones de autotile completas, eliminar varios tilesets a la vez, **Cambiar ID** actualizando todos los mapas que usan el tileset, y tiles de sustitución cuando falta el tileset de un mapa. La selección del **Editor de tilesets** funciona como la del mapa, con deshacer.
- 🚶 **Editor de Dibujar ruta renovado** — herramientas **Caminar**, **Saltar** y **Fijar inicio**, reordenar pasos arrastrándolos, un paso de deshacer por trazo y una posición inicial deducida de los comandos anteriores.
- 🎨 **Preajustes de tono de color** — **Normal**, **Negro**, **Grises**, **Oscuro**, **Sepia**, **Atardecer** y **Noche** en los comandos de tono; los nuevos cambios de tono de pantalla y de imagen empiezan en 20 frames.
- ⏳ **Esperar a la ruta del jugador** — **Esperar fin del movimiento** puede esperar solo a la ruta que el evento asignó al **Jugador**.
- 🌈 **Saturación absoluta** — la saturación de **Propiedades de tile** va del 0 % (escala de grises) al 100 % (color pleno). Los tiles y preajustes existentes conservan su aspecto.
- 🎛️ **Ejecutable del juego** — elige qué ejecutable lanzan **Ejecutar juego** y **Prueba de batalla** en **Ayuda → Ajustes → Juego**.
- ⌨️ **Ayuda de atajos en cada editor** — un botón de teclado en el editor de eventos, **Scripts**, el simulador y otros editores muestra sus atajos, y se pueden reasignar muchas más acciones.
- 🗺️ **Otras novedades** — botón **Duplicar mapa** en la cabecera del panel **Mapas**, **Descartar cambios** en la pestaña de un mapa, un ajuste para la opacidad de las capas atenuadas, selección con la rueda del ratón en los desplegables cerrados, eventos y autotiles animados en **Vista → Animar el editor de mapas**, una lista de interruptores en **Ayuda → Avisos de la aplicación**, avisos que se quedan mientras pasas el ratón por encima, y **Actualizar** y **Recargar** en el Marketplace.
- 🤖 **Más herramientas MCP** — los asistentes de IA pueden seguir trabajando en un proyecto en segundo plano, editar proyectos cerrados, registros de la base de datos y scripts, validar un proyecto, ejecutar escenarios del simulador y previsualizar y editar mapas vecinos e imágenes de referencia.
- 🧩 **Para quien hace mods**: Mod API **1.0.4** — mapas vecinos y capas de referencia, configuración de sombras (`ctx.shadow.getConfig` / `setConfig`), saturación absoluta, ejecutable por llamada en `ctx.editor.runGame()` y etiquetas para los atajos en la ayuda contextual. Las escrituras de tiles de un mod se deshacen en un solo paso, y los índices de las capas extendidas coinciden en toda la API.

### Correcciones
- 🎮 **Correcciones en el juego** — los entrenadores nadadores vuelven a acercarse al jugador; se respeta la prioridad de los tiles entre capas; el salto de un seguidor ya no cuelga el juego; las huellas de La Base de Sky ya no fallan tras un traslado ni en mapas conectados; los eventos con gráfico de tile y los de bloqueo conservan su colisión cuando otro plugin reemplaza `Game_Map#passable?`; las capas nativas quedan por encima de los tiles teñidos; los tiles volteados en vertical, la profundidad de las sombras y los modos de mezcla de la niebla se ven bien; y los eventos con **Animación al parar** recorren todas las columnas. Actualiza la integración (**Ayuda → Comprobar integración del juego…**) para recibir estas correcciones.
- 🎞️ **Las exportaciones GIF y WebP animan los eventos con Animación al parar.**
- 🐧 **Las vistas previas de color de los tiles funcionan en Linux.**
- ↩️ **Los gráficos de autotiles nativos se pueden deshacer y rehacer** en el **Editor de tilesets**.
- 🧹 **Pulido de la interfaz** — los marcadores de casilla de los eventos se ven sobre sus gráficos, el selector de ubicación se desplaza hasta el mapa seleccionado, los controles de **Propiedades de tile** se desactivan sin un tile seleccionado y los desplegables tienen una altura máxima.

### Cambios
- 🖌️ **Ctrl+clic ya no dibuja una línea con el Pincel** — usa la nueva herramienta **Línea**.
- 🧾 **Propiedades de tile e Información de tile rediseñadas** — más compactas, e **Información de tile** añade una brújula de paso y un resumen de la selección.
- 💧 **La opacidad se muestra de 0 a 100 %** en **Propiedades de tile**, el **Editor de pincel**, las sombras y la niebla, para que los valores escritos coincidan con lo que se muestra.
- 📦 **Nombres de integración más cortos** — las versiones se llaman ahora `PE21`, `LBDS1.2`, etc.; las integraciones instaladas con los nombres antiguos siguen funcionando.
- 📄 **Términos de distribución** — los términos del editor se incluyen como `EDITOR-LICENSE.txt` en cada versión.

## v1.10.0

Maker Studio 1.10.0 añade preajustes de eventos y selección de varios eventos, permite sacar paneles a sus propias ventanas, incluye las selecciones en el historial de deshacer y deja pintar con Shift sin cambiar la forma de los autotiles de alrededor. También corrige varios problemas en el juego con las sombras, los NPC y los tiles de otros tilesets.

### Novedades
- ⭐ **Preajustes de eventos** — guarda cualquier evento como preajuste, con todas sus páginas, condiciones, gráficos y comandos, en la biblioteca del proyecto o en una global compartida por todos tus proyectos. Colócalo en cualquier casilla vacía desde el menú contextual (**Preajustes…**) o el panel **Eventos**; haz clic derecho en un evento y elige **Añadir a presets** para guardarlo de un paso. El editor de eventos también puede cargar un preajuste en el evento que estás editando. Los preajustes de propiedades de tile y de pincel tienen las mismas bibliotecas **Proyecto** / **Global**.
- 👥 **Selecciona varios eventos a la vez** — **Ctrl+clic** en eventos con el **Pincel**, **Ctrl+A** para todos los eventos del mapa, o Ctrl/Shift+clic en las filas del panel **Eventos**. Muévelos, córtalos, cópialos, pégalos, elimínalos o guárdalos como preajustes juntos: un grupo pegado conserva su disposición y cada acción es un único paso de deshacer.
- 🪟 **Saca paneles a sus propias ventanas** — clic derecho en una pestaña y elige **Pop out to window**, o arrastra una pestaña fuera del editor. Útil en un segundo monitor; las ventanas aparte se guardan con tu distribución y se reabren donde las dejaste.
- 🖌️ **Pinta sin cambiar la forma de los autotiles** — mantén **Shift** mientras pintas con el **Pincel** y los autotiles de alrededor conservan su forma (coloca una esquina junto a un camino existente sin que se vuelva a conectar). Dibujar una línea pasa a **Ctrl+clic**; Ctrl+arrastrar sigue bloqueando el pintado a un solo eje.
- ↩️ **Las selecciones se pueden deshacer** — hacer una selección con **Selección** o **Varita**, ampliarla o recortarla, **Seleccionar todo**, **Deseleccionar** y Esc cuentan cada uno como un paso de deshacer. El historial de deshacer guarda ahora 200 pasos en lugar de 100.
- 📌 **Vuelves a donde lo dejaste** — la **Base de datos** se reabre en la última pestaña y entrada que tenías seleccionadas, un tileset que aplicaste o guardaste se reabre en la misma posición de desplazamiento, y las pestañas de mapas vuelven en orden, saltándose los mapas eliminados.
- 🏷️ **Cabeceras de panel con acciones rápidas** — **Mapas**, **Capas**, **Eventos**, **Paleta de tiles** y **Propiedades de tile** comparten una cabecera con botones **Añadir**, **Eliminar** y **Preajustes**, y **F2** renombra el mapa, la capa o el evento seleccionado.
- 🤖 **Más herramientas de mapa por MCP** — los asistentes de IA conectados por MCP pueden redimensionar mapas y crear capas de sombra, niebla y panorama.
- 🧩 **Para quien hace mods**: Mod API **1.0.3** — los paneles siguen funcionando al sacarlos a su propia ventana (`ui.popupDocument()`), los atajos de teclado pueden limitarse a una parte de la interfaz (`registerShortcut` con un `scope`) y desaparece el modo de mezcla multiplicar en las capas gráficas.

### Correcciones
- 🎮 **Correcciones en el juego** — las sombras ya no dibujan las capas inferiores por encima de las superiores; un evento que muestra un tile del tileset más allá de las filas de su entrada en la base de datos ya no cuelga el juego al entrar en el mapa; en Pokémon Essentials 17.1 y BES5, cambiar de mapa ya no devuelve los NPC a su posición inicial ni hace reaparecer los eventos borrados; los tiles de otros tilesets ya no desaparecen ni pierden su colisión tras Continuar o una recarga en vivo; y las huellas de La Base de Sky ya no aparecen en un tile cubierto por otro tile de suelo. Actualiza la integración (**Ayuda → Comprobar integración del juego…**) para recibir estas correcciones.
- 🌫️ **Las imágenes de niebla y panorama se recargan en vivo** — editar una imagen de niebla o panorama en disco actualiza ahora el lienzo del mapa y una prueba de juego en marcha.
- 🧱 **El editor de eventos ya no se cierra con un error** al abrir o editar un evento con un bloque plegado.
- 🗂️ **Cambiar el tileset del mapa activo cambia también la paleta de tiles**, en lugar de dejar en ella el tileset anterior.
- 🧹 **Pulido de la interfaz** — los nombres largos del árbol de mapas se recortan con puntos suspensivos y se desplazan al pasar el ratón, la paleta de tiles ya no está limitada a 300 px de ancho, el tirador para redimensionar los autotiles se arrastra con suavidad, soltar un favorito en la pantalla de bienvenida ya no abre ese proyecto, el **Pincel** ya no muestra una vista previa de línea durante un Ctrl+arrastrar y el diálogo de recuperación tras un cierre inesperado ya no muestra un `\n` literal.

### Cambios
- 🎯 **Alt+clic toma un tile y cambia al Pincel** — **Relleno** y **Rectángulo** siguen activos tras tomar el tile.
- 👁️ **Submenú Vista → Eventos** — **Mostrar eventos** y **Mostrar casilla de los eventos** se agrupan en **Vista → Eventos**; **Crear eventos con doble clic** pasa al menú **Herramientas**.
- 🌗 **Se elimina el modo multiplicar de las capas de niebla y panorama** — ningún motor de juego puede dibujarlo; las capas que lo usaban se muestran ahora en Normal, que es lo que el juego mostraba siempre.
- ⌨️ **Ctrl+R y F12 funcionan en todas partes** — **Reiniciar aplicación** y **Alternar DevTools** funcionan ahora dentro de diálogos, campos de texto y el simulador. Ctrl+R pregunta si guardar, descartar o cancelar cuando hay mapas con cambios sin guardar.
- 🎨 **Controles renovados** — los desplegables combinan con los menús de la app, las pestañas activas llevan una barra de acento, las casillas e interruptores siguen el tema y los botones de añadir llevan un icono verde.

## v1.9.2

Una versión de corrección: Maker Studio ya no muestra falsos bloqueos cuando se pausan los temporizadores del WebView, Pokémon Essentials BES5 ya no entra en recursión al moverse y Git puede actualizar el estado remoto con una búsqueda automática opcional, manteniendo Pull bajo control manual.

### Novedades
- 🔄 **Consultar cambios remotos de Git** — **Fetch (Buscar remotos)** actualiza los contadores de commits pendientes sin modificar los archivos del proyecto. La búsqueda automática, desactivada por defecto, comprueba los remotos cada cinco minutos al activarla; nunca hace merge ni Pull por su cuenta.

### Correcciones
- 🧯 **Sin avisos falsos de “no responde”** — las pausas de los temporizadores del WebView ya no parecen bloqueos. Los cierres inesperados siguen generando un informe para el siguiente inicio.
- 🚶 **BES5 ya no entra en recursión al moverse** — actualiza la integración del juego (**Ayuda → Comprobar integración del juego…**) para recibir la corrección.
- 🔀 **Pull conserva los commits locales si hay conflictos** — necesita un repositorio limpio y cancela automáticamente un merge fallido sin perder los commits locales.

## v1.9.1

Una versión de corrección: los eventos que muestran un tile del tileset bloquean o dejan pasar como ese tile pintado en el mapa, el árbol de mapas conserva su orden en RPG Maker XP, el aviso de "no responde" ya no aparece tras dejar la app en segundo plano y los enlaces de la prueba gratuita y de Supporter abren la nueva tienda.

### Correcciones
- 🧱 **Los tiles como gráfico de evento actúan como tiles pintados** — un evento cuyo gráfico es un único tile del tileset usa ahora la pasabilidad de ese tile, como si estuviera pintado en la casilla del evento: un suelo transitable deja pasar al jugador aunque debajo haya un muro, y un tile que bloquea bloquea un suelo. **Atravesar** la sigue ignorando. El juego y el Simulador de juego coinciden, y sigue funcionando tras un soft reset. Actualiza la integración (**Ayuda → Comprobar integración del juego…**) para recibir la corrección en el juego.
- 🗺️ **El árbol de mapas conserva su orden en RPG Maker XP** — abrir el proyecto en RPG Maker XP después de reordenar o anidar mapas en Maker Studio ya no desordena su árbol de mapas.
- ⏱️ **Se acabaron los avisos falsos de "no responde"** — dejar Maker Studio en segundo plano o suspender el ordenador ya no muestra el aviso "Maker Studio no responde" ni genera un informe de fallo. Un bloqueo real se sigue detectando 30 segundos después de volver, y el aviso tiene ahora los botones **Esperar** y **Cerrar Maker Studio** en lugar de Sí/No.
- 🛒 **Los enlaces de licencia abren la nueva tienda** — los botones de la prueba gratuita y de compra de Supporter abren ahora store.toskan.es (mismos productos y precios).

## v1.9.0

Maker Studio incorpora un servidor MCP, una prueba gratuita de 7 días y la licencia de pago Supporter, paquetes reutilizables de tilesets, archivos de proyecto y recuperación tras fallos.

### Novedades

- ⭐ **Prueba gratuita y licencia Supporter** — inicia la prueba gratuita de 7 días o activa una licencia Supporter de pago. Ambas incluyen un servidor MCP local, un icono de ventana personalizado, la barra de título con el tema, la pantalla de inicio personalizada y accesos directos a proyectos favoritos. Supporter añade su título e insignias, la insignia de actividad y el rol del servidor de Discord, y puede dar acceso anticipado a algunas funciones nuevas.
- 🤖 **MCP sigue tu proyecto activo** — configura Codex o Claude Code una sola vez en el ámbito de usuario, o usa JSON con otro cliente local stdio. El modo activo necesita un proyecto abierto, sigue la ventana de Maker Studio enfocada e incluye cambios de mapa sin guardar. El modo fijo `--project <game-dir>` sigue disponible para fijar un proyecto y editar sus archivos con Maker Studio cerrado.
- 📁 **Archivos de proyecto** — crea o abre archivos `.mkst`; los archivos `.makerstudio` anteriores siguen funcionando.
- 🎨 **Paquetes reutilizables de tilesets** — exporta tilesets seleccionados y sus gráficos vinculados a un ZIP e impórtalos en otro proyecto, con opciones para resolver conflictos y validación del archivo.
- 🧯 **Informes de fallos, registros y recuperación de mapas** — consulta los detalles de errores del editor, guarda un registro de sesión y restaura los mapas con autoguardado tras un cierre inesperado.

### Correcciones
- 🧱 **Mapas y vistas previas de eventos más fiables** — se mejora la estabilidad del renderizado y la vista previa de comandos de evento, y las integraciones esperan a que el juego termine de inicializarse antes de preparar mapas.
- 🔗 **Los enlaces externos se abren en el navegador predeterminado en Windows** — la autorización y otras URL se abren en el navegador que uses habitualmente.
- 📜 **Los scripts largos de Condiciones y efectos se ven completos** — una condición de Script en **Condiciones y efectos** muestra ahora el script entero en una línea de la lista de comandos del evento, aprovechando el ancho disponible en lugar de cortarse a los 30 caracteres.

## v1.8.2

Una versión de corrección: los tiles de otros tilesets y los autotiles con nombre siguen visibles al reabrir un proyecto, los tiles con propiedades incompletas se guardan bien y cambiar de proyecto ya no mezcla los gráficos de los tilesets.

### Correcciones
- 👻 **Los tiles ya no desaparecen al reabrir un proyecto** — los tiles pintados desde otro tileset y los autotiles con nombre (y, antes de la 1.8.1, los tiles pegados) podían volverse invisibles en el editor tras cerrar y reabrir un proyecto. Siempre se guardaban bien y se veían en RPG Maker y en el juego; ahora también se ven en el editor.
- 🎨 **Los tiles con propiedades incompletas se guardan bien** — los tiles con propiedades definidas solo en parte (por ejemplo, por un mod) ya no se guardan totalmente transparentes ni en escala de grises.
- 🔀 **Cambiar de proyecto muestra los gráficos de tileset correctos** — al abrir otro proyecto ya no aparecen los gráficos de tileset del proyecto anterior cuando ambos tienen tilesets con el mismo nombre.

## v1.8.1

Una versión de corrección: los suelos pintados sobre muros vuelven a ser transitables, los tiles pegados conservan su gráfico y desaparece un cuelgue del juego con los autotiles extra.

### Correcciones
- 🚶 **Los suelos sobre muros vuelven a ser transitables** — un tile con prioridad 0 pintado sobre uno bloqueado vuelve a decidir la casilla, como en RPG Maker, así que un suelo puesto sobre un muro se puede pisar. Los tiles por encima (prioridad 1 o superior, ★) siguen dejando que se aplique el bloqueo de debajo. Esto sustituye la regla de la 1.8.0, en la que un bloqueo en cualquier capa mantenía la casilla bloqueada; el overlay de colisión, el Simulador de juego y el juego coinciden.
- 📋 **Los tiles pegados conservan su gráfico** — los tiles pegados en un mapa ya no se vuelven invisibles manteniendo su colisión, y los que ya estaban afectados vuelven a verse al abrir el mapa.
- 💥 **Corregido un cuelgue del juego con autotiles extra** — un mapa con autotiles extra podía colgar el juego al dibujarse (`undefined method '[]' for nil`). Actualiza la integración (**Ayuda → Comprobar integración del juego…**) para recibir la corrección.

## v1.8.0

Los proyectos estrenan control de versiones integrado: haz commit de los cambios, recorre el historial de commits y compara archivos, imágenes y mapas sin salir del editor. Esta versión también mantiene cada tile ligado al tileset del que viene, pregunta antes de descartar cambios en un comando, dibuja la niebla por debajo de los efectos de pantalla en el juego y corrige dos cuelgues del juego.

### Novedades
- 🌿 **Integración con Git** — el nuevo botón **Git** de la barra de menús hace commit de los archivos del proyecto que elijas, descarta los cambios de un archivo sin reiniciar el editor, y hace pull, push o cambia de rama con el Git instalado en tu ordenador. Un proyecto que aún no es un repositorio se puede inicializar desde la misma ventana.
- 🕰️ **Historial de commits con vistas previas completas** — **Historial de commits** dibuja tus ramas como un grafo (hasta los 1.000 commits más recientes) y lista los **Archivos modificados** de cada commit. Compara un archivo con su versión anterior en **Lado a lado** o **Unificado**, con resaltado de sintaxis para Ruby, JSON, Markdown y más; los scripts, los registros de la base de datos y los mapas tienen comparaciones estructuradas (los mapas, también una visual lado a lado), las imágenes se abren en un visor con zoom y el audio se reproduce ahí mismo. Los archivos muy grandes esperan a **Cargar de todos modos** para no ralentizar el editor.
- 📍 **Las rutas de movimiento saben dónde empiezan** — el editor de rutas calcula la casilla de inicio a partir de los comandos anteriores de la misma página (cambios de posición, intercambios, rutas previas) y la marca como estimada cuando una rama o una variable la hacen incierta. **Fijar inicio** sigue teniendo prioridad.
- 🏷️ **Los eventos pegados reciben nombres con sentido** — un nombre predeterminado sigue a la ID nueva (`EV001` pegado como evento 4 pasa a `EV004`), y un nombre personalizado recibe el siguiente número libre (`Guard` → `Guard 1` → `Guard 2`). El primer pegado tras cortar conserva el nombre original.

### Correcciones
- 🧱 **Los tiles conservan las propiedades de su tileset** — los tiles y autotiles pintados, cogidos o pegados desde otro tileset mantienen su propio paso, prioridad y terrain tag en el editor, en el Simulador de juego y en el juego, y Relleno y Varita ya no los confunden con un tile del mismo número de otro tileset.
- 🎭 **Eventos y niebla se dibujan en el orden correcto** — los gráficos de evento solapados se dibujan de atrás hacia delante según su profundidad (incluidos los gráficos altos) en el lienzo, en las imágenes exportadas y en el simulador. En el juego, la niebla queda ahora por debajo del clima, las imágenes y los overlays de pantalla, y sigue el tono y el destello de pantalla.
- 💥 **Corregidos dos cuelgues del juego** — elegir la última opción de un Mostrar opciones anidado colgaba el juego (`undefined method 'indent' for nil`); al guardar el evento se añaden ahora los cierres de rama que el juego necesita. Entrar en un mapa con un evento que usa un tile del tileset como gráfico ya no falla con "Operation not supported for mega surfaces". Actualiza la integración (**Ayuda → Comprobar integración del juego…**) para recibir las correcciones del juego.
- ↩️ **Deshacer tras guardar se mantiene** — deshacer la creación, el borrado o la edición de un evento después de guardar se escribe en el siguiente guardado, así los eventos borrados ya no vuelven y los deshechos ya no se quedan.
- 🎬 **Valores por defecto correctos en los comandos** — un **Desplazar mapa** nuevo empieza en Abajo, distancia 0, velocidad 4, y **Cambiar gráfico** en una ruta de movimiento guarda el frame resaltado sin otro clic (los comandos antiguos con Mantener se abren como Abajo).
- ⌨️ **Los atajos se quedan dentro de los diálogos** — mientras hay un diálogo abierto, el editor de detrás ya no reacciona a sus atajos; los controles propios del diálogo siguen funcionando.
- 📜 **Scripts.rxdata se abre aunque tus scripts estén extraídos** — seleccionarlo en la ventana de Scripts muestra ahora su cargador en vez de no hacer nada.
- 🔄 **Las actualizaciones aparecen al arrancar** — la app busca una versión nueva al iniciarse y la muestra antes de preguntar por la integración del proyecto.

### Cambios
- 🛡️ **Pregunta antes de descartar cambios en un comando** — cerrar un formulario de comando modificado con Escape, un clic fuera, el botón de cierre o Cancelar pregunta si quieres **Aplicar y cerrar**, **Descartar** o seguir editando. Los formularios sin cambios se cierran directamente.
- 🚧 **La colisión combina todas las capas** — una dirección bloqueada en cualquier capa nativa o extra sigue bloqueada aunque encima haya un tile con prioridad 0. El overlay de colisión, el Simulador de juego y el juego aplican la misma regla.

## v1.7.1

Esta actualización respeta el orden de los clics al añadir acciones a Move Route y facilita la gestión de los avisos de tilesets grandes.

### Cambios
- ⚠️ **Gestiona los avisos de tilesets grandes** — abre el tileset desde el aviso, silencia los siguientes y vuelve a activarlos desde **Ayuda → Volver a mostrar los avisos de la aplicación → Reactivar avisos de tilesets grandes**.

### Correcciones
- 🔀 **Respeta el orden de los clics al añadir acciones a Move Route** — tras insertar una acción, la selección avanza al hueco siguiente para que la próxima quede después.

## v1.7.0

La edición de mapas recibe una puesta al día importante: organiza árboles enteros de mapas, edita varias capas a la vez, incorpora nuevas herramientas de selección y exporta imágenes con fecha y hora. También mejora la recuperación del renderizado, la carga de mapas guardados y las actualizaciones de la app.

### Novedades
- 🗺️ **Gestiona árboles de mapas en bloque** — selecciona, mueve y borra varios mapas a la vez; reordena las pestañas y conserva su disposición entre sesiones.
- 🪄 **Pinta y selecciona más rápido** — usa la Varita y el Borrador mágico, edita varias capas a la vez y copia o pega una capa seleccionada.
- 🖼️ **Exporta mapas con más control** — elige si aparecen los eventos invisibles y obtén PNG con fecha y hora.
- ⚙️ **Cambia más ajustes del mapa desde eventos** — edita todas las propiedades de capa y crea capas durante el juego.

### Correcciones
- 🎨 **Recupera el lienzo tras interrupciones del renderizado** y vuelve a cargar correctamente los mapas guardados al continuar un proyecto.
- 🔄 **Mejora las actualizaciones** en Windows y Linux, y corrige las opciones de transparencia de eventos.
- 👆 **Selecciona todo el texto con cuatro clics** en el editor.

## v1.6.1

Una versión del editor de eventos: el editor de Move Route se reconstruye alrededor de un panel de secuencia y acciones agrupadas, los objetivos de evento se eligen de una lista de eventos de verdad, y los selectores recuerdan dónde estabas.

### Novedades
- 🧭 **Un nuevo editor de Move Route** — la ruta vive en un panel **Secuencia** a la izquierda con el recuento de pasos en vivo, y las acciones quedan a la derecha agrupadas en **Movimiento**, **Orientación**, **Tiempos de ruta**, **Comportamiento**, **Apariencia y fotogramas** y **Otras acciones**. Arrastra el divisor (o enfócalo y pulsa **← / →**) para redimensionar la lista de secuencia; en ventanas pequeñas los grupos se pliegan a una columna. Las acciones de movimiento tienen su propio portapapeles — **Ctrl+C / Ctrl+X / Ctrl+V** nunca pisan los comandos de evento copiados — y los pasos nuevos o pegados caen encima de la selección, siempre dentro de la ruta.
- 🎯 **Los objetivos de evento salen de un selector de eventos** — **Set Move Route** y **Control Variables → Character** abren el diálogo selector de eventos en vez de un campo de id: **Player**, **This Event** y todos los eventos del mapa actual, con id rellenado y nombre (`003: Guard`).
- ⌨️ **Los selectores recuerdan y navegan** — los selectores de switch y variable preseleccionan la entrada que usaste o renombraste por última vez en el proyecto, **↑ / ↓** recorre la lista filtrada, y en el selector de gráficos **↑ / ↓** selecciona y previsualiza el gráfico anterior o siguiente tras hacer clic en la lista de carpetas o favoritos. Los selectores con búsqueda se abren con el foco donde esperas, y **Play SE** arranca directamente desde el selector de audio.
- 🔲 **Seleccionar el comando de apertura de un bloque resalta el bloque entero**, filas anidadas incluidas, así lo que ves seleccionado es exactamente lo que borrar, copiar, arrastrar y reordenar van a tocar.

### Correcciones
- 🔀 **Corregida la inserción de un Show Choices antes de otro** — el comando nuevo recibe ahora su propio bloque When / End, el bloque existente y lo que hubiera entre medias quedan intactos, y cancelar borra solo el bloque provisional.
- 🔢 **Corregido que Control Variables → Character arrastrara el valor de la fuente anterior como id de evento** — al cambiar a Character se restauran ahora **Player** y **Map X**.
- 📝 **Corregidas las vistas previas de comandos multilínea al editar** — las filas de continuación se mantienen intactas, la vista previa conserva el prefijo y la sangría de cada línea, y las etiquetas largas se desplazan al pasar el ratón sin volver a renderizar la lista con cada tecla.
- ⌨️ **Corregidos los atajos de la lista de comandos y de la ruta de movimiento que dejaban de responder** tras usar la barra de herramientas o hacer clic en un hueco vacío — siguen activos por todo el editor, cediendo igualmente ante campos de texto y diálogos.

## v1.6.0

Cada comando de evento se describe ahora en la lista, con su propio color — incluidos los comandos de batalla. La ventana de Scripts edita cualquier fuente de scripts que tenga el proyecto, los registros enteros se copian y pegan por todo el editor, y los preajustes aprenden multiselección y una importación que pregunta antes de sobrescribir.

### Novedades
- 🎨 **Un color por comando** — cada comando de evento pinta ahora su fila con su propio color, y las filas de continuación (líneas de texto, else de ramas, pasos de ruta) siguen al comando al que pertenecen. Ajustes → Apariencia estrena un grupo **Comandos individuales** con una fila por comando, y un botón **Paleta RPG Maker XP** que rellena el conjunto entero de golpe, claro y oscuro.
- ⚔️ **Los comandos de batalla se suman al editor** — **If Win / If Escape / If Lose / Battle End / Shop Goods** eran desconocidos para el editor: formularios en JSON crudo, sin color y sin estructura de bloque. Ahora son comandos de verdad, **Battle Processing** construye y sincroniza su esqueleto de ramas igual que Show Choices, las tiendas guardadas con el formato antiguo se adoptan al abrir, y el Simulador de juego se salta el bloque de batalla entero en vez de ejecutar seguidos los cuerpos de victoria, huida y derrota.
- 📝 **Cada fila de comando se describe a sí misma** — el texto tras el nombre de un comando está escrito ya para todos los códigos, no solo para unos pocos: opciones por nombre ("Scroll Map: Down, 3 tiles, speed 4"), objetos, héroes y habilidades por nombre, y las filas de imagen posteriores dicen su archivo.
- 📜 **La ventana de Scripts edita cualquier fuente de scripts** — la lista estaba atada a Scripts.rxdata; ahora edita la fuente que tenga el proyecto: Scripts.rxdata, Data/Scripts si el proyecto extrajo sus scripts, y cada carpeta de Plugins/. Las carpetas se muestran como árbol real, y los archivos se gestionan ahí mismo: nuevo archivo o carpeta, renombrar, borrar (con multiselección), arrastrar a una carpeta para mover. La barra lateral se redimensiona, pliegues y ancho se recuerdan, y la ventana vuelve donde la dejaste. Los fragmentos se insertan ahora en el cursor.
- 🗂️ **Copiar, cortar, pegar y duplicar registros enteros** — toda lista que guarda un registro comparte ahora un portapapeles: una página de evento, un tileset, una animación, un evento común, el nombre de un switch o variable, una capa entera del mapa — copia de un sitio, pega en otro, o en otra ventana de Maker Studio con el portapapeles entre proyectos activado. **Ctrl+J** duplica lo que esté seleccionado, y cada lista mantiene su propia historia de Ctrl+Z.
- 🧩 **Los preajustes maduran** — selecciona varios preajustes o carpetas con Ctrl/Shift y muévelos, expórtalos o bórralos de una acción; el panel de detalle edita el código de un fragmento en el sitio; un fragmento nuevo puede salir de la selección del editor; y la importación pregunta antes de sobrescribir — una lista de conflictos muestra lo tuyo contra lo importado, con las diferencias, y tú marcas qué reemplazar.
- 👆 **Doble clic en la fila vacía del final de la lista de comandos** para añadir un comando — igual que el doble clic en el hueco de abajo.
- 🧩 **Para quien hace mods**: Mod API **1.0.2** — los colores de los comandos de evento son públicos: el tema de un mod puede recolorear un solo comando sin abandonar su categoría, y `commandSchemas()` informa de la categoría de color de cada comando y del código que lo pinta.

### Correcciones
- 🌉 **Las sombras ya no se dibujan sobre un puente activo** — al cruzar un puente el motor fuerza sus tiles a z=0, lo que hundía los tiles de origen de la sombra por debajo de la propia sombra.
- 💥 **La vista previa del Destello de pantalla muestra el color configurado** — el recuadro salía blanco eligieras lo que eligieras; ahora mezcla el color según la fuerza.
- ⏱️ **Corregido que Control Timer durara un segundo por minuto** — el editor guardaba fotogramas donde RPG Maker XP guarda segundos, así que un temporizador de un minuto duraba un segundo en el juego.
- 🔢 **Corregidas las filas de Change HP / SP / EXP / Level**, que leían todas las opciones posteriores al héroe desplazadas en uno — un parámetro que faltaba recorría el resto.
- 🔥 **Corregido un cuelgue del juego (NoMethodError) en proyectos de La Base de Sky y Pokémon Essentials** cuando un seguidor pisaba un tile que ninguna capa decidía — el plugin pedía al motor una API que RPG Maker XP no tiene.
- 💧 **Corregido el cuentagotas / ALT+clic sin desplazamiento de la paleta** después de un clic en la propia paleta.
- 🧱 **Corregido que pintar un autotile nativo sobre uno extra resucitara el nombre antiguo** — la celda conservaba el nombre del autotile desplazado y dibujaba el gráfico viejo con el patrón nuevo.
- 🖼️ **Corregidas las vistas previas de autotiles en el editor de tilesets**, que mostraban el último fotograma de animación en vez del primero.
- 🗑️ **Corregido que los mapas borrados dejaran sus cachés de render**, así el siguiente mapa que tomaba el ID libre se renderizaba con el tileset del mapa borrado hasta re-elegirlo. **Escape en la capa de eventos** suelta ahora también la selección de tiles.
- 💾 **Corregido el guardado de un tileset tras pintar más allá del final de una tabla corta de terrain tags / prioridades / pasajes** — el guardado fallaba con error.
- 🗺️ **Corregido el selector de mapa de Transfer Player atascándose en tiles de relleno.**
- ↩️ **El deshacer se pone serio** — cancelar un evento recién creado lo borra de nuevo en vez de dejar uno vacío en el mapa; crear uno es un solo Ctrl+Z; duplicar o pegar una capa es un deshacer, no dos; y reordenar capas, que nunca se pudo deshacer, ahora sí.

### Cambios
- ✂️ **Las filas de Show / Move Picture se recortan a nombre + opacidad** — origen, xy, zoom y mezcla casi siempre son los de por defecto y enterraban los dos datos que merece la pena ver; Move Picture añade la duración de la transición.

## v1.5.0

Las rutas de movimiento ahora se dibujan sobre el mapa, en vez de montarse a base de pulsar **Move Up** doce veces. El editor instala el plugin del juego él solo, los mapas enteros viajan de un proyecto a otro con Ctrl+C / Ctrl+V, cualquier mapa puede cambiar de ID sin romper los transfers que apuntan a él, y el cuadro de Show Text por fin te dice qué hacen todos esos códigos `\c[…]`.

### Novedades
- 🚶 **Dibujar ruta… — el editor visual de rutas de movimiento** — un botón **Dibujar ruta…** junto a Test Move Route abre el mapa y te deja trazar la ruta encima en vez de apilar Move Up doce veces. Extiende el camino con las flechas, gira en el sitio con Ctrl+flechas, deshaz con Retroceso, borra varios pasos de golpe, y **Aplicar como ruta de movimiento** la escribe de vuelta. Si el comando ya tenía ruta, se abre mostrándola, así que la extiendes o la recortas en vez de empezar de cero — y una ruta que va detrás de un **Wait for Move's Completion** empieza donde acabó la anterior. Todas las teclas del editor son reasignables.
- 🧩 **El editor instala el plugin del juego por ti** — cuando un proyecto no tiene integración, el diálogo ofrece un desplegable **Integración** con todos los motores soportados: elige el tuyo, pulsa **Instalar**, y descarga el zip correcto y monta `Plugins/MakerStudio/` él solo. Las dos integraciones que se pegan a mano (Essentials v17.1 y BES v5) convierten el botón en **Descargar** y luego **Abrir carpeta**, porque son un único script que pegas tú en el Editor de scripts.
- 🔤 **Códigos de texto, dentro del cuadro de Show Text** — un botón **Códigos de texto** abre una referencia de todos los códigos de mensaje que entiende tu juego, agrupados en Sustitución, Estilo y Flujo; haz clic en uno y aparece donde tenías el cursor. Al escribir `\` esa misma lista se filtra en un autocompletado que eliges con las flechas. Los proyectos de La Base de Sky reciben además los códigos extra de esa base, incluidos los de **NameBox**, que se copian al portapapeles para un comando Script.
- 📋 **Copia un mapa entero a otro proyecto** — **Ctrl+C** en la lista de mapas copia el mapa con todas sus capas, eventos y versiones, y **Ctrl+V** lo pega en el árbol, igual que en RPG Maker XP. Activa **Portapapeles entre proyectos** en el menú Edit para que funcione entre dos ventanas de Maker Studio. **Supr** también borra el mapa seleccionado desde el teclado.
- 🗂️ **Pestañas de mapa reordenables, y una sesión que vuelve entera** — arrastra las pestañas al orden que quieras, y al reabrir el proyecto vuelve el conjunto completo de pestañas en ese orden, con el mapa que estabas editando como activo, en vez del primero de la lista.
- 🔢 **Cambiar el ID de un mapa** — **Cambiar ID…** en el árbol de mapas mueve un mapa a cualquier número libre y reescribe **todos los comandos Transfer Player del proyecto** que apuntaban a él, sigue la posición inicial del jugador y renombra sus sombras generadas; el aviso te dice cuántos comandos se han actualizado. Los mapas nuevos además reaprovechan los IDs libres que dejaron los borrados en vez de coger siempre el siguiente número.
- ⚔️ **El battleback es del mapa, no del tileset** — un mapa en el que nunca hayas puesto uno sigue mostrando el del tileset, así que un proyecto recién abierto se ve como en RPG Maker XP; en cuanto eliges uno, ese mapa se queda con el suyo y los demás mapas del mismo tileset no se tocan. Cada versión de mapa tiene la suya.
- 🏷️ **Nombres del juego en Ajustes** — cambia el nombre de la carpeta donde el juego guarda las partidas (el título de `Game.ini`) y el título de la ventana del juego (`mkxp.json`) sin salir del editor ni tocar nada más de esos archivos.
- 🖼️ **Tileset actual en el selector de gráficos** — la lista de gráficos de un evento empieza por una fila **Tileset actual**, así coges tiles del propio tileset del mapa sin tener que buscarlo.
- 👀 **Las filas de comando cuentan más sin abrirlas** — los resúmenes llevan valores de verdad en vez de ids sueltos, las filas de Transfer Player dicen a dónde van (`007: Ciudad Plateada (12,8)`), las filas largas se desplazan al pasar el ratón en vez de quedarse cortadas, y las líneas de Text, Comment y Script se muestran sin las comillas que las envolvían.
- 🎚️ **Todos los sliders aceptan un valor escrito** — haz doble clic en el número de un slider y escribe el valor exacto que quieres, en cualquier parte del editor.
- 🔄 **Las dos comprobaciones de actualización muestran dos versiones** — la que tienes y la más nueva disponible, tanto para el editor como para el plugin del juego.
- 🖌️ **Los trazos de pincel pueden empezar fuera del mapa** — empieza un trazo por encima o a la izquierda del borde y se pinta la parte que cae dentro, en vez de no pasar nada.
- 🧩 **Para quien hace mods**: Mod API **1.0.1** — los mods pueden reestilizar cualquier parte de la interfaz del editor (`ui.decorate`), añadir contenido propio en zonas con nombre, enseñar al **Simulador de juego** a ejecutar comandos y condiciones Script, preguntar si el proyecto es de LBDS, y saber dónde se colocó su comando de evento. Los mods que necesitan un editor más nuevo que el tuyo se frenan con una etiqueta **Necesita un editor más nuevo** en vez de fallar a medias.

### Correcciones
- 🧱 **Corregido que un autotile cogido con el cuentagotas se convirtiera en otro tile** en un mapa con otro tileset — ahora la elección viaja por nombre, no por posición.
- 🖌️ **Corregidos los autotiles extra que no se unían durante el trazo** — un trazo dibujado con uno de los autotiles del propio juego ahora se conecta mientras dibujas, en vez de quedarse con la primera forma.
- 👻 **Corregida la vista previa de pintado de un autotile cogido con el cuentagotas**, que mostraba la pieza equivocada.
- 🎨 **Corregida la paleta mostrando el tileset de otro mapa** cuando varios mapas volvían a la vez al reabrir un proyecto.
- 🏃 **Corregido que la frecuencia de los eventos tuviera cinco niveles en vez de seis** — el desplegable de la página, Change Freq y el simulador se quedaban en *Higher* y bajaban en silencio los eventos puestos en *Highest*.

### Cambios
- ⬆️ **Insert y Pegar ahora caen encima de la fila seleccionada**, como hermanos, en vez de dentro del bloque que estuviera seleccionado. Para meter un comando dentro de un bloque, insértalo sobre una fila que ya esté dentro.
- ▶️ **Run ya no guarda tus mapas por ti** — si hay algo sin guardar pregunta antes, y si no hay nada pendiente lanza directamente.
- 🧩 **Comprobar integración del juego tiene su propio icono** en el menú Help.

## v1.4.0

Las páginas de evento dejan de ser una camisa de fuerza: las condiciones pueden ser un árbol de Y y O, un switch puede exigirse en OFF, y un evento puede bloquear el tile en el que está. Un gráfico puede ser un trozo de una imagen — elige tiles directamente de un tileset y dáselos a un evento. El editor de tilesets te deja escribir tus propios terrain tags, y los battlebacks por fin funcionan en Pokémon Essentials, bases incluidas.

### Novedades
- 🌳 **Condiciones avanzadas en las páginas de evento** — un *árbol* de condiciones en vez de las cuatro de siempre: tantos switches, variables y self switches como quieras, mezclando **Y / O**, anidados en grupos y cada uno negable. "Jefe derrotado **o** switch de trucos activo", "hablado con cualquiera de cinco NPC", "rival derrotado **y** no (medalla 3 **o** modo debug)". Necesita el plugin de MakerStudio en el juego; el simulador integrado siempre lo respeta.
- 🔀 **Las condiciones de switch pueden pedir OFF** — Switch 1, Switch 2 y Self Switch tienen ahora un desplegable ON / OFF, así que una página puede activarse justo cuando un switch se apaga.
- 🧱 **Bloquear** — una nueva opción de página que hace el evento infranqueable permita lo que permita el tile de debajo. Pensada para eventos dibujados con un tile de suelo transitable, que antes se atravesaban sin más.
- 🔻 **Siempre debajo** — el reflejo de Siempre encima: el evento se dibuja por debajo de todos los personajes, para calcomanías de suelo, alfombras, charcos y sombras hechas con eventos.
- 🖼️ **Usa parte de una imagen como gráfico** — elige un rectángulo, o haz clic y arrastra sobre **los tiles de un tileset**, y ese trozo pasa a ser el gráfico del evento (también sirve para imágenes y rutas de movimiento). Todo lo demás trata el trozo como si fuera la imagen entera, así que la rejilla de la hoja y los fotogramas de animación siguen funcionando.
- 🏷️ **Terrain tags y prioridades propios en el editor de tilesets** — ponle nombre a tus terrain tags en vez de apañarte con 0–7, y extrae los que tu juego ya define desde sus propios datos.
- 🖌️ **Sellos de varios tiles** — rellena un área con un patrón repetido, arrastra para sellar en continuo y convierte cualquier selección del mapa en un pincel.
- 🗺️ **Nuevo mapa, donde querías** — el diálogo de nuevo mapa te deja elegir el mapa padre, y el árbol de mapas tiene **Nuevo mapa aquí**.
- ↩️ **Añadir y borrar capas extendidas se puede deshacer.**
- 👁️ **La vista de celdas de evento se queda como la dejaste** entre sesiones, y un doble clic confirma tu elección en el selector de gráficos.
- 🐧 **Linux también tiene el aviso de juego en ejecución** — lanzar una segunda copia del juego pregunta antes, como en Windows.
- 🧩 **Para quien hace mods**: los paneles flotantes pueden fijar su propio tamaño, los mods pueden leer los eventos y reaccionar a ellos, los avisos pueden llevar hasta dos botones de acción, y un mod puede abrir el diálogo de atajos de teclado desplazado hasta una acción concreta.

### Correcciones
- ⚔️ **Corregido que el battleback se ignorara en Pokémon Essentials y La Base de Sky** — esos juegos leen el fondo de batalla desde los metadatos del mapa y nunca miraban el campo que escribía el editor. Ahora se aplica en todas las bases soportadas (Essentials 17.1, 19.1, 20.1, 21.1, LBDS y BES), y cada una guarda esos metadatos en un sitio distinto.
- 🪨 **Corregido que las bases no siguieran al battleback** — elegir `cave1` cambiaba el fondo pero dejaba a los combatientes sobre hierba, porque Essentials nombra las bases según el entorno. Ahora manda tu battleback, y el entorno solo lo afina (`cave1_water_base0` sobre agua, `cave1_ice_base0` sobre hielo).
- 💥 **Corregido que el plugin no cargara en Essentials 17.1 y BES** — una línea usaba sintaxis de Ruby que esos motores son demasiado antiguos para interpretar, y eso tumbaba el plugin entero al arrancar.
- 💾 **Corregido un cierre inesperado al cargar partida en Essentials 17.1 y BES** — la versión de un solo archivo del plugin se había quedado atrás y aún llamaba a un método que esos motores no tienen.
- 🔄 **Corregido que reordenar las capas extendidas no se viera en el juego en marcha.**
- 🧭 **Corregido que el selector de ubicación se abriera en blanco**, y su desplazamiento ahora es suave y con rejilla de tiles.
- 🖼️ **Corregido que los panoramas y battlebacks no se recargaran en caliente** en el juego que ya tuvieras abierto.
- 👀 **Los indicadores de evento se ven más claros** en el mapa.
- 🌍 **Corregidos textos sin traducir** en la exportación, las versiones de mapa, el menú contextual de tiles y las etiquetas ON/OFF.

### Cambios
- 📄 **El archivo de ajustes del editor por proyecto pasa a llamarse `ms-editor-config.json`.** Los proyectos existentes no se ven afectados — se vuelve a crear en el siguiente guardado.
- 📐 **El panel izquierdo del editor de eventos se puede redimensionar**, y la ventana se abre con un tamaño más sensato.
- 🔍 **La sección de información del tile se ha movido al final de la barra lateral del editor de tilesets.**

## v1.3.0

Ahora la interfaz es tuya: elige un tema, recolorea lo que quieras y conserva tu sitio entre sesiones. Los gráficos que repintes en otro programa se recargan en el editor **y** en el juego que ya tengas abierto. El editor de tilesets se ha mudado a la base de datos y va mucho más rápido con hojas grandes.

### Novedades
- 🎨 **Deja el editor como te guste** — la nueva pestaña **Appearance** en **Help → Settings…** te deja elegir tema, cambiar entre claro y oscuro, y recolorear todo lo que dibuja el editor: fondos, texto, acentos, la lista de comandos de evento, los colores de sintaxis de Ruby. Cada color se guarda **por tema y por modo claro/oscuro**, así tu paleta oscura y la clara no se pisan, y los cambios sobre el tema de un mod se conservan para la próxima vez que lo actives. Los colores se aplican según los eliges y se guardan al pulsar Save.
- 🖌️ **Temas desde mods** — un mod puede traer un tema completo, incluido un fondo pintado detrás del mapa. Un tema puede ofrecer versión clara y oscura y seguir el conmutador de modo oscuro, o fijar el editor al modo para el que fue diseñado. Elígelo en **View → Theme** o en la nueva pestaña Appearance.
- ♻️ **Los gráficos se recargan en el juego en marcha** — repinta un tileset, un autotile o una hoja de personaje en otro programa y se actualiza en el editor y en la partida de prueba que ya tengas abierta, sin reiniciar ninguno de los dos. También se vigilan las hojas guardadas en subcarpetas. Puedes desactivarlo por proyecto, o para una sesión desde el menú de depuración del juego.
- 🧱 **El editor de tilesets vive en la base de datos** — ahora es la pestaña **Tilesets**: la lista, el nombre, el gráfico y la rejilla de propiedades en una sola pantalla. Cada nivel de prioridad tiene **su propio color**, así una hoja que mezcla varios se lee de un vistazo, y **Aplicar** guarda sin cerrar mientras que **Guardar** guarda y cierra. Si haces clic derecho en un tile de la paleta y eliges **Edit Properties…**, se abre desplazado justo hasta ese tile.
- 🎵 **Explorador de audio** — un selector de audio de solo escucha en **Tools** y en la barra de herramientas, con un deslizador de tono que remuestrea igual que el juego.
- ⚙️ **Ajustes del editor** — una nueva ventana **Help → Settings…**: elige el tamaño con el que se abre el editor (por defecto, recordar el último, maximizada, pantalla completa o un tamaño exacto) y en qué pantalla se abre, elegida por nombre para que sobreviva a desconectar un monitor. En Windows también puedes elegir **en qué pantalla se abre el juego**; por defecto sigue a la pantalla en la que estés trabajando.
- 🪟 **Los diálogos se pueden redimensionar** — arrastra cualquier borde o esquina de un diálogo para cambiar su tamaño, y cuando hay diálogos apilados, Escape cierra solo el de arriba.
- 🚶 **Autonomous Movement → Custom** ahora edita la ruta propia de la página del evento en vez de una en blanco, y **Wait for Move's Completion** puede esperar a un personaje concreto en vez de a todos los del mapa.
- 👁️ **Alt+clic en el ojo de una capa** para ver solo esa capa; otro Alt+clic devuelve exactamente lo que estaba visible antes.
- 🗂️ **El editor recuerda dónde estabas** — al reabrir un proyecto se recupera el último mapa que editabas y las carpetas del árbol que tenías plegadas.
- 📂 **File → Abrir carpeta del juego** y **Abrir carpeta de partidas guardadas** abren esas carpetas en tu gestor de archivos.
- 🖊️ **Resaltado de sintaxis en las cajas de script de los eventos**, y una biblioteca de **fragmentos** para el código que reescribes siempre.
- 🌍 **Set Move Route está totalmente traducido** — las opciones de ruta, las 45 acciones de movimiento y la sección Frame.
- ⌨️ **Atajos numéricos en el editor de tilesets** — en modo Prioridad y Terrain Tag, del 1 al 9 y el 0 eligen el valor a pintar. Reasignables.
- 🔍 **Un Marketplace pensado para muchos mods** — etiquetas en un desplegable con búsqueda, filtros Todos/Instalados/Actualizaciones, contador de resultados y vista de tarjetas o de lista.
- 🎯 **Sellos de varios tiles** — Ctrl+clic añade un tile al sello y Mayús+clic lo quita, tanto en la paleta como en el mapa.
- 🎮 **El Max FPS del simulador** es configurable, así que puede coincidir con la tasa de fotogramas de tu juego.
- 🔁 **Cerrar y volver a abrir** — cuando el juego ya está en marcha, Run puede cerrarlo y arrancar uno nuevo.

### Correcciones
- 🍎 **Corregido que el botón Saves no hiciera nada en macOS** — apuntaba a una carpeta en la que el juego nunca escribe, y fallaba en silencio. Ahora abre la carpeta de guardados dentro del prefijo de Wine en el que realmente se ejecutó el juego.
- 🎨 **Corregido que partes de la interfaz ignoraran el tema** — unos 130 sitios estaban clavados a un color fijo y nunca seguían el tema que hubieras elegido.
- ⌨️ **Corregidos los campos numéricos que no se podían borrar** — seleccionar el número y pulsar Retroceso lo devolvía al mínimo al instante. Ahora puedes dejar el campo vacío; se rellena con el mínimo al salir de él.
- 🧊 **Corregido que el editor se congelara al abrir un tileset muy grande** — una hoja de 500 filas ya no se dibuja entera de golpe.
- ⏱️ **Corregido que el simulador ejecutara cada Wait 1,65× más rápido**, y que una ruta de movimiento reemitida mientras seguía en marcha se saltara sus Wait.
- 🧍 **Corregido el parpadeo de los eventos altos** sobre tiles con prioridad 1.
- ↩️ **Corregido que deshacer una redimensión de mapa dejara los eventos movidos** en el archivo guardado.
- ⌨️ **Corregido que los atajos de teclado se dispararan mientras escribías** en el editor de eventos.
- 🖍️ **Corregida la selección de texto ilegible** en el tema oscuro del editor de scripts.

### Cambios
- 🖱️ **Los eventos se crean con doble clic** por defecto, como en RPG Maker — un solo clic selecciona el tile. Puedes volver atrás en **View → Crear eventos con doble clic**.
- 🎚️ **Las barras de desplazamiento son más gruesas y fáciles de agarrar**, y las casillas, radios y deslizadores siguen el tema en vez del azul del sistema.
- 🗑️ **Borrar una capa pregunta antes.**
- ⚠️ **Se ha quitado "No volver a avisar" del aviso de juego en ejecución** — lanzar una segunda copia del juego, o cerrar la que está abierta, merece confirmarse siempre.
- 🐧 **Clear Proton Preference solo aparece cuando hay una elección que olvidar.**

## v1.2.1

Corrección urgente de la v1.2.0: la integración impedía que el juego arrancase.

### Correcciones
- 🚑 **Corregido que el juego no arrancaba tras instalar la integración v1.2.0** — fallaba al iniciar con un error de plugin sobre una clave de registro no válida (`Clave de registro de plugin no válida 'msintegration'` / `Invalid plugin registry key 'msintegration'`). La línea que usa el editor para reconocer qué integración tienes queda ahora oculta al motor, así que se sigue identificando igual que antes sin que el motor llegue a verla. Afectaba a todas las integraciones que se instalan como carpeta, en todos los motores; si instalaste la v1.2.0, actualiza a la v1.2.1.

## v1.2.0

Una actualización grande del editor de eventos y del plugin del lado del juego: selector de comandos rediseñado, un editor que mantiene tu integración al día por su cuenta, una biblioteca de fragmentos de código reutilizables, música por defecto por mapa, y colores de tiles en el juego que por fin coinciden con lo que ves en el editor.

### Novedades
- 🎛️ **Selector de comandos rediseñado** — los comandos se reparten ahora en nueve pestañas con nombre (Mensajes, Lógica, Grupo y objetos, Movimiento, Pantalla e imágenes, Audio, Héroes, Combate, Sistema) en lugar de tres páginas numeradas, cada una con una descripción de una línea de lo que incluye. La lista mantiene una altura fija, así que el diálogo ya no crece y encoge al cambiar de pestaña, y el selector se vuelve a abrir en la última pestaña que usaste. Si tienes suficientes pestañas como para que no quepan, la barra se desplaza con la rueda del ratón y aparecen botones de flecha en los extremos. Los **Favoritos** ahora se pueden reordenar: abre la pestaña de favoritos, haz clic en el lápiz y arrástralos al orden que quieras.
- 🔌 **El editor mantiene tu integración al día** — al abrir un proyecto, Maker Studio comprueba el plugin instalado en tu juego. Si es más antiguo que el editor, se ofrece a descargar e instalar el correcto por ti (**Actualizar ahora**), a llevarte a la página de descargas, o a recordártelo más tarde. Deduce solo qué integración usa tu proyecto, no toca los mods ni la configuración del proyecto, y en las versiones que se pegan en el Editor de Scripts (BES v5, v17.1) reemplaza únicamente su script. Puedes lanzar la comprobación cuando quieras desde **Ayuda → Comprobar integración del juego…**.
- ✂️ **Fragmentos de código** — cada campo de script del editor de eventos tiene ahora un botón **Fragmentos…**: guarda ese código que reescribes una y otra vez y colócalo con un clic. Una biblioteca compartida para todo el proyecto, con renombrar, sobrescribir, borrar e importar/exportar a un archivo.
- 🎵 **Música por defecto en cada mapa** — un nuevo diálogo **Audio del mapa** te deja fijar el **Cambio automático de BGM** y **BGS** de un mapa, para que al entrar suene la música que elegiste sin necesidad de un evento que lo haga.
- 🧩 **Un motor más compatible** — Pokémon Essentials v17.1 (vanilla) ya tiene su propia integración para instalar.
- ⌨️ **Detalles de la lista de comandos** — los comandos multilínea ahora indentan sus líneas de continuación para alinearlas bajo el nombre del comando, como en el editor clásico; **Ctrl+A** selecciona todos los comandos de la página; y cancelar una inserción te devuelve al selector en la pestaña que estabas mirando.
- 🐧 **Mejoras en Linux** — los archivos de proyecto `.makerstudio` ya muestran el icono de Maker Studio en el explorador de archivos, y el icono de la app se ve correctamente en el dock de KDE Wayland.

### Correcciones
- 🎨 **Los colores de los tiles en el juego ya coinciden con el editor** — los tiles con cambio de hue o saturación se veían mucho más vivos en el juego que en el editor. El plugin reproduce ahora exactamente el cálculo de color del editor, incluidos los tiles que combinan hue con saturación o iluminación.
- 🖌️ **Los autotiles ya aceptan color e iluminación en el juego** — el hue, la saturación y la iluminación aplicados a un autotile se veían en el editor pero el juego los ignoraba; ahora también se dibujan en el juego, sin romper la animación y sin afectar a otros tiles que usen el mismo autotile.
- 🧱 **Corregidos los tiles que parpadeaban en el juego al caminar** — un tile colocado en dos capas extendidas podía mostrar una capa u otra según dónde estuvieras, así que partes del mapa aparecían y desaparecían al moverte.
- 💾 Corregido que Ctrl+S no guardaba con la ventana de Scripts abierta.

### Cambios
- 🔄 **Los autotiles nunca se rotan ni se voltean** — un autotile elige su patrón según los tiles de alrededor, así que uno rotado o reflejado dejaba de encajar con el borde para el que se eligió (y podía verse recto en el editor pero rotado en el juego). Los controles de transformación aparecen ahora atenuados mientras hay un autotile seleccionado, y rotar una estampa que contenga autotiles los deja intactos. Las rotaciones guardadas en autotiles por versiones anteriores se ignoran en todas partes.

## v1.1.1

Actualización pequeña: una forma más rápida de abrir proyectos, más correcciones de rendimiento en el editor y las previsualizaciones dentro del juego.

### Novedades
- 📂 **Abrir un proyecto con doble clic** — crea un archivo `.makerstudio` para tu proyecto (**Archivo → Crear archivo de proyecto…**) y haz doble clic sobre él en tu explorador de archivos para abrir Maker Studio directamente en ese proyecto, igual que el archivo de proyecto de RPG Maker XP. (En el AppImage de Linux, regístralo una vez con **Ayuda → Instalar asociación de archivo en Linux…**.)

### Correcciones
- ⚡ **Rendimiento del editor** — el lienzo del mapa ya no va lento al pintar muchos tiles, tiles con propiedades de color o rotación, o autotiles, ni al trabajar en mapas muy grandes.
- 🗺️ **Previsualizaciones de mapa más rápidas en el juego** — las pantallas de depuración "saltar a mapa" y el editor de conexiones de mapa ya no se congelan en mapas con muchos tiles con efectos.

## v1.1.0

Actualización centrada en estabilidad: se corrigen varios errores del editor y del juego, y se amplía el soporte de motores.

### Novedades
- 🍷 **Jugar/probar en macOS** — el botón "Run Game" del editor ahora lanza el juego a través de Wine en macOS (necesita Wine, o Game Porting Toolkit/Whisky en Apple Silicon).
- 🧩 **Dos motores más soportados** — Pokémon Essentials vanilla v19.1 y v20.1 ya tienen su propia Integration para instalar.

### Correcciones
- 🐢 **Corrección de rendimiento importante** — los mapas con muchos autotiles o contenido de capas extendidas llegaban a ir a un puñado de FPS dentro del juego; ahora van a velocidad completa sin importar el tamaño del mapa.
- 🧱 Se corrigen varios errores de colisión en el juego: a veces se podía atravesar tiles que deberían bloquear el paso, y las hitboxes de objetos podían quedar desplazadas un tile.
- 🎨 Se corrige que las propiedades de paso/prioridad/terreno de los autotiles a veces se guardaran con valores incorrectos en el tileset equivocado, lo que podía hacer que un gráfico de autotile compartido (arena, agua...) se comportara de forma distinta según el mapa.
- 🖼️ Se corrige un cuelgue al colocar tiles de otro tileset sobre tilesets muy altos.
- 🌑 Se corrige que las sombras a veces se dibujaran delante o detrás del tile equivocado.
- 👣 Se corrige que las huellas (La Base de Sky 1.2.1) no aparecieran sobre arena pintada con autotiles o capas extendidas de Maker Studio.
- 🔍 Se corrige que el buscador de mapas no encontrara mapas anidados varias carpetas dentro.
- 🖌️ Se corrige que las previsualizaciones de autotiles a veces quedaran en blanco al cambiar de proyecto.
- 📐 Se corrige que redimensionar un mapa no guardara la nueva posición de los eventos en el juego.
- 💡 Se corrige que los efectos de iluminación/color se vieran distintos en el Simulador respecto al juego real.
- 🧩 Se corrige que los mods no pudieran leer ni editar la lista de comandos de un evento.

### Cambios
- 📝 El editor de eventos ahora muestra cada línea de un comando de Mostrar Texto, Comentario o Script multilínea como su propia fila, igual que el editor clásico — pero seleccionando, moviendo y borrando como un único comando.
- 🪟 La ventana del editor de eventos ya no cambia de tamaño al cambiar de página.

## v1.0.0

Primera versión pública. Consulta las [notas de la release en GitHub](https://github.com/Toskan4134/maker-studio/releases/tag/v1.0.0) para más detalles.
