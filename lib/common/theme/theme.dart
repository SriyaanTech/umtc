import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'colors.dart';

final themeAppbar = AppBarTheme(
  centerTitle: true,
  elevation: 0,
  backgroundColor: kPrimary,
);

final tabBarTheme = TabBarThemeData(
  indicatorSize: TabBarIndicatorSize.label,
  unselectedLabelColor: Colors.black54,
  labelColor: kPrimary,
);

final dividerTheme = const DividerThemeData().copyWith(
  thickness: 1.2,
  indent: 75,
);

// LIGHT THEME
ThemeData lightTheme(BuildContext context) {
  final baseTheme = ThemeData.light();

  return baseTheme.copyWith(
    primaryColor: kPrimary,
    scaffoldBackgroundColor: Colors.white,

    appBarTheme: themeAppbar,

    tabBarTheme: tabBarTheme,

    dividerTheme: dividerTheme.copyWith(
      color: Colors.black12,
    ),

    iconTheme: IconThemeData(
      color: kIconLight,
    ),

    textTheme: GoogleFonts.poppinsTextTheme(
      baseTheme.textTheme,
    ).apply(
      bodyColor: Colors.black,
      displayColor: Colors.black,
    ),

    textSelectionTheme: TextSelectionThemeData(
      cursorColor: kPrimary,
      selectionColor: kPrimary.withOpacity(0.25),
      selectionHandleColor: kPrimary,
    ),

    visualDensity: VisualDensity.adaptivePlatformDensity,
  );
}

// DARK THEME
ThemeData darkTheme(BuildContext context) {
  final baseTheme = ThemeData.dark();

  return baseTheme.copyWith(
    primaryColor: kPrimary,
    scaffoldBackgroundColor: Colors.black,

    appBarTheme: themeAppbar.copyWith(
      backgroundColor: kAppbarDark,
    ),

    iconTheme: const IconThemeData(
      color: Colors.black,
    ),

    dividerTheme: dividerTheme.copyWith(
      color: Colors.white54,
    ),

    textTheme: GoogleFonts.poppinsTextTheme(
      baseTheme.textTheme,
    ).apply(
      bodyColor: Colors.white,
      displayColor: Colors.white,
    ),

    textSelectionTheme: TextSelectionThemeData(
      cursorColor: kPrimary,
      selectionColor: kPrimary.withOpacity(0.25),
      selectionHandleColor: kPrimary,
    ),

    visualDensity: VisualDensity.adaptivePlatformDensity,
  );
}

bool isLightTheme(BuildContext context) {
  return MediaQuery.of(context).platformBrightness ==
      Brightness.light;
}