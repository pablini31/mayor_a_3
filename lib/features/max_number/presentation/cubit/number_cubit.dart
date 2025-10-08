import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';

import '../../domain/entities/number_entity.dart';

part 'number_state.dart';

/// Cubit que maneja la lógica de negocio para encontrar el número mayor
class NumberCubit extends Cubit<NumberState> {
  NumberCubit() : super(const NumberInitial());

  /// Actualiza el primer número y recalcula automáticamente el mayor
  void updateNumber1(String value) {
    final parsedValue = _parseNumber(value);
    if (parsedValue == null) {
      emit(NumberError(
        message: 'El primer número debe ser un valor numérico válido',
        numbers: state.numbers,
      ));
      return;
    }

    final updatedNumbers = state.numbers.copyWith(number1: parsedValue);
    emit(NumberUpdated(numbers: updatedNumbers));
  }

  /// Actualiza el segundo número y recalcula automáticamente el mayor
  void updateNumber2(String value) {
    final parsedValue = _parseNumber(value);
    if (parsedValue == null) {
      emit(NumberError(
        message: 'El segundo número debe ser un valor numérico válido',
        numbers: state.numbers,
      ));
      return;
    }

    final updatedNumbers = state.numbers.copyWith(number2: parsedValue);
    emit(NumberUpdated(numbers: updatedNumbers));
  }

  /// Actualiza el tercer número y recalcula automáticamente el mayor
  void updateNumber3(String value) {
    final parsedValue = _parseNumber(value);
    if (parsedValue == null) {
      emit(NumberError(
        message: 'El tercer número debe ser un valor numérico válido',
        numbers: state.numbers,
      ));
      return;
    }

    final updatedNumbers = state.numbers.copyWith(number3: parsedValue);
    emit(NumberUpdated(numbers: updatedNumbers));
  }

  /// Calcula explícitamente el número mayor (aunque ya se calcula automáticamente)
  void calculateMax() {
    // La lógica del cálculo está en la entidad NumberEntity.maxNumber
    // Este método puede usarse para forzar una actualización del estado
    emit(NumberUpdated(numbers: state.numbers));
  }

  /// Reinicia todos los números a sus valores iniciales (0)
  void clearNumbers() {
    emit(const NumberInitial());
  }

  /// Actualiza múltiples números a la vez
  void updateAllNumbers({
    String? number1,
    String? number2,
    String? number3,
  }) {
    double? parsedNumber1;
    double? parsedNumber2;
    double? parsedNumber3;

    // Validar y parsear cada número
    if (number1 != null) {
      parsedNumber1 = _parseNumber(number1);
      if (parsedNumber1 == null) {
        emit(NumberError(
          message: 'El primer número debe ser un valor numérico válido',
          numbers: state.numbers,
        ));
        return;
      }
    }

    if (number2 != null) {
      parsedNumber2 = _parseNumber(number2);
      if (parsedNumber2 == null) {
        emit(NumberError(
          message: 'El segundo número debe ser un valor numérico válido',
          numbers: state.numbers,
        ));
        return;
      }
    }

    if (number3 != null) {
      parsedNumber3 = _parseNumber(number3);
      if (parsedNumber3 == null) {
        emit(NumberError(
          message: 'El tercer número debe ser un valor numérico válido',
          numbers: state.numbers,
        ));
        return;
      }
    }

    // Actualizar los números
    final updatedNumbers = state.numbers.copyWith(
      number1: parsedNumber1,
      number2: parsedNumber2,
      number3: parsedNumber3,
    );

    emit(NumberUpdated(numbers: updatedNumbers));
  }

  /// Método privado para parsear strings a números
  double? _parseNumber(String value) {
    if (value.isEmpty) return 0.0;
    return double.tryParse(value.trim());
  }

  /// Getter para obtener el número mayor actual
  double get currentMaxNumber => state.numbers.maxNumber;

  /// Getter para obtener la etiqueta del número mayor
  String get currentMaxNumberLabel => state.numbers.maxNumberLabel;

  /// Getter para verificar si todos los números son válidos
  bool get hasValidNumbers => true; // Siempre válidos ya que usamos 0.0 por defecto

  /// Getter para obtener todos los números como lista
  List<double> get allNumbers => state.numbers.allNumbers;
}