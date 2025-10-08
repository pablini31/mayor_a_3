import '../../domain/entities/number_entity.dart';

/// Repositorio para operaciones relacionadas con números
/// En este caso simple, principalmente valida y crea entidades
class NumberRepositoryImpl {
  
  /// Valida que un string pueda convertirse a número
  bool isValidNumber(String value) {
    if (value.isEmpty) return true; // Permitir vacío (se convierte a 0)
    return double.tryParse(value.trim()) != null;
  }

  /// Convierte un string a double, retornando 0.0 si está vacío o es inválido
  double parseNumber(String value) {
    if (value.isEmpty) return 0.0;
    return double.tryParse(value.trim()) ?? 0.0;
  }

  /// Crea una nueva entidad NumberEntity con los valores proporcionados
  NumberEntity createNumberEntity({
    required double number1,
    required double number2,
    required double number3,
  }) {
    return NumberEntity(
      number1: number1,
      number2: number2,
      number3: number3,
    );
  }

  /// Encuentra el número mayor entre tres valores
  double findMaxNumber(double number1, double number2, double number3) {
    if (number1 >= number2 && number1 >= number3) {
      return number1;
    } else if (number2 >= number1 && number2 >= number3) {
      return number2;
    } else {
      return number3;
    }
  }

  /// Determina qué posición tiene el número mayor (1, 2, o 3)
  int findMaxNumberPosition(double number1, double number2, double number3) {
    final max = findMaxNumber(number1, number2, number3);
    if (max == number1) return 1;
    if (max == number2) return 2;
    return 3;
  }

  /// Valida que todos los números sean válidos
  bool validateAllNumbers(String number1, String number2, String number3) {
    return isValidNumber(number1) && 
           isValidNumber(number2) && 
           isValidNumber(number3);
  }
}