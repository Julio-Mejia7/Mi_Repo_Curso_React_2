import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

const _purple = Color(0xFF7B6FCD);
const _bgColor = Color(0xFFF3F0FF);

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Calculadora IMC',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: _purple),
        scaffoldBackgroundColor: _bgColor,
        useMaterial3: true,
      ),
      home: const IMCCalculator(),
    );
  }
}

class IMCCalculator extends StatefulWidget {
  const IMCCalculator({super.key});

  @override
  State<IMCCalculator> createState() => _IMCCalculatorState();
}

class _IMCCalculatorState extends State<IMCCalculator> {
  final _formKey = GlobalKey<FormState>();
  final _pesoController = TextEditingController();
  final _alturaController = TextEditingController();
  String _imc = '';
  String _categoria = '';

  String? _validarPeso(String? v) {
    if (v == null || v.trim().isEmpty) return 'Los campos no pueden estar vacíos';
    final n = double.tryParse(v.trim());
    if (n == null) return 'Los valores ingresados deben ser números válidos';
    if (n <= 0) return 'El peso y la altura deben ser valores positivos';
    if (n > 500) return 'Ingresa un peso entre 1 y 500 kg';
    return null;
  }

  String? _validarAltura(String? v) {
    if (v == null || v.trim().isEmpty) return 'Los campos no pueden estar vacíos';
    final n = double.tryParse(v.trim());
    if (n == null) return 'Los valores ingresados deben ser números válidos';
    if (n <= 0) return 'El peso y la altura deben ser valores positivos';
    if (n < 0.5 || n > 3.0) return 'Ingresa una altura entre 0.5 y 3.0 m';
    return null;
  }

  void _calcularIMC() {
    if (!_formKey.currentState!.validate()) return;
    final peso = double.parse(_pesoController.text.trim());
    final altura = double.parse(_alturaController.text.trim());
    final imc = peso / (altura * altura);

    final String categoria;
    if (imc < 18.5) {
      categoria = 'Bajo peso';
    } else if (imc <= 24.9) {
      categoria = 'Peso normal';
    } else if (imc <= 29.9) {
      categoria = 'Sobrepeso';
    } else {
      categoria = 'Obesidad';
    }

    setState(() {
      _imc = 'Tu IMC es: ${imc.toStringAsFixed(2)}';
      _categoria = 'Categoría: $categoria';
    });
  }

  InputDecoration _inputDecoration(String label, IconData icon) {
    return InputDecoration(
      labelText: label,
      prefixIcon: Icon(icon, color: _purple),
      labelStyle: const TextStyle(color: _purple),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: _purple),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: _purple, width: 2),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: Colors.red),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: Colors.red, width: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: _purple,
        centerTitle: true,
        title: const Text(
          'Calculadora de IMC',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const Text(
                'Ingresa tu peso y altura para calcular tu IMC.',
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 24),
              TextFormField(
                controller: _pesoController,
                keyboardType: const TextInputType.numberWithOptions(decimal: true, signed: true),
                textInputAction: TextInputAction.next,
                inputFormatters: [FilteringTextInputFormatter.allow(RegExp(r'[0-9.-]'))],
                autovalidateMode: AutovalidateMode.onUserInteraction,
                decoration: _inputDecoration('Peso (kg)', Icons.monitor_weight_outlined),
                validator: _validarPeso,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _alturaController,
                keyboardType: const TextInputType.numberWithOptions(decimal: true, signed: true),
                textInputAction: TextInputAction.done,
                inputFormatters: [FilteringTextInputFormatter.allow(RegExp(r'[0-9.-]'))],
                autovalidateMode: AutovalidateMode.onUserInteraction,
                decoration: _inputDecoration('Altura (m)', Icons.height),
                validator: _validarAltura,
              ),
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: _calcularIMC,
                style: ElevatedButton.styleFrom(
                  backgroundColor: _purple,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(horizontal: 48, vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                ),
                child: const Text('Calcular IMC', style: TextStyle(fontSize: 16)),
              ),
              const SizedBox(height: 24),
              if (_imc.isNotEmpty) ...[
                Text(
                  _imc,
                  textAlign: TextAlign.center,
                  style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: _purple),
                ),
                const SizedBox(height: 4),
                Text(
                  _categoria,
                  textAlign: TextAlign.center,
                  style: const TextStyle(fontSize: 18, color: _purple),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    _pesoController.dispose();
    _alturaController.dispose();
    super.dispose();
  }
}
