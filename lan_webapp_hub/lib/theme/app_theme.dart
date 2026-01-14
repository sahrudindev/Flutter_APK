import 'package:flutter/material.dart';

/// Fresh Light Theme with Ocean Blue Color Palette
/// 
/// Color Palette: White + Ocean Blue + Soft accents
/// Clean, modern, and easy on the eyes for mobile use
/// 
class AppTheme {
  // ═══════════════════════════════════════════════════════════════════════════
  // OCEAN BLUE COLOR PALETTE
  // Fresh, clean, professional look
  // ═══════════════════════════════════════════════════════════════════════════
  
  // Primary palette (Ocean Blue)
  static const Color primaryColor = Color(0xFF0EA5E9);      // Sky Blue
  static const Color primaryLight = Color(0xFF38BDF8);      // Light Sky Blue
  static const Color primaryDark = Color(0xFF0284C7);       // Deep Sky Blue
  
  // Secondary palette (Teal/Cyan)
  static const Color secondaryColor = Color(0xFF14B8A6);    // Teal
  static const Color secondaryLight = Color(0xFF2DD4BF);    // Light Teal
  
  // Accent (Warm accent for contrast)
  static const Color accentColor = Color(0xFF6366F1);       // Indigo
  static const Color accentLight = Color(0xFF818CF8);       // Light Indigo
  
  // ═══════════════════════════════════════════════════════════════════════════
  // BACKGROUND SYSTEM (Clean Light colors)
  // ═══════════════════════════════════════════════════════════════════════════
  
  static const Color backgroundColor = Color(0xFFF8FAFC);   // Soft White
  static const Color surfaceColor = Color(0xFFFFFFFF);      // Pure White
  static const Color cardColor = Color(0xFFFFFFFF);         // Card White
  static const Color cardColorLight = Color(0xFFF1F5F9);    // Light Gray Card
  
  // ═══════════════════════════════════════════════════════════════════════════
  // TEXT HIERARCHY
  // ═══════════════════════════════════════════════════════════════════════════
  
  static const Color textPrimary = Color(0xFF0F172A);       // Dark Slate
  static const Color textSecondary = Color(0xFF64748B);     // Slate Gray
  static const Color textMuted = Color(0xFF94A3B8);         // Light Slate
  static const Color textAccent = Color(0xFF0369A1);        // Ocean Blue Text
  
  // ═══════════════════════════════════════════════════════════════════════════
  // STATUS COLORS
  // ═══════════════════════════════════════════════════════════════════════════
  
  static const Color successColor = Color(0xFF10B981);      // Emerald Green
  static const Color successLight = Color(0xFF34D399);
  static const Color errorColor = Color(0xFFEF4444);        // Red
  static const Color errorLight = Color(0xFFF87171);
  static const Color warningColor = Color(0xFFF59E0B);      // Amber
  static const Color warningLight = Color(0xFFFBBF24);
  
  // ═══════════════════════════════════════════════════════════════════════════
  // PREMIUM GRADIENTS (Ocean themed)
  // ═══════════════════════════════════════════════════════════════════════════
  
