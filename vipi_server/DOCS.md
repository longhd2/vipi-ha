# ViPi Server Rust

## Cài đặt trên Home Assistant OS

1. Vào **Settings → Add-ons → Add-on Store → ⋮ → Repositories**.
2. Thêm URL: `https://github.com/longhd2/vipi-ha`
3. Tìm **ViPi Server Rust**, bấm **Install** rồi **Start**.
4. Mở Web Admin tại `http://<địa-chỉ-HA>:8290`.

## Cổng mạng

- `3203/tcp`: WebSocket loa ESP32-S3
- `8288/tcp`: Media Proxy
- `8290/tcp`: Web Admin / Pairing / Family Hub
- `8291/tcp`: Status API (`/v1/status`)

Cổng mặc định được dịch `+100` so với bản ViPi Server chạy độc lập (`3103` / `8188` / `8190` / `8191`) để tránh xung đột khi chạy song song. Bạn có thể thay đổi tự do trong tab **Configuration** của Add-on.

Add-on dùng `host_network: true`, nên các cổng mở trực tiếp trên host (không dùng HA Ingress) và URL Media Proxy trả đúng IP LAN cho loa ESP32-S3.

## Dữ liệu & ghép nối

- Cấu hình, danh bạ ghép nối (`paired_devices.json`), lịch nhắc và log lưu bền vững tại `/data/runtime`.
- Khi `ha_auto_connect: true`, lần chạy đầu Add-on tự kết nối Home Assistant qua `http://supervisor/core` và `SUPERVISOR_TOKEN` (tự làm mới token khi Add-on khởi động lại).
- Loa mới kết nối sẽ ở trạng thái chờ duyệt kèm mã 6 số — mở `http://<địa-chỉ-HA>:8290/clients` hoặc app **ViPi Home** để duyệt 1 lần theo eFuse MAC.
