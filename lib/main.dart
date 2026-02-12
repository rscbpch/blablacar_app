import 'package:blablacar_app/ui/screens/ride_pref/ride_pref_screen.dart';
import 'package:blablacar_app/ui/theme/theme.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: appTheme,
      home: RidePrefScreen(),
    );
  }
}
