import 'package:flutter/material.dart';

final lightTheme = ThemeData(
  brightness: Brightness.light,
  useMaterial3: true,
  scaffoldBackgroundColor: const Color(0xFFF7F7F7),
  primaryColor: const Color.fromARGB(255, 252, 253, 255),
  textSelectionTheme: TextSelectionThemeData(
    cursorColor: Colors.green,
    selectionColor: Colors.lightBlueAccent,
    selectionHandleColor: Colors.blue,
  ),

  appBarTheme: const AppBarTheme(
    backgroundColor: Colors.white,
    foregroundColor: Color(0xFF002B5B),
    elevation: 0,
  ),

  iconTheme: const IconThemeData(color: Colors.black87),

  textTheme: const TextTheme(
    bodyLarge: TextStyle(color: Colors.black87),
    bodyMedium: TextStyle(color: Colors.black87),
    labelLarge: TextStyle(color: Colors.black87),
  ),

  cardColor: Colors.white,
  drawerTheme: const DrawerThemeData(backgroundColor: Colors.white),

  inputDecorationTheme: InputDecorationTheme(
    border: InputBorder.none,
    hintStyle: const TextStyle(color: Colors.black54),
    filled: true,
    fillColor: Colors.white,
    contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
  ),

  switchTheme: SwitchThemeData(
    thumbColor: WidgetStateProperty.resolveWith<Color>(
      (states) =>
          states.contains(WidgetState.selected) ? Colors.blue : Colors.grey,
    ),
    trackColor: WidgetStateProperty.resolveWith<Color>(
      (states) => states.contains(WidgetState.selected)
          ? Colors.lightBlue
          : Colors.grey.shade400,
    ),
  ),

  dropdownMenuTheme: DropdownMenuThemeData(
    textStyle: const TextStyle(color: Colors.black87),
    menuStyle: const MenuStyle(
      backgroundColor: WidgetStatePropertyAll(Colors.white),
    ),
  ),

  colorScheme: const ColorScheme.light(
    primary: Color(0xFFFFFFFF),
    secondary: Color(0xFFF0F0F0),
    onSurface: Color(0xFF002B5B),
    surface: Colors.white,
    onTertiaryFixed: Color(0xFF002B5B),
    onPrimaryFixed: Colors.black,
  ),
);
