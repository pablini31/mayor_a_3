# Max Number App 📱

Una aplicación Flutter profesional que evalúa cuál de tres números ingresados por el usuario es el mayor, implementada con **Clean Architecture** y **Material Design 3**.

## 🎯 Propósito de la Aplicación

Esta aplicación demuestra:
- **Clean Architecture** con separación clara de capas
- **Cubit (flutter_bloc)** para manejo de estado reactivo
- **Material Design 3** con tema personalizado
- **Widgets modulares** y reutilizables
- **Validación robusta** de entrada de datos
- **Pruebas unitarias** completas

## ✨ Características

- ✅ **Flutter 3.35+** y **Dart 3.9+**
- ✅ **Clean Architecture** (Domain, Data, Presentation)
- ✅ **Cubit (flutter_bloc)** para manejo de estado
- ✅ **Material Design 3** con color primario `#340A6B`
- ✅ **Validación en tiempo real** de números
- ✅ **Interfaz responsive** y accesible
- ✅ **Pruebas unitarias** con 100% cobertura del Cubit
- ✅ **Widgets modulares** y reutilizables

## 🏗️ Estructura del Proyecto

```
max_number_app/
├── lib/
│   ├── core/                           # Funcionalidades compartidas
│   │   ├── theme/
│   │   │   ├── app_theme.dart         # Tema principal Material Design 3
│   │   │   ├── color_schemes.dart     # Esquemas de color (#340A6B)
│   │   │   ├── text_styles.dart      # Estilos de texto reutilizables
│   │   │   └── theme.dart             # Barrel file
│   │   └── utils/
│   │       └── validators.dart        # Validadores de entrada
│   ├── features/
│   │   └── max_number/                # Feature principal
│   │       ├── domain/                # Capa de dominio
│   │       │   └── entities/
│   │       │       └── number_entity.dart
│   │       ├── data/                  # Capa de datos
│   │       │   └── repositories/
│   │       │       └── number_repository_impl.dart
│   │       ├── presentation/          # Capa de presentación
│   │       │   ├── cubit/
│   │       │   │   ├── number_cubit.dart
│   │       │   │   └── number_state.dart
│   │       │   ├── pages/
│   │       │   │   └── number_page.dart
│   │       │   └── widgets/
│   │       │       ├── number_input_field.dart
│   │       │       ├── result_display.dart
│   │       │       ├── action_buttons.dart
│   │       │       └── number_summary_card.dart
│   │       ├── examples/              # Ejemplos de uso
│   │       ├── LOGIC_DOCUMENTATION.md # Documentación de lógica
│   │       ├── UI_DOCUMENTATION.md    # Documentación de UI
│   │       └── max_number.dart        # Barrel file
│   └── main.dart                      # Punto de entrada
├── test/
│   └── number_cubit_test.dart         # Pruebas unitarias
├── android/                           # Configuración Android
├── pubspec.yaml                       # Dependencias
└── README.md                          # Este archivo
```

## 🚀 Comandos CLI para Configuración

### 1. Crear el Proyecto
```bash
# Crear proyecto Flutter
flutter create max_number_app --org com.example --platforms android

# Navegar al directorio
cd max_number_app
```

### 2. Agregar Dependencias
```bash
# Dependencias principales
flutter pub add flutter_bloc equatable get_it

# Dependencias de desarrollo y testing
flutter pub add --dev bloc_test mocktail

# Instalar todas las dependencias
flutter pub get
```

### 3. Verificar Configuración
```bash
# Verificar instalación de Flutter
flutter doctor

# Verificar dispositivos disponibles
flutter devices

# Analizar código
flutter analyze

# Formatear código
flutter format .
```

### 4. Ejecutar Pruebas
```bash
# Ejecutar todas las pruebas
flutter test

# Ejecutar pruebas con cobertura
flutter test --coverage

# Ejecutar pruebas específicas
flutter test test/number_cubit_test.dart
```

### 5. Compilar y Ejecutar
```bash
# Ejecutar en modo debug
flutter run

# Ejecutar en dispositivo específico
flutter run -d <device_id>

# Compilar APK para release
flutter build apk --release

# Compilar App Bundle para Google Play
flutter build appbundle --release
```

