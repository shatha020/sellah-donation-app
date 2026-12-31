import 'package:shared_preferences/shared_preferences.dart';

class LocalStorageService {
  static final LocalStorageService _instance = LocalStorageService._internal();
  factory LocalStorageService() => _instance;
  LocalStorageService._internal();

  static late SharedPreferences _prefs;

  Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
  }

  // حفظ البيانات
  Future<void> saveDonationData({
    required String city,
    required String street,
    required String building,
    required String unit,
    required String name,
    required String phone,
    required String period,
    DateTime? date,
  }) async {
    await _prefs.setString('saved_city', city);
    await _prefs.setString('saved_street', street);
    await _prefs.setString('saved_building', building);
    await _prefs.setString('saved_unit', unit);
    await _prefs.setString('saved_name', name);
    await _prefs.setString('saved_phone', phone);
    await _prefs.setString('saved_period', period);
    
    if (date != null) {
      await _prefs.setString('saved_date', date.toIso8601String());
    }
  }

  // جلب البيانات
  Future<Map<String, dynamic>> loadDonationData() async {
    return {
      'city': _prefs.getString('saved_city') ?? '',
      'street': _prefs.getString('saved_street') ?? '',
      'building': _prefs.getString('saved_building') ?? '',
      'unit': _prefs.getString('saved_unit') ?? '',
      'name': _prefs.getString('saved_name') ?? '',
      'phone': _prefs.getString('saved_phone') ?? '',
      'period': _prefs.getString('saved_period') ?? 'morning',
      'date': _prefs.getString('saved_date') != null 
          ? DateTime.parse(_prefs.getString('saved_date')!)
          : null,
    };
  }

  // التحقق من وجود بيانات محفوظة
  Future<bool> hasSavedData() async {
    return _prefs.getString('saved_name') != null;
  }

  // مسح البيانات المحفوظة
  Future<void> clearDonationData() async {
    await _prefs.remove('saved_city');
    await _prefs.remove('saved_street');
    await _prefs.remove('saved_building');
    await _prefs.remove('saved_unit');
    await _prefs.remove('saved_name');
    await _prefs.remove('saved_phone');
    await _prefs.remove('saved_period');
    await _prefs.remove('saved_date');
  }
}