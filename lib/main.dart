import 'package:flutter/material.dart';
import 'pages/splash_page.dart';

void main() {
  runApp(const Registro911App());
}

class Registro911App extends StatelessWidget{
  const Registro911App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Resgistro 911',
      
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.red,

        ),
        useMaterial3: true,
      ),
      home: const SplashPage(),
    );
  }
}
