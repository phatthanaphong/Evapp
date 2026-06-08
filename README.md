# EV Diagnostic App — Android

แอป Android สำหรับ EV OBD2 Diagnostic Training (Deepal L07/S07)
สร้างโดย MQ Square Co., Ltd.

## โครงสร้างโปรเจค

```
ev-diagnostic-app/
├── app/
│   └── src/main/
│       ├── assets/
│       │   └── index.html          ← ไฟล์ HTML ทั้งหมด (โหลดจาก assets)
│       ├── java/com/mqsquare/evdiagnostic/
│       │   └── MainActivity.java
│       └── res/
│           ├── layout/activity_main.xml
│           └── values/styles.xml
├── .github/workflows/
│   └── build-apk.yml               ← GitHub Actions build
└── build.gradle
```

## วิธี Build APK บน GitHub Actions

1. สร้าง repository ใหม่บน GitHub
2. Push โค้ดทั้งหมดขึ้น:
   ```bash
   git init
   git add .
   git commit -m "Initial commit: EV Diagnostic App"
   git branch -M main
   git remote add origin https://github.com/YOUR_USERNAME/ev-diagnostic-app.git
   git push -u origin main
   ```
3. ไปที่ **Actions** tab บน GitHub
4. รอ workflow ทำงาน (ประมาณ 5-8 นาที)
5. คลิก workflow run → **Artifacts** → ดาวน์โหลด `ev-diagnostic-debug-apk`
6. แตก zip → ได้ `app-debug.apk`
7. ติดตั้งบน Android (เปิด "Unknown sources" ก่อน)

## สาเหตุที่แก้ไข

| ปัญหาเดิม | วิธีแก้ |
|-----------|---------|
| `loadData()` มีปัญหากับ HTML ขนาดใหญ่ | ใช้ `loadUrl("file:///android_asset/index.html")` แทน |
| HTML ถูก compress ใน APK | เพิ่ม `aaptOptions { noCompress 'html' }` |
| JavaScript ไม่ทำงาน | เปิด `setJavaScriptEnabled(true)` + `setDomStorageEnabled(true)` |

## ข้อกำหนด

- Android 5.0+ (API 21+)
- Screen: แนวนอน (Landscape)
