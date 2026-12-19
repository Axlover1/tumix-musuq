# TumiX Musuq 1.0 Beta (Inti)

![TumiX Musuq Wallpaper](config/includes.chroot/usr/share/backgrounds/tumix/wallpaper.png)

**TumiX Musuq** (*"Nuevo TumiX"* en quechua) es una distribución GNU/Linux educativa, ligera y comunitaria que revive el espíritu del histórico proyecto peruano **TumiX GNU/Linux** (creado originalmente en 2005 en Piura por Daniel Yucra y la comunidad *Somos Libres*).

## Descarga oficial (ISO 64-bit)
* **Página oficial del lanzamiento:** [TumiX Musuq 1.0 Beta en Internet Archive](https://archive.org/details/tumix-musuq-1.0-beta-20261219-0127)
* **Descarga directa (2.4 GB):** [tumix-musuq-1.0-beta-20261219-0127.iso](https://archive.org/download/tumix-musuq-1.0-beta-20261219-0127/tumix-musuq-1.0-beta-20261219-0127.iso)
* **Verificación de integridad:** [Archivo SHA256](https://archive.org/download/tumix-musuq-1.0-beta-20261219-0127/tumix-musuq-1.0-beta-20261219-0127.iso.sha256)

## Características principales
* **Base moderna y estable:** Construida sobre **Debian 13 (Trixie)** con entorno de escritorio **XFCE4** en modo oscuro (`Arc-Dark` + `Papirus-Dark` + `Whisker Menu`).
* **Optimizada para hardware humilde:** Compresión `zstd` en imagen en vivo, **ZRAM** preconfigurado al 50% y compositor gráfico desactivado para funcionar fluido desde **2 GB de RAM**.
* **Identidad cultural peruana:** Arte vectorial propio inspirado en el **Tumi ceremonial**, paleta obsidiana/dorado/terracota en GRUB, Plymouth, LightDM, terminal e instalador Calamares, y configuración regional para Perú (`es_PE.UTF-8`).
* **Suite educativa lista para aulas:** LibreOffice en español, GeoGebra, GCompris, Thonny, Calibre, GIMP, Inkscape, VLC y Kiwix (enciclopedias offline).

* **Conectividad Wi-Fi lista para usar:** Incluye de fábrica controladores y firmware para tarjetas inalámbricas Intel, Realtek, Qualcomm/Atheros, Broadcom y adaptadores USB Wi-Fi.

## Cómo compilar la ISO desde este código fuente
Cualquier usuario o institución puede auditar y reconstruir la imagen ISO de forma reproducible usando **Podman** (o Docker):

```bash
git clone https://github.com/Axlover1/tumix-musuq.git
cd tumix-musuq
./build.sh
```

## Autoría y canales oficiales verificados
Este proyecto es desarrollado y mantenido por **Axlover1** (**iscariot2006** en Internet Archive). Ambos perfiles corresponden al mismo autor para garantizar la autenticidad de las imágenes ISO publicadas:

* **Repositorio de código fuente (GitHub):** [https://github.com/Axlover1](https://github.com/Axlover1)
* **Publicaciones oficiales de ISOs (Internet Archive):** [https://archive.org/details/@iscariot2006](https://archive.org/details/@iscariot2006)

## Licencia y homenaje
Distribuido bajo licencia **GNU GPLv3**. Homenaje abierto a los pioneros del software libre en el Perú.
