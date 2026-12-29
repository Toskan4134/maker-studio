# Guía de herramientas

## Herramientas disponibles

| Herramienta | Tecla | Descripción |
|------|-----|-------------|
| Brush | B | Pinta tiles. Una vista previa translúcida del/los tile(s) que vas a colocar sigue al cursor. Admite estampas multi-tile y tamaño de pincel ajustable. Shift+pintar coloca tiles sin cambiar los autotiles vecinos. Ctrl+arrastrar bloquea el pintado a un solo eje. |
| Eraser | E | Borra tiles dejándolos vacíos. Tiene su propio tamaño de borrador ajustable. Ctrl+arrastrar bloquea el borrado a un solo eje. |
| Fill | F | Rellena por inundación un área contigua con el tile seleccionado — o con el patrón multi-tile seleccionado, repetido por toda el área. En un autotile solo se rellena la forma de borde o esquina en la que haces clic; Ctrl+clic rellena el autotile entero. |
| Wand | Shift+S | Selecciona los tiles coincidentes en la capa activa. Ctrl/Meta añade las coincidencias a la selección actual — Ctrl+clic en un autotile ya seleccionado añade todas sus formas, bordes y esquinas incluidos; Shift las elimina; sin modificador, la reemplaza. Con Continuo, selecciona solo la región conectada; desactívalo para seleccionar todas las coincidencias de esa capa. |
| Borrador mágico | Shift+E | Borra los tiles que coinciden con el situado bajo el cursor en todas las capas de tiles seleccionadas. En un autotile solo se borra la forma de borde o esquina en la que haces clic; Ctrl+clic borra el autotile entero. Con Continuo, limita cada capa a la región conectada; desactívalo para borrar todas las coincidencias de cada capa. |
| Rectangle | R | Haz clic y arrastra para rellenar un área rectangular. Se muestra una vista previa del patrón de tiles mientras arrastras. Desactiva **Relleno** en la barra para dibujar solo un contorno de 1 tile. Mantén Shift mientras arrastras para un cuadrado. |
| Elipse | O | Haz clic y arrastra para pintar una elipse dentro del recuadro arrastrado. Funciona como Rectangle, incluida la opción **Relleno**. Mantén Shift mientras arrastras para un círculo. |
| Línea | L | Haz clic y arrastra para pintar una línea recta de 1 tile de grosor, también en diagonal. El tamaño de pincel no se aplica. |
| Eyedropper | I | Toma un tile y sus propiedades desde el lienzo. |
| Select | S | Haz clic y arrastra para seleccionar un área. Arrastra la selección para mover tiles. Ctrl+arrastrar para añadir tiles, Shift+arrastrar para quitar tiles de la selección. |
| Pan | Espacio (mantener) | Desplaza el viewport. |

Wand y Borrador mágico usan la misma opción **Continuo** que Fill. La comparación usa el ID del tile y el nombre del autotile. Wand crea la selección en la capa activa, y esa selección limita el pintado en todas las capas de tiles seleccionadas. Brush, Eraser, Fill, Rectangle, Elipse, Línea y Borrador mágico actúan sobre las capas de tiles seleccionadas como una sola acción, así que un único Deshacer las restaura todas. Rectangle, Elipse y Línea comparten un botón en la barra; un patrón multi-tile se repite desde la esquina superior izquierda de la forma. La barra solo muestra las opciones de la herramienta activa.

> **Cambiar de capa quita la selección** siempre que entras o sales de la capa de eventos: la selección de tiles se descarta al pasar a Eventos, y los eventos seleccionados se descartan al volver a una capa normal.

