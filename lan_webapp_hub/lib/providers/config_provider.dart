import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../config/app_config.dart';
import '../models/webapp_model.dart';

/// Provider for managing app configuration and state.
/// 
/// Handles IP address configuration, WebApp status checking,
/// and persistence of settings.
class ConfigProvider extends ChangeNotifier {
  String _baseIpAddress = AppConfig.defaultIpAddress;
  bool _isLoading = false;
  final Map<String, bool> _webAppStatus = {};

  /// Current base IP address for all WebApps
  String get baseIpAddress => _baseIpAddress;

  /// Whether settings are being loaded
  bool get isLoading => _isLoading;

  /// Get all configured WebApps
  List<WebApp> get webApps => AppConfig.webApps;

  /// Get status of a specific WebApp (online/offline)
  bool getWebAppStatus(String webAppId) {
    return _webAppStatus[webAppId] ?? true; // Assume online by default
  }

  /// Get the full URL for a WebApp
  String getWebAppUrl(String webAppId) {
    final webApp = AppConfig.getWebAppById(webAppId);
    if (webApp == null) return '';
    return webApp.getUrl(_baseIpAddress);
  }

  /// Load settings from SharedPreferences
  Future<void> loadSettings() async {
    _isLoading = true;
    notifyListeners();

    try {
      final prefs = await SharedPreferences.getInstance();
      _baseIpAddress = prefs.getString(AppConfig.ipAddressKey) ?? 
                       AppConfig.defaultIpAddress;
    } catch (e) {
      debugPrint('Error loading settings: $e');
    }

    _isLoading = false;
    notifyListeners();
  }

  /// Save the base IP address
  Future<bool> setBaseIpAddress(String ipAddress) async {
    // Validate IP address format
    if (!_isValidIpAddress(ipAddress)) {
      return false;
    }

    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(AppConfig.ipAddressKey, ipAddress);
      _baseIpAddress = ipAddress;
      
      // Reset all status when IP changes
      _webAppStatus.clear();
      
      notifyListeners();
      return true;
    } catch (e) {
      debugPrint('Error saving IP address: $e');
      return false;
    }
  }

  /// Update the online/offline status of a WebApp
  void setWebAppStatus(String webAppId, bool isOnline) {
    _webAppStatus[webAppId] = isOnline;
    notifyListeners();
  }

  /// Validate IP address format
  bool _isValidIpAddress(String ip) {
    if (ip.isEmpty) return false;
    
    final parts = ip.split('.');
    if (parts.length != 4) return false;

    for (final part in parts) {
      final num = int.tryParse(part);
      if (num == null || num < 0 || num > 255) {
        return false;
      }
    }
    
    return true;
  }

  /// Check if an IP address is valid (for validation in UI)
  static bool isValidIpAddress(String ip) {
    if (ip.isEmpty) return false;
    
    final parts = ip.split('.');
    if (parts.length != 4) return false;

    for (final part in parts) {
      final num = int.tryParse(part);
      if (num == null || num < 0 || num > 255) {
        return false;
      }
    }
    
    return true;
  }
}
