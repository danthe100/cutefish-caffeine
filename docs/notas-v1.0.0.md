# cutefish-caffeine 1.0.0

Primera versión del applet de cafeína para CutefishOS.

## Novedades

- Icono en la bandeja del sistema (StatusNotifierItem) para activar o
  desactivar el modo cafeína con el clic izquierdo.
- Menú contextual DBusMenu con:
  - Activar/Desactivar cafeína.
  - Duraciones de 15 minutos, 30 minutos, 1 hora, 2 horas, 4 horas, 8 horas
    y Siempre.
  - Tiempo restante en el menú y en el tooltip.
  - Salir.
- Iconos propios: taza vacía (inactivo) y taza llena ámbar con vapor (activo).
- Bloqueo de salvapantallas/bloqueo con `org.freedesktop.ScreenSaver.Inhibit`
  y de suspensión/inactividad con `systemd-inhibit`.
- Autoarranque en la sesión de Cutefish y entrada en el lanzador de
  aplicaciones.
- Paquete `.deb` para arquitectura `all`.

## Instalación

```sh
sudo apt install ./cutefish-caffeine_1.0.0_all.deb
```
