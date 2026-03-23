import 'package:flutter/material.dart';
import 'package:app_imc_flutter/core/constants/app_colors.dart';
import 'package:app_imc_flutter/features/imc/presentation/pages/imc_page.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Calculadora IMC',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: kPurple),
        scaffoldBackgroundColor: kBackground,
        useMaterial3: true,
      ),
      home: const ImcPage(),
    );
  }
}
