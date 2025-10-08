import 'package:flutter/material.dart';
import '../core/theme/theme.dart';

/// Ejemplo visual de cómo usar el tema y estilos personalizados
class ThemeExamplePage extends StatelessWidget {
  const ThemeExamplePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // AppBar con color primario #340A6B
      appBar: AppBar(
        title: const Text('Ejemplo de Tema'),
        actions: [
          IconButton(
            icon: const Icon(Icons.palette),
            onPressed: () {},
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Usando titleLarge personalizado (26px, negrita, color primario)
            Text(
              'Título Principal',
              style: AppTextStyles.titleLarge,
            ),
            const SizedBox(height: 16),
            
            // Usando bodyMedium personalizado (16px, gris oscuro)
            Text(
              'Este es un texto de cuerpo usando el estilo bodyMedium personalizado. '
              'Tiene un tamaño de 16px y color gris oscuro para una buena legibilidad.',
              style: AppTextStyles.bodyMedium,
            ),
            const SizedBox(height: 16),
            
            // Usando labelSmall personalizado (12px, gris claro)
            Text(
              'Etiqueta pequeña con estilo labelSmall',
              style: AppTextStyles.labelSmall,
            ),
            const SizedBox(height: 32),
            
            // Card con tema personalizado
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Card con Tema Personalizado',
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Esta card usa el tema configurado con bordes redondeados.',
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),
            
            // Botones con tema personalizado
            Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {},
                    child: const Text('Botón Elevado'),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: OutlinedButton(
                    onPressed: () {},
                    child: const Text('Botón Outlined'),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),
            
            // Campo de texto con tema personalizado
            TextField(
              decoration: const InputDecoration(
                labelText: 'Campo de Texto',
                hintText: 'Escribe algo aquí...',
              ),
            ),
          ],
        ),
      ),
    );
  }
}