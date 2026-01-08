import 'package:flutter/material.dart';

import '../constance/colors.dart';

//light theme
ThemeData lightTheme = ThemeData(
  brightness: Brightness.light,
  focusColor: myEmerald,
  iconTheme: const IconThemeData(color: myGold),
  cardColor: myWhite,
  scaffoldBackgroundColor: myWhite,
  appBarTheme: const AppBarTheme(
    actionsPadding: EdgeInsets.all(5),
    backgroundColor: myWhite,
    elevation: 0,
    titleTextStyle: TextStyle(color: myBlack, fontSize: 25),
    actionsIconTheme: IconThemeData(color: myBlack),
    iconTheme: IconThemeData(color: myBlack),
  ),
  textTheme: const TextTheme(
    titleLarge: TextStyle(fontWeight: FontWeight.bold, color: myBlack, fontSize: 35),
    titleMedium: TextStyle(fontWeight: FontWeight.bold, color: myBlack, fontSize: 25),
    titleSmall: TextStyle(color: myBlack, fontSize: 20, fontWeight: FontWeight.bold),
    bodyLarge: TextStyle(color: myBlack, fontSize: 20),
    bodyMedium: TextStyle(color: myBlack, fontSize: 16),
    bodySmall: TextStyle(color: myBlack, fontSize: 12),
    labelSmall: TextStyle(color: Colors.grey, fontSize: 12),
  ),
  bottomNavigationBarTheme: const BottomNavigationBarThemeData(
    type: BottomNavigationBarType.fixed,
    unselectedItemColor: Colors.grey,
    selectedItemColor: myEmerald,
    elevation: 20,
    backgroundColor: myWhite,
  ),
);

//dark theme
ThemeData darkTheme = ThemeData(
  brightness: Brightness.dark,
  fontFamily: "Alarmi",
  scaffoldBackgroundColor: const Color(0xFF121212),
  cardColor: const Color(0xFF1E1E1E),
  dialogBackgroundColor: const Color(0xFF1E1E1E),
  focusColor: myEmerald,
  iconTheme: const IconThemeData(color: myGold),
  appBarTheme: const AppBarTheme(
    backgroundColor: myEmerald,
    elevation: 0,
    titleTextStyle: TextStyle(color: myGold, fontSize: 25),
    actionsIconTheme: IconThemeData(color: myGold),
    iconTheme: IconThemeData(color: myGold),
  ),
  textTheme: const TextTheme(
    titleLarge: TextStyle(fontWeight: FontWeight.bold, color: myWhite, fontSize: 35),
    titleMedium: TextStyle(fontWeight: FontWeight.bold, color: myWhite, fontSize: 32),
    titleSmall: TextStyle(color: myWhite, fontSize: 20, fontWeight: FontWeight.bold),
    bodyLarge: TextStyle(color: myWhite, fontSize: 20),
    bodyMedium: TextStyle(color: myWhite, fontSize: 16),
    bodySmall: TextStyle(color: myWhite, fontSize: 12),
    labelSmall: TextStyle(color: Colors.grey, fontSize: 12),
  ),
  bottomNavigationBarTheme: const BottomNavigationBarThemeData(
    type: BottomNavigationBarType.fixed,
    unselectedItemColor: Colors.grey,
    selectedItemColor: myEmerald,
    elevation: 20,
    backgroundColor: Color(0xFF1E1E1E),
  ),
);


