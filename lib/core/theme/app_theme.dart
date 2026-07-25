import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {

  static ThemeData lightTheme = ThemeData(

    scaffoldBackgroundColor: const Color(0xFFFCE4EC),

    textTheme: GoogleFonts.dmSerifDisplayTextTheme(
      ThemeData.light().textTheme,
    ).apply(
      bodyColor: const Color.fromARGB(255, 83, 0, 46),
      displayColor: const Color.fromARGB(255, 83, 0, 46),
    ).copyWith(
      labelLarge: GoogleFonts.poppins(
        fontSize: 16,
        color: Colors.white,
        fontWeight: FontWeight.w600,
      ),
    ),
    appBarTheme: AppBarTheme(
      backgroundColor: Colors.transparent,
      elevation: 0,
      iconTheme: const IconThemeData(color: Color.fromARGB(255, 83, 0, 46)),
      titleTextStyle: GoogleFonts.dmSerifDisplay(
        fontSize: 16,
        color: const Color.fromARGB(255, 83, 0, 46),
        fontWeight: FontWeight.w400,
      ),
      toolbarTextStyle: GoogleFonts.dmSerifDisplay(
        fontSize: 13,
        color: const Color.fromARGB(255, 83, 0, 46),
      ),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: const Color(0xFFF48FB1),
        textStyle: GoogleFonts.poppins(
          fontSize: 15,
          fontWeight: FontWeight.w600,
          color: Colors.white,
        ),
      ),
    ),
  );
}