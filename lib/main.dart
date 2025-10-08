import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'core/theme/theme.dart';
import 'features/max_number/presentation/cubit/number_cubit.dart';
import 'features/max_number/presentation/pages/number_page.dart';

void main() {
  runApp(const MaxNumberApp());
}

class MaxNumberApp extends StatelessWidget {
  const MaxNumberApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => NumberCubit(),
      child: MaterialApp(
        title: 'Max Number App',
        debugShowCheckedModeBanner: false,
        // Aplicando el tema personalizado con Material Design 3
        theme: AppTheme.lightTheme,
        home: const NumberPage(),
      ),
    );
  }
}