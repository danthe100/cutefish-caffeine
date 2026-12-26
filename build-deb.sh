#!/bin/sh
# Construye el paquete .deb de cutefish-caffeine.
set -eu

ROOT=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
PROJECT="$ROOT/cutefish-caffeine"
VERSION=$(sed -n 's/^Version: //p' "$ROOT/packaging/DEBIAN/control")
STAGE="$ROOT/build/cutefish-caffeine"
OUT="$ROOT/cutefish-caffeine_${VERSION}_all.deb"

rm -rf "$ROOT/build"
mkdir -p \
    "$STAGE/DEBIAN" \
    "$STAGE/usr/bin" \
    "$STAGE/usr/share/applications" \
    "$STAGE/etc/xdg/autostart" \
    "$STAGE/usr/share/icons/hicolor/scalable/status" \
    "$STAGE/usr/share/icons/hicolor/scalable/apps" \
    "$STAGE/usr/share/doc/cutefish-caffeine"

install -m 0755 "$PROJECT/src/cutefish-caffeine" "$STAGE/usr/bin/cutefish-caffeine"
install -m 0644 "$PROJECT/desktop/cutefish-caffeine.desktop" \
    "$STAGE/usr/share/applications/cutefish-caffeine.desktop"
install -m 0644 "$PROJECT/desktop/cutefish-caffeine-autostart.desktop" \
    "$STAGE/etc/xdg/autostart/cutefish-caffeine.desktop"
install -m 0644 "$PROJECT/icons/caffeine-cup-empty-symbolic.svg" \
    "$STAGE/usr/share/icons/hicolor/scalable/status/caffeine-cup-empty-symbolic.svg"
install -m 0644 "$PROJECT/icons/caffeine-cup-full-symbolic.svg" \
    "$STAGE/usr/share/icons/hicolor/scalable/status/caffeine-cup-full-symbolic.svg"
install -m 0644 "$PROJECT/icons/cutefish-caffeine.svg" \
    "$STAGE/usr/share/icons/hicolor/scalable/apps/cutefish-caffeine.svg"
install -m 0644 "$ROOT/packaging/DEBIAN/control" "$STAGE/DEBIAN/control"
install -m 0755 "$ROOT/packaging/DEBIAN/postinst" "$STAGE/DEBIAN/postinst"
install -m 0755 "$ROOT/packaging/DEBIAN/postrm" "$STAGE/DEBIAN/postrm"
if [ -f "$ROOT/README.md" ]; then
    install -m 0644 "$ROOT/README.md" "$STAGE/usr/share/doc/cutefish-caffeine/README.md"
fi

(cd "$STAGE" && find usr etc -type f -print0 | sort -z | xargs -0 md5sum) > "$STAGE/DEBIAN/md5sums"
chmod 0644 "$STAGE/DEBIAN/md5sums"
chmod 0755 "$STAGE/DEBIAN"

dpkg-deb --build --root-owner-group "$STAGE" "$OUT"
echo "Paquete creado: $OUT"
