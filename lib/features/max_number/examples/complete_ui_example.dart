import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../presentation/cubit/number_cubit.dart';
import '../presentation/widgets/number_input_field.dart';
import '../presentation/widgets/action_buttons.dart';
import '../presentation/widgets/result_display.dart';
import '../presentation/widgets/number_summary_card.dart';

/// Ejemplo completo de cómo usar todos los widgets modulares con el Cubit
class CompleteUIExample extends StatelessWidget {
  const CompleteUIExample({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => NumberCubit(),
      child: const _CompleteUIContent(),
    );
  }
}

class _CompleteUIContent extends StatefulWidget {
  const _CompleteUIContent();

  @override
  State<_CompleteUIContent> createState() => _CompleteUIContentState();
}

class _CompleteUIContentState extends State<_CompleteUIContent> {
  final TextEditingController _controller1 = TextEditingController();
  final TextEditingController _controller2 = TextEditingController();
  final TextEditingController _controller3 = TextEditingController();

  @override
  void dispose() {
    _controller1.dispose();
    _controller2.dispose();
    _controller3.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Ejemplo Completo de UI'),
        backgroundColor: Theme.of(context).colorScheme.primary,
        foregroundColor: Theme.of(context).colorScheme.onPrimary,
      ),
      body: BlocListener<NumberCubit, NumberState>(
        listener: (context, state) {
          // Reaccionar a cambios de estado
          if (state is NumberInitial) {
            _controller1.clear();
            _controller2.clear();
            _controller3.clear();
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Números reseteados')),
            );
          }
          
          if (state is NumberError) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.message),
                backgroundColor: Theme.of(context).colorScheme.error,
              ),
            );
          }
        },
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Título de la sección
              Text(
                'Conexión de Widgets con Cubit',
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 24),

              // Campos de entrada usando NumberInputField
              _buildInputSection(),
              const SizedBox(height: 24),

              // Botones de acción usando ActionButtons
              const ActionButtons(),
              const SizedBox(height: 24),

              // Mostrar resultado usando ResultDisplay
              const ResultDisplay(),
              const SizedBox(height: 24),

              // Resumen adicional usando NumberSummaryCard
              const NumberSummaryCard(),
              const SizedBox(height: 24),

              // Información sobre el estado actual
              _buildStateInfo(),
            ],
          ),
        ),
      ),
    );
  }

  /// Sección de campos de entrada
  Widget _buildInputSection() {
    return BlocBuilder<NumberCubit, NumberState>(
      builder: (context, state) {
        final cubit = context.read<NumberCubit>();
        
        return Card(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Ingresa los Números',
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                const SizedBox(height: 16),
                
                // Ejemplo de cómo conectar NumberInputField con el Cubit
                NumberInputField(
                  label: 'Primer número',
                  controller: _controller1,
                  onChanged: (value) {
                    // Conexión directa con el método del Cubit
                    cubit.updateNumber1(value);
                  },
                ),
                const SizedBox(height: 16),
                
                NumberInputField(
                  label: 'Segundo número',
                  controller: _controller2,
                  onChanged: (value) {
                    // Conexión directa con el método del Cubit
                    cubit.updateNumber2(value);
                  },
                ),
                const SizedBox(height: 16),
                
                NumberInputField(
                  label: 'Tercer número',
                  controller: _controller3,
                  onChanged: (value) {
                    // Conexión directa con el método del Cubit
                    cubit.updateNumber3(value);
                  },
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  /// Información sobre el estado actual del Cubit
  Widget _buildStateInfo() {
    return BlocBuilder<NumberCubit, NumberState>(
      builder: (context, state) {
        return Card(
          color: Colors.grey.shade50,
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Estado del Cubit',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                Text('Tipo de Estado: ${state.runtimeType}'),
                Text('Números: ${state.numbers.allNumbers}'),
                Text('Mayor Actual: ${state.numbers.maxNumber}'),
                Text('Etiqueta: ${state.numbers.maxNumberLabel}'),
                if (state is NumberError) ...[
                  const SizedBox(height: 8),
                  Text(
                    'Error: ${state.message}',
                    style: TextStyle(color: Theme.of(context).colorScheme.error),
                  ),
                ],
              ],
            ),
          ),
        );
      },
    );
  }
}