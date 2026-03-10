# 📖 คู่มือการติดตั้งแอป Gas Leak Detector

## ขั้นตอนที่ 1: สร้างโปรเจค Flutter

```bash
# ถ้าคุณยังไม่มี Flutter ติดตั้ง ให้ไปที่: https://flutter.dev/docs/get-started/install

# สร้างโปรเจคใหม่
flutter create gas_leak_detector
cd gas_leak_detector
```

## ขั้นตอนที่ 2: ลบไฟล์เดิมที่ไม่ต้องการ

```bash
# ลบไฟล์ที่สร้างมาตามค่าเริ่มต้น
rm -rf lib/main.dart
rm -rf lib/models
rm -rf lib/screens
# ถ้า Windows ใช้ PowerShell:
# Remove-Item lib/main.dart
```

## ขั้นตอนที่ 3: สร้างโครงสร้างโฟลเดอร์

```bash
# สร้างโฟลเดอร์ย่อย
mkdir -p lib/models
mkdir -p lib/services
mkdir -p lib/providers
mkdir -p lib/screens
mkdir -p lib/widgets
```

## ขั้นตอนที่ 4: Copy ไฟล์ทั้งหมด

ตรวจสอบให้แน่ใจว่าไฟล์อยู่ในตำแหน่งที่ถูกต้อง:

```
lib/
├── main.dart                          ← Copy ไฟล์นี้
├── models/
│   └── gas_data.dart                 ← Copy ไฟล์นี้
├── services/
│   └── api_service.dart              ← Copy ไฟล์นี้
├── providers/
│   └── gas_provider.dart             ← Copy ไฟล์นี้
├── screens/
│   ├── home_screen.dart              ← Copy ไฟล์นี้
│   └── control_screen.dart           ← Copy ไฟล์นี้
└── widgets/
    └── custom_widgets.dart           ← Copy ไฟล์นี้
```

## ขั้นตอนที่ 5: Update pubspec.yaml

1. เปิดไฟล์ `pubspec.yaml`
2. ลบเนื้อหาเดิมทั้งหมด
3. Copy เนื้อหาจากไฟล์ pubspec.yaml ที่ได้รับ

## ขั้นตอนที่ 6: ติดตั้ง Dependencies

```bash
flutter pub get
```

หรือ

```bash
flutter pub upgrade
```

## ขั้นตอนที่ 7: ตรวจสอบสถานะโปรเจค

```bash
flutter doctor
```

ตรวจสอบให้แน่ใจว่า:
- ✅ Flutter SDK: OK
- ✅ Android toolchain: OK (ถ้าต้อง)
- ✅ Xcode: OK (ถ้าต้อง)
- ✅ Android Studio / VS Code: OK

## ขั้นตอนที่ 8: เชื่อมต่อกับ API

1. เปิดไฟล์ `lib/services/api_service.dart`
2. หา:`static const String baseUrl = 'http://your-api-url.com/api';`
3. แก้เป็น URL ของคุณ:
   ```dart
   static const String baseUrl = 'http://192.168.1.100:3000/api';  // ตัวอย่าง
   ```

## ขั้นตอนที่ 9: รันแอป

### สำหรับ Android
```bash
flutter run
```

### สำหรับ iOS
```bash
flutter run -d ios
```

### สำหรับ Web
```bash
flutter run -d chrome
```

## ขั้นตอนที่ 10: ทดสอบแอป

### ใช้ Mock Data
ในไฟล์ `lib/screens/home_screen.dart` ตรวจสอบว่า:
```dart
provider.fetchLatestData(useMock: true);  // ← ใช้ mock ก่อน
```

### เปลี่ยนเป็น Real API
เมื่อเตรียมพร้อม:
```dart
provider.fetchLatestData(useMock: false);  // ← ใช้ API จริง
```

---

## 🔧 การแก้ไขปัญหา

### ปัญหา: `pubspec.yaml` error

**วิธีแก้:**
```bash
flutter clean
flutter pub get
```

### ปัญหา: Build ล้มเหลว

**วิธีแก้:**
```bash
flutter clean
flutter pub get
flutter run
```

### ปัญหา: Android Gradle error

**วิธีแก้:**
```bash
cd android
./gradlew clean
cd ..
flutter run
```

### ปัญหา: API ไม่ตอบสนอง

1. ตรวจสอบ URL ถูกต้องหรือไม่
2. ตรวจสอบเซิร์ฟเวอร์ทำงานอยู่
3. ใช้ Mock Data ทดสอบ
4. ตรวจสอบ Firewall/Proxy

---

## 📝 API Integration Checklist

- [ ] URL ถูกต้อง
- [ ] Endpoint ตรวจสอบแล้ว
- [ ] Response format ตรงกัน
- [ ] Error handling เรียบร้อย
- [ ] Token/Authentication (ถ้ามี)

---

## 🚀 Build Release APK

```bash
# สร้าง APK
flutter build apk

# สำหรับ release
flutter build apk --release

# ไฟล์จะอยู่ที่:
# build/app/outputs/flutter-apk/app-release.apk
```

---

## 📱 Device Testing

```bash
# แสดงรายการอุปกรณ์
flutter devices

# รันบนอุปกรณ์เฉพาะ
flutter run -d <device_id>
```

---

## ✅ ตรวจสอบการติดตั้งสำเร็จ

เมื่อรัน `flutter run` สำเร็จ คุณควร:
1. ✅ เห็นหน้า Home พร้อมข้อมูล
2. ✅ แสดงอุณหภูมิ, ความชื้น, เชื้อเพลิง
3. ✅ Bottom navigation สำหรับเปลี่ยนหน้า
4. ✅ หน้า Control มีปุ่มลำโพง + รีเซ็ท

---

## 🎯 ขั้นตอนต่อไป

1. ✅ ติดตั้งเสร็จ
2. ✅ ทดสอบด้วย Mock Data
3. ✅ เชื่อมต่อ API จริง
4. ✅ เพิ่มกราฟ (fl_chart)
5. ✅ ปรับแต่งตามต้องการ
6. ✅ Build APK

---

**สำคัญ:** ถ้ามีปัญหาที่ไม่ได้อธิบาย ให้ลองรัน:
```bash
flutter clean && flutter pub get && flutter run
```

Good luck! 🎉
