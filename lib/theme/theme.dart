import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'color_constants.dart';

// Our light/Primary Theme
ThemeData themeData(BuildContext context) {
  return ThemeData(
    appBarTheme: appBarTheme,
    primaryColor: kPrimaryColor,
    scaffoldBackgroundColor: Colors.white,
    //整个视窗背景色
    colorScheme: ColorScheme.light(
      secondary: kSecondaryLightColor,
      // on light theme surface = Colors.white by default
    ),

    iconTheme: IconThemeData(color: kBodyTextColorLight),

    primaryIconTheme: IconThemeData(color: kPrimaryIconLightColor),
    textTheme: GoogleFonts.quicksandTextTheme().copyWith(
      bodySmall: GoogleFonts.quicksand().copyWith(color: kBodyTextColorLight),
      bodyMedium: GoogleFonts.quicksand().copyWith(
        color: kBodyTextColorLight,
        fontWeight: FontWeight.bold,
      ),
      bodyLarge: GoogleFonts.quicksand().copyWith(
        color: kTitleTextLightColor,
        fontSize: 20,
      ),
    ),
  );
}

// Dark Them
ThemeData darkThemeData(BuildContext context) {
  return ThemeData.dark().copyWith(
    primaryColor: kPrimaryColor,

    scaffoldBackgroundColor: Color(0xFF0D0C0E),
    appBarTheme: appBarTheme,
    colorScheme: ColorScheme.light(
      secondary: kSecondaryDarkColor,
      surface: kSurfaceDarkColor,
    ),

    iconTheme: IconThemeData(color: kBodyTextColorDark),

    primaryIconTheme: IconThemeData(color: kPrimaryIconDarkColor),
    textTheme: GoogleFonts.latoTextTheme().copyWith(
      bodySmall: TextStyle(color: kBodyTextColorDark),
      bodyMedium: TextStyle(color: kTitleTextDarkColor, fontSize: 32),
      bodyLarge: TextStyle(color: kTitleTextDarkColor, fontSize: 80),
    ),
  );
}

AppBarTheme appBarTheme = AppBarTheme(color: Colors.transparent, elevation: 0);
