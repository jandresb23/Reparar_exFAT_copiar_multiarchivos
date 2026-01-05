#!/usr/bin/env bash
set -euo pipefail

echo "Comprobación visual para trabajar con discos exFAT"

echo "1) Mostrar dispositivos y puntos de montaje"
lsblk

echo
echo "2) Comprueba si 'fsck.exfat' está instalado (exfatprogs)"
if command -v fsck.exfat >/dev/null 2>&1; then
  echo "fsck.exfat: disponible"
else
  echo "fsck.exfat: NO disponible. En Debian/Ubuntu instala con: sudo apt install exfatprogs"
fi

echo
echo "INSTRUCCIONES (no ejecuta cambios automáticamente):"
cat <<'INSTR'
 - Identifica el nodo del dispositivo con `lsblk` (ej: /dev/sdb1).
 - Desmonta el punto de montaje si está montado: sudo umount '/media/lmint/Nuevo vol/'
 - Ejecuta la reparación (reemplaza /dev/sdb1): sudo fsck.exfat /dev/sdb1
 - Una vez reparado, vuelve a conectar y copia con rsync:
     rsync -avh --progress ~/Documentos/msi_gf66_files '/media/lmint/Nuevo vol/'
INSTR

echo
echo "Script terminado. Lee repair_and_copy_multifiles_linux.md para la guía completa."
