# Anuncios para grupos y redes sociales

Textos listos para copiar y pegar. Enlace principal:

**https://github.com/danthe100/cutefish-caffeine**

Descarga directa del `.deb`:
**https://github.com/danthe100/cutefish-caffeine/releases/latest**

Imágenes recomendadas para adjuntar:

- `docs/banner.png` (1280×640, ideal para vista previa y publicaciones)
- `docs/captura-bandeja.png` (comparativa del icono inactivo y activo en la barra)

---

## 1. Publicación corta (X / Twitter, Mastodon)

> ☕ **cutefish-caffeine** para CutefishOS: un applet en la bandeja para
> activar el modo cafeína con un clic. Elige entre 15 min, 30 min, 1 h, 2 h,
> 4 h, 8 h o Siempre. Taza vacía = inactivo, taza ámbar = activo.
>
> Paquete `.deb` listo para instalar 👇
> https://github.com/danthe100/cutefish-caffeine
>
> #CutefishOS #Linux #Debian #Cafeína #OpenSource

Versión en inglés:

> ☕ **cutefish-caffeine** for CutefishOS: a tiny tray applet to toggle caffeine
> mode with one click. Choose 15 min, 30 min, 1 h, 2 h, 4 h, 8 h or Always.
> Empty cup = off, amber cup = on. Ready-to-install `.deb`:
> https://github.com/danthe100/cutefish-caffeine
>
> #CutefishOS #Linux #Debian #OpenSource

---

## 2. Telegram / Discord / Matrix (comunidad CutefishOS)

¡Hola a todos! 👋 He publicado **cutefish-caffeine**, un applet de cafeína
para CutefishOS:

☕ **Qué hace**
- Icono de taza de café en la barra superior: vacía cuando está inactivo y
  llena de color ámbar con vapor cuando está activo.
- Clic izquierdo para activar o desactivar el modo cafeína.
- Clic derecho para elegir la duración: 15 min, 30 min, 1 h, 2 h, 4 h, 8 h o
  Siempre.
- Cuenta atrás en el menú y en el tooltip; al terminar se desactiva solo.
- Evita el salvapantallas, el bloqueo de pantalla y la suspensión/inactividad.
- Se inicia automáticamente al entrar en la sesión de Cutefish.

📦 **Instalación** (paquete `.deb`, arquitectura `all`):
```sh
sudo apt install ./cutefish-caffeine_1.0.0_all.deb
```
Descarga: https://github.com/danthe100/cutefish-caffeine/releases/latest

🐙 **Código y reportes**: https://github.com/danthe100/cutefish-caffeine

Es un proyecto pequeño en Python (StatusNotifierItem + DBusMenu), sin
dependencias pesadas. ¡Cualquier prueba, sugerencia o reporte de error es
bienvenido! 🙌

---

## 3. Reddit (r/CutefishOS, r/Cutefish, r/linuxmint, r/debian, etc.)

**Título:**
`[Applet] cutefish-caffeine: modo cafeína en la bandeja para CutefishOS (con .deb)`

**Cuerpo:**

Hola,

He creado **cutefish-caffeine**, un applet para la bandeja del sistema de
CutefishOS que permite activar y desactivar el modo cafeína con un clic.

**Características**
- Icono propio en la barra: taza vacía (inactivo) y taza llena ámbar con vapor
  (activo).
- Menú contextual con duraciones: 15 min, 30 min, 1 h, 2 h, 4 h, 8 h y
  Siempre.
- Indicador de tiempo restante en el menú y en el tooltip; desactivación
  automática al expirar.
- Bloquea el salvapantallas y el bloqueo mediante `org.freedesktop.ScreenSaver`
  y la suspensión/inactividad mediante `systemd-inhibit`.
- Autoarranque en la sesión de Cutefish y acceso desde el lanzador.
- Implementado en Python con `dbus-python` y GLib usando StatusNotifierItem y
  DBusMenu (sin Qt ni C++).

**Instalación**
```sh
sudo apt install ./cutefish-caffeine_1.0.0_all.deb
```

Repositorio y descarga:
https://github.com/danthe100/cutefish-caffeine

Cualquier comentario o idea para mejorarlo es bienvenido.

---

## 4. Facebook / grupos de Linux en español

☕ **Nuevo applet para CutefishOS: cutefish-caffeine**

¿Cansado de que la pantalla se apague mientras ves un vídeo o lees algo?
He creado **cutefish-caffeine**, un pequeño applet que añade una taza de café
a la barra superior de CutefishOS.

✅ Clic izquierdo: activar o desactivar el modo cafeína.
✅ Clic derecho: elegir duración (15 min, 30 min, 1 h, 2 h, 4 h, 8 h o Siempre).
✅ Taza vacía cuando está inactivo y taza ámbar con vapor cuando está activo.
✅ Evita el salvapantallas, el bloqueo y la suspensión.
✅ Se inicia solo con la sesión.
✅ Paquete `.deb` incluido.

📥 Descarga e instrucciones:
https://github.com/danthe100/cutefish-caffeine

Es software libre (MIT) y está hecho en Python. ¡Pruébalo y dime qué te
parece! Se agradece compartir y dar feedback. 🙏

---

## 5. Versión en inglés para grupos internacionales

**Title:** `cutefish-caffeine – Caffeine applet for the CutefishOS panel (.deb)`

Hi everyone!

I just released **cutefish-caffeine**, a small tray applet for CutefishOS:

- Tray icon: empty cup when off, amber cup with steam when active.
- Left click toggles caffeine mode; right click opens the menu.
- Durations: 15 min, 30 min, 1 h, 2 h, 4 h, 8 h or Always.
- Countdown in the menu and tooltip, with automatic turn-off on expiry.
- Prevents screen blanking/locking via `org.freedesktop.ScreenSaver.Inhibit`
  and idle/sleep via `systemd-inhibit`.
- Autostarts with the Cutefish session and includes an app launcher entry.
- Written in Python with `dbus-python` + GLib (StatusNotifierItem + DBusMenu).
- Packaged as a `.deb` (architecture `all`).

Install:
```sh
sudo apt install ./cutefish-caffeine_1.0.0_all.deb
```

Code and downloads: https://github.com/danthe100/cutefish-caffeine

Feedback and bug reports are welcome!

---

## 6. Hashtags y etiquetas útiles

`#CutefishOS #Cutefish #Linux #Debian #SoftwareLibre #OpenSource #Cafeína
#Caffeine #Applet #Wayland #Python`

## 7. Lista rápida de lugares donde anunciarlo

- Grupo/chat de Telegram de CutefishOS (ES e internacional).
- Servidor de Discord de CutefishOS.
- Comunidad de Matrix / IRC de Cutefish.
- Reddit: r/CutefishOS, r/Cutefish, r/debian, r/linux (si las normas lo permiten).
- Grupos de Facebook de CutefishOS y de Linux en español.
- Mastodon, X/Twitter y LinkedIn (con el texto corto).
- Foros de Linux en español y comunidades de software libre.
- Si existe, el canal de anuncios del proyecto CutefishOS.

> Nota: revisa las normas de cada grupo antes de publicar y evita el spam;
> comparte el enlace de la Release para que la descarga del `.deb` sea directa.
