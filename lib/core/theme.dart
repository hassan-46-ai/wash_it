import 'package:flutter/material.dart';

const kPrimary = Color(0xFF0063CF);
const kDeep = Color(0xFF002D63);
const kAccent = Color(0xFF45D4FF);
const kGold = Color(0xFFFFC83D);

ThemeData buildTheme() {
  final base = ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,
    colorScheme: ColorScheme.fromSeed(seedColor: kPrimary, brightness: Brightness.dark),
    scaffoldBackgroundColor: Colors.transparent,
  );
  return base.copyWith(
    textTheme: base.textTheme
        .apply(bodyColor: Colors.white, displayColor: Colors.white)
        .copyWith(bodyMedium: const TextStyle(fontSize: 14.5, height: 1.35, color: Colors.white)),
    snackBarTheme: SnackBarThemeData(
      behavior: SnackBarBehavior.floating,
      backgroundColor: kDeep,
      contentTextStyle: const TextStyle(color: Colors.white),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
    ),
    chipTheme: ChipThemeData(
      backgroundColor: Colors.white.withOpacity(.12),
      selectedColor: Colors.white,
      checkmarkColor: kPrimary,
      side: BorderSide(color: Colors.white.withOpacity(.3)),
      shape: const StadiumBorder(),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        foregroundColor: Colors.white,
        minimumSize: const Size(0, 48),
        side: const BorderSide(color: Colors.white54),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      ),
    ),
    dividerTheme: const DividerThemeData(color: Colors.white24),
  );
}
