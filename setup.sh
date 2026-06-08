#!/bin/bash
# ============================================================
# setup.sh — รัน script นี้บนเครื่องครั้งเดียวก่อน push GitHub
# ต้องมี Java และ Git ติดตั้งอยู่ก่อน
# ============================================================

echo "🔧 กำลังดาวน์โหลด Gradle Wrapper JAR..."

# ดาวน์โหลด gradle-wrapper.jar
mkdir -p gradle/wrapper
curl -fsSL -o gradle/wrapper/gradle-wrapper.jar \
  https://raw.githubusercontent.com/gradle/gradle/v8.4.0/gradle/wrapper/gradle-wrapper.jar

if [ $? -ne 0 ]; then
  echo "❌ ดาวน์โหลดไม่สำเร็จ ลองใช้ wget..."
  wget -O gradle/wrapper/gradle-wrapper.jar \
    https://raw.githubusercontent.com/gradle/gradle/v8.4.0/gradle/wrapper/gradle-wrapper.jar
fi

chmod +x gradlew

echo "✅ Gradle Wrapper พร้อมแล้ว"
echo ""
echo "📦 กำลัง initialize Git..."

git init
git add .
git commit -m "Initial commit: EV Diagnostic App (WebView + assets)"
git branch -M main

echo ""
echo "✅ เสร็จแล้ว! ขั้นตอนต่อไป:"
echo ""
echo "1. สร้าง repo ใหม่บน GitHub (อย่า init README)"
echo "2. รันคำสั่ง:"
echo "   git remote add origin https://github.com/YOUR_USERNAME/ev-diagnostic-app.git"
echo "   git push -u origin main"
echo ""
echo "3. ไปที่ Actions tab → รอ build → ดาวน์โหลด APK"
