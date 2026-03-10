# 🚨 Gas Leak Detector App

แอป Flutter สำหรับตรวจการรั่วไหลของแก๊ส พร้อมการแสดงข้อมูลแบบเรียลไทม์ ควบคุมเครื่อง และกราฟย้อนหลัง

## 📋 โครงสร้างโปรเจค

```
lib/
├── main.dart                 # ไฟล์หลักของแอป
├── models/
│   └── gas_data.dart        # โครงสร้างข้อมูล GasData & DeviceControl
├── services/
│   └── api_service.dart     # เชื่อมต่อ API/Database
├── providers/
│   └── gas_provider.dart    # State Management (Provider)
├── screens/
│   ├── home_screen.dart     # หน้าแสดงข้อมูล
│   └── control_screen.dart  # หน้าควบคุม
└── widgets/
    └── custom_widgets.dart  # UI Components ที่ใช้ซ้ำได้
```

## 🔧 วิธีติดตั้ง

1. **Clone หรือสร้างโปรเจค Flutter**
   ```bash
   flutter create gas_leak_detector
   cd gas_leak_detector
   ```

2. **Copy ไฟล์ทั้งหมดลงในโฟลเดอร์ `lib/`**
   - ให้แน่ใจว่าโครงสร้างโฟลเดอร์ตรงกัน

3. **Update `pubspec.yaml`**
   - Copy เนื้อหาจากไฟล์ pubspec.yaml ที่ให้ไป

4. **ติดตั้ง Dependencies**
   ```bash
   flutter pub get
   ```

5. **รันแอป**
   ```bash
   flutter run
   ```

## 🔌 เชื่อมต่อกับ API

ในไฟล์ `lib/services/api_service.dart` แก้ไข:

```dart
static const String baseUrl = 'http://your-api-url.com/api';
```

แก้เป็น URL ของเบสข้อมูลของคุณ

### Endpoints ที่ต้องการ:

```
GET  /api/gas-data/latest         → ดึงข้อมูลล่าสุด
GET  /api/gas-data/history        → ดึงข้อมูลย้อนหลัง (รับ ?hours=24)
POST /api/device/speaker          → เปิด/ปิดลำโพง
POST /api/device/reset            → รีเซ็ทเครื่อง
```

### ตัวอย่าง Response Format:

**GET /gas-data/latest:**
```json
{
  "timestamp": "2025-03-06T10:30:00Z",
  "temperature": 28.5,
  "humidity": 55.0,
  "fuelLevel": 65.0,
  "connectionStatus": "connected"
}
```

**GET /gas-data/history:**
```json
[
  {
    "timestamp": "2025-03-06T09:00:00Z",
    "temperature": 25.0,
    "humidity": 50.0,
    "fuelLevel": 60.0,
    "connectionStatus": "connected"
  },
  ...
]
```

## 🎨 คุณสมบัติ

### หน้าแรก (Home)
- ✅ แสดงสถานะการเชื่อมต่อ
- ✅ แสดงปริมาณเชื้อเพลิง
- ✅ แสดงอุณหภูมิและความชื้น
- ✅ Placeholder สำหรับกราฟ (fl_chart)
- ✅ ปุ่ม Refresh

### หน้าควบคุม (Control)
- ✅ ปุ่มเปิด/ปิดลำโพง
- ✅ ปุ่มรีเซ็ทเครื่อง
- ✅ แสดงสถานะระบบ

## 📊 การเพิ่มกราฟ

ในไฟล์ `lib/screens/home_screen.dart` ที่ส่วน "Chart Placeholder" แทนที่ด้วย:

```dart
import 'package:fl_chart/fl_chart.dart';

// แทนที่ Container ที่เป็น placeholder ด้วย:
LineChart(
  LineChartData(
    gridData: FlGridData(show: false),
    titlesData: FlTitlesData(show: true),
    borderData: FlBorderData(show: true),
    lineBarsData: [
      LineChartBarData(
        spots: provider.historicalData
            .asMap()
            .entries
            .map((e) => FlSpot(e.key.toDouble(), e.value.temperature))
            .toList(),
        isCurved: true,
        color: Colors.blue,
      ),
    ],
  ),
)
```

## 🔄 State Management

ใช้ **Provider** สำหรับ State Management

```dart
// ดึงข้อมูล
final provider = context.read<GasProvider>();
provider.fetchLatestData();

// ฟังความเปลี่ยนแปลง
Consumer<GasProvider>(
  builder: (context, provider, _) {
    return Text('Fuel: ${provider.currentData?.fuelLevel}%');
  },
)
```

## 🧪 Mock Data

สำหรับการทดสอบโดยไม่ต้องเชื่อมต่อ API ใช้:

```dart
provider.fetchLatestData(useMock: true);
provider.fetchHistoricalData(useMock: true);
```

## 📱 Responsive Design

- ✅ รองรับทั้ง Mobile และ Tablet
- ✅ ใช้ `SingleChildScrollView` เพื่อป้องกัน Overflow
- ✅ ปรับขนาดตามขนาดจอ

## 🚀 การ Build APK

```bash
# Debug APK
flutter build apk

# Release APK
flutter build apk --release
```

## 📝 โครงสร้างไฟล์ที่ต้องสร้าง

```
lib/
├── main.dart
├── models/
│   └── gas_data.dart
├── services/
│   └── api_service.dart
├── providers/
│   └── gas_provider.dart
├── screens/
│   ├── home_screen.dart
│   └── control_screen.dart
└── widgets/
    └── custom_widgets.dart
```

## 🎯 ขั้นตอนต่อไป

1. ✅ สร้างไฟล์ทั้งหมดตามโครงสร้าง
2. ✅ Update `pubspec.yaml`
3. ✅ แก้ไข API URL ใน `api_service.dart`
4. ✅ เพิ่มกราฟด้วย `fl_chart`
5. ✅ ทดสอบด้วย Mock Data
6. ✅ เชื่อมต่อกับ API จริง
7. ✅ Build APK

---

**สร้างโดย:** Claude AI  
**เวอร์ชัน:** 1.0.0  
**ปัญหา/ข้อเสนอ:** โปรดติดต่อ
