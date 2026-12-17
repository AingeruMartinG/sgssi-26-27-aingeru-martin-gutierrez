#!/bin/bash

ORIGEN="/var/tmp/Backups/Seguridad/"
DESTINO_BASE="/var/tmp/Backups/copias"

FECHA=$(date +%Y-%m-%d)
DESTINO_HOY="$DESTINO_BASE/$FECHA"
ULTIMO_BACKUP="$DESTINO_BASE/latest"

mkdir -p "$DESTINO_BASE"

# Si existe una copia previa ('latest'), usa --link-dest para la incremental
if [ -d "$ULTIMO_BACKUP" ]; then
    rsync -a --delete --link-dest="$ULTIMO_BACKUP" "$ORIGEN" "$DESTINO_HOY/"
else
    rsync -a --delete "$ORIGEN" "$DESTINO_HOY/"
fi

# Actualiza 'latest' apuntando a la copia recién hecha
rm -f "$ULTIMO_BACKUP"
ln -s "$DESTINO_HOY" "$ULTIMO_BACKUP"
