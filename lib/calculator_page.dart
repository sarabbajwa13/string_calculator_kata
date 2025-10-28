import 'package:flutter/material.dart';
import 'package:string_calculator_kata/string_calculator.dart';

class CalculatorPage extends StatefulWidget {
  const CalculatorPage({super.key});

  @override
  State<CalculatorPage> createState() => _CalculatorPageState();
}

class _CalculatorPageState extends State<CalculatorPage> {
  final TextEditingController _controller = TextEditingController();
  final StringCalculator _calculator = StringCalculator();
  String _resultText = '';
  String? _errorText;

  void _calculate() {
    setState(() {
      _errorText = null;
      _resultText = '';
      try {
        final int sum = _calculator.add(_controller.text.trim());
        _resultText = sum.toString();
      } on FormatException catch (e) {
        _errorText = e.message;
      } on Object catch (e) {
        _errorText = 'Invalid input: $e';
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('String Calculator'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            const Text(
              'Enter numbers string (supports commas, newlines, or //;\\n...):',
            ),
            const SizedBox(height: 8),
            TextField(
              controller: _controller,
              decoration: InputDecoration(
                border: const OutlineInputBorder(),
                hintText: 'e.g. 1,2,3 or 1\n2,3 or //;\\n1;2',
                errorText: _errorText,
              ),
              maxLines: 3,
              minLines: 1,
            ),
            const SizedBox(height: 12),
            ElevatedButton(
              onPressed: _calculate,
              child: const Text('Calculate Sum'),
            ),
            const SizedBox(height: 16),
            Row(
              children: <Widget>[
                const Text(
                  'Result: ',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                Text(_resultText.isEmpty ? '-' : _resultText),
              ],
            ),
          ],
        ),
      ),
    );
  }
}


