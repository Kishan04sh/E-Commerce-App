import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../Colors/app_colors.dart';

class AppFonts {
  static TextTheme get textTheme {
    return TextTheme(
      displayLarge:
          GoogleFonts.labrada(fontSize: 25.0, fontWeight: FontWeight.bold),

      displayMedium:
          GoogleFonts.labrada(fontSize: 24.0, fontWeight: FontWeight.bold),

      displaySmall:
          GoogleFonts.labrada(fontSize: 20.0, fontWeight: FontWeight.bold),

      headlineMedium:
          GoogleFonts.labrada(fontSize: 19.0, fontWeight: FontWeight.bold, color: Colors.black87),

      //////////////////////////////
      headlineSmall: GoogleFonts.labrada(
        fontSize: 20,
        fontWeight: FontWeight.w500,
        color: AppColors.myThemeColor[900],
        letterSpacing: 1.5,
      ),

      // using title of home bar
      titleLarge: GoogleFonts.labrada(
          fontWeight: FontWeight.w500,
          color: AppColors.lightWhiteBg,
          fontSize: 19),

      bodyLarge: GoogleFonts.labrada(fontSize: 18.0),

      bodyMedium: GoogleFonts.labrada(fontSize: 12.0, color: AppColors.lightWhiteBg,),

      titleMedium: GoogleFonts.labrada(
          fontSize: 16.0, color: Colors.black, fontWeight: FontWeight.w500),

      ///////////// using body part
      titleSmall: GoogleFonts.labrada(
          fontSize: 15, color: Colors.black, fontWeight: FontWeight.w500),

      bodySmall: GoogleFonts.labrada(
          fontSize: 14.0, color: Colors.black, fontWeight: FontWeight.w400),

///////////////////// using vinaigrette of bottom
      labelLarge: GoogleFonts.labrada(fontSize: 13.0, fontWeight: FontWeight.bold,),

      labelSmall: GoogleFonts.labrada(
          fontSize: 12, color: Colors.black, fontWeight: FontWeight.w400),
    );
  }
}
