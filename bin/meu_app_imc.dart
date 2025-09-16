import 'package:meu_app_imc/classes/pessoa.dart';
import 'package:meu_app_imc/functions/functions.dart';

void main(List<String> arguments) {
  print('===Bem vindo ao Calculador de IMC===');
  var nome = lerConsoleString('Informe seu nome: ');
  var altura = lerConsoleDouble('Informe sua altura (Ex: 1.75): ');
  var peso = lerConsoleDouble('Informe seu peso (Ex: 70.5): ');
  var pessoa = Pessoa(nome, peso, altura);
  var imc = pessoa.calcularIMC();
  print('Olá, ${pessoa.nome}! Seu IMC é ${imc.toStringAsFixed(2)}');
  if (imc < 18.5) {
    print('Você está abaixo do peso.');
  } else if (imc >= 18.5 && imc < 24.9) {
    print('Você está com o peso normal.');
  } else if (imc >= 25 && imc < 29.9) {
    print('Você está com sobrepeso.');
  } else {
    print('Você está com obesidade.');
  }

}


/*Checklist do Desafio
Criar classe Pessoa (Nome / Peso / Altura)​

Ler dados do terminal​

Tratar exceções​

Calcular IMC ​

Printar na tela o resultado do cálculo​

Testes​

*/