class Validators {
  static String? validateNumber(String? value) {
    if (value == null || value.isEmpty) {
      return 'Por favor ingresa un número';
    }
    
    final number = double.tryParse(value);
    if (number == null) {
      return 'Por favor ingresa un número válido';
    }
    
    return null;
  }
  
  static bool isValidNumber(String? value) {
    if (value == null || value.isEmpty) return false;
    return double.tryParse(value) != null;
  }
}