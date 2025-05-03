import 'package:flutter/material.dart';
import 'package:test_ii/app_theme.dart';
import 'package:test_ii/auth/login_screen.dart';
import 'package:test_ii/auth/register_screen.dart';

void main() {
  runApp( EventlyApp());
}

class EventlyApp extends StatelessWidget {

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      routes: {
        LoginScreen.routedNamed:(_)=>LoginScreen(),
         RegisterScreen.routedNamed:(_)=>RegisterScreen(),

      },
      initialRoute: LoginScreen.routedNamed,
      theme:AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: ThemeMode.light,

    );
  }
}
