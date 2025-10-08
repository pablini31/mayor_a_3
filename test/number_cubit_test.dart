import 'package:flutter_test/flutter_test.dart';
import 'package:bloc_test/bloc_test.dart';

import 'package:max_number_app/features/max_number/presentation/cubit/number_cubit.dart';
import 'package:max_number_app/features/max_number/domain/entities/number_entity.dart';

void main() {
  group('NumberCubit Tests', () {
    late NumberCubit numberCubit;

    setUp(() {
      numberCubit = NumberCubit();
    });

    tearDown(() {
      numberCubit.close();
    });

    test('initial state should be NumberInitial with zeros', () {
      expect(numberCubit.state, isA<NumberInitial>());
      expect(numberCubit.state.numbers.number1, equals(0.0));
      expect(numberCubit.state.numbers.number2, equals(0.0));
      expect(numberCubit.state.numbers.number3, equals(0.0));
    });

    group('updateNumber1', () {
      blocTest<NumberCubit, NumberState>(
        'should emit NumberUpdated when valid number is provided',
        build: () => numberCubit,
        act: (cubit) => cubit.updateNumber1('25.5'),
        expect: () => [
          isA<NumberUpdated>().having(
            (state) => state.numbers.number1,
            'number1',
            equals(25.5),
          ),
        ],
      );

      blocTest<NumberCubit, NumberState>(
        'should emit NumberError when invalid number is provided',
        build: () => numberCubit,
        act: (cubit) => cubit.updateNumber1('abc'),
        expect: () => [
          isA<NumberError>().having(
            (state) => state.message,
            'error message',
            contains('primer número'),
          ),
        ],
      );

      blocTest<NumberCubit, NumberState>(
        'should convert empty string to 0.0',
        build: () => numberCubit,
        act: (cubit) => cubit.updateNumber1(''),
        expect: () => [
          isA<NumberUpdated>().having(
            (state) => state.numbers.number1,
            'number1',
            equals(0.0),
          ),
        ],
      );
    });

    group('updateNumber2', () {
      blocTest<NumberCubit, NumberState>(
        'should emit NumberUpdated when valid number is provided',
        build: () => numberCubit,
        act: (cubit) => cubit.updateNumber2('15.3'),
        expect: () => [
          isA<NumberUpdated>().having(
            (state) => state.numbers.number2,
            'number2',
            equals(15.3),
          ),
        ],
      );

      blocTest<NumberCubit, NumberState>(
        'should emit NumberError when invalid number is provided',
        build: () => numberCubit,
        act: (cubit) => cubit.updateNumber2('xyz'),
        expect: () => [
          isA<NumberError>().having(
            (state) => state.message,
            'error message',
            contains('segundo número'),
          ),
        ],
      );
    });

    group('updateNumber3', () {
      blocTest<NumberCubit, NumberState>(
        'should emit NumberUpdated when valid number is provided',
        build: () => numberCubit,
        act: (cubit) => cubit.updateNumber3('42.7'),
        expect: () => [
          isA<NumberUpdated>().having(
            (state) => state.numbers.number3,
            'number3',
            equals(42.7),
          ),
        ],
      );

      blocTest<NumberCubit, NumberState>(
        'should emit NumberError when invalid number is provided',
        build: () => numberCubit,
        act: (cubit) => cubit.updateNumber3('invalid'),
        expect: () => [
          isA<NumberError>().having(
            (state) => state.message,
            'error message',
            contains('tercer número'),
          ),
        ],
      );
    });

    group('calculateMax', () {
      blocTest<NumberCubit, NumberState>(
        'should calculate max correctly when number1 is largest',
        build: () => numberCubit,
        seed: () => NumberUpdated(
          numbers: const NumberEntity(
            number1: 100.0,
            number2: 50.0,
            number3: 75.0,
          ),
        ),
        act: (cubit) => cubit.calculateMax(),
        expect: () => [
          isA<NumberUpdated>().having(
            (state) => state.numbers.maxNumber,
            'maxNumber',
            equals(100.0),
          ),
        ],
      );

      blocTest<NumberCubit, NumberState>(
        'should calculate max correctly when number2 is largest',
        build: () => numberCubit,
        seed: () => NumberUpdated(
          numbers: const NumberEntity(
            number1: 25.0,
            number2: 150.0,
            number3: 75.0,
          ),
        ),
        act: (cubit) => cubit.calculateMax(),
        expect: () => [
          isA<NumberUpdated>().having(
            (state) => state.numbers.maxNumber,
            'maxNumber',
            equals(150.0),
          ),
        ],
      );

      blocTest<NumberCubit, NumberState>(
        'should calculate max correctly when number3 is largest',
        build: () => numberCubit,
        seed: () => NumberUpdated(
          numbers: const NumberEntity(
            number1: 25.0,
            number2: 50.0,
            number3: 200.0,
          ),
        ),
        act: (cubit) => cubit.calculateMax(),
        expect: () => [
          isA<NumberUpdated>().having(
            (state) => state.numbers.maxNumber,
            'maxNumber',
            equals(200.0),
          ),
        ],
      );

      blocTest<NumberCubit, NumberState>(
        'should handle equal numbers correctly',
        build: () => numberCubit,
        seed: () => NumberUpdated(
          numbers: const NumberEntity(
            number1: 50.0,
            number2: 50.0,
            number3: 50.0,
          ),
        ),
        act: (cubit) => cubit.calculateMax(),
        expect: () => [
          isA<NumberUpdated>().having(
            (state) => state.numbers.maxNumber,
            'maxNumber',
            equals(50.0),
          ),
        ],
      );

      blocTest<NumberCubit, NumberState>(
        'should handle negative numbers correctly',
        build: () => numberCubit,
        seed: () => NumberUpdated(
          numbers: const NumberEntity(
            number1: -10.0,
            number2: -5.0,
            number3: -15.0,
          ),
        ),
        act: (cubit) => cubit.calculateMax(),
        expect: () => [
          isA<NumberUpdated>().having(
            (state) => state.numbers.maxNumber,
            'maxNumber',
            equals(-5.0),
          ),
        ],
      );
    });

    group('clearNumbers', () {
      blocTest<NumberCubit, NumberState>(
        'should reset to initial state',
        build: () => numberCubit,
        seed: () => NumberUpdated(
          numbers: const NumberEntity(
            number1: 100.0,
            number2: 200.0,
            number3: 300.0,
          ),
        ),
        act: (cubit) => cubit.clearNumbers(),
        expect: () => [
          isA<NumberInitial>(),
        ],
      );
    });

    group('updateAllNumbers', () {
      blocTest<NumberCubit, NumberState>(
        'should update all numbers when all are valid',
        build: () => numberCubit,
        act: (cubit) => cubit.updateAllNumbers(
          number1: '10.5',
          number2: '20.3',
          number3: '15.7',
        ),
        expect: () => [
          isA<NumberUpdated>()
              .having((state) => state.numbers.number1, 'number1', equals(10.5))
              .having((state) => state.numbers.number2, 'number2', equals(20.3))
              .having((state) => state.numbers.number3, 'number3', equals(15.7))
              .having((state) => state.numbers.maxNumber, 'maxNumber', equals(20.3)),
        ],
      );

      blocTest<NumberCubit, NumberState>(
        'should emit error when first number is invalid',
        build: () => numberCubit,
        act: (cubit) => cubit.updateAllNumbers(
          number1: 'invalid',
          number2: '20.0',
          number3: '15.0',
        ),
        expect: () => [
          isA<NumberError>().having(
            (state) => state.message,
            'error message',
            contains('primer número'),
          ),
        ],
      );
    });

    group('getters', () {
      test('currentMaxNumber should return correct value', () {
        numberCubit.emit(NumberUpdated(
          numbers: const NumberEntity(
            number1: 10.0,
            number2: 25.0,
            number3: 15.0,
          ),
        ));

        expect(numberCubit.currentMaxNumber, equals(25.0));
      });

      test('currentMaxNumberLabel should return correct label', () {
        numberCubit.emit(NumberUpdated(
          numbers: const NumberEntity(
            number1: 10.0,
            number2: 25.0,
            number3: 15.0,
          ),
        ));

        expect(numberCubit.currentMaxNumberLabel, equals('Segundo número'));
      });

      test('allNumbers should return list of all numbers', () {
        numberCubit.emit(NumberUpdated(
          numbers: const NumberEntity(
            number1: 10.0,
            number2: 25.0,
            number3: 15.0,
          ),
        ));

        expect(numberCubit.allNumbers, equals([10.0, 25.0, 15.0]));
      });

      test('hasValidNumbers should always return true', () {
        expect(numberCubit.hasValidNumbers, isTrue);
      });
    });
  });
}