> **En la capa de eventos**, solo se aplican **Brush**, **Eraser**, **Select** y **Pan** — Fill, Rectangle, Elipse, Línea y Eyedropper están desactivados, y el tamaño de pincel no tiene efecto. Select hace selección de caja de eventos para mover/borrar en grupo. Consulta [Editor de eventos](events-editor.md#herramientas-en-la-capa-de-eventos).

> **Vistas previas de autotiles:** cuando se selecciona un autotile, la vista previa del Brush y la del arrastre de Rectangle, Elipse y Línea lo muestran totalmente bordeado — esquinas, bordes e interior se dibujan tal como quedarán colocados, y la vista previa se conecta con los autotiles coincidentes que ya hay en el mapa. Una parte de detalle de autotile bloqueada se previsualiza como la parte exacta que elegiste. El resultado colocado coincide con la vista previa.

## Propiedades del pincel

Cuando una herramienta está activa puedes ajustar propiedades por tile antes de pintar. Se configuran en el panel Tile Properties:

- **Opacity**: 0–100 % (lo transparente que aparece el tile).
- **Rotation**: 0–360 grados.
- **Hue**: 0–360 (desplazamiento de color).
- **Saturation**: 0–100 %. Al 0 % el tile se ve en escala de grises. Al 100 % sus colores alcanzan la máxima saturación con la misma luminosidad. El valor inicial refleja la saturación del tile seleccionado. Los tiles y presets anteriores conservan su aspecto.
- **Lighting**: -255 a 255 (brillo).
- **Flip H / Flip V**: voltea el tile horizontal o verticalmente.

Cuando no hay un tile seleccionado en la paleta ni en el mapa, los controles de propiedades se deshabilitan y los valores numéricos muestran una raya (—).

Si un deslizador tiene un valor distinto del predeterminado, su etiqueta aparece en el color de acento; haz clic en ella para restablecer solo esa propiedad. El botón de flecha circular de la cabecera del panel las restablece todas, y **Apply to Selection** (junto a la vista previa) aplica los valores actuales a los tiles seleccionados.

La rotación y el volteo no se aplican a los autotiles: un autotile elige su patrón según los tiles de alrededor, así que uno rotado o reflejado ya no encajaría con el borde para el que se eligió. Mientras hay un autotile seleccionado, los cuatro controles de transformación aparecen atenuados ("Los autotiles no se pueden rotar ni voltear — su patrón depende de los tiles de alrededor"), y las opciones del menú Edit y las teclas Q / W no hacen nada.

### Propiedades de juego

Bajo los deslizadores, **Priority**, **Terrain** y **Passage** sustituyen lo que dice el Tileset Editor para los tiles que pintas, solo para esos tiles. Cada una empieza en **Auto**, que sigue al tileset, así que un cambio posterior en el Tileset Editor sigue llegando al tile.

- **Priority** y **Terrain**: elige un valor de las mismas listas que el Tileset Editor, incluidas las etiquetas de terreno y prioridades que añaden los mods o que has nombrado tú.
- **Passage**: las cuatro flechas y **Bush** / **Counter** alternan cada una **Auto → Activado → Desactivado** por separado. Una dirección activada bloquea el paso por ese lado (rojo); desactivada lo abre (verde). Marcar solo Bush deja las direcciones siguiendo al tileset. Las flechas se refieren al tile tal como se ve, después de rotarlo y voltearlo.

Haz clic en una etiqueta para devolver esa propiedad a Auto. Las sustituciones funcionan con **Apply to Selection**, los presets, el bloqueo y el cuentagotas, se ven al momento en la capa de colisión y en el simulador, y en el juego necesitan el plugin MakerStudio. El panel **Tile Info** muestra los valores que vas a pintar: su fila **Propiedades** indica **Por defecto** o **Personalizado**, y los valores, flechas y flags cambiados se ven en el color de acento.

### Bloqueo (Lock)

El botón de bloqueo en la cabecera del panel Tile Properties (un icono de candado abierto o cerrado) controla qué ocurre al elegir un tile distinto.

- **Desbloqueado** (por defecto): seleccionar otro tile restablece todas las propiedades del pincel a sus valores por defecto — empiezas cada tile desde cero.
- **Bloqueado**: las propiedades actuales del pincel se mantienen aplicadas a lo que elijas después, así puedes pintar muchos tiles distintos con el mismo efecto.

El estado de bloqueo se recuerda entre sesiones. El Eyedropper siempre aplica las propiedades del tile tomado, independientemente del estado de bloqueo — tomar con el cuentagotas se trata como "dame este tile exacto".

### Presets

Haz clic en **Presets** en la cabecera del panel Tile Properties para abrir el gestor de presets. Desde aquí puedes:

- **Guardar** los valores actuales como un preset nuevo con nombre — útil para combinaciones que reutilizas (p. ej. "Noche apagada", "Sepia").
- **Usar** un preset guardado en el pincel actual — el diálogo se cierra al usarlo (doble clic sobre un preset hace lo mismo).
- **Renombrar** un preset existente.
- **Sobrescribir** un preset con los valores actuales del pincel.
- **Eliminar** un preset.
- **Exportar** tus presets — elige una carpeta y cada preset se guarda como su propio archivo `ms_<name>_<index>_preset.json`. **Si tienes presets seleccionados solo se exportan esos**; sin nada seleccionado se exporta la biblioteca activa. El botón te dice cuál es el caso (`Exportar 3…` cuando hay tres seleccionados).
- **Importar** uno o varios archivos de preset a la vez — selecciona varios archivos en el selector y todos se fusionan. No se borra nada de lo que ya tienes. Los presets con un nombre nuevo se añaden directamente, y uno que llega idéntico al que ya tienes se deja como está sin preguntar. Si algún preset importado comparte nombre con uno tuyo pero tiene contenido *distinto*, se abre una lista con todos a la vez: agrupados por carpeta, todo marcado, con una casilla por preset y por carpeta. Desmarca los pocos que quieras mantener como están, haz clic en el nombre de un preset para comparar **El tuyo** con el **Importado** lado a lado (los fragmentos de script conservan los colores de sintaxis del editor de scripts), marca **Ver diferencias** para verlo en un solo panel donde las líneas que cambian van marcadas en su sitio (rojo lo que se va, verde lo que entra), con los colores de sintaxis del editor, y pulsa **Reemplazar N** — o **Mantener los míos** para no tocar nada. Los archivos que contienen otro tipo de preset (p. ej. presets de sombra) se omiten.

Un lienzo de vista previa muestra cómo quedaría el preset resaltado aplicado al tile seleccionado. Con un proyecto abierto, el gestor tiene pestañas Proyecto y Global; los presets del proyecto se guardan con ese juego y los globales se comparten entre proyectos. La búsqueda cubre ambas bibliotecas y cada pestaña muestra cuántos resultados tiene. Los presets, las carpetas y las importaciones nuevas se guardan en la pestaña activa. Copiar a… conserva el preset original y lo copia a la otra biblioteca. Los archivos de importación mantienen el formato JSON actual, la exportación funciona igual y ambas bibliotecas se recuerdan entre sesiones. Las preferencias de carpetas plegadas se guardan en este equipo.

**Seleccionar varios.** Haz clic en un preset para seleccionarlo, **Ctrl+clic** para añadir o quitar uno y **Mayús+clic** para coger todo lo que hay entre medias. Al hacer clic en el **nombre de una carpeta** se selecciona la carpeta y todo lo que contiene (la flecha de al lado la pliega). Con más de un elemento seleccionado, la parte derecha cambia a la lista de lo elegido más **Mover a**, **Exportar** y **Eliminar** — así archivas, compartes o borras un puñado de presets de una vez en lugar de uno a uno.

**Carpetas.** El botón **+** ofrece *Nuevo preset* y *Nueva carpeta*. Una carpeta puede estar vacía: se queda hasta que la borres. Los presets entran y salen de las carpetas **arrastrando** (si arrastras uno de los seleccionados se mueve toda la selección) o con **Mover a**: suelta uno sobre una carpeta (o sobre cualquier preset de dentro) para archivarlo ahí, y suéltalo en la zona suelta de debajo de las carpetas para sacarlo. Soltar un preset sobre otro además reordena. Haz clic derecho en una carpeta para renombrarla o borrarla; al borrarla te pregunta si los presets de dentro se van con ella o simplemente salen. Borrar una carpeta **seleccionada** desde el panel de selección se lleva siempre sus presets. Las carpetas plegadas **siguen plegadas**: la flecha de al lado del nombre se recuerda, así que las que cerraste vuelven cerradas la próxima vez que abras el diálogo (renombrar una carpeta la vuelve a abrir).

## Tamaño de pincel y borrador

Usa las teclas `[` y `]` para reducir o aumentar el tamaño del pincel mientras la herramienta Brush está activa, o el tamaño del borrador mientras la herramienta Eraser está activa. Alt + rueda también ajusta el tamaño de la herramienta activa.

## Pintar sin tocar los vecinos (Shift)

Mantén Shift mientras pintas con el Brush, o mientras haces clic con Eraser, Fill o Borrador mágico, y los autotiles de alrededor conservan su forma actual: solo las celdas que pintas eligen sus bordes. Sirve para colocar una esquina o un borde junto a un autotile existente sin que se reconecte.

## Pintado bloqueado por eje (Ctrl+Arrastrar)

Con la herramienta Brush o Eraser activa, mantén Ctrl y arrastra. El primer tile que muevas fuera de la posición del clic elige el eje (horizontal o vertical, según en cuál te hayas movido más), y todo el pintado posterior se ajusta a ese único eje. Soltar Ctrl a mitad de trazo desbloquea y reanuda el pintado libre.

## Custom Shape Brush

Un Custom Shape Brush te deja construir un pincel reutilizable a partir de una forma, un grupo ponderado de tiles y un conjunto de propiedades de pintado. Funciona con las herramientas Brush, Eraser, Fill, Rectangle, Elipse y Línea.

### Abrir el editor

Abre el Brush Editor desde cualquiera de estos:

- El **popover del Brush al pasar el ratón** en la barra de herramientas (pasa sobre el botón de Brush).
- **Tools → Brush Editor** en la barra de menús.

El popover del Brush tambén tiene un **conmutador rápido**: un desplegable que lista presets guardados de las bibliotecas Proyecto y Globales, además de Default (square) y Custom (unsaved). Elige uno para activarlo al instante sin abrir el editor.

Una vez que has usado un pincel personalizado, un indicador compacto en la barra muestra su **nombre** (su nombre de preset, o "Custom") y funciona como **interruptor on/off** entre ese pincel y el pincel cuadrado por defecto. Haz clic en el conmutador (o pulsa **A**) para alternar entre ellos — el indicador permanece visible, atenuado, mientras está apagado para que puedas volver. Haz clic en la **✕** para limpiar el pincel por completo y olvidarlo (el indicador desaparece, dejándote con el pincel cuadrado por defecto).

### Construir un pincel

[![Editor de pinceles con la forma personalizada seleccionada y una cruz dibujada en la cuadrícula.](../../docs-site/public/guide-media/brush-es.webp)](../../docs-site/public/guide-media/brush-es.webp)

El editor tiene tres secciones:

- **Shape** — elige **Square**, **Circle**, **Diamond**, **Plus** o **Custom**. El deslizador de tamaño define la huella, limitada por el **Min size** / **Max size** que configures debajo. No hay límite superior fijo de tamaño — pon Max tan grande como quieras. **Custom** te da en su lugar una cuadrícula: define su ancho y alto, luego haz clic en las celdas para activarlas o desactivarlas y dibujar la forma que quieras. Redimensionar la cuadrícula conserva las celdas ya dibujadas.
- **Tiles** — construye un grupo ponderado de tiles del que el pincel toma.
  - **Add fixed tile** añade el tile actualmente seleccionado en la paleta.
  - **Add Current Tile** añade una entrada especial que siempre usa el tile que esté seleccionado en el momento de pintar (puedes tener como máximo una de estas).
  - También puedes añadir **grupos multi-tile** — una pequeña cuadrícula de tiles que siempre se pintan juntos, alineados a la cuadrícula del mapa. Los grupos se mantienen coherentes dentro de un trazo (sin tiles sueltos que los rompan a mitad de grupo), mientras que los tiles individuales se dispersan independientemente por celda.
  - Cada entrada tiene un **peso**; el porcentaje mostrado junto a ella es la probabilidad de que esa entrada se elija, normalizada frente a las demás. Quita una entrada con su **✕**.
  - Deja el grupo vacío para simplemente pintar el tile seleccionado actualmente.
- **Shared Properties** — las propiedades visuales horneadas en los tiles pintados: **Hue**, **Saturation**, **Lighting**, **Opacity** y un grupo **Transform** (rotar 90° en cualquier sentido, voltear horizontal/vertical — se ignora en autotiles). Se aplican a todo el pincel. Para dar a un tile concreto del grupo sus propios valores, selecciónalo y edítalo — entonces lleva una sustitución. Haz clic en **Clear (follow shared)** en un tile para descartar su sustitución y volver a usar el conjunto compartido. (La prioridad, el terrain tag y el paso no se configuran aquí — los tiles pintados los heredan del tileset.)

Una **vista previa en vivo** en el editor muestra la forma del pincel rellena con una muestra representativa de su grupo de tiles y propiedades, para que veas el resultado antes de pintar.

Haz clic en **Apply** para guardar el pincel, o **Close** para descartar tus cambios.

### Tamaño, borrador y otras herramientas

- **Brush size**: arrastra el deslizador de tamaño en el popover del Brush, o usa `[` / `]`, o **Alt + rueda**. El tamaño se limita al rango Min/Max del pincel. Un aviso "Brush N×N" parpadea en el lienzo al redimensionar.
- **Eraser**: mientras hay un pincel personalizado activo, el Eraser usa la misma **forma** pero mantiene su **propio tamaño** (separado del tamaño del pincel, también limitado al Min/Max del pincel). Redimensiónalo de la misma forma — `[` / `]` o Alt+rueda mientras la herramienta Eraser está activa. Parpadea un aviso "Eraser N×N". El grupo de tiles se ignora — borrar siempre deja vacío. (Las formas de máscara personalizada no tienen tamaño escalar, así que redimensionar no hace nada para ellas.)
- **Fill**: el relleno por inundación coincide con la región pulsada (mismo tile / autotile) pero escribe tiles del grupo ponderado del pincel en cada celda rellenada.
- **Rectangle / Elipse / Línea**: cada celda de la forma arrastrada toma un tile del grupo ponderado del pincel. Una vista previa con semilla fantasmea los tiles del grupo por la forma mientras arrastras.

### Guardar y compartir

Haz clic en **Presets** en el editor para guardar el pincel actual como un preset con nombre, aplicar uno guardado, o **Export** / **Import** pinceles como archivos para compartirlos o moverlos entre proyectos. El rango de tamaño del pincel viaja con él, así que un pincel importado conserva su propio Min/Max. (Funciona igual que los presets de Tile Properties — consulta [Presets](#presets) arriba.)

## Estampas multi-tile

Para pintar más de un tile a la vez, haz clic y arrastra en la Paleta de tiles para seleccionar un grupo rectangular de tiles. Pulsa Q o W para rotar la estampa en sentido antihorario u horario — una estampa que contenga algún autotile se queda como está, ya que los autotiles no se pueden rotar. Arrastrar cerca del borde superior o inferior de la paleta autodesplaza para seleccionar tiles fuera del área visible.

La estampa entera sigue al cursor, tal como la muestra la vista previa. **Un clic la coloca de una sola vez** — una casa, un árbol o una puerta. **Manteniendo el botón y arrastrando el patrón se sigue pintando conforme mueves el ratón**: el patrón continúa repitiéndose desde donde hiciste el primer clic, así que moverte un tile a la derecha añade una columna más en vez de saltar el ancho entero de la estampa. Un suelo, una valla o un camino a rayas se rellenan de forma continua. Mantener Shift conserva la forma de los autotiles vecinos, igual que con el Brush; para colocar una estampa a lo largo de una línea recta, usa la herramienta Línea.

**Fill** también usa el patrón: rellena un área con una selección multi-tile y el patrón se repite por toda ella, anclado en el tile donde hiciste clic. Los huecos de la estampa se dejan intactos.

Una estampa no tiene que ser rectangular: **Ctrl+clic** en un tile lo añade a la
estampa actual y **Shift+clic** lo saca, igual que al construir una selección en el
mapa. Los tiles que dejes fuera quedan como huecos — al pintar se saltan en vez de
escribir nada ahí, así que puedes estampar una L, un anillo o detalles sueltos en una
sola pasada. La paleta perfila cada tile elegido por separado cuando la estampa tiene
huecos.

El botón de la lupa en la cabecera de la **Paleta de tiles** desplaza la paleta hasta
tu tile seleccionado y lo centra — útil en tilesets altos después de coger un tile con
el cuentagotas.

## Cambiar de tileset en la paleta

El cuadro de búsqueda en la parte superior de la Paleta de tiles filtra todos los tilesets por nombre, archivo gráfico o id. Escribe para filtrar, usa las flechas y Enter (o haz clic) para elegir uno, y la paleta cambia para mostrar los tiles de ese tileset. Elegir un tileset cierra el desplegable y quita el foco del cuadro de búsqueda, así que la siguiente tecla va a tu mapa en lugar de al campo de búsqueda.

## Autotiles en la paleta

Debajo de la cuadrícula del tileset, la sección **Autotiles** lista cada autotile con nombre de tu carpeta `Graphics/Autotiles/`. Haz clic en la cabecera para expandirla o plegarla.

- **Búsqueda**: escribe en el cuadro de búsqueda encima de la cuadrícula de autotiles para filtrar la lista por nombre (sin distinguir mayúsculas, coincide con cualquier parte del nombre). Haz clic en el botón **×** para limpiar la búsqueda y mostrar todos los autotiles de nuevo.
- **Nombres al pasar el ratón**: pasa sobre cualquier autotile de la cuadrícula y un pequeño tooltip muestra su nombre.
- **Seleccionar para pintar**: haz clic en un autotile para seleccionarlo para las herramientas Brush, Fill, Rectangle, Elipse y Línea.
- **Patrones de autotile** muestra los 48 patrones de un gráfico. Ábrelo desde **Vista → Paneles → Patrones de autotile**, o haz clic derecho en un gráfico de la paleta y elige **Abrir patrones de autotile**. En modo agrupado también puedes abrirlo con doble clic y elegir un patrón para pintar como pieza fija. El botón a la derecha de las pestañas alterna entre los 48 patrones y la imagen original; en la imagen original, un clic en un tile elige el patrón que muestra, y Ctrl+rueda o +/- hacen zoom (**Ajustar** restablece la vista). Las pestañas abiertas, su orden y la pestaña activa se recuerdan por proyecto. Cambia de gráfico con las pestañas y arrástralas para reordenarlas y arrastra la pestaña para acoplarla o sacarla a otra ventana.
- **Redimensionar la lista**: arrastra el borde inferior de la cuadrícula de autotiles para hacer la sección más alta o más baja. La altura que elijas se recuerda, como tu disposición de paneles.
- **Sigue tu selección**: la sección se abre sola cuando se selecciona un autotile — incluido al cogerlo del mapa con el Eyedropper o con ALT+clic — y se pliega de nuevo en cuanto seleccionas un tile normal.
- **Los autotiles cogidos viajan entre mapas**: el Eyedropper los identifica por gráfico y conserva el tileset de origen. Al pintar usa la ranura nativa de ese origen cuando existe; si no, mantiene el autotile con nombre, así que una ranura o nombre coincidente de otro tileset no cambia sus gráficos ni sus propiedades.
- **Los tiles conservan su origen:** las selecciones de autotiles con nombre y los tiles cogidos de otro tileset conservan su identidad. Los tiles con el mismo id o nombre de autotile pero de tilesets distintos no se consideran iguales en Rellenar, Varita o Borrar por coincidencia; copiar, pegar y mover selecciones conserva el origen y las propiedades.

Si tu filtro no coincide con nada, la sección muestra **"No autotiles match."**; si el proyecto no tiene autotiles en absoluto, muestra **"No autotiles found."**

## Actualización en vivo de gráficos de tileset

Si editas el archivo gráfico de un tileset en `Graphics/Tilesets/` mientras el proyecto está abierto — lo repintas en un editor externo, lo reemplazas o pones una versión nueva — la Paleta de tiles capta el cambio y se redibuja con la nueva imagen automáticamente, sin recargar. (Esto coincide con cómo se refrescan los gráficos de autotile en `Graphics/Autotiles/`.)

## Herramienta de selección

- **Clic y arrastrar**: selecciona un área rectangular.
- **Ctrl + clic/arrastrar**: añade tiles a la selección actual (unión).
- **Shift + clic/arrastrar**: quita tiles de la selección actual (diferencia).
- **Clic en un tile seleccionado + arrastrar**: mueve la selección a una nueva posición.
- **Ctrl+A**: selecciona todos los tiles de la capa actual.

Las selecciones pueden no ser rectangulares usando Ctrl/Shift. El overlay de resaltado hace visibles las celdas seleccionadas con un relleno dorado y bordes de celda.

### Convertir una selección en tu pincel

Cualquier cosa que ya esté en el mapa puede convertirse en tu pincel. Selecciónala con la herramienta
de selección y usa **clic derecho → Usar selección como pincel** (también **Edit → Usar selección como
pincel**, o **Ctrl+B**). Los tiles seleccionados pasan a ser la estampa actual y el pincel se activa,
así que puedes pintar copias de ese trozo donde quieras — sin buscar cada tile en la paleta.

- Las selecciones no rectangulares mantienen su forma: las celdas que dejaste fuera quedan como huecos que el pincel se salta.
- Los tiles de otro tileset siguen pintándose desde ese tileset.
- Los autotiles con nombre no se pueden llevar a una estampa, así que esas celdas salen como huecos. Los autotiles normales del tileset sí funcionan — se vuelven a bordear solos al pintarlos.
- La selección del mapa se suelta en cuanto se crea el pincel, así que puedes pintar directamente en vez de quedarte encerrado en la zona de la que copiaste.
- La Paleta de tiles no marca nada cuando el pincel viene del mapa — esos tiles están repartidos por el tileset y señalarlos ahí apuntaría a celdas que nunca elegiste.

Para volver a no tener nada seleccionado en la paleta, usa **Ctrl+Shift+D** (**Edit → Quitar selección
de tiles**). Eso quita la estampa y cualquier autotile seleccionado; no toca la selección del mapa, que
sigue siendo **Ctrl+D**.

### Pintar dentro de una selección

La selección ahora **se mantiene** al cambiar de herramienta y empezar a pintar, y actúa como plantilla:
Brush, Eraser, Fill, Rectangle, Elipse y Línea solo escriben dentro de las celdas seleccionadas, así que puedes pintar
sin cuidado sobre los bordes sin tocar nada de fuera. El Fill también se detiene en el borde de la
selección — rellena la parte de la región coincidente que cae dentro. Pulsa **Esc** (o Edit → Deselect)
cuando quieras volver a pintar fuera.

### Arrastrar fuera del mapa

Con Rectángulo, Elipse y Línea puedes empezar o terminar el arrastre en el área vacía junto al mapa. El arrastre completo define la forma y solo se pintan los tiles que quedan dentro del mapa. También puedes mantener Shift para trazar círculos y cuadrados. Con Select, el arrastre se ajusta al tile de borde más cercano y hacer clic fuera del mapa inicia una selección nueva. En las cuatro herramientas puedes terminar un arrastre activo soltando el botón del ratón fuera del lienzo. Pulsa Escape antes de soltar el botón para cancelar el arrastre y conservar la selección anterior.

## Deshacer / Rehacer con selecciones

Las selecciones comparten el historial de Deshacer / Rehacer del mapa. Hacer una selección con Select o Wand, ampliarla (Ctrl) o recortarla (Shift), Select All, Deselect y Esc cuentan cada uno como un paso: Ctrl+Z recupera la selección anterior y Ctrl+Y la vuelve a aplicar. Deselect sin nada seleccionado no añade ningún paso.

Cuando mueves una selección, el marco de selección sigue el movimiento al Deshacer / Rehacer — deshacer devuelve tanto los tiles como la selección a donde estaban antes del movimiento, y rehacer reaplica ambos.

## Copiar y pegar

- Ctrl+C copia las casillas seleccionadas de las capas de tiles seleccionadas en ese momento, incluidas las propiedades. Una copia de **una** capa se pega en la capa activa. Una copia de **varias** capas se pega entera, cada una en su capa, sea cual sea la activa: cada capa copiada va a la capa con el mismo índice y, si ese índice no existe en el mapa de destino, a una capa añadida con el mismo nombre. Si una capa copiada no tiene pareja en el mapa de destino, se crea como capa nueva con el mismo nombre, y un aviso lo indica antes de colocarla. Capa y tiles se deshacen juntos con un solo Ctrl+Z.
- El origen del tileset forma parte de los datos copiados, también en tiles nativos del mapa, así que al pegar en otro mapa no se reinterpreta un id coincidente con el tileset de destino.
- Ctrl+X corta las casillas seleccionadas de las capas de tiles seleccionadas. Supr borra esas casillas de las capas seleccionadas. Al mover una selección también se mueven sus contenidos en esas capas, incluidas las ocultas.
- Ctrl+V entra en vista previa de pegado. Mueve el cursor para posicionarlo y haz clic para confirmar. Las casillas vacías de la copia dejan intacto el destino. Activa **Edit → Advanced Clipboard → Empty Cells Erase on Paste** para que lo borren (la opción se recuerda y la vista previa marca esas casillas en rojo). Las zonas sin seleccionar de una selección irregular siempre quedan intactas.
- Ctrl+Shift+C / Ctrl+Shift+X (**Copy / Cut Visible Layers**) copian o cortan la selección de todas las capas de tiles **visibles**, respetando la forma de la selección.
- Cortar, Copiar, Pegar y el submenú **Advanced Clipboard** están en el menú **Edit** y en el menú de clic derecho del mapa.
- Ctrl+Shift+V (**Paste into Selected Layers**) te deja elegir los destinos. Las capas copiadas llenan la pila **de abajo arriba**: la capa copiada más baja va a la capa seleccionada más baja, y así sucesivamente. Si hay menos capas seleccionadas que copiadas, el resto sigue por las capas justo de encima: copia las capas 2 y 3, selecciona la 1, y caen en la 1 y la 2. Cuando la siguiente capa de encima es una que añadiste, Maker Studio pregunta si usarla o crear capas nuevas (**Recordar mi elección** guarda la respuesta; puedes cambiarla en **Edit → Advanced Clipboard → Extra Copied Layers** o activar o desactivar la pregunta en **Help → Application Warnings**). Si no quedan capas encima, se crean nuevas y se nombran por su posición en la pila: la 5.ª capa de tiles es **Layer 5**, y así sucesivamente.
- Duplicar copia todas las capas de tiles seleccionadas y abre la vista previa de pegado avanzado. Cada movimiento, corte, borrado o pegado multicapa se deshace en un solo paso.
- Pulsa Escape para cancelar la vista previa de pegado.
- **Entre dos proyectos abiertos:** activa **Edit → Advanced Clipboard → Cross-Project Clipboard** en ambas ventanas, y entonces una copia de tile (o de todas las capas) se puede pegar en la ventana de otro proyecto. Desactivado por defecto.

## Referencia rápida

- Alt + clic actúa como cuentagotas sin abandonar tu herramienta actual.
- Clic derecho abre un menú contextual.
- Ctrl + B convierte la selección actual del mapa en tu pincel.
- Q y W rotan el pincel o la estampa en sentido antihorario y horario.
- Ctrl + arrastrar con Brush o Eraser bloquea el pintado a un solo eje.

## Explorador de audio

**Herramientas → Explorador de audio…**, o el botón **Audio** de la barra de herramientas, abre las
carpetas de audio de tu proyecto para escucharlas, sin necesidad de ningún evento. Cambia entre BGM,
BGS, ME y SE, busca por nombre y reproduce / pausa / detén con volumen y pitch. El pitch resamplea
igual que el juego: subirlo suena más agudo *y* más rápido.

El botón de repetición, bajo los controles, alterna entre **Repetir una** (por defecto: la pista se
repite), **Repetir todas** (al terminar una pista suena la siguiente de la lista y, tras la última, la
primera) y **Sin repetición**. Activa **Seguir reproduciendo al cerrar** en la parte inferior del
explorador, o **Herramientas → Seguir reproduciendo el audio al cerrar**, para seguir escuchando mientras
trabajas. Al reabrir el explorador vuelves a la pista que está sonando, con su volumen y su pitch; pulsa
Detener ahí, o desactiva la opción, para pararla.

Las subcarpetas como `Audio/SE/Cries/` aparecen como carpetas que puedes desplegar, en el Explorador de
audio y en todos los selectores de audio (Play SE, Play BGM, Audio del mapa…), así que puedes elegir un
archivo anidado sin buscarlo en el disco.

Cuando el mismo nombre existe en más de un formato (`fog2.ogg` y `fog2.mp3`), cada archivo tiene su
propia fila con su extensión, para que elijas exactamente cuál suena.
