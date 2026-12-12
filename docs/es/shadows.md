# Guía de sombras

## Resumen

El sistema de sombras genera sombras dinámicas a partir de los tiles seleccionados. Las sombras se calculan en tiempo de ejecución cuando el juego corre — no se guardan imágenes de sombra en los datos del mapa. Puedes crear varias sombras independientes por mapa, cada una con sus propios ajustes.

## Crear una sombra

1. Usa la herramienta Select para resaltar en el lienzo los tiles que deben proyectar sombra.
2. Abre los controles de la capa de sombra y elige "Generate Shadow".
3. Se crea una sombra a partir de las siluetas de los tiles seleccionados.

## Configuración de la sombra

Haz clic en la sub-fila de una sombra en el panel de capas para seleccionarla, luego abre el popup de configuración. Ajustes disponibles:

- **Name**: etiqueta personalizada para la sombra. Se muestra en el panel de capas. Déjalo vacío para mantener el predeterminado `Shadow N`. Al generar desde una selección desconectada, el nombre lleva el sufijo `(1)`, `(2)`, … por pieza.
- **Direction** (0–360°): ángulo de brújula hacia el que la sombra apunta lejos de la fuente. Arrastra libremente el tirador del círculo: su ángulo fija la dirección y su distancia al centro la altura (mantén Mayús para ajustar a 45°). El deslizador de debajo da un ángulo exacto. `180°` (sur, hacia abajo) es el valor por defecto.
- **Height** (0–2): longitud de la sombra como multiplicador de la altura del tile fuente. `0` deja la sombra plana, `1` iguala la altura de la fuente, `2` la duplica.
- **Tint**: color con el que se rellena la silueta. Negro por defecto. Usa un color más frío para sombras de atardecer, más cálido para puesta de sol, etc.
- **3D shadow**: cuando está marcado, se genera una segunda copia de la sombra anclada al borde superior del sprite (en vez de la base) y se fusiona en el mismo bitmap. Usa **2nd Offset X / Y** para posicionarla manualmente — no hay colocación automática porque el editor no puede saber, a partir de un sprite, dónde debería caer su proyección "superior". Ajusta el segundo offset para que las dos sombras formen la proyección que quieras.
- **Opacity** (0–100 %): lo oscura que aparece la sombra. El valor por defecto es 35 %.
- **Offset X / Y**: ajuste fino de posición en incrementos de 0,25 tiles después de aplicar la geometría de dirección + altura.

Las direcciones diagonales cizallan (sesgan) automáticamente la silueta para que la proyección se incline, no solo se traslade. El este/oeste puro (90°/270°) colapsa la caída a una línea fina — eso es lo esperado; usa la sombra 3D + el segundo offset para añadir una proyección superior que combine en una forma de sombra lateral más completa.

## Selecciones desconectadas

Si tu selección tiene varios grupos separados de tiles (con huecos entre ellos), el editor los divide automáticamente en capas de sombra separadas — una por grupo conectado. Cada sombra obtiene sus propios límites y entrada en el panel de capas.

## Sellos

Un **sello** es una pieza reutilizable (un árbol, una casa, una valla) formada por tiles en varias capas, con su propia sombra. Úsalo cuando una pieza ocupa varias capas o la colocas muchas veces.

