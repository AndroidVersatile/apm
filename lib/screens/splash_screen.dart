import 'dart:async';
import 'package:apm_app/Screens/distributor_login_screen.dart';
import 'package:flutter/material.dart';
import 'User_selection.dart';
import 'recharge_login_screen.dart';
import 'Recharge_Webview.dart';
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {

  @override
  void initState() {
    super.initState();
    // Navigate to the LoginScreen after a delay
    Timer(const Duration(seconds: 3), () {
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(
          builder: (context) => DistributorLoginScreen()
        ),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
        child: Scaffold(
          backgroundColor: Colors.white,
          body:Center(
            child:Image.asset(
              'assets/splash1.jpg', // Replace with your actual image asset
              fit: BoxFit.cover,
              width: double.infinity,
              height: double.infinity,
            ),
          ),
        )
    );
  }
}
