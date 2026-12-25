# ViPi Server Rust

## Cài đặt trên Home Assistant OS

1. Vào **Settings → Add-ons → Add-on Store → ⋮ → Repositories**.
2. Thêm URL: `https://github.com/longhd2/vipi-ha`
3. Tìm **ViPi Server Rust**, bấm **Install** rồi **Start**.
4. Mở Web Admin tại `http://<địa-chỉ-HA>:8190`.

## Cổng mạng

- `3103/tcp`: WebSocket loa ESP32-S3
- `8188/tcp`: Media Proxy
- `8190/tcp`: Web Admin / Pairing / Family Hub
- `8191/tcp`: Status API (`/v1/status`)

Add-on dùng `host_network: true`, nên các cổng mở trực tiếp trên host (không dùng HA Ingress).

## Dữ liệu & ghép nối

- Cấu hình, danh bạ ghép nối (`paired_devices.json`), lịch nhắc và log lưu bền vững tại `/data/runtime`.
- Khi `ha_auto_connect: true`, lần chạy đầu Add-on tự kết nối Home Assistant qua `http://supervisor/core` và `SUPERVISOR_TOKEN`.
- Loa mới kết nối sẽ ở trạng thái chờ duyệt kèm mã 6 số — mở `http://<địa-chỉ-HA>:8190/clients` hoặc app **ViPi Home** để duyệt 1 lần theo eFuse MAC.
