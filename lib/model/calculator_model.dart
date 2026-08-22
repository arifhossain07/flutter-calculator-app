class Calculate {
  String calculate({required String value}) {
    try {
      int operatorIndex = value.indexOf(RegExp(r'[\+\-\X/%*]'));
      if (operatorIndex == -1) {
        return value;
      }
      String operand1 = value.substring(0, operatorIndex);
      String operator = value[operatorIndex];
      String operand2 = value.substring(operatorIndex + 1);

      if (operand1.isEmpty || operand2.isEmpty) {
        return '';
      }

      double firstNumber = double.parse(operand1);
      double secondNumber = double.parse(operand2);
      double result;

      switch (operator) {
        case '+':
          result = firstNumber + secondNumber;
          break;
        case '-':
          result = firstNumber - secondNumber;
          break;
        case 'X':
        case '*':
          result = firstNumber * secondNumber;
          break;
        case '/':
          if (secondNumber == 0) {
            return 'Error';
          }
          result = firstNumber / secondNumber;
          break;
        case '%':
          result = firstNumber % secondNumber;
          break;
        default:
          return '';
      }

      // Remove trailing .0 if it's an integer result
      if (result == result.toInt()) {
        return result.toInt().toString();
      }
      
      // Limit to 8 decimal places for long decimals
      String resultString = result.toString();
      if (resultString.contains('.') && resultString.split('.')[1].length > 8) {
        return result.toStringAsFixed(8).replaceAll(RegExp(r'0+$'), '').replaceAll(RegExp(r'\.$'), '');
      }
      
      return resultString;
    } catch (e) {
      return 'Error';
    }
  }
}
