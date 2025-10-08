# Documentación de UI - Max Number App

## 📱 Arquitectura de UI Modular

La interfaz está diseñada con widgets modulares y reutilizables que siguen los principios de Clean Architecture y escalabilidad.

## 🏗️ Estructura de Widgets

### 1. **NumberPage** (Página Principal)
**Archivo:** `presentation/pages/number_page.dart`
**Tipo:** `StatefulWidget`

#### Características:
- AppBar con título "Mayor de 3 números"
- Cuerpo centrado y scrolleable
- Maneja controladores de texto
- Implementa `BlocListener` para reaccionar a cambios de estado
- Implementa `BlocBuilder` para construir UI reactiva

#### Estructura:
```dart
Scaffold
├── AppBar (título centrado)
└── SingleChildScrollView
    ├── Header (instrucciones)
    ├── NumberInputs (3 campos)
    ├── ActionButtons
    └── ResultDisplay
```

#### Conexión con Cubit:
```dart
BlocListener<NumberCubit, NumberState>(
  listener: (context, state) {
    // Reacciona a cambios (ej: limpiar campos)
  },
  child: BlocBuilder<NumberCubit, NumberState>(
    builder: (context, state) {
      // Construye UI basada en estado
    },
  ),
)
```

### 2. **NumberInputField** (Campo de Entrada)
**Archivo:** `presentation/widgets/number_input_field.dart`
**Tipo:** `StatelessWidget` con `const`

#### Propiedades:
- `String label` - Etiqueta del campo
- `String hintText` - Texto de ayuda
- `ValueChanged<String> onChanged` - Callback de cambio
- `TextEditingController? controller` - Controlador opcional
- `String? errorText` - Mensaje de error opcional

#### Características:
- Validación de entrada numérica
- Icono de números
- Estilo consistente con el tema
- Manejo de errores específicos

#### Uso:
```dart
NumberInputField(
  label: 'Primer número',
  controller: _controller1,
  onChanged: (value) => cubit.updateNumber1(value),
)
```

### 3. **ActionButtons** (Botones de Acción)
**Archivo:** `presentation/widgets/action_buttons.dart`
**Tipo:** `StatelessWidget` con `const`

#### Botones Incluidos:
- **Calcular Mayor** - Botón principal elevado
- **Resetear** - Botón outlined para limpiar
- **Info** - Botón outlined para mostrar detalles

#### Características:
- Usa `BlocBuilder` para reactividad
- Botones con iconos descriptivos
- Diálogo modal para información adicional
- Estilo consistente con el tema

#### Conexión con Cubit:
```dart
BlocBuilder<NumberCubit, NumberState>(
  builder: (context, state) {
    final cubit = context.read<NumberCubit>();
    return Column(
      children: [
        ElevatedButton.icon(
          onPressed: () => cubit.calculateMax(),
          // ...
        ),
        // Más botones...
      ],
    );
  },
)
```

### 4. **ResultDisplay** (Mostrar Resultado)
**Archivo:** `presentation/widgets/result_display.dart`
**Tipo:** `StatelessWidget` con `const`

#### Estados Manejados:
- **Estado Inicial** - "Aún no hay resultado"
- **Estado de Error** - Card roja con mensaje
- **Estado con Resultado** - Card verde con número mayor

#### Características:
- Usa `BlocBuilder` para reactividad
- Cards diferenciadas por color según estado
- Iconos contextuales (trofeo, error, calculadora)
- Animaciones suaves entre estados

#### Lógica de Renderizado:
```dart
BlocBuilder<NumberCubit, NumberState>(
  builder: (context, state) {
    if (state is NumberError) return _buildErrorCard();
    if (state is NumberInitial && allZeros) return _buildInitialCard();
    return _buildResultCard();
  },
)
```

### 5. **NumberSummaryCard** (Resumen Adicional)
**Archivo:** `presentation/widgets/number_summary_card.dart`
**Tipo:** `StatelessWidget` con `const`

#### Características:
- Muestra resumen de los tres números
- Destaca el número mayor
- Diseño tabular limpio
- Usa estilos del tema personalizado

## 🔄 Flujo de Interacción UI-Cubit

### 1. **Entrada de Datos:**
```
Usuario escribe en NumberInputField
    ↓
onChanged callback
    ↓
cubit.updateNumber1/2/3(value)
    ↓
Estado actualizado automáticamente
    ↓
BlocBuilder reconstruye UI
```

### 2. **Cálculo:**
```
Usuario presiona "Calcular Mayor"
    ↓
cubit.calculateMax()
    ↓
Estado NumberUpdated emitido
    ↓
ResultDisplay muestra resultado
```

### 3. **Reset:**
```
Usuario presiona "Resetear"
    ↓
cubit.clearNumbers()
    ↓
Estado NumberInitial emitido
    ↓
BlocListener limpia controladores
    ↓
UI vuelve al estado inicial
```

## 🎨 Principios de Diseño Aplicados

### **1. Modularidad**
- Cada widget tiene una responsabilidad específica
- Widgets reutilizables en diferentes contextos
- Separación clara entre lógica y presentación

### **2. Reactividad**
- `BlocBuilder` para UI reactiva
- `BlocListener` para efectos secundarios
- Estado centralizado en el Cubit

### **3. Escalabilidad**
- Widgets `const` para optimización
- Controladores manejados correctamente
- Estructura preparada para nuevas features

### **4. Accesibilidad**
- Etiquetas descriptivas
- Iconos contextuales
- Mensajes de error claros
- Navegación por teclado

### **5. Consistencia Visual**
- Uso del tema personalizado
- Espaciado consistente
- Colores semánticos (error, éxito, info)
- Tipografía coherente

## 📋 Ejemplo de Implementación Completa

```dart
// main.dart - Configuración de la app
MaterialApp(
  theme: AppTheme.lightTheme,
  home: BlocProvider(
    create: (context) => NumberCubit(),
    child: const NumberPage(), // ← Ruta inicial
  ),
)

// number_page.dart - Página principal
class NumberPage extends StatefulWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Mayor de 3 números')),
      body: BlocListener<NumberCubit, NumberState>(
        listener: (context, state) {
          // Efectos secundarios
        },
        child: Column(
          children: [
            // Campos de entrada
            NumberInputField(
              label: 'Primer número',
              onChanged: (value) => context.read<NumberCubit>().updateNumber1(value),
            ),
            // Botones de acción
            const ActionButtons(),
            // Mostrar resultado
            const ResultDisplay(),
          ],
        ),
      ),
    );
  }
}
```

## 🚀 Ventajas de esta Arquitectura

1. **Mantenibilidad** - Widgets separados y enfocados
2. **Testabilidad** - Lógica separada de la UI
3. **Reutilización** - Widgets modulares
4. **Performance** - Widgets `const` y rebuilds optimizados
5. **Escalabilidad** - Fácil agregar nuevas features
6. **Consistencia** - Tema centralizado y estilos coherentes