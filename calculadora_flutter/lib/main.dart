import 'package:flutter/material.dart';
import 'calculator_logic.dart';

void main() {
  runApp(const CalculatorApp());
}

class CalculatorApp extends StatelessWidget {
  const CalculatorApp({super.key});

  @override
  Widget build(BuildContext context) {
    final ColorScheme scheme = ColorScheme.fromSeed(seedColor: Colors.indigo);
    return MaterialApp(
      title: 'Calculadora',
      theme: ThemeData(colorScheme: scheme, useMaterial3: true),
      debugShowCheckedModeBanner: false,
      home: const CalculatorPage(),
    );
  }
}

class CalculatorPage extends StatefulWidget {
  const CalculatorPage({super.key});

  @override
  State<CalculatorPage> createState() => _CalculatorPageState();
}

class _CalculatorPageState extends State<CalculatorPage> {
  String _input = '';
  String _result = '';

  void _onKeyTap(String key) {
    if (key == 'C') {
      setState(() {
        _input = '';
        _result = '';
      });
      return;
    }

    if (key == '=') {
      if (_input.isEmpty) return;
      try {
        final mapped = _normalizeForLogic(_input);
        final value = CalculatorLogic.calcularExpressao(mapped);
        setState(() {
          _result = _formatNumber(value);
        });
      } catch (e) {
        setState(() {
          _result = 'Erro';
        });
      }
      return;
    }

    if (key == '.') {
      final lastNumber = _lastNumber(_input);
      if (lastNumber.contains('.')) {
        return;
      }
    }

    setState(() {
      _input += key;
      _result = '';
    });
  }

  String _normalizeForLogic(String s) {
    return s.replaceAll('×', '*').replaceAll('÷', '/');
  }

  String _formatNumber(double n) {
    if (n % 1 == 0) return n.toStringAsFixed(0);
    return n.toString();
  }

  String _lastNumber(String expr) {
    if (expr.isEmpty) return '';
    final buffer = StringBuffer();
    for (int i = expr.length - 1; i >= 0; i--) {
      final c = expr[i];
      if ('0123456789.'.contains(c)) {
        buffer.write(c);
      } else {
        break;
      }
    }
    return buffer.toString().split('').reversed.join();
  }

  @override
  Widget build(BuildContext context) {
    final buttons = <String>[
      '7','8','9','÷',
      '4','5','6','×',
      '1','2','3','-',
      'C','0','.','+',
      '=',
    ];

    final scheme = Theme.of(context).colorScheme;

    return Scaffold(
      backgroundColor: scheme.surface,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              _Display(input: _input, result: _result),
              const SizedBox(height: 16),
              Expanded(
                child: LayoutBuilder(
                  builder: (context, constraints) {
                    return Column(
                      children: [
                        Expanded(
                          child: GridView.builder(
                            padding: EdgeInsets.zero,
                            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 4,
                              crossAxisSpacing: 12,
                              mainAxisSpacing: 12,
                            ),
                            itemCount: 16,
                            itemBuilder: (context, index) {
                              final label = buttons[index];
                              final bool isOp = ['÷','×','-','+','='].contains(label);
                              final bool isClear = label == 'C';

                              final Color bg = isClear
                                  ? scheme.errorContainer
                                  : (isOp ? scheme.primaryContainer : scheme.surfaceVariant);
                              final Color fg = isClear
                                  ? scheme.onErrorContainer
                                  : (isOp ? scheme.onPrimaryContainer : scheme.onSurfaceVariant);

                              return _CalcButton(
                                label: label,
                                background: bg,
                                foreground: fg,
                                onTap: () => _onKeyTap(label),
                              );
                            },
                          ),
                        ),
                        SizedBox(
                          height: 56,
                          child: _CalcButton(
                            label: buttons.last,
                            background: scheme.primary,
                            foreground: scheme.onPrimary,
                            onTap: () => _onKeyTap(buttons.last),
                          ),
                        ),
                      ],
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Display extends StatelessWidget {
  final String input;
  final String result;

  const _Display({required this.input, required this.result});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
      decoration: BoxDecoration(
        color: theme.colorScheme.surfaceVariant,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            reverse: true,
            child: Text(
              input.isEmpty ? '0' : input,
              style: theme.textTheme.headlineMedium?.copyWith(
                fontWeight: FontWeight.w600,
              ),
              textAlign: TextAlign.right,
            ),
          ),
          const SizedBox(height: 8),
          AnimatedSwitcher(
            duration: const Duration(milliseconds: 150),
            child: Text(
              result,
              key: ValueKey(result),
              style: theme.textTheme.headlineSmall?.copyWith(
                color: theme.colorScheme.primary,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _CalcButton extends StatelessWidget {
  final String label;
  final VoidCallback onTap;
  final Color background;
  final Color foreground;

  const _CalcButton({
    required this.label,
    required this.onTap,
    required this.background,
    required this.foreground,
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: background,
        foregroundColor: foreground,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(14),
        ),
        textStyle: const TextStyle(fontSize: 22, fontWeight: FontWeight.w600),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
      ),
      onPressed: onTap,
      child: Text(label),
    );
  }
}
