# Hướng dẫn khởi chạy trên Windows

Tài liệu này hướng dẫn chạy dự án trên Windows bằng Docker Desktop. Vì project được cấu hình theo môi trường Linux, cách ổn định nhất là dùng **WSL2 + Docker Desktop**.

## 1) Chuẩn bị

- Cài **Docker Desktop** và bật **Use the WSL 2 based engine**.
- Cài **WSL2** và một bản Linux như **Ubuntu**.
- Cài **Android Studio** hoặc **Android SDK Platform Tools** để có `adb`.
- Bật **USB debugging** trên điện thoại nếu chạy trên thiết bị thật.

## 2) Mở terminal

Khuyến nghị mở **Ubuntu (WSL2)** hoặc terminal tích hợp trong VS Code đã kết nối với WSL2.

## 3) Build môi trường Docker

Chạy các lệnh sau trong terminal:

```bash
export USER_ID=$(id -u)
export GROUP_ID=$(id -g)
docker compose build
```

Nếu muốn, có thể bỏ qua bước gán biến môi trường vì `docker-compose.yml` đã có giá trị mặc định.

## 4) Khởi chạy container

```bash
docker compose up -d
```

## 5) Vào trong container

```bash
docker exec -it flutter_iot_container bash
```

## 6) Kiểm tra thiết bị Android

Trong container, chạy:

```bash
adb devices
```

Nếu danh sách thiết bị hiển thị bình thường, tiếp tục bước tiếp theo.

## 7) Tải dependencies và chạy app

```bash
flutter pub get
flutter run
```

## Lưu ý cho Windows

- Nếu bạn chạy bằng **PowerShell/CMD** thay vì WSL2, các lệnh `export USER_ID=...` sẽ không dùng được. Khi đó bạn có thể bỏ qua và chỉ chạy `docker compose build`.
- Nếu `adb devices` không thấy thiết bị, hãy kiểm tra:
  - đã bật USB debugging trên điện thoại,
  - cáp USB hỗ trợ truyền dữ liệu,
  - driver Android đã được cài đúng trên Windows,
  - `adb` đang chạy trên máy host.

## Tóm tắt nhanh

```bash
docker compose build
docker compose up -d
docker exec -it flutter_iot_container bash
adb devices
flutter pub get
flutter run
```