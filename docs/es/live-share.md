# Live Share (beta)

Live Share permite que varias personas editen el mismo proyecto a la vez. Veis las ediciones de mapa de los demás mientras ocurren, la casilla a la que apunta cada uno y los archivos que guardan. Para iniciar una sesión hace falta una [licencia Supporter](supporter.md); cualquiera con el código de sesión puede unirse gratis.

Live Share está en **beta**: funciona, pero puede tener asperezas, así que mantén el proyecto en Git para poder volver atrás siempre.

## Antes de empezar

Todos debéis usar **la misma versión de Maker Studio**. Si intentas unirte desde otra versión, se detiene con un mensaje que te pide actualizar.

Todos deben tener **el mismo proyecto** abierto en su propio equipo. Live Share mantiene las copias sincronizadas, pero no descarga el proyecto entero. La forma más sencilla de tener copias idénticas es un repositorio Git que todos clonan y actualizan con Pull antes de la sesión (consulta [Integración con Git](git.md)). Los gráficos, el audio y el resto de archivos que no son datos de mapa ya deben coincidir.

Nadie entra solo con el código: el anfitrión deja pasar a cada persona. Admite solo a personas de confianza. Todos los participantes pueden cambiar los datos y los scripts del proyecto, y esos cambios se escriben en el equipo de cada participante.

## Iniciar una sesión

1. Abre el proyecto.
2. Abre **Archivo → Live Share** o pulsa el botón **Live Share** (dos personas) de la barra de título de Maker Studio. Si ocultaste la barra de título en **Ajustes → Ventana**, usa el menú.
3. Escribe **Tu nombre**. Los demás participantes lo ven junto a tu cursor y en la lista. Maker Studio lo recuerda para la próxima sesión.
4. Pulsa **Empezar sesión**.

El diálogo muestra el **Código de sesión**, oculto con puntos para que no se vea si compartes pantalla o haces directo. Pulsa el botón del ojo para verlo, o el de copiar para copiarlo sin mostrarlo, y envíalo a las personas que quieras invitar. Mientras dura la sesión, el botón de la barra de título muestra un punto: verde si estás conectado, amarillo mientras se conecta y rojo si la conexión falló.

Cuando alguien usa el código, aparece en **Esperando para entrar** dentro del diálogo, y si el diálogo está cerrado verás un aviso con **Revisar**. Pulsa **Admitir** para dejarle entrar o **Rechazar** para no dejarle. Para echar a alguien más tarde, pulsa **Expulsar** junto a su nombre en **Participantes** y confírmalo. **Banear** también lo echa, tras confirmarlo, y rechaza nuevas conexiones desde su red hasta que termine la sesión; también sirve con quien está esperando. Terminar la sesión y empezar otra borra todos los baneos.

**Empezar sesión** está desactivado sin una licencia Supporter; la prueba gratuita no lo incluye. En su lugar, el diálogo enlaza a la tienda.

## Unirse a una sesión

1. Abre tu copia del mismo proyecto y guarda o descarta los mapas sin guardar: al unirte, los mapas abiertos se sustituyen por las copias del anfitrión, así que Maker Studio no te deja unirte mientras tengas cambios sin guardar.
2. Abre **Archivo → Live Share** o el botón de la barra de título y escribe **Tu nombre**.
3. Pega el código en **Unirse a una sesión** y pulsa **Unirse** (o **Enter**). No importa si el código está en mayúsculas o minúsculas.
4. Espera a que el anfitrión te deje entrar. El diálogo muestra **Esperando a que el anfitrión te deje entrar…**; pulsa **Cancelar** para desistir.

Al unirte, Maker Studio compara tus archivos de mapas y datos (`Data/*.rxdata`) y los ajustes compartidos del proyecto con los del anfitrión. Si hay diferencias, **¿Usar los archivos del anfitrión?** indica cuántos archivos se sustituirán por las copias del anfitrión y cuántos se borrarán porque el anfitrión no los tiene. Pulsa **Unirse** solo si abriste el mismo proyecto: los archivos se sobrescriben en el disco. Si cancelas, sales de la sesión y no cambia nada.

Después de unirte, cada mapa que abras muestra la versión actual del anfitrión, incluidas las ediciones que aún no ha guardado.

## Trabajar juntos

- **Participantes** muestra a todos los que están en la sesión. El anfitrión aparece como **Anfitrión** y tú como **Tú**.
- **Cursores**: la casilla a la que apunta otro participante aparece con un borde de su color y su nombre encima, cuando está en el mismo mapa que tú. Se actualiza hasta dos veces por segundo y desaparece mientras su ventana de Maker Studio está en segundo plano.
- **Seguir**: pulsa **Seguir** junto a un participante para abrir el mapa en el que trabaja y mantener tu vista sobre la suya. Desplaza, amplía o mueve tu propia vista para dejar de seguirlo, o pulsa **Dejar de seguir**.

