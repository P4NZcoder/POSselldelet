# ปังปอนด์ POS — Moo Kratha Edition 🍖

ระบบ POS สำหรับร้านหมูกระทะ — รองรับ iPad, เครื่องพิมพ์ POS, และ Dashboard API

---

## 🚀 Quick Start (Development)

### 1. รัน Backend Print Server
```bash
cd print-server
npm install
node server.js
# Server จะรันที่ http://0.0.0.0:3001
```

### 2. รัน Frontend
```bash
cd pos-frontend
npm install
npm run dev
# Dev server จะรันที่ http://0.0.0.0:5173
```

---

## 📱 iPad Deployment (Same WiFi)

### หา IP ของเครื่อง Windows
```powershell
ipconfig
# ดูที่ "Wireless LAN adapter Wi-Fi" → IPv4 Address
# ตัวอย่าง: 192.168.1.50
```

### ตั้งค่า Environment
```bash
cd pos-frontend
# Copy template
copy .env.local.example .env.local
# แก้ไข .env.local ใส่ IP จริง
# VITE_API_URL=http://192.168.1.50:3001/api
```

### Build สำหรับ Production
```bash
cd pos-frontend
npm run build
npm run preview
# Preview จะรันที่ http://0.0.0.0:4173
```

### เปิดบน iPad
1. เชื่อม iPad กับ WiFi เดียวกับเครื่อง Windows
2. เปิด Safari บน iPad → `http://192.168.1.50:4173`
3. กด **Share → Add to Home Screen** เพื่อใช้เป็น App
4. กดไอคอน "ปังปอนด์ POS" → เปิดเป็น Fullscreen ไม่มี browser bar

---

## 🖨️ การพิมพ์ใบเสร็จจาก iPad

iPad → Safari → กดเช็คบิล → ส่ง HTTP POST ไป Backend (Windows) → Backend สั่ง Print

**ต้องการ:**
- iPad และ Windows อยู่บน WiFi เดียวกัน
- `node server.js` รันอยู่บน Windows
- ตั้งค่าชื่อเครื่องพิมพ์ในหน้า Settings

---

## 📊 Dashboard API

Backend เปิด API สำหรับ Dashboard ภายนอก:

| Endpoint | Method | คำอธิบาย |
|---|---|---|
| `/api/dashboard` | GET | สรุปยอดวันนี้ (orders, revenue, top items, hourly) |
| `/api/dashboard?date=2025-05-14` | GET | สรุปยอดตามวันที่ |
| `/api/dashboard/range?from=2025-05-01&to=2025-05-14` | GET | สรุปยอดช่วงวันที่ |
| `/api/orders` | GET | ประวัติออเดอร์ทั้งหมด |
| `/api/tables` | GET | สถานะโต๊ะ |

**ป้องกันด้วย API Key (optional):**
```bash
# ตั้งค่าใน print-server/.env
DASHBOARD_KEY=your-secret-key
# แล้วใส่ header: x-api-key: your-secret-key
```

---

## 📂 โครงสร้าง Project

```
pos-system/
├── pos-frontend/          # React + Vite + Tailwind
│   ├── src/
│   │   ├── components/
│   │   │   ├── Sidebar.jsx
│   │   │   └── SetMenuPopup.jsx   # ← popup เลือกส่วนประกอบชุด
│   │   ├── pages/
│   │   │   ├── TablesPage.jsx
│   │   │   ├── PosPage.jsx
│   │   │   ├── OrderHistoryPage.jsx
│   │   │   ├── MenuManagementPage.jsx
│   │   │   └── SettingsPage.jsx
│   │   └── context/AppContext.jsx
│   ├── .env.local.example         # ← ตัวอย่าง env สำหรับ iPad
│   └── vite.config.js
└── print-server/          # Node.js + Express + SQLite
    ├── server.js
    ├── database.js
    └── printHelper.js
```

---

## 🔧 GitHub Deploy

```bash
# Initial setup
git init
git add .
git commit -m "Initial commit: ปังปอนด์ POS v1.0"
git remote add origin https://github.com/YOUR_USERNAME/pos-system.git
git push -u origin main
```

> ⚠️ **หมายเหตุ:** อย่า commit ไฟล์ `.env.local` — ถูก `.gitignore` แล้ว

---

## 🍲 Set Menu Ingredients

| ชุด | ส่วนประกอบ |
|---|---|
| ชุดใหญ่ / ชุดเล็ก / ชุดพิเศษ | หมูหมัก, สามชั้น, ตับ, หัวใจ, จี้, หมึก |
| ชุดปลา | ปลา |
| ชุดซีฟู้ด | ปลา, หมึก, กุ้ง, พรุน, ปูอัด |
