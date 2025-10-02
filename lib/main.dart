import 'package:app_autobiografia/screens/quien_soy.dart';
import 'package:app_autobiografia/screens/pasatiempos.dart';
import 'package:app_autobiografia/screens/home_screen.dart';
import 'package:app_autobiografia/screens/familia.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      //home: HomeScreen(),
      initialRoute: 'home',
      
      routes: {
        'home' : (context) => HomeScreen(),
        'heart' : (context) => QuienSoyScreen(),
        'time_solid' : (context) => PasatiemposScreen(),
        'fa-family' : (context) => FamiliaScreen(),
      },
    );
  }
}

