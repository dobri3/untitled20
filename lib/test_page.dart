import 'package:animated_splash_screen/animated_splash_screen.dart';
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:untitled20/home_page.dart';

class TestPage extends StatelessWidget {
  const TestPage({super.key});

  @override
  Widget build(BuildContext context) {
    return AnimatedSplashScreen(splash: Center(
      child: Lottie.asset('assets/images/1.json'),
    ), 
    duration: 3500,
    backgroundColor: Colors.white,
    nextScreen: const HomePage());
    }
}