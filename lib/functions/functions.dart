import 'dart:io';
import 'dart:convert';

String lerConsoleString(String mensagem) {
  print(mensagem);
  var line = stdin.readLineSync(encoding: utf8);
  return line ?? '';
}

double lerConsoleDouble(String mensagem) {
  while (true) {
    try {
      print(mensagem);
      var line = stdin.readLineSync(encoding: utf8);
      if (line != null) {
        return double.parse(line);
      }
    } catch (e) {
      print('Entrada inválida. Por favor, insira um número válido.');
    }
  }
}