import 'package:flutter/material.dart';
import 'package:yobserp/features/auth/presentation/screens/home_screen.dart';
// Remplacez l'import relatif par l'import de paquet :
import 'package:yobserp/features/auth/presentation/screens/login_screen.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false, 
      title: 'YOBSERP',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      
      // 1. difinition de la route racine
      initialRoute: '/',
      // 2. on enregistre les roue de l'application
      routes: {
        '/':(context) => const LoginScreen(),
        '/home':(context) => const HomeScreen(),
      },
    );
  }
}