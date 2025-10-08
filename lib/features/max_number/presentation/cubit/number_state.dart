part of 'number_cubit.dart';

/// Estado base abstracto que contiene la entidad de números
abstract class NumberState extends Equatable {
  final NumberEntity numbers;

  const NumberState({required this.numbers});

  @override
  List<Object> get props => [numbers];
}

/// Estado inicial con todos los números en 0
class NumberInitial extends NumberState {
  const NumberInitial() : super(numbers: const NumberEntity.initial());
}

/// Estado cuando se han actualizado los números y se ha calculado el mayor
class NumberUpdated extends NumberState {
  const NumberUpdated({required super.numbers});
}

/// Estado de error cuando hay problemas con la validación
class NumberError extends NumberState {
  final String message;

  const NumberError({
    required this.message,
    required super.numbers,
  });

  @override
  List<Object> get props => [message, numbers];
}