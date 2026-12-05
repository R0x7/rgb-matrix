#!/bin/bash
# Push cube/ to the Pi, rebuild, install into /opt/ledcube and restart the service.
# Run from WSL:   bash cube/deploy.sh            (code + config)
#                 bash cube/deploy.sh --conf     (config only, applied live, no restart)
set -e
PI=${LEDCUBE_PI:?set LEDCUBE_PI=user@pi-address, e.g. in ~/.bashrc}
HERE=$(cd "$(dirname "$0")" && pwd)

if [ "$1" = "--conf" ]; then
  scp -q "$HERE"/ledcube.conf* "$PI:/opt/ledcube/"   # also ledcube.conf.local, if there is one
  ssh "$PI" "python3 - <<'EOF'
import socket
s = socket.socket(socket.AF_INET, socket.SOCK_DGRAM); s.settimeout(2)
s.sendto(b'C reload', ('127.0.0.1', 7777)); print(s.recv(600).decode())
EOF"
  exit 0
fi

rsync -a --exclude ledcube --exclude '*.exe' "$HERE/" "$PI:rgb-matrix/cube/"
ssh "$PI" 'bash ~/rgb-matrix/cube/install.sh'
