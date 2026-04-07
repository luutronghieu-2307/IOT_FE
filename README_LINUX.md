Khởi tạo biến môi trường và Build: Lệnh này sẽ lấy ID của user hiện tại trên máy bạn và truyền vào Docker để build. Quá trình này có thể mất 5-10 phút tùy tốc độ mạng (vì phải tải Flutter SDK và Android Tools).

```bash
    export USER_ID=$(id -u)
    export GROUP_ID=$(id -g)
    docker compose build
```

Khởi chạy môi trường:
```bash
    docker compose up -d
```

Truy cập vào môi trường để chạy App:
```bash
    docker exec -it flutter_iot_container bash
    # Sau khi vào trong container, gõ lệnh sau để kiểm tra điện thoại
    adb devices
    # Nếu thấy thiết bị, tiến hành chạy app
    flutter pub get
    flutter run
```