import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppThemes {

  AppThemes._();

  static ThemeData lightTheme = ThemeData(brightness: Brightness.light);
  static ThemeData darkTheme = ThemeData(brightness: Brightness.dark);
}

const darkblue = Color(0xFF0A0E21);
const blue = Color(0XFF0066ff);
const lightgray = Color(0xFF808080);

TextStyle regular = GoogleFonts.poppins(fontWeight: FontWeight.w400);
