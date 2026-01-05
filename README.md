# Reparar y copiar múltiples archivos en Linux

Repositorio que acompaña al documento principal `repair_and_copy_multifiles_linux.md`, con documentación y utilidades para detectar y reparar problemas al copiar archivos a dispositivos externos (por ejemplo, discos USB formateados en exFAT).

## Contenido

- `repair_and_copy_multifiles_linux.md` — Guía principal paso a paso.
- `repair_and_copy_multifiles_linux.txt` — Fuente original de la guía.
- `scripts/check_exfat.sh` — Script auxiliar para verificar requisitos y mostrar comandos recomendados.
- `docs/` — Documentación complementaria.

## Uso rápido

1. Revisar la guía principal:

```bash
less repair_and_copy_multifiles_linux.md
```

2. Ejecutar el script de comprobación (visual, no ejecuta `fsck` automáticamente):

```bash
bash scripts/check_exfat.sh
```

3. Seguir los pasos de la guía para desmontar, reparar y copiar usando `rsync`.

## Contribuir
Lee `CONTRIBUTING.md` para instrucciones sobre cómo contribuir y enviar PRs.

## Licencia
Este proyecto incluye un archivo `LICENSE` con la licencia seleccionada.
