import 'package:flutter/material.dart';

ThemeData light = ThemeData(
  // fontFamily: AppConstants.fontFamily,
  primaryColor: const Color.fromRGBO(99, 60, 167, 1),
  secondaryHeaderColor: const Color.fromARGB(255, 207, 205, 212),
  brightness: Brightness.light,
  cardColor: Colors.white,
  focusColor: const Color(0xFFC3CAD9),
  hintColor: const Color(0xFF52575C),
  canvasColor: const Color(0xFFFCFCFC),
  shadowColor: Colors.grey[300],
  textTheme: const TextTheme(bodyMedium: TextStyle(color: Color(0xFF002349))),
  popupMenuTheme: const PopupMenuThemeData(
      color: Colors.white, surfaceTintColor: Colors.white),
  dialogTheme: const DialogTheme(surfaceTintColor: Colors.white),
    floatingActionButtonTheme: const FloatingActionButtonThemeData(
      backgroundColor:  Color.fromRGBO(230, 202, 179, 1),
      foregroundColor: Colors.white,
    ),
  appBarTheme: AppBarTheme(
    backgroundColor: Colors.grey[200],
    elevation: 0,
    shape: const Border(bottom: BorderSide(color: Colors.grey, width: 0.3)),
    centerTitle: true,
    titleTextStyle: const TextStyle(
      color: Color.fromARGB(255, 0, 0, 0),
      fontSize: 20,
      fontWeight: FontWeight.bold,
    ),
    iconTheme: const IconThemeData(color: Color.fromRGBO(99, 60, 167, 1)),
  ),
  colorScheme: ColorScheme(
    brightness: Brightness.light,
    primary:const Color.fromRGBO(99, 60, 167, 1),
    onPrimary:const Color.fromRGBO(99, 60, 167, 1),
    secondary: const Color(0xFFEFE6FE),
    onSecondary: const Color(0xFFEFE6FE),
    error: Colors.redAccent,
    onError: Colors.redAccent,
    surface: Colors.white,
    onSurface: const Color(0xFF002349),
    shadow: Colors.grey[300],
  ),
);
