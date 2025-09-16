import 'package:meu_app_imc/classes/pessoa.dart';
import 'package:test/test.dart';

void main() {
  group('Calculadora de IMC', () {
    test('Cálculo de IMC para peso normal', () {
      var pessoa = Pessoa('João', 70, 1.75);
      var imc = pessoa.calcularIMC();
      expect(imc, closeTo(22.86, 0.01));
    });

    test('Cálculo de IMC para sobrepeso', () {
      var pessoa = Pessoa('Maria', 85, 1.70);
      var imc = pessoa.calcularIMC();
      expect(imc, closeTo(29.41, 0.01));
    });

    test('Cálculo de IMC para obesidade', () {
      var pessoa = Pessoa('Carlos', 95, 1.60);
      var imc = pessoa.calcularIMC();
      expect(imc, closeTo(37.11, 0.01));
    });

    test('Cálculo de IMC para abaixo do peso', () {
      var pessoa = Pessoa('Ana', 45, 1.65);
      var imc = pessoa.calcularIMC();
      expect(imc, closeTo(16.53, 0.01));
    });
  });
}
