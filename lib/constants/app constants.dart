import 'package:flutter/material.dart';

class AppColors {
  static const bg = Color(0xFF080C18);
  static const surface = Color(0xFF111827);
  static const surface2 = Color(0xFF1A2235);
  static const accent = Color(0xFF00E5A0);
  static const accentBlue = Color(0xFF0099FF);
  static const accentOrange = Color(0xFFFF6B35);
  static const text = Color(0xFFF0F4FF);
  static const muted = Color(0xFF6B7A99);
  static const border = Color(0x12FFFFFF);
  static const success = Color(0xFF00C87A);
  static const error = Color(0xFFFF4757);

  static const gradientGreen = LinearGradient(
    colors: [Color(0xFF00E5A0), Color(0xFF00C87A)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const gradientBlue = LinearGradient(
    colors: [Color(0xFF0099FF), Color(0xFF0066CC)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const gradientCard = LinearGradient(
    colors: [Color(0xFF00C87A), Color(0xFF0077CC)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
}

class AppConfig {
  // ⚠️ Change this to your IP
  static const baseUrl = 'http://10.0.2.2:8000';
  static const apiUrl = '$baseUrl/api';
}
