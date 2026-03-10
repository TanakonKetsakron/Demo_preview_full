# 🚨 Gas Leak Detector App (MQ2 + DHT11)

แอป Flutter สำหรับตรวจการรั่วไหลของแก๊ส โดยใช้ **MQ2 Sensor** (แก๊ส PPM) และ **DHT11 Sensor** (อุณหภูมิ + ความชื้น) พร้อมการแสดงข้อมูลแบบเรียลไทม์ ควบคุม Alert Alarm และกราฟย้อนหลัง

## 📋 คุณสมบัติ

### 🏠 Home Screen
- ✅ **ค่าแก๊สรั่วไหล (PPM) ใหญ่ชัดเจน** - อ่านค่าได้ง่าย
- ✅ สถานะการเชื่อมต่อ MQ2 Sensor (Connected/Disconnected)
- ✅ ค่าแก๊สสูงสุด (Max PPM) - เพื่อติดตามค่าสูงสุด
- ✅ อุณหภูมิห้อง (°C) - ข้อมูลส่วนเสริม
- ✅ ตัวบ่งชี้ระดับแก๊ส (ปกติ/กลาง/สูง)
- ✅ กราฟแก๊ส 24 ชั่วโมง ย้อนหลัง
- ✅ ปุ่ม Refresh เพื่อดึงข้อมูลล่าสุด

### 🎛️ Control Screen
- ✅ ปุ่มเปิด/ปิด Alert Alarm
- ✅ ปุ่มรีเซ็ท MQ2 Sensor
- ✅ Confirmation Dialog สำหรับการจัดการสำคัญ
- ✅ แสดงสถานะระบบ

### ⚙️ Technical Features
- ✅ State Management ด้วย Provider
- ✅ API Service พร้อม 4 Endpoints
- ✅ Mock Data สำหรับการทดสอบ
- ✅ Error Handling & Loading States
- ✅ Custom Widgets ที่ปรับแต่งแล้ว
- ✅ Material Design 3

---

## 📁 โครงสร้างโปรเจค

```
lib/
├── main.dart                         # App Entry Point
├── models/
│   └── gas_data.dart                # Data Models (GasData)
├── services/
│   └── api_service.dart             # API Integration
├── providers/
│   └── gas_provider.dart            # State Management
├── screens/
│   ├── home_screen.dart             # Home UI
│   └── control_screen.dart          # Control UI
└── widgets/
    └── custom_widgets.dart          # Reusable Components
```

---

## 🔌 API Endpoints

### 1. GET `/api/gas-data/latest`
ดึงค่าแก๊ส PPM ล่าสุดจาก MQ2 Sensor

**Response:**
```json
{
  "timestamp": "2025-03-06T10:30:00Z",
  "temperature": 28.5,
  "gasPPM": 342.0,
  "gasMaxPPM": 389.0,
  "connectionStatus": "connected"
}
```

### 2. GET `/api/gas-data/history?hours=24`
ดึงข้อมูลแก๊สย้อนหลัง N ชั่วโมง

**Response:**
```json
[
  {
    "timestamp": "2025-03-06T09:00:00Z",
    "temperature": 25.0,
    "gasPPM": 200.0,
    "gasMaxPPM": 300.0,
    "connectionStatus": "connected"
  },
  ...
]
```

### 3. POST `/api/device/alert`
เปิด/ปิด Alert Alarm

**Request Body:**
```json
{
  "enabled": true
}
```

**Response:**
```json
{
  "success": true
}
```

### 4. POST `/api/sensor/reset`
รีเซ็ท MQ2 Sensor

**Response:**
```json
{
  "success": true
}
```

---

## 🚀 Quick Start

### ขั้นตอนที่ 1: สร้างโปรเจค Flutter
```bash
flutter create gas_leak_detector
cd gas_leak_detector
```

### ขั้นตอนที่ 2: Copy ไฟล์
- Copy `lib/*` ไฟล์ทั้งหมด ลงในโปรเจคของคุณ
- Copy `pubspec.yaml` ใหม่

### ขั้นตอนที่ 3: ติดตั้ง Dependencies
```bash
flutter pub get
```

### ขั้นตอนที่ 4: แก้ไข API URL
ในไฟล์ `lib/services/api_service.dart`:
```dart
static const String baseUrl = 'http://your-api-url.com/api';
```

### ขั้นตอนที่ 5: รันแอป
```bash
flutter run
```

---

## 📊 Data Model

### GasData Class
```dart
class GasData {
  final DateTime timestamp;
  final double temperature;      // °C
  final double gasPPM;          // Parts Per Million (ค่าปัจจุบัน)
  final double gasMaxPPM;       // ค่าสูงสุด
  final String connectionStatus; // "connected" or "disconnected"
}
```

---

## 🧪 ทดลองด้วย Mock Data

ตอนแรก ให้ใช้ Mock Data เพื่อทดสอบ:

```dart
// ใน home_screen.dart
provider.fetchLatestData(useMock: true);
provider.fetchHistoricalData(useMock: true);
```

Mock Data จะแสดง:
- Gas PPM: 342 PPM
- Gas Max: 389 PPM
- Temperature: 28.5°C
- Status: Connected

เมื่อพร้อมใช้ API จริง เปลี่ยนเป็น:
```dart
provider.fetchLatestData(useMock: false);
```

---

## 📱 MQ2 Sensor Integration

