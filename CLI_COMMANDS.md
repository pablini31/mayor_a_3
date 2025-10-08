# Comandos CLI - Max Number App

## 📋 Lista Completa de Comandos

### 1. Crear el Proyecto (Si no existe)
```bash
# Crear proyecto Flutter con configuración Android
flutter create max_number_app --org com.example --platforms android

# Navegar al directorio del proyecto
cd max_number_app
```

### 2. Configurar Dependencias
```bash
# Agregar dependencias principales
flutter pub add flutter_bloc
flutter pub add equatable
flutter pub add get_it

# Agregar dependencias de desarrollo
flutter pub add --dev bloc_test
flutter pub add --dev mocktail

# Instalar todas las dependencias
flutter pub get

# Verificar dependencias
flutter pub deps
```

### 3. Verificación del Sistema
```bash
# Verificar instalación de Flutter
flutter doctor

# Verificar versión de Flutter
flutter --version

# Verificar dispositivos conectados
flutter devices

# Verificar emuladores disponibles
flutter emulators
```

### 4. Análisis y Calidad de Código
```bash
# Analizar código en busca de problemas
flutter analyze

# Formatear código automáticamente
flutter format .

# Verificar formato sin aplicar cambios
flutter format --dry-run .

# Linting específico
dart analyze
```

### 5. Pruebas
```bash
# Ejecutar todas las pruebas unitarias
flutter test

# Ejecutar pruebas con reporte detallado
flutter test --reporter expanded

# Ejecutar pruebas específicas
flutter test test/number_cubit_test.dart

# Generar reporte de cobertura
flutter test --coverage

# Ver cobertura en HTML (requiere lcov)
genhtml coverage/lcov.info -o coverage/html
```

### 6. Compilación y Ejecución
```bash
# Ejecutar en modo debug (desarrollo)
flutter run

# Ejecutar en dispositivo específico
flutter run -d <device_id>

# Ejecutar con hot reload habilitado
flutter run --hot

# Ejecutar en modo release
flutter run --release

# Compilar APK para distribución
flutter build apk --release

# Compilar App Bundle para Google Play Store
flutter build appbundle --release

# Compilar para modo debug
flutter build apk --debug
```

### 7. Gestión de Dispositivos
```bash
# Listar dispositivos conectados
flutter devices

# Listar emuladores disponibles
flutter emulators

# Iniciar emulador específico
flutter emulators --launch <emulator_id>

# Instalar APK en dispositivo específico
flutter install -d <device_id>
```

### 8. Limpieza y Mantenimiento
```bash
# Limpiar archivos de compilación
flutter clean

# Reinstalar dependencias después de clean
flutter pub get

# Actualizar dependencias a versiones más recientes
flutter pub upgrade

# Verificar dependencias obsoletas
flutter pub outdated
```

### 9. Debugging y Desarrollo
```bash
# Ejecutar con logging detallado
flutter run --verbose

# Ejecutar con inspector de widgets
flutter run --debug

# Generar archivos de configuración
flutter create --platforms android .

# Verificar configuración de Android
flutter doctor --android-licenses
```

### 10. Scripts Automatizados
```bash
# Windows
scripts/setup_and_run.bat

# Linux/macOS
chmod +x scripts/setup_and_run.sh
./scripts/setup_and_run.sh
```

## 🚀 Secuencia Completa de Comandos para Ejecutar

### Para Primera Vez (Proyecto Nuevo):
```bash
# 1. Crear proyecto
flutter create max_number_app --org com.example --platforms android
cd max_number_app

# 2. Agregar dependencias
flutter pub add flutter_bloc equatable get_it
flutter pub add --dev bloc_test mocktail

# 3. Verificar sistema
flutter doctor

# 4. Ejecutar pruebas
flutter test

# 5. Ejecutar aplicación
flutter run
```

### Para Desarrollo Diario:
```bash
# 1. Actualizar dependencias
flutter pub get

# 2. Analizar código
flutter analyze

# 3. Ejecutar pruebas
flutter test

# 4. Ejecutar aplicación
flutter run
```

### Para Distribución:
```bash
# 1. Limpiar proyecto
flutter clean
flutter pub get

# 2. Ejecutar pruebas
flutter test

# 3. Analizar código
flutter analyze

# 4. Compilar release
flutter build apk --release
```

## 🔧 Comandos de Troubleshooting

### Problemas Comunes:
```bash
# Si hay problemas con dependencias
flutter clean
flutter pub get

# Si hay problemas con Android
flutter doctor --android-licenses

# Si hay problemas con el emulador
flutter emulators
flutter emulators --launch <emulator_name>

# Si hay problemas de compilación
flutter clean
flutter pub get
flutter run

# Verificar configuración completa
flutter doctor -v
```

### Comandos de Información:
```bash
# Ver información del proyecto
flutter pub deps --style=compact

# Ver configuración de Flutter
flutter config

# Ver logs detallados
flutter logs

# Ver información del dispositivo
flutter devices -v
```

## 📱 Comandos Específicos para Android

```bash
# Verificar SDK de Android
flutter doctor --android-licenses

# Compilar APK específico
flutter build apk --target-platform android-arm64

# Instalar en dispositivo Android
adb install build/app/outputs/flutter-apk/app-release.apk

# Ver logs de Android
adb logcat

# Verificar dispositivos ADB
adb devices
```

## ⚡ Comandos Rápidos (Aliases Recomendados)

Agregar al `.bashrc` o `.zshrc`:
```bash
alias frun="flutter run"
alias ftest="flutter test"
alias fanalyze="flutter analyze"
alias fclean="flutter clean && flutter pub get"
alias fbuild="flutter build apk --release"
alias fdevices="flutter devices"
```

## 🎯 Comando Final para Ejecutar en Celular

```bash
# Verificar que el celular esté conectado
flutter devices

# Ejecutar directamente en el celular
flutter run

# O especificar el dispositivo si hay múltiples
flutter run -d <device_id>
```

**Nota:** Asegúrate de tener habilitado el "Modo Desarrollador" y "Depuración USB" en tu dispositivo Android.