1. En la paleta de tiles, abre la pestaña **Sellos** y pulsa **Nuevo sello** (el **+** junto al buscador). La paleta vuelve a **Tiles** y aparece una barra: selecciona el sello entero (un árbol, una casa… de cualquier tamaño) en la paleta, o en el mapa con las capas que usa seleccionadas en el panel de capas, y pulsa **Usar selección de la paleta** o **Usar selección del mapa**. También sirve un autotile elegido en la paleta (un arbusto, un seto…): pasa a ser un sello de un tile que, como con el pincel, se une al mismo autotile que tenga al lado al pintarlo.
2. El editor se abre con el sello a su tamaño real. Ponle nombre; **Re-seleccionar tiles** oculta el editor y selecciona los tiles del sello en la paleta, desplazándola hasta ellos, para que los ajustes y los vuelvas a tomar. La barra sobre el sello tiene deshacer/rehacer, el **Pincel** (B) y la **Goma** (E, o clic derecho sobre un tile), y el zoom (clic en el porcentaje para ajustar; Ctrl+rueda también hace zoom). Los tiles borrados se ven tenues mientras el Pincel está activo; pinta encima para recuperarlos.
3. **Capas** (derecha, arriba) muestra cada capa con su número, su color y su número de tiles. Selecciona una (o pulsa 1–8) y haz clic o arrastra sobre los tiles para ponerlos en ella. Cada tile muestra su número de capa en el color de esa capa, como los terrain tags del editor de tilesets; la capa seleccionada se ve viva y las demás se atenúan. El ojo oculta una capa mientras trabajas, **+** crea una y la papelera elimina una capa y pasa sus tiles a la capa inferior.
4. **Sombra** (derecha, abajo): activa el interruptor y ajústala como cualquier sombra; la vista previa bajo los tiles se actualiza al cambiarla. **Excluir tiles** cambia los indicadores a ✕ (fuera de la sombra) y • (proyecta sombra), y los clics alternan los tiles entre ambos; **Incluir todos** los devuelve todos. Consulta [Atajos de teclado](keyboard-shortcuts.md#editor-de-sellos).
5. Guarda. En la pestaña **Sellos** haz clic en el sello para seleccionarlo: pasa a ser tu selección de la paleta y se resalta en la lista. Después usa cualquier herramienta del mapa como con una selección de varios tiles: el **Pincel** lo pinta (un clic coloca una copia y al arrastrar el patrón se extiende desde donde empezaste), el **Relleno** rellena una zona con él, y **Rectángulo**, **Elipse** y **Línea** dibujan formas con él. Cada pieza cae en su capa (la capa 1 en la capa activa al empezar, cada una superior por encima) y cada acción es un solo paso de deshacer. Cada copia proyecta su propia sombra; un sello de un solo tile (como un autotile) pintado sobre una zona proyecta una sombra por cada zona conectada, con la forma de la zona elevada a la altura del sello, así que sigue su contorno. Pintar un sello encima de otro sustituye la sombra del anterior. La **Goma** y el resto de herramientas funcionan como siempre. Elegir tiles en la paleta o Ctrl+Mayús+D deseleccionan el sello. Si el sello necesita capas que no existen por encima de la activa, se te pregunta antes, con el mismo diálogo que al pegar capas extra y su casilla **Recordar mi elección**; vuelve a pintar después de responder. Para que vuelva a preguntar, activa **Preguntar antes de añadir capas para sellos** en el menú de avisos.

El panel **Tile Properties** se aplica a un sello seleccionado igual que a cualquier tile. **Rotar** (Q/W) y **Voltear** giran o reflejan el sello entero, y su sombra lo acompaña. **Hue**, **Saturation**, **Lighting** y **Opacity** se aplican a todos los tiles en cuanto los cambias de su valor por defecto; con el valor por defecto, cada tile conserva lo guardado en el sello. Los autotiles se mueven con el sello pero mantienen su orientación, y el sello guardado no cambia.

Con **Seleccionar sellos automáticamente** activado (por defecto), al elegir en la paleta los tiles de un sello guardado se selecciona ese sello. Si coinciden varios, usa **Opciones de sellos** para elegir una variante. El editor recuerda tu elección.

Los sellos se guardan como presets globales —capas y sombra juntas—, así que están disponibles en todos tus proyectos. Cada sello de la lista tiene los botones **Editar** y **Eliminar**; eliminar un sello no afecta a las copias ya colocadas en los mapas. Cambiarle el nombre en el editor lo reemplaza. Para crear una variante, captura los mismos tiles como un sello nuevo y ponle otro nombre.

Para actualizar copias ya pintadas en un mapa, por ejemplo para dar a todos sus árboles la sombra que acabas de añadir al sello, pulsa **Reemplazar en el mapa** en la fila del sello. Busca todas las copias exactas del sello en el mapa abierto (mismos tiles, rotación y volteos; lo que haya bajo las celdas vacías del sello da igual), en la capa activa o, si allí no hay ninguna, en la primera capa que las tenga. Al confirmar, cada copia se repinta y recibe la sombra actual del sello, que sustituye a la que tuviera. Se deshace en un solo paso. Las copias giradas o volteadas se quedan como están.

## La sombra sigue a sus tiles

Si borras o pintas encima de los tiles que proyectan una sombra, la sombra se reconstruye con los que quedan y desaparece cuando no queda ninguno. Si al pintar al lado de un autotile cambia su forma, su sombra sigue la forma nueva. Deshacer restaura ambos. Al generar una sombra desde una selección del mapa, todas las capas seleccionadas en el panel de capas aportan a la silueta.

## Migrar sombras antiguas

Las sombras guardadas antes de la actualización de dirección/altura se renderizan en blanco al cargar. Abre cada una en el editor de sombras, elige la nueva dirección + altura y haz clic en Apply para migrarla. El antiguo valor `stretch` no tiene conversión automática.

## Sombras animadas

Cuando una sombra se genera a partir de autotiles animados, la sombra resultante se convierte en una hoja de sprites animada. Sus fotogramas se ciclan en sincronía con el autotile fuente, así que los tiles animados de agua o lava producen sombras animadas suaves.

## Presets

Haz clic en **Presets** en la cabecera del popup de configuración de sombra para abrir el gestor de presets. Guarda la combinación actual de dirección / altura / tint / opacidad / offsets como un preset con nombre y aplícalo después a cualquier sombra nueva con un clic. El diálogo también admite renombrar, sobrescribir y eliminar, y permite seleccionar varios presets (Ctrl/Mayús+clic, o clic en el nombre de una carpeta) para moverlos, exportarlos o eliminarlos juntos. Usa **Exportar** para escribir los presets en una carpeta — los seleccionados, o todos si no hay nada seleccionado — cada uno como su propio archivo `ms_<name>_<index>_preset.json`, e **Importar** para traer de vuelta uno o varios archivos de preset a la vez (para copias de seguridad o compartir entre equipos). Los presets se guardan por instalación (compartidos entre todos tus proyectos) y se recuerdan entre sesiones.

## Gestionar sombras

- Puedes tener varias sombras por mapa, cada una totalmente independiente.
- Alterna la visibilidad de cualquier sombra desde el panel de capas.
- Ajusta la opacidad general por sombra.
- Haz clic en la sub-fila de una sombra para mostrar un contorno de selección cian en el lienzo, lo que facilita identificar cuál es cuál.
- Las sombras nunca acumulan opacidad donde se solapan: ahí solo se ve la más oscura, en el editor y en el juego.
- Las sombras se proyectan sobre todos los tiles que cruzan, también agua, muros y vallas. Solo quedan por delante los tiles que proyectan una sombra (con las capas nativas por encima de ellos), los tiles elevados (prioridad 1 o más) y las capas extendidas, en el editor, el Simulador de juego y el juego.

## Contorno de selección

Hacer clic en la sub-fila de una sombra en el panel de capas muestra un contorno cian alrededor de esa sombra en el lienzo, y resalta la propia fila en el panel. Este contorno solo es visible para la sombra seleccionada actualmente y no aparece en el juego. Pulsa `Ctrl+D` para deseleccionar.

## Interacción con el modo Dim

Cuando el modo Dim está activado (`D`) y la capa de sombra no es la capa activa, las sombras se renderizan a opacidad reducida para que los tiles subyacentes sigan visibles. Seleccionar una sombra recupera la opacidad completa para **solo esa** — todas las demás siguen atenuadas. Esto facilita identificar y ajustar una sola sombra sin perder la vista atenuada del resto. Desactiva Dim si quieres todas las sombras a opacidad completa a la vez.
