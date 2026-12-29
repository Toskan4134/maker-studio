# Guía de capas

## Capas de referencia

Si editas el archivo original, el lienzo y la vista previa se actualizan automáticamente. Si borras el original, el editor sigue usando la última copia guardada en el proyecto. Si ambas copias faltan, puedes reemplazar la imagen desde **Editar referencia**.

En **Editar referencia** puedes girar la imagen en pasos de 90°, introducir un ángulo exacto o voltearla en horizontal y vertical. Los cambios se previsualizan en el lienzo.

En el lienzo, arrastra el tirador circular para girar la imagen. Mantén **Ctrl** (**⌘** en macOS) para ajustar a múltiplos de 15°. El menú contextual permite voltear la imagen o girarla 90°.

Usa **+** en **Capas de referencia** para añadir un boceto PNG, JPEG o WebP al mapa actual. Puedes configurar la posición en píxeles del mapa, la escala y la opacidad en porcentajes y la posición de dibujo. Usa el menú contextual de la fila para reordenar la referencia entre las que comparten posición de dibujo.

Selecciona una referencia para moverla o arrastra un borde o una esquina para redimensionarla. Mantén **Mayús** al redimensionar para conservar sus proporciones, o **Ctrl** (**⌘** en macOS) al mover para ajustarla a los bordes y ejes centrales del mapa. Desplázala un píxel con las flechas o diez si mantienes **Mayús**. Usa **+** o **−** para cambiar la opacidad y **Supr** para eliminarla. Para volver a pintar, deselecciona la referencia o selecciona una capa de tiles en **Capas**.

Las referencias se guardan con el proyecto para cada mapa y solo aparecen en el editor. Si falta una imagen, abre su configuración y selecciona **Reemplazar imagen** para conservar sus ajustes.

## Capas nativas

El editor ofrece tres capas nativas totalmente compatibles con RPG Maker XP. Estas capas usan el tileset asignado al mapa y los IDs de tile estándar. Los tiles estándar de estas capas funcionan en RPG Maker XP. Los tiles de otros tilesets, los autotiles extra y los efectos por tile usan datos de Maker Studio y requieren una integración de juego.

## Capas de tiles extendidas

El panel deja de añadir capas de tiles cuando la lista del mapa llega a 99 entradas. Las capas nativas, Eventos y las filas de grupo cuentan para ese límite.

- **Tiles entre tilesets**: pinta tiles de cualquier tileset, no solo del predeterminado del mapa.
- **Autotiles extra**: usa autotiles con nombre más allá del límite de ocho ranuras de RMXP.
- **Efectos por tile**: define opacidad, rotación, hue, saturación, iluminación y volteo individuales para cada tile.
- **Paso, prioridad y terreno por tile**: sustituye las propiedades de juego tile a tile.

Los datos de capa extendida se incrustan dentro del archivo `.rxdata` del mapa. Son invisibles para RMXP en sí, pero el plugin de runtime del editor los lee y los renderiza en el juego.

## Panel de capas

El panel de capas lista cada capa — nativas, extendidas y de sombra por igual, más los grupos de capa de fog / panorama / personalizados descritos abajo.

Pulsa **Layer 2** para ocultar los árboles, las flores y las rocas. Pulsa otra vez para recuperarlos.

<div class="ms-layer-demo">
<details class="not-content">
<summary>Layer 2</summary>

[![El mismo mapa con la segunda capa oculta. Se siguen viendo el río, el camino y la hierba.](../../docs-site/public/guide-media/layer-hidden.webp)](../../docs-site/public/guide-media/layer-hidden.webp)

</details>
<div class="ms-layer-demo-visible">

[![Mapa con árboles, flores y rocas sobre el terreno de la capa inferior.](../../docs-site/public/guide-media/layer-visible.webp)](../../docs-site/public/guide-media/layer-visible.webp)

</div>
</div>

