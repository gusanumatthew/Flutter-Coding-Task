import 'package:coding_task/core/utils/colors.dart';
import 'package:coding_task/gen/fonts.gen.dart';
import 'package:flutter/material.dart';

class AppTheme {
  AppTheme._();

  static ThemeData lightTheme = _themeData(_lightColorScheme);

  static _themeData(ColorScheme colorScheme) => ThemeData(
    appBarTheme: _appBarTheme(colorScheme),
    brightness: colorScheme.brightness,
    scaffoldBackgroundColor: AppColors.white,
    iconTheme: _iconThemeData(colorScheme),
    colorScheme: colorScheme,
    textTheme: _textTheme(colorScheme),
  );

  static final ColorScheme _lightColorScheme = const ColorScheme.light()
      .copyWith(
        primary: AppColors.primaryColor,
        secondary: AppColors.secondaryColor,
        onPrimary: AppColors.black,
        surface: AppColors.white,
      );

  static AppBarTheme _appBarTheme(ColorScheme colorScheme) =>
      AppBarTheme(backgroundColor: colorScheme.onSurface);

  static IconThemeData _iconThemeData(ColorScheme colorScheme) =>
      IconThemeData(color: colorScheme.onPrimary);

  static TextTheme _textTheme(ColorScheme colorScheme) => TextTheme(
    bodyMedium: TextStyle(
      fontSize: 15,
      fontWeight: FontWeight.w400,
      color: AppColors.white,
      fontFamily: FontFamily.aeonik,
    ),
    titleSmall: TextStyle(
      fontSize: 32,
      fontWeight: FontWeight.w700,
      color: AppColors.white,
      fontFamily: FontFamily.aeonik,
    ),
    bodySmall: TextStyle(
      fontSize: 12,
      fontWeight: FontWeight.w400,
      color: AppColors.white,
      fontFamily: FontFamily.aeonik,
    ),
    bodyLarge: TextStyle(
      fontSize: 22,
      fontWeight: FontWeight.w700,
      color: AppColors.white,
      fontFamily: FontFamily.aeonik,
    ),
  );
}