### Qué se sincroniza en directo y qué al guardar

| Cambio | Cuándo lo ven los demás |
| --- | --- |
| Ediciones de mapa: tiles, eventos, capas, sombras, tamaño del mapa y todo lo que se puede deshacer | Al terminar la acción. Un trazo aparece al soltar el ratón, no mientras arrastras. |
| Los ajustes de battleback y panorama de un mapa | Al momento |
| Deshacer y rehacer | Al momento. **Ctrl+Z** solo deshace tus propios cambios. |
| Guardar un mapa | Su archivo se escribe en todos los equipos y el mapa queda guardado para todos. Las ediciones hechas después de guardar siguen sin guardar. |
| Base de datos, scripts, tilesets, lista de mapas y ajustes del proyecto | Al guardarlos |
| Imágenes de `Graphics/`, audio de `Audio/` y plugins de `Plugins/` | Cuando se escribe el archivo, desde Maker Studio u otro programa |
| Mods del proyecto | Al guardarse, si lo aceptas. Los mods ejecutan código en tu equipo al abrir el proyecto, así que Maker Studio te pregunta antes de instalar cada mod que alguien comparta. Pulsa **Instalar** o **No instalar**; marca **No volver a preguntar en esta sesión** para aplicar esa respuesta a todos los demás mods hasta que salgas. Los mods instalados se ejecutan la próxima vez que abras el proyecto. |

Si un equipo se desincroniza (por ejemplo, tras descartar cambios, un cierre inesperado o un corte de conexión), Maker Studio lo detecta en menos de un minuto, normalmente en segundos, y lo devuelve a la copia del anfitrión. La versión del anfitrión siempre gana.

Un cambio de otro participante también marca el mapa como no guardado en tu equipo y lo abre en una pestaña si no estaba abierto, para que se te pregunte por él antes de cerrar. Cualquiera puede guardar; el archivo guardado llega a todos.

Live Share comparte datos, scripts y plugins (`.rxdata`, `.rb`, `.txt`, `.md`, `.json`, `.js`, `.css`), imágenes (`.png`, `.jpg`, `.jpeg`, `.bmp`, `.gif`) y audio (`.ogg`, `.wav`, `.mp3`, `.mid`, `.midi`) de `Data/`, `Graphics/`, `Audio/`, `Plugins/` y `.maker-studio/`. También comparte los mods del proyecto de `Plugins/MakerStudio/003_Editor/Mods/`, si lo aceptas. Nunca envía programas (`.exe`, `.dll`…), fuentes ni archivos de otras carpetas, y los archivos de más de 8 MB solo muestran un aviso para copiarlos a mano. Al unirte, y de forma periódica durante la sesión, todos estos archivos se comparan con los del anfitrión, así que un archivo que falte o sea distinto se corrige solo. Cada equipo conserva sus estadísticas personales (`local.json`) y el ejecutable del juego elegido en los ajustes del proyecto.

## Salir o terminar la sesión

- Un participante pulsa **Salir de la sesión** en el diálogo de Live Share.
- El anfitrión pulsa **Terminar sesión**, que la cierra para todos. Si el anfitrión cierra Maker Studio o el proyecto, la sesión también termina.
- Abrir otro proyecto te saca de la sesión.

Si se corta la conexión, sales de la sesión. Vuelve a unirte con el mismo código mientras el anfitrión siga en ella; el anfitrión tendrá que dejarte entrar otra vez.

## Límites

- Una sesión admite hasta 8 personas.
- El historial de deshacer es de cada persona. Si dos personas cambian la misma casilla, gana el último cambio.
- Las ediciones en directo de una [versión de mapa](map-versions.md) solo aparecen para quienes ven esa misma versión del mapa.
- Los archivos de más de 8 MB no se envían. Maker Studio muestra un aviso; copia el archivo a mano y vuelve a abrir el proyecto.
- Una imagen de fog, panorama o battleback modificada no se puede recargar durante la sesión. Maker Studio te pide que vuelvas a abrir el proyecto para verla.
- Iniciar muchas sesiones o probar muchos códigos en poco tiempo está limitado. Espera un minuto y vuelve a intentarlo.
- Si Maker Studio no puede conectar con su servidor, puede que tu operadora bloquee Cloudflare, como hacen algunas en España durante los partidos de fútbol; [Cloudflare WARP](https://one.one.one.one/) (gratis) lo evita. Lo mismo vale para activar una licencia.
- Los datos de la sesión pasan por el servidor de Maker Studio con una conexión cifrada. El servidor los reenvía sin guardarlos, pero no tienen cifrado de extremo a extremo.