### MQ2 Sensor คืออะไร?
MQ2 เป็น Gas Sensor ที่สามารถตรวจ:
- LPG (Liquefied Petroleum Gas)
- Smoke
- Alcohol
- Propane
- Hydrogen
- Methane

### ค่า PPM (Parts Per Million)
- **0-100 PPM**: ปกติ ✅
- **100-300 PPM**: ระดับกลาง ⚡
- **>300 PPM**: ระดับสูง ⚠️

### การเชื่อมต่อ MQ2 กับ Backend
1. อ่านค่าแอนาล็อกจาก MQ2 Sensor
2. แปลงเป็น PPM
3. ส่งไป Backend API
4. เก็บในฐานข้อมูล
5. แอป Flutter ดึงข้อมูล

---

## 🎨 UI Design

### Colors
- **Primary**: Blue (#1E88E5)
- **Secondary**: Orange (#FF9800)
- **Warning**: Yellow (#FFD54F)
- **Accent**: Green (#4CAF50)

### Large Gas Display
ค่า PPM แสดงในขนาดใหญ่ (56px) เพื่อให้อ่านได้ง่าย

### Alert Indicators
- ✅ Green: ปกติ (0-100 PPM)
- ⚡ Orange: กลาง (100-300 PPM)
- ⚠️ Yellow/Red: สูง (>300 PPM)

---

## 🔄 State Management (Provider)

### GasProvider Class
```dart
class GasProvider extends ChangeNotifier {
  GasData? _currentData;
  List<GasData> _historicalData = [];
  bool _isLoading = false;
  String _errorMessage = '';
  bool _alertEnabled = false;
  
  // Methods
  Future<void> fetchLatestData();
  Future<void> fetchHistoricalData();
  Future<void> toggleAlert(bool enabled);
  Future<void> resetSensor();
}
```

### ใช้ใน Widget
```dart
Consumer<GasProvider>(
  builder: (context, provider, _) {
    return Text('Gas: ${provider.currentData?.gasPPM} PPM');
  },
)
```

---

## 📈 Chart Integration (fl_chart)

Placeholder ready for fl_chart integration:

```dart
import 'package:fl_chart/fl_chart.dart';

LineChart(
  LineChartData(
    lineBarsData: [
      LineChartBarData(
        spots: provider.historicalData
            .map((e) => FlSpot(
              e.timestamp.hour.toDouble(),
              e.gasPPM,
            ))
            .toList(),
      ),
    ],
  ),
)
```

---

## 🚀 Build & Deploy

### Build APK
```bash
# Debug
flutter build apk

# Release
flutter build apk --release
```

### Build iOS
```bash
flutter build ios --release
```

### Build Web
```bash
flutter build web
```

---

## ⚠️ Alert Handling

### Auto Alert Trigger
```dart
if (data.gasPPM > 300) {
  // ปิดเสียง Alert
  showAlertDialog();
}
```

### Alert Control
- ปุ่ม "Alert Alarm" เพื่อปิดเสียง
- Confirmation Dialog เพื่อป้องกันการกดผิด
- Snackbar เพื่อแสดงสถานะ

---

## 📝 Response Format Examples

### ค่าปกติ
```json
{
  "gasPPM": 45.0,
  "connectionStatus": "connected"
}
```

### ค่าเตือน
```json
{
  "gasPPM": 250.0,
  "connectionStatus": "connected"
}
```

### ค่าอันตราย
```json
{
  "gasPPM": 450.0,
  "connectionStatus": "connected"
}
```

---

## 🆘 Troubleshooting

### API ไม่ตอบสนอง
1. ตรวจสอบ URL ถูกต้อง
2. ตรวจสอบเซิร์ฟเวอร์ทำงาน
3. ใช้ Mock Data ทดสอบ

### Build Error
```bash
flutter clean
flutter pub get
flutter run
```

### MQ2 Sensor Error
- ตรวจสอบการเชื่อมต่อ Hardware
- ตรวจสอบ Calibration
- ดู Backend logs

---

## 📚 Dependencies

```yaml
flutter: >=3.0.0
provider: ^6.0.0
http: ^1.1.0
fl_chart: ^0.65.0
shared_preferences: ^2.2.0
intl: ^0.19.0
```

---

## 💡 Tips & Best Practices

1. **ใช้ Mock Data ก่อน** - ทดสอบ UI ก่อน integration
2. **Error Handling** - จัดการ Network Error อย่างถูกต้อง
3. **Loading States** - แสดง Loading indicator
4. **Refresh Data** - Implement Pull-to-Refresh
5. **Local Cache** - เก็บข้อมูล Local เพื่อ Offline Support

---

## 🎯 Next Steps

- [ ] สร้างโปรเจค Flutter
- [ ] Copy ไฟล์ทั้งหมด
- [ ] ทดลอง Mock Data
- [ ] เชื่อมต่อ API จริง
- [ ] เพิ่ม fl_chart สำหรับกราฟ
- [ ] Setup MQ2 Sensor
- [ ] Test บน Device
- [ ] Build APK

---

## 📞 Support

- Check `QUICK_START.md` for quick setup
- See `PROJECT_ESTIMATION.md` for details
- Review code comments in source files
- Check Flutter documentation

---

**Version:** 1.1.0  
**Status:** ✅ Ready for Production  
**Last Updated:** March 6, 2025

---

Created with ❤️ for Gas Leak Detection