  // Main brand gradient (Ocean Blue)
  static const LinearGradient primaryGradient = LinearGradient(
    colors: [
      Color(0xFF0EA5E9),  // Sky Blue
      Color(0xFF06B6D4),  // Cyan
      Color(0xFF14B8A6),  // Teal
    ],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
  
  // Subtle card gradient
  static const LinearGradient cardGradient = LinearGradient(
    colors: [
      Color(0xFFFFFFFF),
      Color(0xFFF8FAFC),
    ],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
  
  // Aurora gradient (for special elements)
  static const LinearGradient auroraGradient = LinearGradient(
    colors: [
      Color(0xFF0EA5E9),  // Sky Blue
      Color(0xFF8B5CF6),  // Violet
      Color(0xFFEC4899),  // Pink
    ],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
  
  // Fresh morning gradient
  static const LinearGradient sunsetGradient = LinearGradient(
    colors: [
      Color(0xFF14B8A6),  // Teal
      Color(0xFF10B981),  // Emerald
    ],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
  
  // Cool ocean gradient
  static const LinearGradient oceanGradient = LinearGradient(
    colors: [
      Color(0xFF0EA5E9),  // Sky Blue
      Color(0xFF3B82F6),  // Blue
    ],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
  
  // Glow gradient for status card
  static const LinearGradient glowGradient = LinearGradient(
    colors: [
      Color(0xFF0EA5E9),  // Sky Blue
      Color(0xFF14B8A6),  // Teal
    ],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  // ═══════════════════════════════════════════════════════════════════════════
  // WEBAPP CARD GRADIENTS
  // ═══════════════════════════════════════════════════════════════════════════
  
  static const LinearGradient webAppAGradient = LinearGradient(
    colors: [Color(0xFF0EA5E9), Color(0xFF0284C7)], // Sky Blue → Deep Blue
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
  
  static const LinearGradient webAppBGradient = LinearGradient(
    colors: [Color(0xFF14B8A6), Color(0xFF0D9488)], // Teal → Dark Teal
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
  
  static const LinearGradient webAppCGradient = LinearGradient(
    colors: [Color(0xFF6366F1), Color(0xFF4F46E5)], // Indigo → Dark Indigo
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  // ═══════════════════════════════════════════════════════════════════════════
  // THEME DATA - LIGHT THEME
  // ═══════════════════════════════════════════════════════════════════════════

  static ThemeData get darkTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      primaryColor: primaryColor,
      scaffoldBackgroundColor: backgroundColor,
      
      // Color scheme
      colorScheme: const ColorScheme.light(
        primary: primaryColor,
        secondary: secondaryColor,
        tertiary: accentColor,
        surface: surfaceColor,
        error: errorColor,
        onPrimary: Colors.white,
        onSecondary: Colors.white,
        onSurface: textPrimary,
        onError: Colors.white,
      ),
      
      // AppBar theme
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.transparent,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: true,
        iconTheme: IconThemeData(color: textPrimary),
        titleTextStyle: TextStyle(
          color: textPrimary,
          fontSize: 20,
          fontWeight: FontWeight.w600,
          letterSpacing: 0.5,
        ),
      ),
      
      // Card theme
      cardTheme: CardTheme(
        color: cardColor,
        elevation: 2,
        shadowColor: primaryColor.withOpacity(0.1),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
      ),
      
      // Elevated button theme
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: primaryColor,
          foregroundColor: Colors.white,
          elevation: 2,
          shadowColor: primaryColor.withOpacity(0.4),
          padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
          textStyle: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            letterSpacing: 0.5,
          ),
        ),
      ),
      
      // Input decoration theme
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: cardColorLight,
        contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(color: primaryColor.withOpacity(0.2), width: 1),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: primaryColor, width: 2),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: errorColor, width: 1),
        ),
        hintStyle: const TextStyle(color: textMuted),
        labelStyle: const TextStyle(color: textSecondary),
      ),
      
      // Text theme
      textTheme: const TextTheme(
        displayLarge: TextStyle(
          color: textPrimary,
          fontSize: 34,
          fontWeight: FontWeight.bold,
          letterSpacing: -1,
        ),
        displayMedium: TextStyle(
          color: textPrimary,
          fontSize: 28,
          fontWeight: FontWeight.bold,
          letterSpacing: -0.5,
        ),
        headlineLarge: TextStyle(
          color: textPrimary,
          fontSize: 24,
          fontWeight: FontWeight.w600,
        ),
        headlineMedium: TextStyle(
          color: textPrimary,
          fontSize: 20,
          fontWeight: FontWeight.w600,
        ),
        titleLarge: TextStyle(
          color: textPrimary,
          fontSize: 18,
          fontWeight: FontWeight.w600,
        ),
        titleMedium: TextStyle(
          color: textPrimary,
          fontSize: 16,
          fontWeight: FontWeight.w500,
        ),
        bodyLarge: TextStyle(
          color: textSecondary,
          fontSize: 16,
          height: 1.5,
        ),
        bodyMedium: TextStyle(
          color: textSecondary,
          fontSize: 14,
          height: 1.5,
        ),
        labelLarge: TextStyle(
          color: textPrimary,
          fontSize: 14,
          fontWeight: FontWeight.w600,
          letterSpacing: 0.5,
        ),
      ),
      
      // Icon theme
      iconTheme: const IconThemeData(
        color: textSecondary,
        size: 24,
      ),
      
      // Divider theme
      dividerTheme: DividerThemeData(
        color: primaryColor.withOpacity(0.1),
        thickness: 1,
      ),
      
      // Snackbar theme
      snackBarTheme: SnackBarThemeData(
        backgroundColor: textPrimary,
        contentTextStyle: const TextStyle(color: Colors.white),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(14),
        ),
        behavior: SnackBarBehavior.floating,
      ),
      
      // Bottom navigation
      bottomNavigationBarTheme: const BottomNavigationBarThemeData(
        backgroundColor: surfaceColor,
        selectedItemColor: primaryColor,
        unselectedItemColor: textMuted,
      ),
    );
  }
}
