import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../cubit/number_cubit.dart';

/// Widget que contiene los botones de acción (Calcular y Resetear)
class ActionButtons extends StatelessWidget {
  const ActionButtons({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<NumberCubit, NumberState>(
      builder: (context, state) {
        final cubit = context.read<NumberCubit>();
        
        return Column(
          children: [
            // Botón principal para calcular/mostrar resultado
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: () => cubit.calculateMax(),
                icon: const Icon(Icons.calculate_outlined),
                label: const Text('Calcular Mayor'),
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                ),
              ),
            ),
            const SizedBox(height: 12),
            
            // Fila con botones secundarios
            Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () => cubit.clearNumbers(),
                    icon: const Icon(Icons.refresh_outlined),
                    label: const Text('Resetear'),
                    style: OutlinedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 12),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () => _showNumbersInfo(context, state),
                    icon: const Icon(Icons.info_outline),
                    label: const Text('Info'),
                    style: OutlinedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 12),
                    ),
                  ),
                ),
              ],
            ),
          ],
        );
      },
    );
  }

  /// Muestra información detallada de los números
  void _showNumbersInfo(BuildContext context, NumberState state) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Información de Números'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Número 1: ${state.numbers.number1}'),
            Text('Número 2: ${state.numbers.number2}'),
            Text('Número 3: ${state.numbers.number3}'),
            const Divider(),
            Text(
              'Mayor: ${state.numbers.maxNumber}',
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            Text('Posición: ${state.numbers.maxNumberLabel}'),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Cerrar'),
          ),
        ],
      ),
    );
  }
}