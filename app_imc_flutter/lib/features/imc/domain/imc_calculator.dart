class ImcCalculator {
  final double peso;
  final double altura;

  const ImcCalculator({required this.peso, required this.altura});

  double get valor => peso / (altura * altura);

  String get categoria {
    final imc = valor;
    if (imc < 18.5) return 'Bajo peso';
    if (imc < 25.0) return 'Peso normal';
    if (imc < 30.0) return 'Sobrepeso';
    return 'Obesidad';
  }
}
