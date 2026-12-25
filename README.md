# ViPi Server Rust — Home Assistant OS Add-on Repository

Repository Add-on chính thức cho trợ lý giọng nói **ViPi Server Rust** (siêu nhẹ ~11 MB RAM, hỗ trợ `aarch64` và `amd64`, ghép nối thiết bị vĩnh viễn theo eFuse MAC).

## Thêm vào Home Assistant OS

1. Mở **Settings → Add-ons → Add-on Store → ⋮ → Repositories**.
2. Dán URL: `https://github.com/longhd2/vipi-ha`
3. Chọn **ViPi Server Rust** → **Install** → **Start**.
4. Truy cập Web Admin tại `http://<ip-home-assistant>:8290`.

## Cổng mặc định (tránh trùng server đang chạy)

Cổng mặc định được dịch `+100` (`3203` / `8288` / `8290` / `8291`) để không trùng với ViPi Server chạy độc lập (`3103` / `8188` / `8190` / `8191`). Bạn có thể đổi lại trong tab **Configuration** của Add-on.

## Liên kết liên quan
- Release & APK Android: https://github.com/longhd2/ViPi_Offline/releases
- App Android **ViPi Home**: https://github.com/longhd2/ViPi_Android
- Xem chi tiết cấu hình: [`vipi_server/DOCS.md`](vipi_server/DOCS.md)
