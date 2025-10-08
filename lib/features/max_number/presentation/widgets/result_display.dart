import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../cubit/number_cubit.dart';
import '../../../../core/theme/text_styles.dart';

/// Widget que muestra el resultado del cálculo o mensajes de estado
class ResultDisplay extends StatelessWidget {
  const ResultDisplay({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<NumberCubit, NumberState>(
      builder: (context, state) {
        // Mostrar error si existe
        if (state is NumberError) {
          return _buildErrorCard(context, state.message);
        }

        // Mostrar resultado si hay números válidos
        if (state is NumberUpdated || state is NumberInitial) {
          final numbers = state.numbers;
          
          // Si todos los números son 0, mostrar mensaje inicial
          if (numbers.number1 == 0.0 && 
              numbers.number2 == 0.0 && 
              numbers.number3 == 0.0) {
            return _buildInitialCard(context);
          }

          // Mostrar el resultado del cálculo
          return _buildResultCard(context, numbers.maxNumber, numbers.maxNumberLabel);
        }

        return const SizedBox.shrink();
      },
    );
  }

  /// Card para mostrar errores
  Widget _buildErrorCard(BuildContext context, String message) {
    return Card(
      color: Theme.of(context).colorScheme.errorContainer,
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Row(
          children: [
            Icon(
              Icons.error_outline_rounded,
              color: Theme.of(context).colorScheme.onErrorContainer,
              size: 28,
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Error de Validación',
                    style: Theme.of(context).textTheme.titleSmall?.copyWith(
                      color: Theme.of(context).colorScheme.onErrorContainer,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    message,
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: Theme.of(context).colorScheme.onErrorContainer,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// Card para estado inicial
  Widget _buildInitialCard(BuildContext context) {
    return Card(
      color: Theme.of(context).colorScheme.surfaceContainerHighest,
      elevation: 1,
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            Icon(
              Icons.calculate_outlined,
              size: 48,
              color: Theme.of(context).colorScheme.onSurfaceVariant,
            ),
            const SizedBox(height: 12),
            Text(
              'Aún no hay resultado',
              style: AppTextStyles.titleLarge.copyWith(
                color: Theme.of(context).colorScheme.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Ingresa tres números para calcular cuál es el mayor',
              style: AppTextStyles.bodyMedium,
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  /// Card para mostrar el resultado
  Widget _buildResultCard(BuildContext context, double maxNumber, String label) {
    return Card(
      color: Theme.of(context).colorScheme.primaryContainer,
      elevation: 3,
      child: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          children: [
            // Icono de trofeo
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.primary,
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.emoji_events_rounded,
                size: 32,
                color: Theme.of(context).colorScheme.onPrimary,
              ),
            ),
            const SizedBox(height: 16),
            
            // Título
            Text(
              'El número mayor es:',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                color: Theme.of(context).colorScheme.onPrimaryContainer,
              ),
            ),
            const SizedBox(height: 12),
            
            // Número mayor
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.primary.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                maxNumber.toString(),
                style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                  color: Theme.of(context).colorScheme.primary,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            const SizedBox(height: 8),
            
            // Etiqueta
            Text(
              '($label)',
              style: AppTextStyles.bodyMedium.copyWith(
                color: Theme.of(context).colorScheme.onPrimaryContainer,
                fontStyle: FontStyle.italic,
              ),
            ),
          ],
        ),
      ),
    );
  }
}