import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:test_ii/app_theme.dart';
import 'package:test_ii/auth/login_screen.dart';
import 'package:test_ii/auth/register_screen.dart';
import 'package:test_ii/create_event_screen.dart';
import 'package:test_ii/home_screen.dart';
import 'package:test_ii/provider/event_provider.dart';

  Future<void>main()async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
 
  );

  runApp( ChangeNotifierProvider(
    create: (context) => EventsProvider(),
    child: EventlyApp()));
}

class EventlyApp extends StatelessWidget {
  const EventlyApp({super.key});


  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      routes: {
        LoginScreen.routeNamed:(_)=>LoginScreen(),
        RegisterScreen.routeNamed:(_)=>RegisterScreen(),
        HomeScreen.routeNamed:(_)=>HomeScreen(),
        CreateEventScreen.routeNamed:(_)=>CreateEventScreen(),
      


      },
      initialRoute: HomeScreen.routeNamed,
      theme:AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: ThemeMode.light,

    );
  }
}
