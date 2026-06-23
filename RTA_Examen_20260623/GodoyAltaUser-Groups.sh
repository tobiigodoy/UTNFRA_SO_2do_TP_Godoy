#!/bin/bash

USUARIO_CLAVE=$1
ARCHIVO_LISTA=$2

CLAVE=$(sudo grep "^$USUARIO_CLAVE:" /etc/shadow | cut -d: -f2)

while IFS=',' read -r usuario grupo home
do
  if [[ $usuario == \#* ]] || [[ -z "$usuario" ]]; then
    continue
  fi

  sudo groupadd "$grupo" 2>/dev/null

  sudo useradd -m -d "$home" -g "$grupo" "$usuario"
  sudo usermod -p "$CLAVE" "$usuario"

done < "$ARCHIVO_LISTA"

