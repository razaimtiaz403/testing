import 'package:flutter/material.dart';

class AppTextStyles {
  static const TextStyle bold12 = TextStyle(
    fontFamily: 'Mulish',
    fontSize: 12,
    fontWeight: FontWeight.w700,
    color: Colors.black,
  );

  static const TextStyle regular12 = TextStyle(
    fontFamily: 'Mulish',
    fontSize: 12,
    fontWeight: FontWeight.w400,
    color: Colors.black,
  );

  static const TextStyle medium14 = TextStyle(
    fontFamily: 'Mulish',
    fontSize: 14,
    fontWeight: FontWeight.w500,
    color: Colors.black,
  );

  static const TextStyle semiBold16 = TextStyle(
    fontFamily: 'Mulish',
    fontSize: 16,
    fontWeight: FontWeight.w600,
    color: Colors.black,
  );

  static TextTheme get textTheme => const TextTheme(
    bodyMedium: regular12,
    bodyLarge: semiBold16,
    titleMedium: bold12,
  );
}
