import 'package:flutter/material.dart';
import 'package:myapp/screens/login_screen.dart';

class SplashScreen extends StatefulWidget {
  static const route = '/splash';
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    _navigateToDashboard();
  }

  void _navigateToDashboard() {
    Future.delayed(const Duration(seconds: 5), () {
      Navigator.pushReplacementNamed(context, LoginScreen.route);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        
        child: Image.asset(
          'assets/images/logo_depan.png',
         fit: BoxFit.cover, 
        ),
      ),
    );
  }
}
