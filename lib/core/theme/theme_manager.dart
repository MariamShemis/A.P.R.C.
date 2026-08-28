import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import '../costants/color_manager.dart';

class ThemeManager {
  static ThemeData light = ThemeData(
    useMaterial3: true,
    brightness: Brightness.light,
    primaryColor: ColorManager.primaryColor,
    scaffoldBackgroundColor: ColorManager.background,

    colorScheme: const ColorScheme.light(
      primary: ColorManager.primaryColor,
      onPrimary: ColorManager.white,
      secondary: ColorManager.secondary,
      onSecondary: ColorManager.blackText,
      surface: ColorManager.surface,
      onSurface: ColorManager.blackText,
      error: ColorManager.error,
      onError: ColorManager.white,
    ),

    appBarTheme: AppBarTheme(
      backgroundColor: Colors.transparent,
      elevation: 0,
      scrolledUnderElevation: 0,
      centerTitle: true,
      iconTheme: const IconThemeData(color: ColorManager.primaryColor),
      titleTextStyle: GoogleFonts.inter(
        color: ColorManager.primaryColor,
        fontSize: 20.sp,
        fontWeight: FontWeight.bold,
      ),
    ),

    cardTheme: CardThemeData(
      color: ColorManager.white,
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: const BorderSide(color: ColorManager.greyBorder, width: 1),
      ),
    ),

    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: ColorManager.primaryColor,
        foregroundColor: ColorManager.white,
        elevation: 0,
        minimumSize: const Size(double.infinity, 52),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
      ),
    ),

    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        foregroundColor: ColorManager.primaryColor,
        minimumSize: const Size(double.infinity, 52),
        side: const BorderSide(color: ColorManager.primaryColor, width: 1.2),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
      ),
    ),

    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: ColorManager.white,
      contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),

      hintStyle: const TextStyle(color: ColorManager.greyMedium, fontSize: 14),
      labelStyle: const TextStyle(color: ColorManager.greyDark, fontSize: 14),
      floatingLabelStyle: const TextStyle(
        color: ColorManager.primaryColor,
        fontSize: 14,
        fontWeight: FontWeight.w600,
      ),
      prefixIconColor: ColorManager.greyMedium,
      suffixIconColor: ColorManager.greyMedium,
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: const BorderSide(color: ColorManager.greyBorder, width: 1.0),
      ),

      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: const BorderSide(
          color: ColorManager.primaryColor,
          width: 1.5,
        ),
      ),

      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: const BorderSide(color: ColorManager.error, width: 1.0),
      ),

      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: const BorderSide(color: ColorManager.error, width: 1.5),
      ),

      errorStyle: const TextStyle(
        color: ColorManager.error,
        fontSize: 12,
        fontWeight: FontWeight.w500,
      ),
    ),

    textTheme: const TextTheme(
      headlineLarge: TextStyle(
        fontSize: 28,
        fontWeight: FontWeight.bold,
        color: ColorManager.blackText,
      ),
      headlineMedium: TextStyle(
        fontSize: 24,
        fontWeight: FontWeight.bold,
        color: ColorManager.blackText,
      ),
      titleMedium: TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.w600,
        color: ColorManager.blackText,
      ),
      bodyLarge: TextStyle(fontSize: 16, color: ColorManager.blackText),
      bodyMedium: TextStyle(fontSize: 14, color: ColorManager.greyDark),
      bodySmall: TextStyle(fontSize: 12, color: ColorManager.greyMedium),
      labelLarge: TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.bold,
        color: ColorManager.white,
      ),
    ),

    bottomNavigationBarTheme: const BottomNavigationBarThemeData(
      elevation: 4,
      backgroundColor: ColorManager.white,
      selectedItemColor: ColorManager.primaryColor,
      unselectedItemColor: ColorManager.greyMedium,
      type: BottomNavigationBarType.fixed,
      showSelectedLabels: false,
      showUnselectedLabels: false,
    ),
  );
}