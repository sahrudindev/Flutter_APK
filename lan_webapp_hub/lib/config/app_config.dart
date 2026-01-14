import 'package:flutter/material.dart';
import '../models/webapp_model.dart';

/// Central configuration for all web applications.
/// 
/// To add a new web app, simply add a new WebApp entry to the [webApps] list.
/// The app will automatically appear in the home screen dashboard.
class AppConfig {
  // Private constructor to prevent instantiation
  AppConfig._();

  /// Default IP address for LAN services
  static const String defaultIpAddress = '192.168.10.84';

  /// SharedPreferences key for storing IP address
  static const String ipAddressKey = 'base_ip_address';

  /// Connection timeout in seconds
  static const int connectionTimeout = 10;

  /// Looker Studio Dashboard URL (embed format for iframe compatibility)
  static const String lookerStudioUrl = 'https://lookerstudio.google.com/embed/reporting/7b8bd074-9928-455e-88bd-9032429c7812/page/GrD7C';

  /// List of all configured web applications.
  /// 
  /// ═══════════════════════════════════════════════════════════════════════
  /// TO ADD A NEW WEB APP:
  /// Simply add a new WebApp entry below with the appropriate port and details.
  /// ═══════════════════════════════════════════════════════════════════════
  static const List<WebApp> webApps = [
    WebApp(
      id: 'auto_news_ai',
      name: 'Auto News AI',
      port: 8000,
      icon: Icons.newspaper_rounded,
      description: 'AI-Powered News Generator',
      color: Color(0xFF6366F1), // Indigo
      gradientColor: Color(0xFF8B5CF6), // Purple
    ),
    WebApp(
      id: 'chatbot_ai',
      name: 'Chatbot AI',
      port: 8080,
      icon: Icons.smart_toy_rounded,
      description: 'AI Assistant Chatbot',
      color: Color(0xFF22C55E), // Green
      gradientColor: Color(0xFF10B981), // Emerald
    ),
    WebApp(
      id: 'looker_studio',
      name: 'Looker Studio',
      port: 0, // Uses externalUrl instead
      icon: Icons.analytics_rounded,
      description: 'Analytics Dashboard',
      color: Color(0xFFF59E0B), // Amber
      gradientColor: Color(0xFFF97316), // Orange
      isExternal: false, // Load in iframe using embed URL
      externalUrl: lookerStudioUrl,
    ),
    WebApp(
      id: 'idx_financials',
      name: 'IDX Financials',
      port: 0,
      icon: Icons.admin_panel_settings_rounded,
      description: 'Admin Dashboard',
      color: Color(0xFF6366F1), // Indigo
      gradientColor: Color(0xFF8B5CF6), // Purple
      isExternal: true, // Open in new tab to preserve login session
      externalUrl: 'https://admin.idxfinancials.com/',
    ),
  ];

  /// Get a WebApp by its ID
  static WebApp? getWebAppById(String id) {
    try {
      return webApps.firstWhere((app) => app.id == id);
    } catch (_) {
      return null;
    }
  }

  /// Get the total number of configured web apps
  static int get webAppCount => webApps.length;
}
