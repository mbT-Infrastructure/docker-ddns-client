#!/usr/bin/env bash
set -e -o pipefail

if [[ -z "$DOMAIN" ]]; then
    echo "Error: Missing environment variable \"DOMAIN\"." >&2
    exit 15
fi

if [[ -z "$SERVER" ]]; then
    echo "Error: Missing environment variable \"SERVER\"." >&2
    exit 15
fi

# Curiously, configuration via cli arguments does not work. So I create a temporary config file.

cat > /dev/shm/ddclient.conf <<EOF
daemon='$INTERVAL'
protocol='$PROTOCOL'
login='$USERNAME'
password='$PASSWORD'
server='$SERVER'
ssl=yes
usev4=webv4
webv4='$IP_SERVICE'
usev6=no
$DOMAIN
EOF

chmod 400 /dev/shm/ddclient.conf

exec ddclient --cache /dev/shm/ddclient.cache --file /dev/shm/ddclient.conf --foreground
