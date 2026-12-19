#!/usr/bin/env bash
set -e

PROJECT_DIR="$(pwd)"
WORK_DIR="/tmp/tumix-build"
ISO_OUT="/mnt/SSD2/tumix-isos"
CACHE_DIR="/mnt/SSD2/tumix-cache"

echo ">>> 1. Construyendo imagen del contenedor fábrica..."
sudo podman build -t tumix-builder "$PROJECT_DIR"

echo ">>> 2. Preparando espacio limpio en RAM ($WORK_DIR)..."
sudo rm -rf "$WORK_DIR"
mkdir -p "$WORK_DIR"
cp -r "$PROJECT_DIR/config" "$WORK_DIR/"

echo ">>> 3. Ejecutando live-build dentro de Podman (TumiX Musuq 1.0 Beta)..."
sudo podman run --rm --privileged \
    -v "$WORK_DIR:/build" \
    -v "$CACHE_DIR:/build/cache" \
    tumix-builder bash -c "
        lb config \
            --distribution trixie \
            --archive-areas 'main contrib non-free-firmware' \
            --iso-application 'TumiX Musuq 1.0 Beta' \
            --iso-volume 'TUMIX_MUSUQ_BETA' \
            --debian-installer none \
            --bootappend-live 'boot=live components quiet splash loglevel=3 udev.log_level=3 vt.global_cursor_default=0 loglevel=3 udev.log_level=3 vt.global_cursor_default=0 locales=es_PE.UTF-8 keyboard-layouts=latam' && \
        lb build
    "

echo ">>> 4. Moviendo ISO Beta definitiva a $ISO_OUT..."
FECHA=$(date +%Y%m%d-%H%M)
FINAL_ISO="$ISO_OUT/tumix-musuq-1.0-beta-$FECHA.iso"
sudo mv "$WORK_DIR"/*.iso "$FINAL_ISO"
sudo chown $USER:$USER "$FINAL_ISO"
sha256sum "$FINAL_ISO" > "$FINAL_ISO.sha256"

echo ">>> ¡LISTO! Versión Beta definitiva generada en: $FINAL_ISO"
