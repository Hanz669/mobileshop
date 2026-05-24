import 'package:flutter/material.dart';
import 'dart:async';

// import 'package:shoptrplb/home_page.dart';
// import 'package:shoptrplb/login.dart';
import 'package:shoptrplb/onboarding.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Timer(
      const Duration(seconds: 3),
      () => Navigator.of(context).pushReplacement(
        MaterialPageRoute(builder: (context) => const OnboardingPage()),
      ),
    );
  }

  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(child: Image.asset('lib/images/shopcart.png', scale: 1.5)),
    );
  }
}
