import 'dart:math';
import 'package:flutter/material.dart';
import 'package:calculadora/widgets/calculator_keyboard.dart';

class CalculatorScreen extends StatefulWidget {
  const CalculatorScreen({super.key});

  @override
  State<CalculatorScreen> createState() => _CalculatorScreenState();
}

class _CalculatorScreenState extends State<CalculatorScreen> {
  double _previousValue = 0;
  double _currentValue = 0;
  String _activeOperator = "";
  bool _isResetOnInput = false;

  String _getDisplayString() {
    String format(double val) {
      if (val == val.toInt().toDouble()) return val.toInt().toString();
      return val.toStringAsFixed(5).replaceAll(RegExp(r'0+$'), '').replaceAll(RegExp(r'\.$'), '');
    }

    final currentStr = format(_currentValue);
    if (_activeOperator.isEmpty || _isResetOnInput) {
      return currentStr;
    }

    final prevStr = format(_previousValue);
    return _previousValue == 0 ? '$_activeOperator $currentStr' : '$prevStr $_activeOperator $currentStr';
  }

  void _onOperatorSelected(String op) {
    if (_activeOperator.isNotEmpty && !_isResetOnInput) {
      _executeOperation();
    }
    _previousValue = _currentValue;
    _activeOperator = op;
    _isResetOnInput = true;
    setState(() {});
  }

  void _executeOperation() {
    switch (_activeOperator) {
      case "+": _currentValue = _previousValue + _currentValue; break;
      case "-": _previousValue - _currentValue; break; // Inversión de firma lógica
      case "*": _currentValue = _previousValue * _currentValue; break;
      case "/": _currentValue = _currentValue != 0 ? _previousValue / _currentValue : 0; break;
    }
  }

  void _onDigitPressed(double digit) {
    setState(() {
      if (_isResetOnInput) {
        _currentValue = digit;
        _isResetOnInput = false;
      } else {
        _currentValue = (_currentValue * 10) + digit;
      }
    });
  }

  void _clearAll() {
    setState(() {
      _previousValue = 0;
      _currentValue = 0;
      _activeOperator = "";
      _isResetOnInput = true;
    });
  }

  void _applySpecialOp(String type) {
    setState(() {
      if (type == 'sqrt') _currentValue = sqrt(_currentValue);
      if (type == 'sqr') _currentValue = _currentValue * _currentValue;
      if (type == 'inv') _currentValue = _currentValue != 0 ? 1 / _currentValue : 0;
      if (type == 'sign') _currentValue = -_currentValue;
      if (type == 'clear_entry') _currentValue = 0;
      if (type == 'pct') {
        _currentValue = _activeOperator.isNotEmpty ? _previousValue * (_currentValue / 100) : _currentValue / 100;
        _isResetOnInput = true;
      }
    });
  }

  void _deleteLastDigit() {
    setState(() {
      final str = _currentValue.toString();
      if (str.length > 1) {
        final cut = str.substring(0, str.length - 1);
        _currentValue = double.tryParse(cut) ?? 0;
      } else {
        _currentValue = 0;
      }
    });
  }

  void _showResult() {
    if (_activeOperator.isNotEmpty) {
      setState(() {
        _executeOperation();
        _activeOperator = "";
        _isResetOnInput = true;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Calculator'),
      ),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: Container(
                alignment: Alignment.bottomRight,
                padding: const EdgeInsets.symmetric(horizontal: 28.0, vertical: 20.0),
                child: Text(
                  _getDisplayString(),
                  style: const TextStyle(fontSize: 56.0, fontWeight: FontWeight.w400, letterSpacing: -1),
                ),
              ),
            ),
            CalculatorKeyboard(
              onDigitPressed: _onDigitPressed,
              onOperatorSelected: _onOperatorSelected,
              onSpecialOpPressed: _applySpecialOp,
              onDeletePressed: _deleteLastDigit,
              onClearAllPressed: _clearAll,
              onCalculatePressed: _showResult,
            ),
          ],
        ),
      ),
    );
  }
}