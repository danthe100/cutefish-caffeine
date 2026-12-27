# Publicar el repositorio en GitHub

El repositorio local ya está inicializado y con el primer commit en la rama
`main`. El remoto previsto es:

```text
https://github.com/danthe100/cutefish-caffeine
```

## 1. Crear el repositorio y subir el código

El remoto `origin` ya está configurado en este repositorio local. Solo falta
crear el repositorio vacío en GitHub y subir `main`.

Con GitHub CLI (`gh` ya tiene sesión iniciada en este equipo):

```sh
gh repo create danthe100/cutefish-caffeine --public \
  --description "Applet de cafeína para CutefishOS: mantén la pantalla encendida con un clic."

git push -u origin main
```

También puedes crear el repositorio vacío desde la web de GitHub (sin README
ni licencia) y luego ejecutar simplemente:

```sh
git push -u origin main
```

## 2. Configurar el repositorio

En **Settings → General**:

- **Description**: `Applet de cafeína para CutefishOS: mantén la pantalla encendida con un clic.`
- **Website**: opcional, por ejemplo `https://cutefishos.com/`
- **Topics**: `cutefish`, `cutefishos`, `caffeine`, `linux`, `debian`, `statusnotifieritem`, `python`, `desktop-applet`

En **Settings → Social preview**, sube `docs/banner.png` (1280×640).

## 3. Publicar la versión v1.0.1 y el `.deb`

Opción A: crear la etiqueta y dejar que GitHub Actions construya y adjunte el
`.deb` a la Release automáticamente:

```sh
git tag -a v1.0.1 -m "cutefish-caffeine 1.0.1"
git push origin v1.0.1
```

La acción `Construir .deb` se ejecuta al subir la etiqueta y crea la Release
con el paquete `cutefish-caffeine_1.0.1_all.deb`.

Opción B: publicar la Release manualmente con el `.deb` ya construido:

```sh
gh release create v1.0.1 cutefish-caffeine_1.0.1_all.deb \
  --title "cutefish-caffeine 1.0.1" \
  --notes-file docs/notas-v1.0.1.md
```

## 4. Anunciar en grupos y redes

Usa los textos listos para copiar de [`anuncio-redes.md`](anuncio-redes.md).
Antes de publicar:

- Adjunta `docs/banner.png` y, si la plataforma lo permite, `docs/captura-bandeja.png`.
- Comprueba que el enlace de descarga apunta a
  `https://github.com/danthe100/cutefish-caffeine/releases/latest`.
- Adapta el tono al grupo (Telegram, Discord, Matrix, Reddit, Facebook, etc.).
