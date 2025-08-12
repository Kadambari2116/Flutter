import 'package:flutter/material.dart';

final darkTheme = ThemeData(
  brightness: Brightness.dark,
  useMaterial3: true,
  scaffoldBackgroundColor: const Color(0xFF1C1C1E),
  primaryColor: const Color(0xFF6CAEFF),

  appBarTheme: const AppBarTheme(
    backgroundColor: Color(0xFF1F1F1F),
    foregroundColor: Colors.white,
    elevation: 0,
  ),

  iconTheme: const IconThemeData(color: Colors.white70),

  textTheme: const TextTheme(
    bodyLarge: TextStyle(color: Colors.white),
    bodyMedium: TextStyle(color: Colors.white70),
    labelLarge: TextStyle(color: Colors.white),
  ),

  cardColor: const Color(0xFF2C2C2E),
  drawerTheme: const DrawerThemeData(backgroundColor: Color(0xFF2C2C2E)),

  inputDecorationTheme: InputDecorationTheme(
    border: InputBorder.none,
    hintStyle: const TextStyle(color: Colors.white54),
    filled: true,
    fillColor: const Color(0xFF2C2C2E),
    contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
  ),

  switchTheme: SwitchThemeData(
    thumbColor: WidgetStateProperty.resolveWith<Color>(
      (states) =>
          states.contains(WidgetState.selected) ? Colors.blue : Colors.grey,
    ),
    trackColor: WidgetStateProperty.resolveWith<Color>(
      (states) =>
          states.contains(WidgetState.selected) ? Colors.blue : Colors.grey,
    ),
  ),

  dropdownMenuTheme: DropdownMenuThemeData(
    textStyle: const TextStyle(color: Colors.white),
    menuStyle: const MenuStyle(
      backgroundColor: WidgetStatePropertyAll(Color(0xFF2C2C2E)),
    ),
  ),

  colorScheme: const ColorScheme.dark(
    primary: Color(0xFF6CAEFF),
    secondary: Color(0xFF2C2C2E),
    onSurface: Color(0xFF1C1C1E),
    surface: Color(0xFF2C2C2E),
    onTertiaryFixed: Colors.white,
    onPrimaryFixed: Colors.grey,
  ),
);
