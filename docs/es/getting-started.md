# Primeros pasos

## Requisitos previos

Selecciona la raíz de un proyecto de RPG Maker XP que contenga `Data/MapInfos.rxdata`, tus mapas y tus tilesets. Para probar el juego desde el editor también necesitas un [ejecutable del juego](map-management.md#ejecutar-el-juego). El editor lee y escribe los archivos `.rxdata` directamente, así que no hace falta ningún paso de exportación ni conversión.

## Instalación

El código fuente del editor de escritorio es privado por ahora. Consulta la
[información sobre licencias](https://github.com/Toskan4134/maker-studio#licensing)
del editor, la documentación, las integraciones y los mods.

Maker Studio tiene dos partes, y te interesan las dos:

1. **La app del editor** — el programa de escritorio (Windows / macOS / Linux) con el que haces los mapas.
2. **Un plugin del lado del juego ("integración")** — un pequeño plugin en Ruby que copias en tu proyecto de juego. Es lo que hace que tu *juego* muestre el contenido de Maker Studio que RPG Maker XP no soporta de serie (capas extendidas, sombras, autotiles extra…), y añade una entrada **Maker Studio** al menú Debug del juego para lanzar el editor. El editor funciona sin él, pero el juego ignorará el contenido extendido hasta que instales el plugin.

### Paso 1 — Instala la app del editor

Descarga la versión para tu sistema (estos enlaces siempre apuntan a la última versión):

| Plataforma | Descarga directa |
|------------|------------------|
| **Windows** | [Instalador `.exe`](https://github.com/Toskan4134/maker-studio/releases/latest/download/Maker.Studio_x64-setup.exe) (recomendado) · [`.msi`](https://github.com/Toskan4134/maker-studio/releases/latest/download/Maker.Studio_x64-setup.msi) (alternativa) |
| **macOS** | [`.dmg`](https://github.com/Toskan4134/maker-studio/releases/latest/download/Maker.Studio_aarch64.dmg) (Apple Silicon) |
| **Linux** | [`.AppImage`](https://github.com/Toskan4134/maker-studio/releases/latest/download/Maker.Studio_x86_64.AppImage) (universal) · [`.deb`](https://github.com/Toskan4134/maker-studio/releases/latest/download/Maker.Studio_amd64.deb) (Debian/Ubuntu) |

Todas las versiones (la actual y las anteriores) están también en la página de [Releases](https://github.com/Toskan4134/maker-studio/releases). La aplicación comprueba si hay actualizaciones al arrancar y las muestra antes de preguntar por la integración del proyecto.

Si quieres apoyar el proyecto, puedes hacerlo con [Maker Studio Supporter](supporter.md), una licencia de pago que incluye pequeñas ventajas en el editor.

Los instaladores **aún no están firmados digitalmente**, así que tu sistema muestra un aviso único durante la instalación:

- **Windows** — ejecuta el `.exe` y, cuando SmartScreen diga "Windows protegió su PC", haz clic en **Más información → Ejecutar de todas formas** y sigue el instalador.
- **macOS** — abre el `.dmg` y arrastra Maker Studio a **Aplicaciones**. Gatekeeper bloquea el primer arranque: haz clic derecho en la app y elige **Abrir**, o en macOS 15+ ve a **Ajustes del Sistema → Privacidad y seguridad** y pulsa **Abrir igualmente**.
- **Linux** — haz ejecutable el AppImage (`chmod +x Maker.Studio_x86_64.AppImage`) y ejecútalo. Usa el WebKit de tu sistema: si no arranca, instala `webkit2gtk-4.1` y `gtk3` (Arch) o `libwebkit2gtk-4.1-0` y `libgtk-3-0` (Debian/Ubuntu). El `.deb` se instala con `sudo apt install ./Maker.Studio_amd64.deb`. El AppImage se actualiza solo desde el actualizador integrado (mantiene la misma ruta de fichero, así que los lanzadores siguen funcionando); el `.deb` no — instala el paquete nuevo desde la [página de releases](https://github.com/Toskan4134/maker-studio/releases/latest).

### Paso 2 — Instala el plugin del lado del juego

**El editor puede instalarla.** Al abrir un proyecto sin integración, el cuadro de diálogo muestra un menú **Integración**. Elige la que corresponda a tu proyecto y pulsa **Instalar** para descargar el ZIP y preparar `Plugins/MakerStudio/`. Después, reinicia el juego. Puedes volver a abrir el cuadro desde **Ayuda → Comprobar integración del juego**.

En **Essentials v17.1** y **BES v5**, pulsa **Descargar** y después **Abrir carpeta**. Extrae el ZIP y pega el archivo `.rb` en el Editor de Scripts.

Para instalarla manualmente, elige la variante de tu motor y descarga el ZIP de la publicación de integraciones que corresponda a tu versión del editor.

| Tu proyecto | ZIP de integración u opción del editor |
|-------------|------------------|
| Pokémon Essentials **v22** (vanilla) | [`PE22.Maker.Studio.zip`](https://github.com/Toskan4134/maker-studio/releases/download/integrations-v1.12.2/PE22.Maker.Studio.v1.12.2.zip) |
| Pokémon Essentials **v21.1** (vanilla) | [`PE21.1.Maker.Studio.zip`](https://github.com/Toskan4134/maker-studio/releases/download/integrations-v1.12.2/PE21.Maker.Studio.v1.12.2.zip) |
| Pokémon Essentials **v20.1** (vanilla) | [`PE20.1.Maker.Studio.zip`](https://github.com/Toskan4134/maker-studio/releases/download/integrations-v1.12.2/PE20.Maker.Studio.v1.12.2.zip) |
| Pokémon Essentials **v19.1** (vanilla) | [`PE19.1.Maker.Studio.zip`](https://github.com/Toskan4134/maker-studio/releases/download/integrations-v1.12.2/PE19.Maker.Studio.v1.12.2.zip) |
| Pokémon Essentials **v17.1** (vanilla) | [`PE17.1.Maker.Studio.zip`](https://github.com/Toskan4134/maker-studio/releases/download/integrations-v1.12.2/PE17.Maker.Studio.v1.12.2.zip) |
| La Base de Sky **1.1.x** | [`LBDS1.1.0.Maker.Studio.zip`](https://github.com/Toskan4134/maker-studio/releases/download/integrations-v1.12.2/LBDS1.1.Maker.Studio.v1.12.2.zip) |
| La Base de Sky **1.2.x** | [`LBDS1.2.0.Maker.Studio.zip`](https://github.com/Toskan4134/maker-studio/releases/download/integrations-v1.12.2/LBDS1.2.Maker.Studio.v1.12.2.zip) |
| La Base de Sky **1.3.x** | [`LBDS1.3.Maker.Studio.zip`](https://github.com/Toskan4134/maker-studio/releases/download/integrations-v1.12.2/LBDS1.3.Maker.Studio.v1.12.2.zip) |
| Pokémon Essentials **BES v5** | [`BES5.Maker.Studio.zip`](https://github.com/Toskan4134/maker-studio/releases/download/integrations-v1.12.2/BES5.Maker.Studio.v1.12.2.zip) |

> **Pokémon Essentials v22 y La Base de Sky 1.3.x** necesitan Maker Studio 1.11.0 o posterior.

> **Nota sobre v19.1, v17.1 y BES v5:** el renderizado de tiles más antiguo de estos motores hace que las sustituciones de paso/prioridad/terreno por tile en un tile normal (no de capa extendida) no afecten a la colisión dentro del juego. Las capas extendidas, los autotiles extra y los tiles cross-tileset funcionan con normalidad.

Después:

1. Descomprime el zip.
2. Copia la carpeta **`MakerStudio`** de su interior a la carpeta **`Plugins/`** de tu juego, de modo que la ruta final sea `<tu juego>/Plugins/MakerStudio/`. No renombres la carpeta — el editor lee los mods de proyecto desde `Plugins/MakerStudio/003_Editor/Mods/`. El resto de sus archivos de proyecto (configuración, estadísticas, presets) están en `.maker-studio/`, en la raíz del juego.
3. **Solo BES v5 y Essentials v17.1:** esos motores no tienen autocarga de `Plugins/`, así que en vez de copiar una carpeta se pega un único `.rb` combinado en el Editor de Scripts de RPG Maker XP (en el hueco encima de `Main`) — sigue el `README.md` que va dentro del zip.

Cada zip incluye además su propio `README.md` con notas específicas del motor, por si algo difiere en tu instalación.

Para comprobar que funcionó: arranca tu juego en **modo Debug**, abre el menú Debug (F9) y busca **Maker Studio…** — desde ahí puedes lanzar el editor directamente (si la app aún no está instalada, ese menú muestra el enlace de descarga).

### Mantener el plugin actualizado

Para cambiar una integración de carpeta ya instalada, abre **Ayuda → Comprobar integración del juego**, selecciona la nueva variante y pulsa **Reemplazar**. El editor conserva `003_Editor/`.

Al actualizar La Base de Sky de 1.2.x a 1.3.x, cierra el juego y selecciona `[LBDS1.3] Maker Studio`. Para la instalación manual, usa `LBDS1.3.Maker.Studio.v<versión>.zip` de la publicación de integraciones.

El plugin se publica junto al editor, así que un proyecto puede acabar con uno más antiguo que la app — normalmente al actualizar el editor y olvidarte de volver a copiar la carpeta. Los síntomas son sutiles: el juego dibuja algo distinto que el editor, o una corrección que leíste en el registro de cambios no se aplica dentro del juego.

El editor lo comprueba por ti. Cuando abres un proyecto cuyo `Plugins/MakerStudio` es más antiguo que la app, te ofrece tres opciones:

- **Actualizar ahora** — descarga la integración correspondiente y reemplaza los archivos del plugin. Tu carpeta `003_Editor/` (mods del proyecto y el editor portable si lo guardas ahí) se conserva intacta. Reinicia el juego después.
- **Descargar manualmente** — abre la página de la publicación para que copies la carpeta tú mismo.
- **Más tarde** — lo descarta para este proyecto hasta la próxima actualización del editor.

Puedes lanzar la comprobación cuando quieras desde **Ayuda → Comprobar integración del juego**, que además te dice qué versión de integración tiene el proyecto (`PE21`, `LBDS1.2`, …) y su número de versión junto a la última disponible.

**Los proyectos de BES v5 y v17.1 también entran.** Esas versiones son un único script pegado en lugar de una carpeta, así que llevan su versión como comentario dentro del propio script. El editor lo encuentra en `Data/Scripts` o en `Scripts.rxdata` y, al pulsar **Actualizar ahora**, reemplaza solo ese script en su sitio: no toca ningún otro y antes hace copia de seguridad del banco de scripts.

Si el editor no encuentra ninguna integración, te lo dice una vez por proyecto y te ofrece instalar una: el editor funciona igual sin ella, pero tu juego ignorará las capas extendidas, las sombras, los autotiles extra y los efectos por tile.

Una advertencia para proyectos ya existentes: las integraciones instaladas antes de que existiera esta comprobación no llevan marca de versión. Un plugin de carpeta se sigue reconociendo — el editor deduce cuál es a partir de los propios archivos del plugin y lo muestra como *(detectada)* — pero un script *pegado* aparecerá como «no instalada» hasta que pegues encima el actual una vez.

## Arranque

Ejecuta el programa del editor. En el primer arranque verás una pantalla de bienvenida que te pide elegir una carpeta de juego. Haz clic en **Abrir carpeta del juego** y navega hasta la raíz de tu proyecto de RPG Maker XP (la carpeta que contiene `Data/MapInfos.rxdata`).

[![Pantalla de bienvenida con el botón Abrir carpeta del juego.](../../docs-site/public/guide-media/welcome-es.webp)](../../docs-site/public/guide-media/welcome-es.webp)

El editor recuerda tu último proyecto abierto, así que en los siguientes arranques irá directo al árbol de mapas.

## Editar un proyecto con otras personas

**Archivo → Live Share (beta)** abre una sesión en la que varias personas editan el mismo proyecto en tiempo real. Para abrir una sesión necesitas una [licencia Supporter](supporter.md); cualquiera con el código de la sesión puede unirse gratis. Todos necesitan el mismo proyecto abierto, por ejemplo un clon del mismo repositorio Git. Consulta [Live Share](live-share.md).

## Usar Maker Studio con un cliente MCP

En **Ayuda → Ajustes → Supporter → Servidor MCP**, copia un comando de configuración para Codex o Claude Code, o el JSON para otro cliente local. Esta función requiere acceso al MCP en tu [licencia Supporter](supporter.md).

Con el MCP, `edit_map` aplica y guarda por defecto. Usa `mode: "preview"` para revisar los cambios primero. Si el mapa ya tiene cambios pendientes, usa `includeUnsaved: true` solo cuando quieras guardarlos juntos.

El MCP puede editar cualquier parte de un evento, por páginas, campos o comandos sueltos, y trabajar con cualquier versión de un mapa además del mapa base. También puede cambiar el tileset, la música, el panorama y el fondo de batalla de un mapa.

Usa `validate_project` para detectar transferencias rotas y recursos locales ausentes en mapas y versiones guardados. Con `includeDependencies: true` obtienes las rutas de los recursos del proyecto. El simulador acepta valores iniciales de interruptores y variables y puede comprobar el estado final de un escenario.

En modo de proyecto activo, el MCP sigue la ventana enfocada de Maker Studio. Usa `project_session` con `action: "list"` para ver los proyectos abiertos y `action: "select"` con el `path` de la lista para seguir trabajando en ese proyecto aunque quede en segundo plano. Usa `action: "followFocus"` para volver a seguir el foco automáticamente.

Con el proyecto cerrado, el MCP puede renombrar o mover mapas, editar propiedades de tiles, actualizar versiones existentes y editar registros compatibles de la base de datos y secciones de scripts comprimidos. Con el editor abierto, puede seleccionar una pestaña de mapa, ajustar sus capas, controlar el proceso del juego y ejecutar un escenario corto en el simulador. Las escrituras de Git y la instalación local de integraciones requieren una llamada de confirmación aparte.

Usa una carpeta `MakerStudioTransfer` en la raíz del proyecto para transferir mapas o recursos, archivar un archivo o exportar un ZIP con los archivos seleccionados. Los mapas importados conservan los IDs que usaban en el proyecto de origen, así que comprueba su tileset, los destinos de eventos y sus recursos.

## Abrir un mapa

El panel del Árbol de mapas, a la izquierda, muestra todos los mapas de tu proyecto, organizados en la misma jerarquía que configuraste en RPG Maker XP. Haz doble clic en cualquier mapa para abrirlo en una pestaña nueva. Los mapas con un punto indicador junto a su nombre tienen cambios sin guardar.

Al abrir un proyecto aparece una tarjeta de "Cargando proyecto..." en el área del editor de mapas que lista cada paso de carga (mapas, tilesets, datos del sistema y apertura del primer mapa). El resto de la interfaz permanece visible alrededor, y la tarjeta desaparece cuando el primer mapa está listo para editar. Cada mapa carga sus gráficos de tileset al abrirlo, así que los proyectos abren rápido y usan menos memoria.

## Navegación

Moverse por el lienzo es sencillo:

- **Desplazar (Pan)**: mantén Espacio y arrastra, o arrastra con el botón central, o con Shift y arrastra.
- **Zoom**: Ctrl + rueda del ratón, o usa los botones + / - de la barra de herramientas. El zoom va del 5% al 400% — el extremo bajo te deja ver un mapa grande entero de una vez.
- **Barra de estado**: muestra las coordenadas del cursor (X, Y) en el borde inferior de la ventana.

## Guardar

Pulsa Ctrl+S para guardar el mapa actual. Los cambios se escriben directamente en el archivo `.rxdata` correspondiente. Cada guardado primero respalda el archivo anterior en `Data/map-backups/` (se conservan las 10 copias más recientes por archivo), así que siempre puedes revertir si algo va mal, y las escrituras son a prueba de fallos — un cierre inesperado o un corte de luz a mitad de guardado nunca pueden dejar un archivo a medio escribir. El trabajo sin guardar también se autoguarda en segundo plano cada pocos minutos; consulta [Gestión de mapas → Autoguardado y recuperación tras fallos](map-management.md#autoguardado-y-recuperación-tras-fallos).

## Informes de fallos y registros

Si un error de renderizado hace fallar la interfaz, Maker Studio muestra un resumen y los detalles completos, con botones para copiar el error o recargar la interfaz. Los demás errores no capturados siguen apareciendo como avisos.

Maker Studio guarda un registro por ejecución en `%APPDATA%/maker-studio/logs/` en Windows (en la carpeta de configuración de la aplicación en macOS y Linux). Cada archivo `log-AAAAMMDD-HHMMSS-PID.txt` recoge el inicio y cierre, la carga de proyectos y recursos, las ediciones del árbol de mapas y los tilesets, las exportaciones de mapas, las acciones sobre archivos de scripts, la carga de mods y los errores. No incluye el texto de los scripts de eventos editados. Si Maker Studio se cierra inesperadamente, el siguiente inicio muestra el informe guardado.

## Créditos

Gracias a **DPertierra** y **ZikSanchez** por contribuir al desarrollo de Maker Studio.
