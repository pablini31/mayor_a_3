import 'package:equatable/equatable.dart';

/// Entidad inmutable que representa los tres números ingresados por el usuario
class NumberEntity extends Equatable {
  final double number1;
  final double number2;
  final double number3;

  const NumberEntity({
    required this.number1,
    required this.number2,
    required this.number3,
  });

  /// Crea una instancia con valores iniciales en 0
  const NumberEntity.initial()
      : number1 = 0.0,
        number2 = 0.0,
        number3 = 0.0;

  /// Crea una copia con valores actualizados
  NumberEntity copyWith({
    double? number1,
    double? number2,
    double? number3,
  }) {
    return NumberEntity(
      number1: number1 ?? this.number1,
      number2: number2 ?? this.number2,
      number3: number3 ?? this.number3,
    );
  }

  /// Determina cuál es el número mayor
  double get maxNumber {
    if (number1 >= number2 && number1 >= number3) {
      return number1;
    } else if (number2 >= number1 && number2 >= number3) {
      return number2;
    } else {
      return number3;
    }
  }

  /// Obtiene el nombre del número mayor para mostrar al usuario
  String get maxNumberLabel {
    final max = maxNumber;
    if (max == number1) {
      return 'Primer número';
    } else if (max == number2) {
      return 'Segundo número';
    } else {
      return 'Tercer número';
    }
  }

  /// Lista de todos los números para facilitar operaciones
  List<double> get allNumbers => [number1, number2, number3];

  @override
  List<Object> get props => [number1, number2, number3];

  @override
  String toString() => 'NumberEntity(number1: $number1, number2: $number2, number3: $number3)';
}