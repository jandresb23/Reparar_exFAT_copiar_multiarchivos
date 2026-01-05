# Reparar y copiar múltiples archivos en Linux (exFAT)

## Resumen

Guía paso a paso para solucionar el error "Volume was not properly umounted. Some data may be corrupt. Please run fsck." al copiar una carpeta desde Linux Mint a un disco externo formateado en exFAT, y cómo completar la copia de forma segura usando `rsync`.

---

## Problema

Al intentar copiar una carpeta desde Linux Mint hacia un disco duro USB se muestra el siguiente mensaje de error:

```
Volume was not properly umounted. Some data may be corrupt. Please run fsck.
```

Esto indica que el sistema de archivos del dispositivo (por ejemplo, exFAT) fue desmontado incorrectamente y puede requerir reparación antes de volver a escribir en él.

## Requisitos

- Acceso a una terminal con privilegios `sudo`.
- El dispositivo USB conectado al equipo.

## Pasos recomendados

1. Identificar el dispositivo asociado al punto de montaje:

```bash
lsblk
```

2. Desmontar el dispositivo (reemplazar la ruta si es distinta):

```bash
sudo umount '/media/lmint/Nuevo vol/'
```

3. Reparar el sistema de archivos exFAT en el dispositivo (reemplazar `/dev/sdb1` por el dispositivo correcto obtenido con `lsblk`):

```bash
sudo fsck.exfat /dev/sdb1
```

4. Volver a conectar el disco de forma segura:

- Desconectar físicamente el USB.
- Esperar ~5 segundos.
- Volver a conectar el USB.

5. Verificar que el punto de montaje y el contenido estén disponibles:

```bash
df -h | grep -i "nuevo"
ls '/media/lmint/Nuevo vol/'
```

6. Copiar la carpeta usando `rsync` (más robusto que `cp` para copias grandes y reanudables):

```bash
rsync -avh --progress ~/Documentos/msi_gf66_files '/media/lmint/Nuevo vol/'
```

> Alternativa rápida (menos recomendada si hubo problemas de integridad):

```bash
cp -rv ~/Documentos/msi_gf66_files '/media/lmint/Nuevo vol/'
```

## Notas y buenas prácticas

- Siempre identifica correctamente el nodo de dispositivo (`/dev/sdXN`) antes de ejecutar `fsck`.
- Evita interrumpir operaciones de escritura en dispositivos externos; desmonta con `umount` antes de retirar el hardware.
- `rsync` permite reanudar copias y ofrecer información de progreso y tamaño de transferencia.
- Si `fsck.exfat` no está instalado, en distribuciones basadas en Debian/Ubuntu se instala con `sudo apt install exfatprogs`.

## Recursos

- Documentación `rsync`: https://download.samba.org/pub/rsync/.
- Paquete exFAT (`exfatprogs` / `exfat-utils`) según la distribución.

---

Archivo generado automáticamente a partir de `repair_and_copy_multifiles_linux.txt`.
