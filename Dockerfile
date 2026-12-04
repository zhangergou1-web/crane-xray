# Xray VLESS+WS node for Crane Cloud
# Listens on 8080 (Crane forwards the public 443/TLS to this port),
# WebSocket path /tk-rail, UUID comes from env var XRAY_UUID.
FROM alpine:3.21

ARG XRAY_VERSION=26.11.9
RUN apk add --no-cache ca-certificates curl unzip \
 && curl -sL -o /tmp/xray.zip "https://github.com/XTLS/Xray-core/releases/download/v${XRAY_VERSION}/Xray-linux-64.zip" \
 && unzip -o /tmp/xray.zip -d /usr/local/bin xray \
 && chmod +x /usr/local/bin/xray \
 && rm /tmp/xray.zip \
 && apk del curl unzip

COPY entrypoint.sh /entrypoint.sh
RUN chmod +x /entrypoint.sh

EXPOSE 8080
ENTRYPOINT ["/entrypoint.sh"]
