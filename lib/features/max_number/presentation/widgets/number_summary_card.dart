import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../cubit/number_cubit.dart';
import '../../../../core/theme/text_styles.dart';

/// Widget que muestra un resumen de los números ingresados
class NumberSummaryCard extends StatelessWidget {
  const NumberSummaryCard({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<NumberCubit, NumberState>(
      builder: (context, state) {
        final numbers = state.numbers;
        
        return Card(
          elevation: 1,
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(
                      Icons.summarize_outlined,
                      color: Theme.of(context).colorScheme.primary,
                    ),
                    const SizedBox(width: 8),
                    Text(
                      'Resumen de Números',
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                
                // Lista de números
                _buildNumberRow(context, 'Número 1:', numbers.number1),
                const SizedBox(height: 8),
                _buildNumberRow(context, 'Número 2:', numbers.number2),
                const SizedBox(height: 8),
                _buildNumberRow(context, 'Número 3:', numbers.number3),
                
                const Divider(height: 24),
                
                // Resultado
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Mayor:',
                      style: AppTextStyles.titleLarge.copyWith(fontSize: 18),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        color: Theme.of(context).colorScheme.primaryContainer,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        numbers.maxNumber.toString(),
                        style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          color: Theme.of(context).colorScheme.onPrimaryContainer,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildNumberRow(BuildContext context, String label, double value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: AppTextStyles.bodyMedium,
        ),
        Text(
          value.toString(),
          style: Theme.of(context).textTheme.bodyLarge?.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}