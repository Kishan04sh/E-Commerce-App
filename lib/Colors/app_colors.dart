import 'package:flutter/material.dart';

class AppColors {
  static const Color lightpink = Color(0xffFF8C9E);
  static const Color lightyellow = Color(0xffFFDA76);
  static const Color pink = Color(0xffFF4E88);
  static const Color gray = Color(0xffB4D6CD);
  static const Color perpeal = Color(0xffC8A1E0);
  static const Color sky = Color(0xffD1E9F6);
  static const Color lightred = Color(0xffF1D3CE);

  static const Color primaryColor = Colors.blue;
  static const Color secondaryColor = Colors.green;
  ///////////////////////////////////////////////
  static const Color red = const Color(0xffc70000);
  static const Color blue = const Color(0xff007bff);

  static const Color linkColor = Color.fromARGB(255, 2, 105, 231);
   static const Color lightWhiteBg = Color.fromARGB(255, 243, 244, 245);

  static const MaterialColor myThemeColor = MaterialColor(
    0xFFFFB300,
    <int, Color>{
        50: Color(0xFFFFF8E1),
      100: Color(0xFFFFECB3),
      200: Color(0xFFFFE082),
      300: Color(0xFFFFD54F),
      400: Color(0xFFFFCA28),
      500: Color(0xFFFFC107), // This is the primary color
      600: Color(0xFFFFB300),
      700: Color(0xFFFFA000),
      800: Color(0xFFFF8F00),
      900: Color(0xFFFF6F00),
    },
  );
}




/*
ReadMoreText ReadMoreText(
String data, {
Key? key,
String trimExpandedText = 'show less',
String trimCollapsedText = 'read more',
Color? colorClickableText,
int trimLength = 240,
int trimLines = 2,
TrimMode trimMode = TrimMode.Length,
TextStyle? style,
TextAlign? textAlign,
TextDirection? textDirection,
Locale? locale,
double? textScaleFactor,
String? semanticsLabel,
TextStyle? moreStyle,
TextStyle? lessStyle,
String delimiter = _kEllipsis + ' ',
TextStyle? delimiterStyle,
dynamic Function(bool)? callback,
})

*/
// using more read text