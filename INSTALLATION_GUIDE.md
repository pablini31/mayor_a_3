# Guía de Instalación - Max Number App

## 🚀 Instalación de Flutter (Requerido)

### Para Windows:

#### 1. Descargar Flutter SDK
```bash
# Descargar desde: https://docs.flutter.dev/get-started/install/windows
# O usar Git:
git clone https://github.com/flutter/flutter.git -b stable
```

#### 2. Configurar Variables de Entorno
```bash
# Agregar Flutter al PATH del sistema:
# C:\flutter\bin (o donde hayas instalado Flutter)

# Verificar instalación:
flutter --version
```

#### 3. Instalar Android Studio
- Descargar desde: https://developer.android.com/studio
- Instalar Android SDK
- Configurar emulador Android

#### 4. Verificar Instalación
```bash
flutter doctor
```

### Para macOS:

#### 1. Instalar Flutter
```bash
# Usando Homebrew (recomendado):
brew install flutter

# O descargar manualmente desde:
# https://docs.flutter.dev/get-started/install/macos
```

#### 2. Configurar PATH
```bash
# Agregar a ~/.zshrc o ~/.bash_profile:
export PATH="$PATH:/path/to/flutter/bin"
```

#### 3. Instalar Xcode y Android Studio
```bash
# Para iOS (opcional):
xcode-select --install

# Para Android:
# Descargar Android Studio desde developer.android.com
```

### Para Linux:

#### 1. Instalar Flutter
```bash
# Descargar y extraer:
wget https://storage.googleapis.com/flutter_infra_release/releases/stable/linux/flutter_linux_3.35.0-stable.tar.xz
tar xf flutter_linux_3.35.0-stable.tar.xz

# Agregar al PATH:
export PATH="$PATH:`pwd`/flutter/bin"
```

#### 2. Instalar Dependencias
```bash
sudo apt-get update
sudo apt-get install curl git unzip xz-utils zip libglu1-mesa
```

## 📱 Configuración de Dispositivo Android

### 1. Habilitar Modo Desarrollador
1. Ve a **Configuración > Acerca del teléfono**
2. Toca **Número de compilación** 7 veces
3. Aparecerá "Ahora eres desarrollador"

### 2. Habilitar Depuración USB
1. Ve a **Configuración > Opciones de desarrollador**
2. Activa **Depuración USB**
3. Conecta el dispositivo por USB

### 3. Verificar Conexión
```bash
# Verificar que Flutter detecte el dispositivo:
flutter devices

# Deberías ver algo como:
# Android SDK built for x86 • emulator-5554 • android-x86 • Android 11 (API 30)
# SM G973F • RZ8M802WY0X • android-arm64 • Android 10 (API 29)
```

## 🛠️ Instalación del Proyecto Max Number App

### Una vez que Flutter esté instalado:

```bash
# 1. Navegar al directorio del proyecto
cd max_number_app

# 2. Instalar dependencias
flutter pub get

# 3. Verificar que todo esté correcto
flutter doctor

# 4. Verificar dispositivos
flutter devices

# 5. Ejecutar pruebas
flutter test

# 6. Ejecutar la aplicación
flutter run
```

## 🔧 Solución de Problemas Comunes

### Error: "flutter no se reconoce como comando"
**Solución:** Flutter no está en el PATH del sistema
```bash
# Windows: Agregar C:\flutter\bin al PATH
# macOS/Linux: Agregar export PATH="$PATH:/path/to/flutter/bin" al perfil
```

### Error: "No connected devices"
**Solución:** 
1. Verificar que el dispositivo esté conectado por USB
2. Habilitar depuración USB en el dispositivo
3. Aceptar la conexión en el dispositivo cuando aparezca el diálogo

### Error: "Android licenses not accepted"
**Solución:**
```bash
flutter doctor --android-licenses
# Aceptar todas las licencias presionando 'y'
```

### Error: "Gradle build failed"
**Solución:**
```bash
# Limpiar y reconstruir:
flutter clean
flutter pub get
flutter run
```

## 📋 Checklist de Verificación

Antes de ejecutar la app, verifica que tengas:

- [ ] ✅ Flutter SDK instalado y en PATH
- [ ] ✅ Android Studio instalado
- [ ] ✅ Android SDK configurado
- [ ] ✅ Dispositivo Android conectado o emulador ejecutándose
- [ ] ✅ Depuración USB habilitada
- [ ] ✅ `flutter doctor` sin errores críticos
- [ ] ✅ `flutter devices` muestra tu dispositivo
- [ ] ✅ Dependencias instaladas con `flutter pub get`

## 🚀 Comando Final para Ejecutar

```bash
# Una vez que todo esté configurado:
cd max_number_app
flutter run

# La aplicación se instalará y ejecutará en tu dispositivo automáticamente
```

## 📞 Soporte

Si encuentras problemas:

1. **Ejecuta `flutter doctor -v`** para diagnóstico detallado
2. **Revisa los logs** con `flutter logs`
3. **Consulta la documentación oficial:** https://docs.flutter.dev/
4. **Verifica que tu dispositivo sea compatible** con Android 5.0+ (API 21+)

## 🎯 Resultado Esperado

Una vez ejecutado correctamente, deberías ver:
- La aplicación instalándose en tu dispositivo
- Una pantalla con el título "Mayor de 3 números"
- Tres campos para ingresar números
- Botones para calcular y resetear
- Resultado mostrado en una tarjeta verde cuando calcules

¡Disfruta usando Max Number App! 📱✨