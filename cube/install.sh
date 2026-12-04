#!/bin/bash
# Run on the Pi: build ~/rgb-matrix/cube, install into /opt/ledcube and restart the service.
# Used by deploy.sh (push from the PC) and autodeploy.sh (pull from GitHub).
set -e
cd "$(dirname "$0")"
make -s
[ -d /opt/ledcube ] || { echo "built, but /opt/ledcube is missing: run setup.sh once"; exit 1; }
install -m 755 ledcube /opt/ledcube/ledcube.new
mv /opt/ledcube/ledcube.new /opt/ledcube/ledcube
install -m 644 ledcube.conf* /opt/ledcube/
sudo -n /usr/bin/systemctl restart ledcube
sleep 2; systemctl is-active ledcube; journalctl -u ledcube -n 3 --no-pager -o cat | cut -c1-200
