import 'package:flutter/material.dart';
import 'package:lista_spesa/util/text_theme.dart';

class AppTheme{
  AppTheme._();
  
  static ThemeData lightMode = ThemeData(
    useMaterial3: true,
    colorScheme: const ColorScheme.light(
      brightness: Brightness.light, 
      primary: Colors.grey, 
      onPrimary: Colors.black,
      error: Colors.red, 
      onError: Colors.white,
    ),
    scaffoldBackgroundColor: Colors.white,
    drawerTheme: DrawerThemeData(
      backgroundColor: Colors.grey.shade200
    ),
    primaryColor: Colors.grey.shade300,
    brightness: Brightness.light,
    floatingActionButtonTheme: FloatingActionButtonThemeData(
      backgroundColor: Colors.grey.shade300,
      foregroundColor: Colors.black
    ),
    textTheme: AppTextTheme.lightTextMode,
    iconTheme: const IconThemeData(color: Colors.black),
    appBarTheme: AppBarTheme(
      color: Colors.grey.shade300,
    ),
    
  );

  static ThemeData darkMode = ThemeData(
    useMaterial3: true,
    colorScheme: const ColorScheme.dark(
      brightness: Brightness.dark, 
      primary: Colors.grey, 
      onPrimary: Colors.white,
      error: Colors.red, 
      onError: Colors.white,
      surface: Colors.grey,
      onSurface: Colors.white,
    ),
    scaffoldBackgroundColor: Colors.grey.shade700,
    primaryColor: Colors.grey.shade700,
    brightness: Brightness.dark,
    drawerTheme: DrawerThemeData(
      backgroundColor: Colors.grey.shade900
    ),
    floatingActionButtonTheme: FloatingActionButtonThemeData(
      backgroundColor: Colors.grey.shade900,
      foregroundColor: Colors.white,
    ),
    textTheme: AppTextTheme.darkTextMode,
    iconTheme: const IconThemeData(color: Colors.white),
    appBarTheme: AppBarTheme(
      color: Colors.grey.shade900,
    ),

  );
}