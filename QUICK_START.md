# 🚀 Quick Start Guide - Gas Leak Detector App

## ✨ คุณได้รับอะไรบ้าง?

✅ **8 ไฟล์ Dart** (lib/ folder)  
✅ **2 Screens** (Home + Control)  
✅ **State Management** (Provider)  
✅ **API Service** พร้อมสำหรับเชื่อมต่อ  
✅ **Custom Widgets** ที่สวยงาม  
✅ **3 เอกสาร** (README, SETUP_GUIDE, PROJECT_ESTIMATION)  

---

## 🎯 ขั้นตอนเร็วที่สุด (5 นาที)

### 1️⃣ สร้างโปรเจค
```bash
flutter create gas_leak_detector
cd gas_leak_detector
```

### 2️⃣ Copy ไฟล์
- Copy ไฟล์ทั้งหมดจากโฟลเดอร์ `flutter_gas_leak_app/lib/` 
- วางในโฟลเดอร์ `lib/` ของโปรเจคคุณ
- Copy `pubspec.yaml` ใหม่

### 3️⃣ ติดตั้ง & รัน
```bash
flutter pub get
flutter run
```

### 4️⃣ (Optional) แก้ไข API URL
ไฟล์: `lib/services/api_service.dart`
```dart
static const String baseUrl = 'http://your-api-url.com/api';
```

---

## 📁 โครงสร้างไฟล์

```
lib/
├── main.dart                  ← AppEntry Point
├── models/
│   └── gas_data.dart         ← Data Models (GasData, DeviceControl)
├── services/
│   └── api_service.dart      ← API Integration (4 endpoints)
├── providers/
│   └── gas_provider.dart     ← State Management
├── screens/
│   ├── home_screen.dart      ← Home UI (Data Display)
│   └── control_screen.dart   ← Control UI (Speaker + Reset)
└── widgets/
    └── custom_widgets.dart   ← Reusable UI Components
```

---

## 🎨 Features ที่มี

### Home Screen 📊
- [x] สถานะการเชื่อมต่อ
- [x] ปริมาณเชื้อเพลิง
- [x] อุณหภูมิ & ความชื้น
- [x] Placeholder กราฟ
- [x] ปุ่ม Refresh

### Control Screen 🎛️
- [x] ปุ่มเปิด/ปิด ลำโพง
- [x] ปุ่มรีเซ็ทเครื่อง
- [x] Confirmation Dialog
- [x] สถานะระบบ

### Other
- [x] Bottom Navigation
- [x] Mock Data
- [x] Error Handling
- [x] Loading States

---

## 🔄 Flow ของข้อมูล

```
API/Database
    ↓
ApiService (api_service.dart)
    ↓
GasProvider (gas_provider.dart)
    ↓
UI Components
    ↓
User (Display + Control)
```

---

## 🧪 ทดสอบด้วย Mock Data

ทันทีที่รัน แอปจะใช้ Mock Data โดยอัตโนมัติ:

```dart
// ใน home_screen.dart
provider.fetchLatestData(useMock: true);  // ← ใช้ Mock
```

เปลี่ยนเป็น false เมื่อพร้อมใช้ API จริง

---

## 🔌 API Endpoints ที่ต้องการ

```
GET  /api/gas-data/latest              → ข้อมูลล่าสุด
GET  /api/gas-data/history?hours=24    → ข้อมูล 24 ชม.
POST /api/device/speaker               → เปิด/ปิดลำโพง
POST /api/device/reset                 → รีเซ็ทเครื่อง
```

### Response Format:
```json
{
  "timestamp": "2025-03-06T10:30:00Z",
  "temperature": 28.5,
  "humidity": 55.0,
  "fuelLevel": 65.0,
  "connectionStatus": "connected"
}
```

---

## 🎨 Styling

- **Colors:** Blue gradient (#1E88E5 - #0D47A1)
- **Fonts:** Material Design default
- **Theme:** Material Design 3
- **Responsive:** Auto-adjusts to screen size

---

## 🔄 State Management (Provider)

### ใช้ Provider ดึงข้อมูล:
```dart
final provider = context.read<GasProvider>();
provider.fetchLatestData();
```

### ฟังการเปลี่ยนแปลง:
```dart
Consumer<GasProvider>(
  builder: (context, provider, _) {
    return Text('Fuel: ${provider.currentData?.fuelLevel}%');
  },
)
```

---

## 📦 Dependencies ที่ใช้

```yaml
fl_chart: ^0.65.0          # สำหรับกราฟ
provider: ^6.0.0           # State Management
http: ^1.1.0              # API calls
shared_preferences: ^2.2.0 # Local storage
intl: ^0.19.0             # Date/time formatting
```

---

## 🚀 Build APK

```bash
# Debug
flutter build apk

# Release
flutter build apk --release
```

ไฟล์จะอยู่ที่: `build/app/outputs/flutter-apk/`

---

## ⚡ Tips & Tricks

1. **ดูรายละเอียดเพิ่มเติม:** `README.md`
2. **ขั้นตอนติดตั้ง:** `SETUP_GUIDE.md`
3. **ประมาณการโปรเจค:** `PROJECT_ESTIMATION.md`
4. **ใช้ Mock Data:** สำหรับ dev & testing
5. **Error Handling:** ตรวจสอบ `custom_widgets.dart`

---

## 🆘 Common Issues

### ❌ pubspec.yaml error
```bash
flutter clean && flutter pub get
```

### ❌ Build ล้มเหลว
```bash
flutter clean && flutter run
```

### ❌ API ไม่ทำงาน
- ตรวจสอบ URL ถูกต้องหรือไม่
- ตรวจสอบเซิร์ฟเวอร์ทำงาน
- ใช้ Mock Data ทดสอบ

---

## ✅ Ready to Go!

1. ✅ Copy ไฟล์ทั้งหมด
2. ✅ รัน `flutter pub get`
3. ✅ รัน `flutter run`
4. ✅ ทดสอบด้วย Mock Data
5. ✅ เชื่อมต่อ API จริง
6. ✅ Build APK

---

## 🎯 Next Steps

- [ ] Copy ไฟล์ใน VS Code
- [ ] แก้ไข API URL
- [ ] รัน `flutter run`
- [ ] ทดสอบบน device
- [ ] Customize ตามต้องการ
- [ ] Build for distribution

---

**สร้างโดย:** Claude AI  
**เวลา:** ~9 ชั่วโมง dev  
**พร้อมใช้:** ✅ Yes  
**ต้องปรับแต่ง:** ✅ API URL  
