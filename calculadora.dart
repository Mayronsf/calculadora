import 'dart:io';

void main() {
  print('=== CALCULADORA AVANÇADA EM DART ===');
  print('Digite expressões matemáticas como: 2 + 2, 10 * 5 / 2, etc.');
  print('Digite "sair" para encerrar o programa.');
  print('');
  
  while (true) {
    stdout.write('Digite uma expressão: ');
    String? entrada = stdin.readLineSync();
    
    if (entrada == null || entrada.trim().isEmpty) {
      print('❌ Por favor, digite uma expressão válida.');
      continue;
    }
    
    String expressao = entrada.trim();
    
    if (expressao.toLowerCase() == 'sair') {
      print('👋 Obrigado por usar a calculadora! Até logo!');
      break;
    }
    
    try {
      double resultado = calcularExpressao(expressao);
      print('✅ Resultado: $expressao = $resultado');
    } catch (e) {
      print('❌ Erro: $e');
    }
    
    print('');
  }
}

double calcularExpressao(String expressao) {
  // Remove espaços e converte para minúsculas
  expressao = expressao.replaceAll(' ', '').toLowerCase();
  
  // Verifica se a expressão contém apenas caracteres válidos
  if (!RegExp(r'^[0-9+\-*/()\.]+$').hasMatch(expressao)) {
    throw FormatException('Expressão contém caracteres inválidos. Use apenas números, +, -, *, /, () e .');
  }
  
  // Converte para notação polonesa reversa (RPN) para calcular com precedência
  List<String> tokens = tokenizar(expressao);
  List<String> rpn = converterParaRPN(tokens);
  return calcularRPN(rpn);
}

List<String> tokenizar(String expressao) {
  List<String> tokens = [];
  String numeroAtual = '';
  
  for (int i = 0; i < expressao.length; i++) {
    String char = expressao[i];
    
    if (char == '+' || char == '-' || char == '*' || char == '/' || char == '(' || char == ')') {
      // Se temos um número acumulado, adiciona ele primeiro
      if (numeroAtual.isNotEmpty) {
        tokens.add(numeroAtual);
        numeroAtual = '';
      }
      tokens.add(char);
    } else if (char == '.') {
      numeroAtual += char;
    } else {
      // É um dígito
      numeroAtual += char;
    }
  }
  
  // Adiciona o último número se existir
  if (numeroAtual.isNotEmpty) {
    tokens.add(numeroAtual);
  }
  
  return tokens;
}

List<String> converterParaRPN(List<String> tokens) {
  List<String> rpn = [];
  List<String> operadores = [];
  
  Map<String, int> precedencia = {
    '+': 1,
    '-': 1,
    '*': 2,
    '/': 2,
  };
  
  for (String token in tokens) {
    if (token == '(') {
      operadores.add(token);
    } else if (token == ')') {
      // Desempilha até encontrar '('
      while (operadores.isNotEmpty && operadores.last != '(') {
        rpn.add(operadores.removeLast());
      }
      if (operadores.isNotEmpty && operadores.last == '(') {
        operadores.removeLast(); // Remove '('
      }
    } else if (precedencia.containsKey(token)) {
      // É um operador
      while (operadores.isNotEmpty && 
             operadores.last != '(' && 
             precedencia[operadores.last]! >= precedencia[token]!) {
        rpn.add(operadores.removeLast());
      }
      operadores.add(token);
    } else {
      // É um número
      rpn.add(token);
    }
  }
  
  // Adiciona operadores restantes
  while (operadores.isNotEmpty) {
    rpn.add(operadores.removeLast());
  }
  
  return rpn;
}

double calcularRPN(List<String> rpn) {
  List<double> pilha = [];
  
  for (String token in rpn) {
    if (token == '+') {
      if (pilha.length < 2) throw FormatException('Expressão inválida');
      double b = pilha.removeLast();
      double a = pilha.removeLast();
      pilha.add(a + b);
    } else if (token == '-') {
      if (pilha.length < 2) throw FormatException('Expressão inválida');
      double b = pilha.removeLast();
      double a = pilha.removeLast();
      pilha.add(a - b);
    } else if (token == '*') {
      if (pilha.length < 2) throw FormatException('Expressão inválida');
      double b = pilha.removeLast();
      double a = pilha.removeLast();
      pilha.add(a * b);
    } else if (token == '/') {
      if (pilha.length < 2) throw FormatException('Expressão inválida');
      double b = pilha.removeLast();
      double a = pilha.removeLast();
      if (b == 0) throw FormatException('Divisão por zero não é permitida');
      pilha.add(a / b);
    } else {
      // É um número
      try {
        pilha.add(double.parse(token));
      } catch (e) {
        throw FormatException('Número inválido: $token');
      }
    }
  }
  
  if (pilha.length != 1) {
    throw FormatException('Expressão inválida');
  }
  
  return pilha.first;
}
