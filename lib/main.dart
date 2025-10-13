import 'package:flutter/material.dart';
import 'package:myapp/screens/splash_screen.dart';
import 'package:myapp/screens/login_screen.dart';
import 'package:myapp/screens/signup_screen.dart';
import 'package:myapp/screens/dashboard_screen.dart';
import 'package:myapp/screens/search_screen.dart';
import 'package:myapp/screens/profile_screen.dart';



void main() {
  runApp(const BloomeaApp());
}

class BloomeaApp extends StatelessWidget {
  const BloomeaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Bloomea',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color.fromARGB(255, 219, 123, 155),
        ),
        useMaterial3: true,
      ),
      initialRoute: SplashScreen.route,
      routes: {
        SplashScreen.route: (_) => const SplashScreen(),
        LoginScreen.route: (_) => const LoginScreen(),
        SignupScreen.route: (_) => const SignupScreen(),
        DashboardScreen.route: (_) => const DashboardScreen(),
        SearchScreen.route: (_) => const SearchScreen(),   
        ProfileScreen.route: (_) => const ProfileScreen(),
      },
    );
  }
}