- **Insignia MS**: las filas de capa extendida, las filas de grupo de fog/panorama (y cualquier grupo añadido por mods) y la fila de grupo de sombras llevan una pequeña insignia **MS** — estas funciones requieren el plugin MakerStudio en el juego (consulta [Indicadores de funciones exclusivas de MS](interface-guide.md#indicadores-de-funciones-exclusivas-de-ms)). Las filas de capa nativa no llevan insignia porque funcionan en RMXP estándar. Oculta las insignias con **View → Show MS-Exclusive Indicators**.
- **Icono de ojo**: un clic oculta la capa **solo en Maker Studio**; en el juego se sigue viendo, así que puedes ocultar una niebla, un panorama o una sombra mientras trabajas sin desactivarla en el mapa real. **Ctrl+Clic** la oculta **también en el juego** (el ojo se vuelve rojo); un clic en un ojo rojo la vuelve a mostrar en todas partes. El menú contextual de la capa también tiene **Ocultar en el juego / Mostrar en el juego**. Las capas nativas 1–3 siempre se dibujan en el juego, así que su ojo solo afecta al editor. La ocultación solo-editor no se guarda: al reabrir el mapa esas capas vuelven a verse. **Alt+Clic** en un ojo deja *solo* esa capa: se oculta todo lo demás para que puedas verla aislada. Alt+Clic otra vez en el mismo ojo devuelve las demás exactamente como estaban, incluida cualquier capa que hubieras ocultado a propósito. (La fila de eventos tiene su propio conmutador de visibilidad y el solo no la toca.) En la fila de Eventos, **Ctrl+Clic** en el ojo oculta solo los eventos **con gráfico**; otro Ctrl+Clic oculta en su lugar solo los eventos **sin gráfico**, y así alternas entre los dos. El ojo se vuelve ámbar mientras un tipo está oculto; un clic normal oculta todos los eventos, y el siguiente los vuelve a mostrar todos.
- **Deslizador de opacidad**: ajusta la transparencia general de la capa. Arrastrar el deslizador ajusta solo la opacidad — ya no reordena la capa.
- **Seleccionar varias filas**: Ctrl/Meta+clic alterna una fila; Shift+clic selecciona el rango visible. Esta selección no cambia la capa activa. Puede incluir capas de tiles, Eventos, sombras y capas gráficas individuales; los títulos de grupo no se pueden seleccionar. Si las filas seleccionadas admiten la misma acción, puedes cambiar su visibilidad y opacidad a la vez, y reordenar en bloque las capas extendidas o de sombra.
- **Editar varias capas de tiles**: Brush, Eraser, Fill, Rectangle, Elipse, Línea y Borrador mágico actúan sobre todas las capas de tiles seleccionadas como una sola acción, con un único Deshacer. Si la selección incluye Eventos, sombras o capas gráficas, las herramientas de edición de tiles se desactivan. Limpiar, eliminar y reordenar solo están disponibles cuando todas las filas seleccionadas admiten esa operación.
- **Arrastrar una fila de capa**: arrastra una capa extendida por su nombre para reordenarla; si hay varias filas extendidas compatibles seleccionadas, se mueven juntas y conservan su orden. Las filas de sombra también se pueden reordenar en bloque. Las capas nativas y gráficas mantienen sus límites actuales de ordenación. (Arrastrar desde el icono de ojo, el deslizador de opacidad o el botón de borrar no hace nada, así que puedes usar esos controles libremente.)
- **Clic derecho**: renombra una capa, **Copiar capa**, **Cortar capa**, **Pegar capa**, **Duplicar capa**, **Limpiar capa**, o (solo en capas extendidas) **Eliminar capa**. Todas funcionan en *cualquier* capa, incluidas las nativas — copiar, cortar, pegar o duplicar siempre acaba en una capa extendida nueva cuando no hay otro sitio donde colocarla, ya que una capa nativa es una ranura fija. Haz clic en una fila de capa para dar el foco al panel; entonces **Ctrl+C** / **Ctrl+X** / **Ctrl+J** hacen lo mismo desde el teclado si no hay ninguna zona marcada en el mapa (con una zona marcada actúan sobre la zona), y **Ctrl+V** pega la capa cuando una copia de capa es lo último que copiaste. Una copia conserva el tileset propio de cada tile, el autotile extra y los ajustes por tile (opacidad, rotación, hue, paso, prioridad, terreno) — es una copia real de lo pintado, no solo de las formas de los tiles. Las copias se nombran a partir de la capa de origen: `"Ground"` → `"Ground copy"` → `"Ground copy 2"`, y así sucesivamente. **Pegar capa** siempre pregunta primero — elige **Reemplazar** para sobrescribir los tiles de la capa sobre la que hiciste clic derecho **Pegar como nueva capa** para añadir el portapapeles como una capa nueva en su lugar, o **Cancelar**. Cualquiera de las dos respuestas es un solo paso que deshacer con Ctrl+Z. **Limpiar capa** borra todos los tiles de la capa pero deja la capa en su sitio — la única acción destructiva disponible en una capa nativa — y pide confirmación antes (se deshace con Ctrl+Z como cualquier otro pintado). **Eliminar capa** quita la capa por completo y solo se ofrece en las capas que has añadido tú; las capas nativas no se pueden eliminar. Añadir una copia está sujeto al mismo límite de número de capas que añadir una capa normal — verás un mensaje de "Límite de capas alcanzado" si el mapa ya está al máximo.
- **Clic en una sub-fila de sombra**: selecciona esa sombra — su sub-fila se resalta, se dibuja un contorno cian en el lienzo y (en modo Dim) solo esa sombra recupera la opacidad completa mientras las demás siguen atenuadas. Pulsa `Ctrl+D` para deseleccionar.

## Grupos de capa de fog, panorama y personalizados

Además de las capas de tiles, el panel de capas alberga **grupos de capa de imagen** — gráficos a pantalla completa dibujados encima o debajo de tus tiles. Dos grupos siempre están presentes:

En modo nativo, usa las filas de niebla y panorama para editar la niebla o el panorama del tileset. El panorama tiene gráfico y tono. La niebla también admite opacidad, modo de mezcla, zoom y velocidad de desplazamiento en X e Y. Activa **Herramientas → Funciones de Maker Studio** para acceder a los controles de grupos siguientes.

- **Fog Layers** — dibujados *encima* de todos los tiles, como el fog de RPG Maker XP, pero puedes apilar tantos como quieras. Las imágenes vienen de `Graphics/Fogs/`. Las nuevas capas de fog empiezan al 20% de opacidad.
- **Panorama Layers** — dibujados *debajo* de todos los tiles, reemplazando el panorama único del tileset. Las imágenes vienen de `Graphics/Panoramas/`. Las nuevas capas de panorama empiezan a opacidad completa. Consulta [Gestión de mapas](map-management.md#capas-de-panorama-y-battleback) para saber cómo se captan automáticamente los panoramas de tileset existentes.

Ambos grupos funcionan igual:

- **+** en la fila del grupo añade una capa; cada capa tiene su propia sub-fila con botones de editar y borrar.
- El **icono de ojo del grupo** muestra/oculta todas las capas del grupo a la vez; la opacidad se configura por capa en el popup de edición.
- El **popup de edición** elige la imagen con el selector de imágenes estándar (vista previa en vivo, favoritos, Examinar) y ofrece por capa **hue**, **opacidad**, **modo de mezcla** (normal/add/subtract), **zoom**, velocidades **scroll X/Y**, **Follow camera** (fija la imagen a la pantalla) y — para capas ancladas al mundo — un deslizador **Parallax** (0–1): `1` se mueve con el mapa, `0.5` es la clásica media velocidad del panorama de RMXP, `0` queda fijo en pantalla.
- **Preajustes**, en la cabecera del popup, guarda la imagen y todos los ajustes anteriores (opacidad incluida) con un nombre, y aplica uno guardado con un clic. Cada grupo tiene su propia lista: preajustes de fog, de panorama y uno por grupo personalizado.
- Todo se renderiza en vivo en el lienzo del editor (desplazamiento incluido) y en el juego por el plugin MakerStudio, recortado por mapa para que los mapas conectados no se mezclen.
- Las imágenes **GIF y WebP animadas** se reproducen en bucle, en el editor y en el juego. En el juego hace falta un motor mkxp-z (Essentials v20+ y La Base de Sky); el RGSS clásico (BES, Essentials v17) no las reproduce. Las imágenes animadas ignoran el **hue**, porque el motor no puede recolorearlas. Todos los fotogramas se quedan en memoria, así que conviene que sean ligeras: una animación de más de unos 256 MB una vez decodificada (p. ej. 70 fotogramas a 1280×720) solo muestra su primer fotograma en el editor.

**Grupos de capa personalizados**: los mods pueden registrar grupos extra del mismo tipo, cada uno con su propia subcarpeta `Graphics/` y su propia prioridad de dibujo (debajo o encima de los tiles). Aparecen como filas de grupo adicionales en el panel de capas y se guardan dentro del archivo del mapa, así que siguen renderizándose en el juego incluso cuando el mod no está instalado.

Los grupos por encima de los tiles (fog y grupos personalizados con prioridad ≥ 0) se listan cerca de la parte superior del panel; los grupos por debajo (panorama y grupos personalizados de prioridad negativa) van al fondo, reflejando su orden de dibujo.

## Overlay de colisión

Pulsa C para alternar el overlay de colisión. Muestra las banderas de paso directamente en el lienzo como flechas direccionales e indicadores de bloqueado/abierto. La colisión se lee de arriba abajo: una dirección bloqueada en un tile sigue bloqueada, un tile transitable con prioridad 0 (como un suelo pintado sobre un muro) abre la casilla y oculta todo lo que hay debajo, y un tile transitable con prioridad 1 o superior (por encima) deja que la comprobación continúe con los tiles inferiores. El paso y el terreno se resuelven desde el tileset de origen de cada tile cuando está indicado; los marcadores de bush, counter y terreno siguen sus propias reglas de pila.

## Prioridad y orden de capas

Un tile con prioridad positiva se dibuja encima de cualquier tile de prioridad 0 en la misma casilla, aunque esté en una capa inferior. Esto se aplica a capas nativas y extendidas en el editor, las imágenes del mapa, el simulador y el juego. En el editor y las imágenes, la capa desempata entre tiles con la misma prioridad. En el simulador y el juego, la prioridad de cada tile también determina cómo se cruza con los personajes.
