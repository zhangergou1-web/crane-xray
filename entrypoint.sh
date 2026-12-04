#!/bin/sh
# Generate Xray config from the UUID passed as env var XRAY_UUID, then run Xray.
set -e
if [ -z "$XRAY_UUID" ]; then
  echo "XRAY_UUID env var is not set" >&2
  exit 1
fi
cat > /etc/xray-config.json <<EOF
{
  "log": { "loglevel": "warning" },
  "inbounds": [
    {
      "port": 8080,
      "protocol": "vless",
      "settings": {
        "clients": [ { "id": "$XRAY_UUID" } ],
        "decryption": "none"
      },
      "streamSettings": {
        "network": "ws",
        "wsSettings": { "path": "/tk-rail" }
      }
    }
  ],
  "outbounds": [ { "protocol": "freedom" } ]
}
EOF
exec /usr/local/bin/xray -config /etc/xray-config.json
