#!/bin/bash
# Run on the Pi from cron: when GitHub's main moves, check it out and run install.sh.
# Install once (no sudo needed):
#   (crontab -l 2>/dev/null; echo '* * * * * flock -n /tmp/ledcube-autodeploy.lock bash ~/rgb-matrix/cube/autodeploy.sh >> ~/autodeploy.log 2>&1') | crontab -
# Note: this discards uncommitted changes deploy.sh rsynced into ~/rgb-matrix (untracked files such as ledcube.conf.local stay).
set -e
cd ~/rgb-matrix
git fetch -q origin main
[ "$(git rev-parse HEAD)" = "$(git rev-parse FETCH_HEAD)" ] && exit 0
echo "$(date '+%F %T') deploying $(git log -1 --format='%h %s' FETCH_HEAD)"
git reset -q --hard FETCH_HEAD
bash cube/install.sh
