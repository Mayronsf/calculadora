class CalculatorLogic {
  static double calcularExpressao(String expressao) {
    String sanitized = expressao.replaceAll(' ', '').toLowerCase();

    if (!RegExp(r'^[0-9+\-*/()\.]+$').hasMatch(sanitized)) {
      throw FormatException(
        'Expressão contém caracteres inválidos. Use apenas números, +, -, *, /, () e .',
      );
    }

    final tokens = _tokenizar(sanitized);
    final rpn = _converterParaRPN(tokens);
    return _calcularRPN(rpn);
  }

  static List<String> _tokenizar(String expressao) {
    final List<String> tokens = [];
    String numeroAtual = '';

    for (int i = 0; i < expressao.length; i++) {
      final String char = expressao[i];

      if (char == '+' ||
          char == '-' ||
          char == '*' ||
          char == '/' ||
          char == '(' ||
          char == ')') {
        if (numeroAtual.isNotEmpty) {
          tokens.add(numeroAtual);
          numeroAtual = '';
        }
        tokens.add(char);
      } else if (char == '.') {
        numeroAtual += char;
      } else {
        numeroAtual += char;
      }
    }

    if (numeroAtual.isNotEmpty) {
      tokens.add(numeroAtual);
    }

    return tokens;
  }

  static List<String> _converterParaRPN(List<String> tokens) {
    final List<String> rpn = [];
    final List<String> operadores = [];

    final Map<String, int> precedencia = {
      '+': 1,
      '-': 1,
      '*': 2,
      '/': 2,
    };

    for (final token in tokens) {
      if (token == '(') {
        operadores.add(token);
      } else if (token == ')') {
        while (operadores.isNotEmpty && operadores.last != '(') {
          rpn.add(operadores.removeLast());
        }
        if (operadores.isNotEmpty && operadores.last == '(') {
          operadores.removeLast();
        }
      } else if (precedencia.containsKey(token)) {
        while (operadores.isNotEmpty &&
            operadores.last != '('
            && precedencia[operadores.last]! >= precedencia[token]!) {
          rpn.add(operadores.removeLast());
        }
        operadores.add(token);
      } else {
        rpn.add(token);
      }
    }

    while (operadores.isNotEmpty) {
      rpn.add(operadores.removeLast());
    }

    return rpn;
  }

  static double _calcularRPN(List<String> rpn) {
    final List<double> pilha = [];

    for (final token in rpn) {
      if (token == '+') {
        if (pilha.length < 2) throw const FormatException('Expressão inválida');
        final double b = pilha.removeLast();
        final double a = pilha.removeLast();
        pilha.add(a + b);
      } else if (token == '-') {
        if (pilha.length < 2) throw const FormatException('Expressão inválida');
        final double b = pilha.removeLast();
        final double a = pilha.removeLast();
        pilha.add(a - b);
      } else if (token == '*') {
        if (pilha.length < 2) throw const FormatException('Expressão inválida');
        final double b = pilha.removeLast();
        final double a = pilha.removeLast();
        pilha.add(a * b);
      } else if (token == '/') {
        if (pilha.length < 2) throw const FormatException('Expressão inválida');
        final double b = pilha.removeLast();
        final double a = pilha.removeLast();
        if (b == 0) throw const FormatException('Divisão por zero não é permitida');
        pilha.add(a / b);
      } else {
        try {
          pilha.add(double.parse(token));
        } catch (_) {
          throw FormatException('Número inválido: $token');
        }
      }
    }

    if (pilha.length != 1) {
      throw const FormatException('Expressão inválida');
    }

    return pilha.first;
  }
}
