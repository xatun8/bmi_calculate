import 'package:bmi_calculator/screens/home_sreen.dart';
import 'package:flutter/material.dart';

class BMIScreen extends StatelessWidget {
  const BMIScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'BMI Calculator',
      theme: ThemeData(
        scaffoldBackgroundColor: const Color(0xffF4F3FF),
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.transparent,
          titleTextStyle: TextStyle(
            fontSize: 17.6,
            fontWeight: FontWeight.w400,
            color: Color(0xff081854),
          ),
          centerTitle: true,
        ),
      ),
      home: const HomeScreen(),
    );
  }
}
