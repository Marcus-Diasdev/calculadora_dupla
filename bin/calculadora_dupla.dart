import "dart:io";

void main(List<String> arguments) {
  abertura();
}

void calcularMedia() {
  double notas = 0;
  print("Digite a primeira nota:");
  notas += capturarNota();
  print("Digite a segunda nota:");
  notas += capturarNota();
  double media = notas / 2;
  if (media < 5) {
    print('Sua média final foi de $media. Infelizmente você não passou :,(');
  } else {
    print('Sua média final foi de $media. Meus parabéns! Você passou :)');
  } menu();
}

double capturarNota() {
  String? entrada;
  while (true) {
    entrada = stdin.readLineSync();
    if (entrada != null && entrada.isNotEmpty) {
      double? nota = double.tryParse(entrada);
      if (nota != null && nota >= 0 && nota < 11) {
        return nota;
      }
    } print("Valor inválido. Digite um número de 0 a 10:");
  }
}

void numeroPositivo() {
  String? entrada;
  print('Digite um número:');
  while (true) {
    entrada = stdin.readLineSync();
    if (entrada != null && entrada.isNotEmpty) {
      int? num = int.tryParse(entrada);
      if (num != null && num >= 0) {
        print("O número $num é positivo e sua tabuado é:");
        for (var i = 1; i < 11; i++) {
          var numero = i * num;
          print("$i x $num = $numero");
        } menu();
        return;
      } else if (num != null && num < 0) {
        print("O número $num é negativo!");
        return menu();
      }
    } print("Valor inválido. Por favor, digite um número:");
  }
}

void menu() {
  print("");
  print("Escolha uma opção válida: 1 — Calculadora de médias; 2 — Validador de número positivo; 3 — Sair.");
  List<String> lista = <String> ["1", "2", "3"];
  String? entrada = stdin.readLineSync();
  if (entrada != null && entrada.isNotEmpty && lista.contains(entrada)) {
    switch (entrada) {
      case "1" :
        calcularMedia();
        break;
      case "2" :
        numeroPositivo();
        break;
      case "3" :
        print("Até mais!");
        break;
    }
  } else {
      print("Valor inválido!");
      menu();
    }
}

void abertura() {
  print("");
  print("   ___      _         _         _                ___            _      ");
  print("  / __|__ _| |__ _  _| |__ _ __| |___ _ _ __ _  |   \\ _  _ _ __| |__ _ ");
  print(" | (__/ _\` | / _| || | / _\` / _\` / _ \\ '_/ _\` | | |) | || | '_ \\ / _\` |");
  print("  \\___\\__,_|_\\__|\\_,_|_\\__,_\\__,_\\___/_| \\__,_| |___/ \\_,_| .__/_\\__,_|");
  print("                                                          |_|          ");
  print("");
  print("Bem vindo a calculadora dupla!");
  print("");
  menu();
}