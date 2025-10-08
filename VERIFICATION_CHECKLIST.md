# Lista de Verificación - Max Number App ✅

## 📋 Checklist Completo para Ejecución

### 🛠️ Prerrequisitos del Sistema
- [ ] **Flutter SDK 3.35+** instalado
- [ ] **Dart SDK 3.9+** incluido con Flutter
- [ ] **Android Studio** instalado
- [ ] **Android SDK** configurado
- [ ] **Variables de entorno** configuradas (PATH)
- [ ] **Dispositivo Android** conectado o emulador ejecutándose

### 📱 Configuración del Dispositivo
- [ ] **Modo desarrollador** habilitado
- [ ] **Depuración USB** activada
- [ ] **Dispositivo conectado** por USB
- [ ] **Permisos de instalación** aceptados

### 🔍 Verificaciones de Flutter
```bash
# Ejecutar estos comandos y verificar que no haya errores:

flutter --version
# ✅ Debe mostrar Flutter 3.35.0 o superior

flutter doctor
# ✅ Debe mostrar checkmarks verdes en Flutter, Android toolchain, y Connected device

flutter devices
# ✅ Debe mostrar tu dispositivo Android conectado
```

### 📦 Estructura del Proyecto
Verificar que existan estos archivos:

#### Archivos Principales
- [ ] `lib/main.dart` - Punto de entrada
- [ ] `pubspec.yaml` - Dependencias configuradas
- [ ] `android/app/build.gradle` - Configuración Android

#### Estructura de Clean Architecture
- [ ] `lib/core/theme/` - Tema y estilos
- [ ] `lib/features/max_number/domain/` - Entidades
- [ ] `lib/features/max_number/data/` - Repositorios
- [ ] `lib/features/max_number/presentation/` - UI y Cubit

#### Archivos de Testing
- [ ] `test/number_cubit_test.dart` - Pruebas unitarias

#### Documentación
- [ ] `README.md` - Documentación principal
- [ ] `CLI_COMMANDS.md` - Comandos CLI
- [ ] `INSTALLATION_GUIDE.md` - Guía de instalación

### 🧪 Verificación de Pruebas
```bash
# Ejecutar pruebas unitarias:
flutter test

# ✅ Resultado esperado:
# All tests passed!
# 00:02 +XX -0: All tests passed!
```

### 🔧 Verificación de Dependencias
```bash
# Instalar dependencias:
flutter pub get

# ✅ Verificar que se instalen sin errores:
# - flutter_bloc: ^8.1.3
# - equatable: ^2.0.5
# - get_it: ^7.6.4
# - bloc_test: ^9.1.4 (dev)
# - mocktail: ^1.0.0 (dev)
```

### 📊 Análisis de Código
```bash
# Analizar código:
flutter analyze

# ✅ Resultado esperado:
# No issues found!
```

### 🚀 Ejecución Final
```bash
# Ejecutar aplicación:
flutter run

# ✅ Resultado esperado:
# - Aplicación se instala en el dispositivo
# - Se abre automáticamente
# - Muestra la pantalla principal
```

## 🎯 Funcionalidades a Verificar Manualmente

### Interfaz de Usuario
- [ ] **AppBar** muestra "Mayor de 3 números"
- [ ] **Tres campos de texto** para ingresar números
- [ ] **Botones** "Calcular Mayor", "Resetear", "Info"
- [ ] **Card de resultado** se muestra correctamente
- [ ] **Tema Material Design 3** aplicado (color primario #340A6B)

### Funcionalidad del Cubit
- [ ] **Ingreso de números válidos** actualiza el estado
- [ ] **Cálculo automático** del número mayor
- [ ] **Validación de errores** con números inválidos
- [ ] **Botón resetear** limpia todos los campos
- [ ] **Botón info** muestra diálogo con detalles

### Casos de Prueba Manual
1. **Caso Normal:**
   - Ingresa: 25, 18, 42
   - ✅ Resultado: 42 (Tercer número)

2. **Caso con Decimales:**
   - Ingresa: 15.5, 20.3, 18.7
   - ✅ Resultado: 20.3 (Segundo número)

3. **Caso con Negativos:**
   - Ingresa: -10, -5, -15
   - ✅ Resultado: -5 (Segundo número)

4. **Caso de Error:**
   - Ingresa: "abc" en cualquier campo
   - ✅ Resultado: Mensaje de error específico

5. **Caso de Reset:**
   - Ingresa números, presiona "Resetear"
   - ✅ Resultado: Todos los campos se limpian

## 🔍 Troubleshooting Rápido

### Si `flutter doctor` muestra errores:
```bash
# Android licenses:
flutter doctor --android-licenses

# Reinstalar dependencias:
flutter clean
flutter pub get
```

### Si no detecta el dispositivo:
1. Desconectar y reconectar USB
2. Verificar que la depuración USB esté habilitada
3. Aceptar diálogo de confianza en el dispositivo
4. Ejecutar: `flutter devices`

### Si las pruebas fallan:
```bash
# Verificar imports y dependencias:
flutter pub get
flutter test --verbose
```

### Si la compilación falla:
```bash
# Limpiar y reconstruir:
flutter clean
flutter pub get
flutter run --verbose
```

## ✅ Checklist Final de Ejecución

Antes de ejecutar `flutter run`, verifica:

1. [ ] ✅ Flutter instalado y funcionando
2. [ ] ✅ Dispositivo Android conectado y detectado
3. [ ] ✅ Dependencias instaladas correctamente
4. [ ] ✅ Pruebas unitarias pasando
5. [ ] ✅ Código analizado sin errores
6. [ ] ✅ Estructura de archivos completa

## 🚀 Comando Final

```bash
# Si todo está ✅, ejecutar:
cd max_number_app
flutter run

# La aplicación debería:
# 1. Compilarse sin errores
# 2. Instalarse en el dispositivo
# 3. Abrirse automáticamente
# 4. Mostrar la interfaz principal
# 5. Funcionar correctamente
```

## 🎉 ¡Éxito!

Si ves la aplicación ejecutándose en tu dispositivo con:
- Pantalla principal con campos de números
- Botones funcionando correctamente
- Cálculos mostrando resultados
- Tema Material Design 3 aplicado

**¡Felicidades! La aplicación Max Number App está funcionando perfectamente.** 🎊

---

**Nota:** Si encuentras algún problema, revisa la documentación en `INSTALLATION_GUIDE.md` o ejecuta `flutter doctor -v` para diagnóstico detallado.