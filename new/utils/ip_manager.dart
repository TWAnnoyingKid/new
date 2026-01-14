import 'package:shared_preferences/shared_preferences.dart';

class IpManager {
  static const String _ipKey = 'app_ip_address';
  static const String _defaultIp = 'http://163.15.164.60:10073';
  static const String _legacyIp = 'https://hpds.klooom.com:10073/flutterphp/';
  
  // 單例模式
  static final IpManager _instance = IpManager._internal();
  factory IpManager() => _instance;
  IpManager._internal();
  
  String _currentIp = _defaultIp + '/flutterphp/';
  
  /// 獲取當前IP設定
  String get currentIp => _currentIp;
  
  /// 獲取不含路徑的IP地址（用於顯示）
  String get displayIp => _currentIp.replaceAll('/flutterphp/', '');
  
  /// 初始化，從SharedPreferences讀取設定
  Future<void> initialize() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final savedIp = prefs.getString(_ipKey);
      
      if (savedIp != null && savedIp.isNotEmpty) {
        _currentIp = savedIp;
        print('已載入儲存的IP設定: $_currentIp');
      } else {
        // 如果沒有儲存的設定，使用預設值
        _currentIp = _defaultIp + '/flutterphp/';
        print('使用預設IP設定: $_currentIp');
      }
    } catch (e) {
      print('載入IP設定失敗: $e');
      _currentIp = _defaultIp + '/flutterphp/';
    }
  }
  
  /// 設定新的IP地址
  Future<bool> setIp(String newIp) async {
    try {
      // 清理輸入的IP地址
      String cleanIp = newIp.trim();
      
      // 如果沒有包含協議，預設使用http
      if (!cleanIp.startsWith('http://') && !cleanIp.startsWith('https://')) {
        cleanIp = 'http://' + cleanIp;
      }
      
      // 移除末尾的斜線
      if (cleanIp.endsWith('/')) {
        cleanIp = cleanIp.substring(0, cleanIp.length - 1);
      }
      
      // 添加路徑
      final fullIp = cleanIp + '/flutterphp/';
      
      // 儲存到SharedPreferences
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(_ipKey, fullIp);
      
      // 更新當前IP
      _currentIp = fullIp;
      
      print('IP設定已更新: $_currentIp');
      return true;
    } catch (e) {
      print('設定IP失敗: $e');
      return false;
    }
  }
  
  /// 重設為舊設定（legacy IP）
  Future<bool> resetToLegacy() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(_ipKey, _legacyIp);
      _currentIp = _legacyIp;
      print('IP已重設為舊設定: $_currentIp');
      return true;
    } catch (e) {
      print('重設IP失敗: $e');
      return false;
    }
  }
  
  /// 重設為預設設定
  Future<bool> resetToDefault() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final defaultFullIp = _defaultIp + '/flutterphp/';
      await prefs.setString(_ipKey, defaultFullIp);
      _currentIp = defaultFullIp;
      print('IP已重設為預設設定: $_currentIp');
      return true;
    } catch (e) {
      print('重設IP失敗: $e');
      return false;
    }
  }
  
  /// 清除設定
  Future<void> clearSettings() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.remove(_ipKey);
      _currentIp = _defaultIp + '/flutterphp/';
      print('IP設定已清除，恢復為預設值');
    } catch (e) {
      print('清除IP設定失敗: $e');
    }
  }
}