# cutefish-caffeine

![Banner de cutefish-caffeine](docs/banner.png)

[![Licencia: MIT](https://img.shields.io/badge/licencia-MIT-blue.svg)](LICENSE)
[![Plataforma: CutefishOS](https://img.shields.io/badge/plataforma-CutefishOS-f0932b.svg)](https://cutefishos.com/)
[![Paquete: .deb](https://img.shields.io/badge/paquete-.deb-green.svg)](https://github.com/danthe100/cutefish-caffeine/releases/latest)
[![Python 3](https://img.shields.io/badge/python-3-3776ab.svg)](https://www.python.org/)

Applet de cafeína para **CutefishOS**: muestra una taza de café en la barra
superior para activar o desactivar el modo cafeína con un solo clic y elegir
cuánto tiempo mantenerlo activo.

## Características

- **Icono claro en la bandeja**: taza de café vacía cuando está inactivo y
  taza llena de color ámbar con vapor cuando está activo.
- **Clic izquierdo**: activa o desactiva el modo cafeína.
- **Menú contextual** (clic derecho): activar/desactivar, elegir duración y
  salir.
- **Duraciones**: 15 minutos, 30 minutos, 1 hora, 2 horas, 4 horas, 8 horas o
  **Siempre**.
- **Cuenta atrás visible** en el menú y en el tooltip; al terminar el tiempo se
  desactiva solo.
- **Recuerda la configuración**: la última duración seleccionada se conserva
  entre reinicios del applet.
- **Sin dependencias pesadas**: Python 3 + `dbus-python` + GLib, sin Qt ni
  librerías de Cutefish Toolkit.
- **Integración nativa** mediante `StatusNotifierItem` y `DBusMenu`, con
  autoarranque en la sesión de Cutefish.
- **Paquete `.deb`** listo para instalar.

![Bandeja inactiva y activa](docs/captura-bandeja.png)

## Instalación

### Desde el paquete `.deb`

Descarga el paquete desde [Releases](https://github.com/danthe100/cutefish-caffeine/releases/latest)
o constrúyelo tú mismo y luego instálalo:

```sh
sudo apt install ./cutefish-caffeine_1.0.1_all.deb
```

El applet se inicia automáticamente en la siguiente sesión de Cutefish. Para
iniciarlo sin cerrar sesión:

```sh
cutefish-caffeine &
```

También encontrarás **Cafeína** en el lanzador de aplicaciones; al abrirlo
activa o desactiva la instancia que ya está en la bandeja.

### Desinstalación

```sh
sudo apt remove cutefish-caffeine
```

## Uso

| Acción | Resultado |
| --- | --- |
| Clic izquierdo en la taza | Activa o desactiva el modo cafeína |
| Clic derecho | Abre el menú contextual |
| Menú → Duración | Elige 15 min, 30 min, 1 h, 2 h, 4 h, 8 h o Siempre |
| Menú → Salir | Cierra el applet y libera los bloqueos |

Cuando está activo, el applet:

- Llama a `org.freedesktop.ScreenSaver.Inhibit` para evitar el salvapantallas y
  el bloqueo de pantalla.
- Ejecuta `systemd-inhibit --what=idle:sleep` para impedir la suspensión y la
  inactividad.
- Al desactivarse, expirar el temporizador o salir, libera ambos bloqueos.

### Configuración persistente

La duración elegida en el menú se guarda en:

```text
~/.config/cutefish-caffeine/settings.json
```

Al reiniciar el applet se carga automáticamente esa duración (por ejemplo,
`4 horas` o `Siempre`). Si el archivo no existe o contiene un valor no válido,
se usa **30 minutos** por defecto.

## Estructura del proyecto

```text
.
├── cutefish-caffeine/
│   ├── desktop/            # Lanzador y autoarranque .desktop
│   ├── icons/              # Iconos SVG (bandeja y aplicación)
│   └── src/
│       └── cutefish-caffeine   # Applet Python (SNI + DBusMenu)
├── docs/                   # Banner, capturas y textos para redes
├── packaging/DEBIAN/       # Metadatos y scripts de mantenimiento del .deb
├── build-deb.sh            # Construye cutefish-caffeine_<versión>_all.deb
└── .github/workflows/      # CI: construye el .deb y publica Releases
```

## Construcción del paquete

Requisitos: `dpkg-deb`, `python3`, `python3-dbus`, `python3-gi`.

```sh
./build-deb.sh
```

Genera `cutefish-caffeine_1.0.1_all.deb` en la raíz del repositorio. El flujo
de GitHub Actions ejecuta este mismo script en cada push y adjunta el `.deb` a
la Release cuando se publica una etiqueta `v*`.

## Contribuir

Las sugerencias y errores son bienvenidos en
[Issues](https://github.com/danthe100/cutefish-caffeine/issues). Para cambios:

```sh
git checkout -b mi-cambio
# edita y prueba
./build-deb.sh
git commit -am "Descripción del cambio"
git push origin mi-cambio
```

## Licencia

Distribuido bajo la licencia [MIT](LICENSE).
