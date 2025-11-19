import 'package:flutter/material.dart';
import 'screens/splash_screen.dart';

void main() {
  runApp(const BRImoApp());
}

class BRImoApp extends StatelessWidget {
  const BRImoApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'BRImo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.blue,
        fontFamily: 'Roboto',
        scaffoldBackgroundColor: Colors.white,
      ),
      home: const SplashScreen(),
    );
  }
}