import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../cubit/number_cubit.dart';
import '../widgets/number_input_field.dart';
import '../widgets/result_display.dart';
import '../widgets/action_buttons.dart';
import '../../../../core/theme/text_styles.dart';

/// Página principal de la aplicación para calcular el mayor de 3 números
class NumberPage extends StatefulWidget {
  const NumberPage({super.key});

  @override
  State<NumberPage> createState() => _NumberPageState();
}

class _NumberPageState extends State<NumberPage> {
  // Controladores para los campos de texto
  final TextEditingController _number1Controller = TextEditingController();
  final TextEditingController _number2Controller = TextEditingController();
  final TextEditingController _number3Controller = TextEditingController();

  @override
  void dispose() {
    _number1Controller.dispose();
    _number2Controller.dispose();
    _number3Controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Mayor de 3 números'),
        centerTitle: true,
      ),
      body: BlocListener<NumberCubit, NumberState>(
        listener: (context, state) {
          // Limpiar campos cuando se resetea
          if (state is NumberInitial) {
            _number1Controller.clear();
            _number2Controller.clear();
            _number3Controller.clear();
          }
        },
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Encabezado con instrucciones
              _buildHeader(context),
              const SizedBox(height: 32),
              
              // Campos de entrada de números
              _buildNumberInputs(context),
              const SizedBox(height: 32),
              
              // Botones de acción
              const ActionButtons(),
              const SizedBox(height: 32),
              
              // Mostrar resultado
              const ResultDisplay(),
            ],
          ),
        ),
      ),
    );
  }

  /// Widget del encabezado con instrucciones
  Widget _buildHeader(BuildContext context) {
    return Card(
      color: Theme.of(context).colorScheme.primaryContainer.withOpacity(0.3),
      elevation: 0,
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            Icon(
              Icons.functions_rounded,
              size: 40,
              color: Theme.of(context).colorScheme.primary,
            ),
            const SizedBox(height: 12),
            Text(
              'Calculadora del Mayor',
              style: AppTextStyles.titleLarge,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            Text(
              'Ingresa tres números y descubre cuál es el mayor de todos',
              style: AppTextStyles.bodyMedium,
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  /// Widget que contiene los tres campos de entrada
  Widget _buildNumberInputs(BuildContext context) {
    return BlocBuilder<NumberCubit, NumberState>(
      builder: (context, state) {
        final cubit = context.read<NumberCubit>();
        String? errorText;
        
        // Mostrar error específico si existe
        if (state is NumberError) {
          errorText = state.message;
        }

        return Column(
          children: [
            // Campo para el primer número
            NumberInputField(
              label: 'Primer número',
              hintText: 'Ej: 25.5',
              controller: _number1Controller,
              errorText: errorText?.contains('primer') == true ? errorText : null,
              onChanged: (value) => cubit.updateNumber1(value),
            ),
            const SizedBox(height: 20),
            
            // Campo para el segundo número
            NumberInputField(
              label: 'Segundo número',
              hintText: 'Ej: 18.3',
              controller: _number2Controller,
              errorText: errorText?.contains('segundo') == true ? errorText : null,
              onChanged: (value) => cubit.updateNumber2(value),
            ),
            const SizedBox(height: 20),
            
            // Campo para el tercer número
            NumberInputField(
              label: 'Tercer número',
              hintText: 'Ej: 42.7',
              controller: _number3Controller,
              errorText: errorText?.contains('tercer') == true ? errorText : null,
              onChanged: (value) => cubit.updateNumber3(value),
            ),
          ],
        );
      },
    );
  }
}