// lib/providers/gas_provider.dart

import 'package:flutter/material.dart';
import '../models/gas_data.dart';
import '../services/api_service.dart';

class GasProvider extends ChangeNotifier {
  GasData? _currentData;
  List<GasData> _historicalData = [];
  bool _isLoading = false;
  String _errorMessage = '';
  bool _alertEnabled = false;
  
  // Getters
  GasData? get currentData => _currentData;
  List<GasData> get historicalData => _historicalData;
  bool get isLoading => _isLoading;
  String get errorMessage => _errorMessage;
  bool get alertEnabled => _alertEnabled;

  // ดึงค่าแก๊สล่าสุด (MQ2 Sensor)
  Future<void> fetchLatestData({bool useMock = false}) async {
    _isLoading = true;
    _errorMessage = '';
    notifyListeners();

    try {
      _currentData = useMock ? ApiService.getMockData() : await ApiService.getLatestData();
      _errorMessage = '';
    } catch (e) {
      _errorMessage = e.toString();
      // Fallback to mock data
      _currentData = ApiService.getMockData();
    }

    _isLoading = false;
    notifyListeners();
  }

  // ดึงข้อมูลย้อนหลัง
  Future<void> fetchHistoricalData({bool useMock = false}) async {
    _isLoading = true;
    _errorMessage = '';
    notifyListeners();

    try {
      _historicalData = useMock 
        ? ApiService.getMockHistoricalData() 
        : await ApiService.getHistoricalData();
      _errorMessage = '';
    } catch (e) {
      _errorMessage = e.toString();
      // Fallback to mock data
      _historicalData = ApiService.getMockHistoricalData();
    }

    _isLoading = false;
    notifyListeners();
  }

  // เปิด/ปิด Alert Alarm
  Future<void> toggleAlert(bool enabled) async {
    try {
      final success = await ApiService.toggleAlert(enabled);
      if (success) {
        _alertEnabled = enabled;
        _errorMessage = '';
      } else {
        _errorMessage = 'ไม่สามารถเปลี่ยนสถานะ Alert';
      }
    } catch (e) {
      _errorMessage = e.toString();
    }
    notifyListeners();
  }

  // รีเซ็ท MQ2 Sensor
  Future<void> resetSensor() async {
    try {
      final success = await ApiService.resetSensor();
      if (success) {
        _errorMessage = '';
        // ดึงข้อมูลใหม่
        await fetchLatestData();
      } else {
        _errorMessage = 'ไม่สามารถรีเซ็ท Sensor';
      }
    } catch (e) {
      _errorMessage = e.toString();
    }
    notifyListeners();
  }

  // Refresh ทั้งหมด
  Future<void> refreshAll() async {
    await fetchLatestData();
    await fetchHistoricalData();
  }
}
