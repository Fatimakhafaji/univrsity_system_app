import 'package:flutter/material.dart';

/// ألوان تطبيق جامعة بلاد الرافدين
class UniversityColors {
  // الألوان الأساسية
  static const Color primaryGreen = Color(0xFF4CAF50);
  static const Color lightGreen = Color.fromRGBO(129, 199, 132, 1);
  static const Color darkGreen = Color.fromARGB(255, 27, 66, 32);

  // ألوان الخلفية
  static const Color backgroundColor = Color(0xFFDDEDEE);
  static const Color cardBackground = Color.fromRGBO(105, 190, 148, 1);
  static const Color white = Color(0xFFFFFFFF);

  // ألوان النصوص
  static const Color textDark = Color.fromARGB(255, 27, 66, 32);
  static const Color textLight = Color.fromARGB(255, 51, 160, 118);

  // ألوان إضافية
  static const Color transparent = Colors.transparent;
}

/// ثيمات تطبيق جامعة بلاد الرافدين
class UniversityTheme {
  /// الثيم الفاتح للتطبيق
  static ThemeData get lightTheme {
    return ThemeData(
      primarySwatch: Colors.green,
      primaryColor: UniversityColors.primaryGreen,
      scaffoldBackgroundColor: UniversityColors.backgroundColor,

      // ثيم شريط التطبيق
      appBarTheme: const AppBarTheme(
        backgroundColor: UniversityColors.primaryGreen,
        foregroundColor: UniversityColors.white,
        elevation: 0,
        centerTitle: true,
      ),

      // ثيم الأزرار المرفوعة
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: UniversityColors.primaryGreen,
          foregroundColor: UniversityColors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(25),
          ),
          padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 30),
        ),
      ),

      // ثيم حقول الإدخال
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: UniversityColors.white,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(25),
          borderSide: BorderSide.none,
        ),
        contentPadding: const EdgeInsets.symmetric(
          vertical: 15,
          horizontal: 20,
        ),
      ),

      // ثيم البطاقات
      cardTheme: CardTheme(
        color: UniversityColors.cardBackground,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
        elevation: 2,
      ),
    );
  }
}
