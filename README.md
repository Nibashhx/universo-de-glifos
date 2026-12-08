# Universo de Glifos

Experiencia audiovisual interactiva pensada para el celular: una ventana estilo Windows 98 abre un video de letra
sincronizado con una canción y después un paseo 3D por un universo dibujado con palabras y símbolos.

**Verlo en línea:** <https://nibashhx.github.io/universo-de-glifos/>

## Qué hace

1. **Pantalla de inicio** en pixel art con dos respuestas, cada una con su animación y sonido.
2. **Video de letra** con tipografía cinética (español / inglés).
3. **Paseo 3D automático** con cámara cinematográfica:
   - una aurora en cortinas que se transforma en una **mariposa** de dos alas;
   - la mariposa se recoge en una esfera con un **corazón** y se expande en un anillo de aurora;
   - una **luna** con cráteres y fases;
   - una **rosa** que crece y florece en el centro, con la luna orbitando a su alrededor.
4. **Final explorable:** se puede girar y acercar la escena con los dedos.

También incluye subtítulos en pixel art, pausa automática al cambiar de aplicación, botón para volver a empezar y
calidad que se ajusta al rendimiento del dispositivo.

## Tecnología

HTML, CSS y JavaScript sin dependencias ni compilación. El 3D es un motor propio sobre Canvas 2D (proyección en
perspectiva, partículas con forma de glifo y atlas de sprites); el audio usa Web Audio.

## Probarlo

En el computador (Windows):

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File serve.ps1
```

y abrir <http://localhost:8123>. En el celular, en la misma Wi-Fi: doble clic en `iniciar-red-local.bat` y abrir la
dirección que muestra.

Para publicarlo basta un hosting de archivos estáticos, como GitHub Pages.

## Personalizarlo

| Qué | Dónde |
|---|---|
| Textos de las ventanas | `app.js` (`I18N`) |
| Letra de la primera parte, tiempos y duración | `lyrics.js` |
| Subtítulos del resto de la canción | `subs.js` |
| Canción | `assets/full.mp3` (el video empieza en `AUDIO_OFFSET`) |
| GIF de la respuesta «No» | `assets/no.gif` |
| Escenas 3D y cámara | `engine.js` |

`sync.html` permite marcar al oído el inicio de cada línea y copiar los tiempos al código.

Para revisar una escena suelta: `index.html?t=90&freeze=1` (segundo 90, imagen fija y sin sonido).

## Estructura

- `index.html`, `app.js` – pantallas, audio y reloj
- `engine.js` – motor 3D y escenas
- `lyricfx.js` – video de letra
- `subs.js` – subtítulos
- `ui98.js`, `style.css` – interfaz Windows 98 en pixel art
- `sw.js`, `manifest.json` – instalación como aplicación web

## Créditos y derechos

La rosa adapta [rosa-generativa-python](https://github.com/shecodesmx/rosa-generativa-python) (MIT).
La canción, su letra y las imágenes pertenecen a sus autores y no se conceden con este repositorio.
Detalles en [THIRD_PARTY_NOTICES.md](THIRD_PARTY_NOTICES.md).
