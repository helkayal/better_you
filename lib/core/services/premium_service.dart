import 'package:shared_preferences/shared_preferences.dart';

class PremiumService {
  static const String _premiumKey = 'is_premium_unlocked';
  static final PremiumService _instance = PremiumService._internal();
  
  factory PremiumService() => _instance;
  
  PremiumService._internal();

  late SharedPreferences _prefs;
  bool _isInitialized = false;

  Future<void> init() async {
    if (_isInitialized) return;
    _prefs = await SharedPreferences.getInstance();
    _isInitialized = true;
  }

  bool isPremium() {
    return _prefs.getBool(_premiumKey) ?? false;
  }

  Future<void> setPremium(bool value) async {
    await _prefs.setBool(_premiumKey, value);
  }
}
