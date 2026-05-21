import 'package:flutter/material.dart';
import 'package:calculadora/theme/app_theme.dart';

class CalculatorKeyboard extends StatelessWidget {
  final ValueSetter<double> onDigitPressed;
  final ValueSetter<String> onOperatorSelected;
  final ValueSetter<String> onSpecialOpPressed;
  final VoidCallback onDeletePressed;
  final VoidCallback onClearAllPressed;
  final VoidCallback onCalculatePressed;

  const CalculatorKeyboard({
    super.key,
    required this.onDigitPressed,
    required this.onOperatorSelected,
    required this.onSpecialOpPressed,
    required this.onDeletePressed,
    required this.onClearAllPressed,
    required this.onCalculatePressed,
  });

  @override
  Widget build(BuildContext context) {
    // Definición de la matriz estructural de los botones
    final List<List<Map<String, dynamic>>> gridLayout = [
      [
        {'content': '%', 'action': () => onSpecialOpPressed('pct'), 'styleType': 'op'},
        {'content': 'CE', 'action': () => onSpecialOpPressed('clear_entry'), 'styleType': 'op'},
        {'content': 'C', 'action': onClearAllPressed, 'styleType': 'op'},
        {'content': Icons.backspace_outlined, 'action': onDeletePressed, 'styleType': 'op', 'isIcon': true},
      ],
      [
        {'content': '1/x', 'action': () => onSpecialOpPressed('inv'), 'styleType': 'op'},
        {'content': 'x²', 'action': () => onSpecialOpPressed('sqr'), 'styleType': 'op'},
        {'content': '√x', 'action': () => onSpecialOpPressed('sqrt'), 'styleType': 'op'},
        {'content': '÷', 'action': () => onOperatorSelected('/'), 'styleType': 'op'},
      ],
      [
        {'content': '7', 'action': () => onDigitPressed(7.0), 'styleType': 'num'},
        {'content': '8', 'action': () => onDigitPressed(8.0), 'styleType': 'num'},
        {'content': '9', 'action': () => onDigitPressed(9.0), 'styleType': 'num'},
        {'content': Icons.close, 'action': () => onOperatorSelected('*'), 'styleType': 'op', 'isIcon': true},
      ],
      [
        {'content': '4', 'action': () => onDigitPressed(4.0), 'styleType': 'num'},
        {'content': '5', 'action': () => onDigitPressed(5.0), 'styleType': 'num'},
        {'content': '6', 'action': () => onDigitPressed(6.0), 'styleType': 'num'},
        {'content': Icons.remove, 'action': () => onOperatorSelected('-'), 'styleType': 'op', 'isIcon': true},
      ],
      [
        {'content': '1', 'action': () => onDigitPressed(1.0), 'styleType': 'num'},
        {'content': '2', 'action': () => onDigitPressed(2.0), 'styleType': 'num'},
        {'content': '3', 'action': () => onDigitPressed(3.0), 'styleType': 'num'},
        {'content': Icons.add, 'action': () => onOperatorSelected('+'), 'styleType': 'op', 'isIcon': true},
      ],
      [
        {'content': '±', 'action': () => onSpecialOpPressed('sign'), 'styleType': 'num'},
        {'content': '0', 'action': () => onDigitPressed(0.0), 'styleType': 'num'},
        {'content': ',', 'action': () {}, 'styleType': 'num'}, 
        {'content': '=', 'action': onCalculatePressed, 'styleType': 'equal'},
      ],
    ];

    return Padding(
      padding: const EdgeInsets.only(bottom: 16.0, left: 8.0, right: 8.0),
      child: Column(
        children: gridLayout.map((row) {
          return Padding(
            padding: const EdgeInsets.symmetric(vertical: 4.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: row.map((btn) {
                final String type = btn['styleType'] ?? 'num';
                final bool isIcon = btn['isIcon'] ?? false;

                // Definición local de color según tipo funcional del botón
                Color backgroundColor;
                if (type == 'equal') {
                  backgroundColor = ThemeConfig.accent;
                } else if (type == 'op') {
                  backgroundColor = const Color(0xff334155);
                } else {
                  backgroundColor = ThemeConfig.surface;
                }

                return SizedBox(
                  height: 68.0,
                  width: 86.0,
                  child: FloatingActionButton(
                    heroTag: null,
                    onPressed: btn['action'] as VoidCallback,
                    backgroundColor: backgroundColor,
                    elevation: 0,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.0)),
                    child: isIcon 
                      ? Icon(btn['content'] as IconData, size: 22, color: ThemeConfig.textPrimary)
                      : Text(
                          btn['content'] as String,
                          style: TextStyle(
                            fontSize: type == 'equal' ? 26 : 20,
                            fontWeight: type == 'num' ? FontWeight.w400 : FontWeight.w600,
                            color: ThemeConfig.textPrimary
                          ),
                        ),
                  ),
                );
              }).toList(),
            ),
          );
        }).toList(),
      ),
    );
  }
}