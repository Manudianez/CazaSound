<p align="center">
  <img src="icono/CazaSound-icono.png" width="220" alt="Icono de CazaSound">
</p>

<h1 align="center">CazaSound</h1>

<p align="center"><b>Caza la canción que suena en tu Mac y escúchala en tu servicio de música favorito.</b><br>
<i>Catch the song playing on your Mac and listen to it on your favourite music service.</i></p>

<p align="center">🇪🇸 <a href="#español">Español</a> · 🇬🇧 <a href="#english">English</a></p>

> **Versión 1.0 (beta)** · Si algo no funciona en tu Mac, abre un aviso en la pestaña [**Issues**](https://github.com/Manudianez/CazaSound/issues) y lo arreglaremos.
> *Version 1.0 (beta) · If something doesn't work on your Mac, please open an [Issue](https://github.com/Manudianez/CazaSound/issues).*

---

## Español

### ¿Qué hace?
Con **un solo clic** en el Dock, CazaSound:

1. 🎧 **Escucha** la música que suena en tu Mac: YouTube, directos en streaming, radios online, Twitch… cualquier web o app.
2. ⏸️ **Pausa YouTube** en Safari, si estaba sonando.
3. 🔇 **Silencia los directos** de otras webs de Safari **sin cortar la emisión** (luego vuelves a activar el sonido desde la propia web).
4. 🎵 Te pregunta **dónde quieres escucharla** y abre la canción ya buscada en:
   **Amazon Music · Spotify · Apple Music · YouTube Music · Deezer · Tidal · SoundCloud**

> 💡 **Mientras escucha verás el logo de Shazam flotando en la pantalla.** Es la función de reconocimiento de música de Apple que CazaSound usa por dentro. Es totalmente normal.

### ¿Por qué existe?
Shazam te dice qué canción suena, pero solo te lleva a Apple Music o Spotify. CazaSound nació para llevar la canción **directamente a Amazon Music**, y de paso a cualquier otro servicio, parando o silenciando lo que estabas escuchando.

### Requisitos
- Un Mac con **macOS** y la app **Atajos** (viene instalada).
- **Safari**, solo si quieres que pause YouTube o silencie directos.

### ⚡ Instalación en 1 clic (recomendada)
1. Abre este enlace en tu Mac: 👉 **[Añadir CazaSound a Atajos](https://www.icloud.com/shortcuts/68d598e704a347798c3f65ce1a1bfa2d)**
2. Pulsa **Obtener atajo** y después **Añadir atajo**.
3. Si el Mac te lo pide, activa en la app **Atajos → Ajustes → Avanzado → Permitir la ejecución de scripts**. CazaSound lo necesita porque usa un AppleScript por dentro.
4. Ponlo en el Dock: abre el atajo en Atajos y ve al menú **Archivo → Añadir al Dock**.

¡Listo! Si quieres que pause YouTube o ponerle el icono del tornado, sigue los pasos **3** y **4** de la instalación manual de aquí abajo.
> 🌍 Viene configurado con Amazon Music de España (`music.amazon.es`). Si vives en otro país, mira la sección **Ajustes**.

### Instalación (unos 5 minutos)
*Instalación manual, si prefieres montarlo tú mismo.*

**1. Crea el atajo**
1. Abre la app **Atajos** y pulsa **+** para crear un atajo nuevo. Llámalo **CazaSound**.
2. Añade estas 3 acciones, en este orden (búscalas en la barra de la derecha):
   1. **Reconocer música**
   2. **Texto**: dentro escribe las variables **Título**, un espacio, y **Artista** (salen al hacer clic derecho en el cuadro → *Insertar variable*).
   3. **Ejecutar AppleScript**
3. Abre el archivo [`CazaSound.applescript`](CazaSound.applescript), copia **todo** el texto y pégalo dentro de la caja de **Ejecutar AppleScript**, sustituyendo el texto de ejemplo.
4. Pulsa el **martillo 🔨** para comprobarlo. No debe salir ningún aviso.

**2. Ponlo en el Dock**
- Con el atajo abierto: menú **Archivo → Añadir al Dock**.

**3. Permite que pause YouTube (opcional)**
- En Safari: **Ajustes → Avanzado →** activa *Mostrar funciones para desarrolladores web*.
- Luego en la pestaña **Desarrollador**, activa **Permitir JavaScript desde Apple Events**.

**4. Ponle el icono (opcional)**
1. Descarga [`icono/CazaSound-icono.png`](icono/CazaSound-icono.png) y ábrelo en **Vista Previa**. Pulsa **⌘A** y **⌘C**.
2. Clic derecho en CazaSound en el Dock → **Opciones → Mostrar en Finder**.
3. Pulsa **⌘I**, haz clic en el **icono pequeño** de arriba a la izquierda y pulsa **⌘V**.

### Ajustes
Al principio del texto de AppleScript puedes cambiar:

| Ajuste | Qué hace |
|---|---|
| `servicioFijo` | Déjalo en `""` para que pregunte siempre, o pon por ejemplo `"Spotify"` para ir directo sin menú. |
| `amazonDominio` | La web de Amazon Music de tu país: `music.amazon.es`, `music.amazon.com`, `music.amazon.co.uk`, `music.amazon.de`, `music.amazon.com.mx`… |
| `pausarYouTube` | `true` pausa YouTube; `false` no lo toca. |
| `silenciarOtras` | `true` silencia los directos de otras webs; `false` no los toca. |

### Preguntas frecuentes
- **No reconoce la canción:** sube el volumen, o vuelve a pulsar cuando la música se oiga más clara (si alguien habla encima, cuesta más). Con auriculares puede que el micrófono no la oiga.
- **¿Hace falta tener Atajos abierto?** No. Basta con el botón del Dock. Solo no borres el atajo dentro de la app Atajos.
- **Al usarlo aparece el logo de Shazam:** es normal. Es la función de reconocimiento de música de Apple (Shazam) que CazaSound usa por dentro. Ese dibujo lo pone el Mac y no se puede cambiar.

### Privacidad
CazaSound no recoge ni envía ningún dato. El reconocimiento lo hace el propio macOS y el resultado solo se usa para abrir la búsqueda en el servicio que elijas.

---

## English

### What it does
With **one click** in the Dock, CazaSound:

1. 🎧 **Listens** to the music playing on your Mac (YouTube, live streams, online radio, Twitch… any site or app).
2. ⏸️ **Pauses YouTube** in Safari.
3. 🔇 **Mutes live streams** in other Safari tabs **without stopping them**.
4. 🎵 Asks **where you want to listen** and opens the song search in **Amazon Music, Spotify, Apple Music, YouTube Music, Deezer, Tidal or SoundCloud**.

> 💡 **While listening you will see the Shazam logo floating on screen.** That is Apple's music recognition feature, which CazaSound uses behind the scenes. It is completely normal.

### ⚡ 1-click install (recommended)
1. Open this link on your Mac: 👉 **[Add CazaSound to Shortcuts](https://www.icloud.com/shortcuts/68d598e704a347798c3f65ce1a1bfa2d)**
2. Click **Get Shortcut**, then **Add Shortcut**.
3. If asked, enable **Shortcuts → Settings → Advanced → Allow Running Scripts** (CazaSound uses an AppleScript inside).
4. **File → Add to Dock**. Optional steps 4 and 5 below still apply. It comes set to Amazon Music Spain (`music.amazon.es`); see **Settings** to change it.

### Install
*Manual install.*
1. In the **Shortcuts** app, create a shortcut called **CazaSound** with 3 actions: **Recognize Music** → **Text** (insert the *Title* and *Artist* variables separated by a space) → **Run AppleScript**.
2. Paste the whole content of [`CazaSound.applescript`](CazaSound.applescript) into the Run AppleScript box and press the 🔨 button.
3. **File → Add to Dock**.
4. Optional, to pause YouTube: in Safari enable *Show features for web developers* (Settings → Advanced), then **Develop → Allow JavaScript from Apple Events**.
5. Optional icon: copy [`icono/CazaSound-icono.png`](icono/CazaSound-icono.png) (Preview → ⌘A, ⌘C), then in Finder select the CazaSound app, press ⌘I, click the small icon and press ⌘V.

### Settings
At the top of the script: `servicioFijo` (fixed service, `""` = ask every time), `amazonDominio` (your country's Amazon Music domain), `pausarYouTube`, `silenciarOtras`.

### Privacy
CazaSound collects nothing. Recognition is done by macOS itself.

---

### Créditos / Credits
Idea, nombre y diseño: **Manu** ([@Manudianez](https://github.com/Manudianez)) · Desarrollado con la ayuda de Claude.

CazaSound es un proyecto independiente y **no está afiliado** a Apple, Shazam, Amazon, Spotify, Google, Deezer, Tidal ni SoundCloud. Todas las marcas pertenecen a sus dueños.
*CazaSound is an independent project, not affiliated with any of the companies above.*

Icono: tipografía **Audiowide** (SIL Open Font License). Código bajo licencia **MIT** (ver [`LICENSE`](LICENSE)).
