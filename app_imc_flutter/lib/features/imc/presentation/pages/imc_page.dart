import 'package:flutter/material.dart';
import 'package:app_imc_flutter/core/constants/app_colors.dart';
import 'package:app_imc_flutter/features/imc/presentation/widgets/imc_form.dart';

class ImcPage extends StatelessWidget {
  const ImcPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: kPurple,
        centerTitle: true,
        title: const Text(
          'Calculadora de IMC',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
      ),
      body: const SingleChildScrollView(
        padding: EdgeInsets.all(24),
        child: ImcForm(),
      ),
    );
  }
}
