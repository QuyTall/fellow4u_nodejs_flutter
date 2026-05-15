# Fellow4U Backend — Node.js + MySQL

## Cài đặt

```bash
# 1. Cài packages
npm install

# 2. Copy file .env
cp .env.example .env
# Mở .env, điền DB_PASSWORD của MySQL Workbench

# 3. Tạo database (xem hướng dẫn dưới)

# 4. Chạy server
npm run dev
```

## Kết nối MySQL Workbench

1. Mở MySQL Workbench
2. Bấm File → Open SQL Script → chọn file `database.sql`
3. Bấm nút Execute (sấm sét) để chạy
4. Kiểm tra bảng đã tạo trong schemas

## Test 10 API bằng trình duyệt/Postman

### API 1 — Sign Up
POST http://localhost:3000/api/auth/signup
Body: {"email":"test@gmail.com","password":"123456","full_name":"Test User","role":"traveler"}

### API 2 — Sign In
POST http://localhost:3000/api/auth/signin
Body: {"email":"test@gmail.com","password":"123456"}

### API 3 — Update Profile (cần token)
PUT http://localhost:3000/api/users/update
Header: Authorization: Bearer <token>
Body: {"full_name":"New Name"}

### API 4 — Create Trip (cần token)
POST http://localhost:3000/api/trips
Header: Authorization: Bearer <token>
Body: {"city":"Danang","trip_date":"2024-02-01","time_from":"08:00","time_to":"17:00","num_travelers":2,"fee":10}

### API 5 — Get My Trips (cần token)
GET http://localhost:3000/api/trips/my
Header: Authorization: Bearer <token>

### API 6 — Get Guides (cần token)
GET http://localhost:3000/api/guides
Header: Authorization: Bearer <token>

### API 7 — Get Tours (cần token)
GET http://localhost:3000/api/tours
Header: Authorization: Bearer <token>

### API 8 — Update Avatar (cần token)
PUT http://localhost:3000/api/users/update
Header: Authorization: Bearer <token>
Body: {"full_name":"Test","avatar_url":"https://example.com/avatar.jpg"}

### API 9 — Send Message (cần token)
POST http://localhost:3000/api/messages
Header: Authorization: Bearer <token>
Body: {"receiver_id":"guide001","content":"Hello!"}

### API 10 — Get Notifications (cần token)
GET http://localhost:3000/api/notifications
Header: Authorization: Bearer <token>
