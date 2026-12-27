#!/bin/bash
# Descarga la escena, hace la foto 360 y la deja para recogerla. Se apaga sola 12 minutos despues de acabar.
mkdir -p /tmp/h/out; cd /tmp/h; B=https://raw.githubusercontent.com/pixeltata/creditos/tmp-habitacion; exec > out/log.txt 2>&1
(cd out && python3 -m http.server 8888 >/dev/null 2>&1 &)
date; nvidia-smi --query-gpu=name,memory.total --format=csv; curl -fsSL --retry 8 --retry-all-errors --retry-delay 3 $B/partes.txt -o partes.txt; curl -fsSL --retry 8 --retry-all-errors --retry-delay 3 $B/go.py -o go.py
for p in $(cat partes.txt); do curl -fsSL --retry 8 --retry-all-errors --retry-delay 3 $B/$p -o $p || echo "FALLO $p"; done
cat $(cat partes.txt) > m.blend; curl -fsSL --retry 8 --retry-all-errors --retry-delay 3 $B/huella.txt | sha256sum -c - || { echo MAL_PAQUETE; }
BL=$(ls -d /workspace/blender*/blender /workspace/blender 2>/dev/null | while read f; do [ -f $f ] && echo $f; done | head -1); [ -z "$BL" ] && BL=$(find /workspace -maxdepth 4 -name blender -type f | head -1); echo "BL=$BL"
apt-get install -y -qq libxi6 libxrender1 libxkbcommon0 libsm6 libgl1 libegl1 libxfixes3 libxxf86vm1 >/dev/null 2>&1 || (apt-get update -qq; apt-get install -y -qq libxi6 libxrender1 libxkbcommon0 libsm6 libgl1 libegl1 libxfixes3 libxxf86vm1 >/dev/null 2>&1)
$BL -b --disable-autoexec m.blend -P go.py 2>&1 | grep -E "^@|rror|Saved" ; date; echo FIN
sleep 720; runpodctl stop pod $RUNPOD_POD_ID || runpodctl remove pod $RUNPOD_POD_ID