## 📱 Cómo Ejecutar la Aplicación

### Prerrequisitos
1. **Flutter SDK 3.35+** instalado
2. **Dart SDK 3.9+** instalado
3. **Android Studio** o **VS Code** con extensiones de Flutter
4. **Dispositivo Android** conectado o **Emulador** ejecutándose

### Pasos de Ejecución
```bash
# 1. Clonar o descargar el proyecto
git clone <repository_url>
cd max_number_app

# 2. Instalar dependencias
flutter pub get

# 3. Verificar dispositivos
flutter devices

# 4. Ejecutar la aplicación
flutter run
```

## 🧪 Cómo Probar la Aplicación

### Pruebas Unitarias
```bash
# Ejecutar todas las pruebas
flutter test

# Ejecutar con reporte detallado
flutter test --reporter expanded

# Generar reporte de cobertura
flutter test --coverage
genhtml coverage/lcov.info -o coverage/html
```

### Pruebas Manuales
1. **Ingreso de Números:**
   - Ingresa tres números válidos (ej: 25, 18, 42)
   - Verifica que el mayor se calcule automáticamente

2. **Validación de Errores:**
   - Ingresa texto inválido (ej: "abc")
   - Verifica que aparezca mensaje de error

3. **Funcionalidades:**
   - Presiona "Calcular Mayor" → Debe mostrar resultado
   - Presiona "Resetear" → Debe limpiar campos
   - Presiona "Info" → Debe mostrar diálogo con detalles

## 📦 Dependencias del Proyecto

### Dependencias Principales
```yaml
dependencies:
  flutter_bloc: ^8.1.3      # Manejo de estado con Cubit
  equatable: ^2.0.5         # Comparación de objetos
  get_it: ^7.6.4           # Inyección de dependencias
  cupertino_icons: ^1.0.6   # Iconos iOS
```

### Dependencias de Desarrollo
```yaml
dev_dependencies:
  flutter_test: sdk         # Framework de testing
  flutter_lints: ^3.0.0    # Reglas de linting
  bloc_test: ^9.1.4        # Testing para BLoC/Cubit
  mocktail: ^1.0.0         # Mocking para tests
```

## 🎨 Arquitectura y Patrones

### Clean Architecture
- **Domain Layer:** Entidades y lógica de negocio
- **Data Layer:** Repositorios e implementaciones
- **Presentation Layer:** UI, Cubit y Estados

### Patrones Implementados
- **Cubit Pattern:** Manejo de estado reactivo
- **Repository Pattern:** Abstracción de datos
- **Widget Composition:** Widgets modulares y reutilizables
- **Dependency Injection:** Con get_it (preparado)

## 🔧 Configuración de Desarrollo

### VS Code (Recomendado)
```json
// .vscode/settings.json
{
  "dart.flutterSdkPath": "path/to/flutter",
  "editor.formatOnSave": true,
  "dart.lineLength": 80
}
```

### Android Studio
1. Instalar plugins de Flutter y Dart
2. Configurar SDK paths
3. Habilitar hot reload

## 📊 Cobertura de Pruebas

Las pruebas unitarias cubren:
- ✅ **Estados iniciales** del Cubit
- ✅ **Actualización de números** individuales
- ✅ **Cálculo del mayor** en todos los escenarios
- ✅ **Validación de errores** con entradas inválidas
- ✅ **Limpieza de datos** (reset)
- ✅ **Getters y propiedades** del Cubit
- ✅ **Casos edge** (números negativos, iguales, etc.)

## 🚀 Próximas Mejoras

- [ ] Persistencia de datos con SharedPreferences
- [ ] Historial de cálculos
- [ ] Soporte para más de 3 números
- [ ] Animaciones avanzadas
- [ ] Modo oscuro
- [ ] Internacionalización (i18n)
- [ ] Tests de integración
- [ ] CI/CD con GitHub Actions

## 📄 Licencia

Este proyecto es de código abierto y está disponible bajo la licencia MIT.

## 👨‍💻 Autor

Desarrollado como ejemplo de Clean Architecture en Flutter con Material Design 3.

---

**¿Necesitas ayuda?** Revisa la documentación en `/lib/features/max_number/` o ejecuta `flutter doctor` para verificar tu configuración.