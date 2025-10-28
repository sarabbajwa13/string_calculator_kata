class StringCalculator {
  int add(String numbers) {
    if (numbers.isEmpty) {
      return 0;
    }

    final _ParseResult parseResult = _parse(numbers);
    final List<int> values = parseResult.values;

    final List<int> negativeValues = values.where((int v) => v < 0).toList();
    if (negativeValues.isNotEmpty) {
      final String negativesList = negativeValues.join(',');
      throw FormatException('negative numbers not allowed $negativesList');
    }

    return values.fold<int>(0, (int sum, int v) => sum + v);
  }

  _ParseResult _parse(String input) {
    String delimitersPattern = r'[\n,]';
    String numbersSection = input;

    if (input.startsWith('//')) {
      final int newlineIndex = input.indexOf('\n');
      if (newlineIndex == -1) {
        throw FormatException('Invalid input: missing newline after delimiter');
      }
      String delimiterSpec = input.substring(2, newlineIndex);

      if (delimiterSpec.startsWith('[') && delimiterSpec.endsWith(']')) {
        delimiterSpec = delimiterSpec.substring(1, delimiterSpec.length - 1);
      }

      final String escaped = RegExp.escape(delimiterSpec);
      delimitersPattern = '(?:$escaped|\\n|,)';
      numbersSection = input.substring(newlineIndex + 1);
    }

    final RegExp splitter = RegExp(delimitersPattern);
    final List<String> pieces = numbersSection.split(splitter);
    final List<int> values = <int>[];
    for (final String piece in pieces) {
      if (piece.isEmpty) {
        continue;
      }
      values.add(int.parse(piece));
    }

    return _ParseResult(values);
  }
}

class _ParseResult {
  _ParseResult(this.values);
  final List<int> values;
}


