import 'package:flutter/material.dart';
import 'package:pertamina_app/home.dart';
import 'package:pertamina_app/login.dart';
import 'package:pertamina_app/splashscreen.dart';
import 'package:flutter/services.dart';

void main() {
  runApp(const MyApp());
  WidgetsFlutterBinding.ensureInitialized();

  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      systemNavigationBarColor: Colors.white, // warna navbar bawah
      systemNavigationBarIconBrightness:
          Brightness.dark, // ikon back jadi gelap
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const SplashScreen(),
      routes: {'/home': (context) => const HomePage(),
      '/login': (context) => const LoginPage()},
    );
  }
}
