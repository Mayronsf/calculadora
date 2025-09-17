# Calculadora em Dart e Flutter

Calculadora de expressões com duas formas de uso:
- Console (Dart puro) com `calculadora.dart`.
- Interface gráfica (Flutter) em `calculadora_flutter/`.

## 🚀 **Funcionalidades**

- **Expressões matemáticas completas**: Digite "2 + 2" ou "10 * 5 / 2" diretamente
- **Precedência de operadores**: Respeita a ordem matemática (multiplicação/divisão antes de adição/subtração)
- **Suporte a parênteses**: Use "(2 + 3) * 4" para agrupar operações
- **Operações básicas**: Adição (+), subtração (-), multiplicação (*), divisão (/)
- **Números decimais**: Suporte completo a números com ponto decimal
- **Loop contínuo**: Continue calculando até digitar "sair"
- **Validação robusta**: Verifica expressões inválidas e mostra mensagens de erro claras

## 📋 **Como executar (Console - Dart)**

### Pré-requisitos
- Dart SDK instalado no seu computador

### Passos para execução

1. **Instalar o Dart SDK** (se ainda não tiver):
   - Acesse: https://dart.dev/get-dart
   - Siga as instruções para sua plataforma

2. **Executar o programa**:
   ```bash
   dart calculadora.dart
   ```

3. **Ou compilar e executar**:
   ```bash
   dart compile exe calculadora.dart
   ./calculadora.exe  # No Windows
   ```

---

## 📋 **Como executar (Flutter - UI)**

1. **Instalar o Flutter SDK**: `https://docs.flutter.dev/get-started/install`
2. **Instalar dependências**:
   ```bash
   cd calculadora_flutter
   flutter pub get
   ```
3. **Executar**:
   - Web (recomendado):
     ```bash
     flutter run -d chrome
     ```
   - Windows (requer Visual Studio com workload Desktop C++):
     ```bash
     flutter run -d windows
     ```

## 🎯 **Como usar (Console)**

1. **Digite uma expressão matemática** quando solicitado
2. **Pressione Enter** para ver o resultado
3. **Continue calculando** ou digite "sair" para encerrar

### **Exemplos de uso válidos:**

```
2 + 2                    → Resultado: 4
10 * 5 / 2              → Resultado: 25
(2 + 3) * 4             → Resultado: 20
15.5 - 3.2              → Resultado: 12.3
100 / 4 + 7             → Resultado: 32
```

### **Precedência de operadores:**

- **Parênteses** têm prioridade máxima
- **Multiplicação e divisão** têm prioridade sobre adição e subtração
- **Operações da esquerda para a direita** quando têm a mesma prioridade

## 🔧 **Características técnicas**

- **Algoritmo RPN**: Converte expressões para notação polonesa reversa para cálculo preciso
- **Tokenização inteligente**: Separa números e operadores automaticamente
- **Validação de entrada**: Verifica caracteres válidos e estrutura da expressão
- **Tratamento de erros**: Mensagens claras para expressões inválidas
- **Código modular**: Funções separadas para cada responsabilidade

## 📁 **Estrutura do projeto**

```
.
├── calculadora.dart                      
├── calculadora_flutter/                  
│   ├── lib/
│   │   ├── calculator_logic.dart        
│   │   └── main.dart                    
│   └── pubspec.yaml
└── README.md
```

## 🎨 **Interface do usuário**

### Flutter (UI)

Interface minimalista e responsiva com:
- Display superior mostrando expressão e resultado
- Teclado com: `0–9`, `+`, `-`, `×`, `÷`, `.`, `=`, `C`
- Botões arredondados, destaque para `=` e `C`

#### Executar a interface Flutter
Pré‑requisitos: Flutter SDK.

```bash
cd calculadora_flutter
flutter pub get
# Web
flutter run -d chrome
# Windows (requer Visual Studio com Desktop C++)
flutter run -d windows
```

## 🚨 **Tratamento de erros**

- **Divisão por zero**: "Divisão por zero não é permitida"
- **Expressões inválidas**: "Expressão contém caracteres inválidos"
- **Estrutura incorreta**: "Expressão inválida"
- **Números inválidos**: "Número inválido: [valor]"

A calculadora agora é muito mais poderosa e intuitiva, permitindo que você digite expressões matemáticas naturais como faria em uma calculadora científica!
