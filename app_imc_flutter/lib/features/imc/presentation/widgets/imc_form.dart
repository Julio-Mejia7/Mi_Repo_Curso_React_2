import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:app_imc_flutter/core/constants/app_colors.dart';
import 'package:app_imc_flutter/features/imc/domain/imc_calculator.dart';

class ImcForm extends StatefulWidget {
  const ImcForm({super.key});

  @override
  State<ImcForm> createState() => _ImcFormState();
}

class _ImcFormState extends State<ImcForm> {
  final _formKey = GlobalKey<FormState>();
  final _pesoController = TextEditingController();
  final _alturaController = TextEditingController();
  ImcCalculator? _resultado;

  String? _validarPeso(String? v) {
    if (v == null || v.trim().isEmpty) return 'Los campos no pueden estar vacíos';
    final n = double.tryParse(v.trim());
    if (n == null) return 'Ingresa un número válido';
    if (n <= 0) return 'El peso debe ser un valor positivo';
    if (n > 500) return 'Ingresa un peso entre 1 y 500 kg';
    return null;
  }

  String? _validarAltura(String? v) {
    if (v == null || v.trim().isEmpty) return 'Los campos no pueden estar vacíos';
    final n = double.tryParse(v.trim());
    if (n == null) return 'Ingresa un número válido';
    if (n <= 0) return 'La altura debe ser un valor positivo';
    if (n < 0.5 || n > 3.0) return 'Ingresa una altura entre 0.5 y 3.0 m';
    return null;
  }

  void _calcular() {
    if (!_formKey.currentState!.validate()) return;
    setState(() {
      _resultado = ImcCalculator(
        peso: double.parse(_pesoController.text.trim()),
        altura: double.parse(_alturaController.text.trim()),
      );
    });
  }

  InputDecoration _inputDecoration(String label, IconData icon) {
    return InputDecoration(
      labelText: label,
      prefixIcon: Icon(icon, color: kPurple),
      labelStyle: const TextStyle(color: kPurple),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: kPurple),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: kPurple, width: 2),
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
    return Form(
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
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            textInputAction: TextInputAction.next,
            inputFormatters: [FilteringTextInputFormatter.allow(RegExp(r'[0-9.]'))],
            autovalidateMode: AutovalidateMode.onUserInteraction,
            decoration: _inputDecoration('Peso (kg)', Icons.monitor_weight_outlined),
            validator: _validarPeso,
          ),
          const SizedBox(height: 16),
          TextFormField(
            controller: _alturaController,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            textInputAction: TextInputAction.done,
            inputFormatters: [FilteringTextInputFormatter.allow(RegExp(r'[0-9.]'))],
            autovalidateMode: AutovalidateMode.onUserInteraction,
            decoration: _inputDecoration('Altura (m)', Icons.height),
            validator: _validarAltura,
          ),
          const SizedBox(height: 24),
          ElevatedButton(
            onPressed: _calcular,
            style: ElevatedButton.styleFrom(
              backgroundColor: kPurple,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(horizontal: 48, vertical: 14),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
            ),
            child: const Text('Calcular IMC', style: TextStyle(fontSize: 16)),
          ),
          const SizedBox(height: 24),
          if (_resultado != null) ...[
            Text(
              'Tu IMC es: ${_resultado!.valor.toStringAsFixed(2)}',
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: kPurple),
            ),
            const SizedBox(height: 4),
            Text(
              'Categoría: ${_resultado!.categoria}',
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 18, color: kPurple),
            ),
          ],
        ],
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
