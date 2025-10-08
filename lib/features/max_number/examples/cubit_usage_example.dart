import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../presentation/cubit/number_cubit.dart';

/// Ejemplo práctico de cómo usar el NumberCubit
class CubitUsageExample extends StatelessWidget {
  const CubitUsageExample({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Ejemplo de Uso del Cubit'),
      ),
      body: BlocProvider(
        create: (context) => NumberCubit(),
        child: const _CubitExampleContent(),
      ),
    );
  }
}

class _CubitExampleContent extends StatelessWidget {
  const _CubitExampleContent();

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<NumberCubit>();

    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Ejemplo de Uso del NumberCubit',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 20),

          // Mostrar estado actual
          BlocBuilder<NumberCubit, NumberState>(
            builder: (context, state) {
              return Card(
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Estado Actual: ${state.runtimeType}'),
                      const SizedBox(height: 8),
                      Text('Número 1: ${state.numbers.number1}'),
                      Text('Número 2: ${state.numbers.number2}'),
                      Text('Número 3: ${state.numbers.number3}'),
                      const SizedBox(height: 8),
                      Text(
                        'Número Mayor: ${state.numbers.maxNumber}',
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Colors.green,
                        ),
                      ),
                      Text(
                        'Etiqueta: ${state.numbers.maxNumberLabel}',
                        style: const TextStyle(fontStyle: FontStyle.italic),
                      ),
                      if (state is NumberError) ...[
                        const SizedBox(height: 8),
                        Text(
                          'Error: ${state.message}',
                          style: const TextStyle(color: Colors.red),
                        ),
                      ],
                    ],
                  ),
                ),
              );
            },
          ),

          const SizedBox(height: 20),

          // Botones de ejemplo para probar la funcionalidad
          const Text(
            'Acciones de Prueba:',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 10),

          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              ElevatedButton(
                onPressed: () => cubit.updateNumber1('25'),
                child: const Text('Número 1 = 25'),
              ),
              ElevatedButton(
                onPressed: () => cubit.updateNumber2('15'),
                child: const Text('Número 2 = 15'),
              ),
              ElevatedButton(
                onPressed: () => cubit.updateNumber3('30'),
                child: const Text('Número 3 = 30'),
              ),
              ElevatedButton(
                onPressed: () => cubit.updateAllNumbers(
                  number1: '100',
                  number2: '200',
                  number3: '150',
                ),
                child: const Text('Todos: 100, 200, 150'),
              ),
              ElevatedButton(
                onPressed: () => cubit.updateNumber1('abc'),
                child: const Text('Error: Número 1 = "abc"'),
              ),
              ElevatedButton(
                onPressed: () => cubit.clearNumbers(),
                child: const Text('Limpiar Todo'),
              ),
            ],
          ),

          const SizedBox(height: 20),

          // Información sobre getters
          BlocBuilder<NumberCubit, NumberState>(
            builder: (context, state) {
              return Card(
                color: Colors.blue.shade50,
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Getters de Conveniencia:',
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 8),
                      Text('currentMaxNumber: ${cubit.currentMaxNumber}'),
                      Text('currentMaxNumberLabel: ${cubit.currentMaxNumberLabel}'),
                      Text('hasValidNumbers: ${cubit.hasValidNumbers}'),
                      Text('allNumbers: ${cubit.allNumbers}'),
                    ],
                  ),
                ),
              );
            },
          ),

          const SizedBox(height: 20),

          // Explicación del flujo
          const Card(
            child: Padding(
              padding: EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Flujo de Estados:',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 8),
                  Text('1. Estado inicial: NumberInitial (0,0,0)'),
                  Text('2. Al actualizar número: NumberUpdated (recalcula automáticamente)'),
                  Text('3. Si hay error: NumberError (con mensaje específico)'),
                  Text('4. Al limpiar: vuelve a NumberInitial'),
                  SizedBox(height: 8),
                  Text(
                    'Nota: El número mayor se calcula automáticamente en cada cambio.',
                    style: TextStyle(fontStyle: FontStyle.italic),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}