# Fellow4U — Full Stack (Node.js + MySQL + Flutter)

## Cấu trúc project

```
fellow4u_nodejs_flutter/
├── fellow4u_backend/          ← Node.js + MySQL backend
│   ├── server.js
│   ├── database.sql           ← Chạy file này trong MySQL Workbench
│   ├── .env.example           ← Copy thành .env
│   ├── config/database.js
│   ├── middleware/auth.middleware.js
│   ├── routes/
│   └── controllers/
│
└── flutter_frontend/          ← Flutter app
    ├── pubspec.yaml
    └── lib/
        ├── main.dart
        ├── constants/api_constants.dart
        ├── models/
        ├── services/
        ├── providers/
        └── screens/
```

---

## BƯỚC 1 — Cài MySQL Workbench & Tạo Database

### 1.1 Mở MySQL Workbench
- Mở **MySQL Workbench**
- Bấm kết nối mặc định (localhost:3306)
- Nhập mật khẩu root

### 1.2 Chạy file SQL
- Bấm **File → Open SQL Script**
- Chọn file `fellow4u_backend/database.sql`
- Bấm nút **Execute** (icon sấm sét ⚡)
- Thấy "Database setup complete!" = thành công ✅

### 1.3 Kiểm tra
- Bên trái Schemas → Refresh → thấy `fellow4u`
- Bên trong có các bảng: users, trips, guides, tours...

---

## BƯỚC 2 — Cài và chạy Node.js Backend

### 2.1 Cài packages
```cmd
cd fellow4u_backend
npm install
```

### 2.2 Tạo file .env
```cmd
copy .env.example .env
```
Mở file `.env`, sửa `DB_PASSWORD` thành mật khẩu MySQL của bạn:
```
DB_PASSWORD=mật_khẩu_mysql_của_bạn
```

### 2.3 Chạy server
```cmd
npm run dev
```

Kết quả đúng:
```
✅ MySQL connected successfully
🚀 Server running on http://localhost:3000
```

### 2.4 Kiểm tra server
Mở trình duyệt vào: http://localhost:3000
Thấy JSON danh sách APIs = server đang chạy ✅

---

## BƯỚC 3 — Chạy Flutter Frontend

### 3.1 Cài packages
```cmd
cd flutter_frontend
flutter pub get
```

### 3.2 Chạy app
```cmd
flutter run -d chrome
```

---

## BƯỚC 4 — Test 10 API

> Cần cài Postman: https://www.postman.com/downloads/
> Hoặc dùng trình duyệt cho GET requests

### API 1 — Đăng ký (Sign Up)
```
Method: POST
URL:    http://localhost:3000/api/auth/signup
Body (JSON):
{
  "email":     "test@gmail.com",
  "password":  "123456",
  "full_name": "Test User",
  "role":      "traveler"
}
Kết quả: {"success":true, "data":{"token":"...", "user":{...}}}
```

### API 2 — Đăng nhập (Sign In)
```
Method: POST
URL:    http://localhost:3000/api/auth/signin
Body (JSON):
{
  "email":    "test@gmail.com",
  "password": "123456"
}
Kết quả: {"success":true, "data":{"token":"eyJ...", "user":{...}}}
⚠️ Copy token này để dùng cho các API sau
```

### Cách thêm Token vào Postman
```
1. Sau khi đăng nhập → copy giá trị "token" từ response
2. Với mỗi API cần auth → vào tab Headers
3. Thêm: Key=Authorization, Value=Bearer <token_vừa_copy>
```

### API 3 — Cập nhật Profile
```
Method: PUT
URL:    http://localhost:3000/api/users/update
Header: Authorization: Bearer <token>
Body (JSON):
{
  "full_name": "Cao Dep Trai"
}
Kết quả: {"success":true, "data":{"full_name":"Cao Dep Trai",...}}
```

### API 4 — Tạo Trip
```
Method: POST
URL:    http://localhost:3000/api/trips
Header: Authorization: Bearer <token>
Body (JSON):
{
  "city":          "Danang, Vietnam",
  "trip_date":     "2024-02-01",
  "time_from":     "08:00",
  "time_to":       "17:00",
  "num_travelers": 2,
  "fee":           10,
  "languages":     ["Korean","English"],
  "attractions":   ["Dragon Bridge","My Khe Beach"]
}
Kết quả: {"success":true, "data":{"id":"..."}}
```

### API 5 — Lấy My Trips
```
Method: GET
URL:    http://localhost:3000/api/trips/my
Header: Authorization: Bearer <token>
Kết quả: {"success":true, "data":[{trip1},{trip2},...]}
```

### API 6 — Lấy danh sách Guide
```
Method: GET
URL:    http://localhost:3000/api/guides
Header: Authorization: Bearer <token>
Kết quả: {"success":true, "data":[{guide1},{guide2},...]}

Lọc theo thành phố:
URL: http://localhost:3000/api/guides?city=Danang
```

### API 7 — Lấy danh sách Tour
```
Method: GET
URL:    http://localhost:3000/api/tours
Header: Authorization: Bearer <token>
Kết quả: {"success":true, "data":[{tour1},{tour2},...]}
```

### API 8 — Upload Avatar (Update với avatar_url)
```
Method: PUT
URL:    http://localhost:3000/api/users/update
Header: Authorization: Bearer <token>
Body (JSON):
{
  "full_name":  "Test User",
  "avatar_url": "https://picsum.photos/200/200?random=1"
}
Kết quả: {"success":true, "data":{"avatar_url":"https://...",...}}
```

### API 9 — Gửi tin nhắn
```
Method: POST
URL:    http://localhost:3000/api/messages
Header: Authorization: Bearer <token>
Body (JSON):
{
  "receiver_id": "guide001",
  "content":     "Hello Tuan Tran!"
}
Kết quả: {"success":true, "message":"Gửi thành công"}

Xem tin nhắn:
Method: GET
URL:    http://localhost:3000/api/messages/guide001
Header: Authorization: Bearer <token>
```

### API 10 — Lấy Notifications
```
Method: GET
URL:    http://localhost:3000/api/notifications
Header: Authorization: Bearer <token>
Kết quả: {"success":true, "data":[{notif1},...]}

(Notifications được tự tạo khi bạn tạo trip ở API 4)
```

---

## Kiểm tra Database trong MySQL Workbench

Sau khi test các API, vào MySQL Workbench chạy:

```sql
USE fellow4u;

-- Xem users đã đăng ký
SELECT id, email, full_name, role FROM users;

-- Xem trips đã tạo
SELECT id, city, status, created_at FROM trips;

-- Xem messages đã gửi
SELECT sender_id, receiver_id, content FROM messages;

-- Xem notifications
SELECT user_id, type, message FROM notifications;
```

---

## Lỗi thường gặp

### Lỗi "MySQL connection failed"
→ Kiểm tra DB_PASSWORD trong file .env
→ Kiểm tra MySQL Workbench đang chạy

### Lỗi "CORS" trên Flutter Web
→ Đã cấu hình cors() trong server.js, không cần làm gì thêm

### Flutter không kết nối được server
→ Đảm bảo server đang chạy (npm run dev)
→ Kiểm tra api_constants.dart: baseUrl = 'http://localhost:3000/api'

### Token hết hạn (401 Unauthorized)
→ Đăng nhập lại để lấy token mới
→ Token có hiệu lực 7 ngày (JWT_EXPIRES=7d trong .env)
