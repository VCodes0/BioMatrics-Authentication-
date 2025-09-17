import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import 'auth_page.dart';

void main() => runApp(const BiometricAuth());

class BiometricAuth extends StatelessWidget {
  const BiometricAuth({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(
        appBarTheme: AppBarTheme(
          elevation: 5,
          backgroundColor: CupertinoColors.activeBlue,
          foregroundColor: CupertinoColors.white,
          centerTitle: true,
          titleSpacing: 2,
        ),
        floatingActionButtonTheme: FloatingActionButtonThemeData(
          backgroundColor: CupertinoColors.systemBlue,
          foregroundColor: CupertinoColors.white,
        ),
      ),
      debugShowCheckedModeBanner: false,
      home: AuthPage(),
    );
  }
}
