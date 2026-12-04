# crane-xray

Xray VLESS + WebSocket Docker image, built for Crane Cloud.

- Listens on port 8080, WebSocket path `/tk-rail`
- UUID is passed at runtime via the `XRAY_UUID` environment variable (never baked into the image)

Image: `ghcr.io/zhangergou1-web/crane-xray:latest`
