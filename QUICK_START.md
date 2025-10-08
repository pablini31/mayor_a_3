# Quick Start - Max Number App 🚀

## ⚡ Comandos Rápidos para Ejecutar

### 1. Verificar Flutter (Requerido)
```bash
flutter --version
flutter doctor
```
**Si Flutter no está instalado:** Seguir `INSTALLATION_GUIDE.md`

### 2. Preparar el Proyecto
```bash
cd max_number_app
flutter pub get
flutter test
flutter analyze
```

### 3. Conectar Dispositivo Android
- Habilitar **Modo Desarrollador** en el dispositivo
- Activar **Depuración USB**
- Conectar por USB y aceptar permisos

### 4. Verificar Dispositivo
```bash
flutter devices
```
**Debe mostrar tu dispositivo Android**

### 5. Ejecutar la Aplicación
```bash
flutter run
```

## 🎯 Resultado Esperado

La aplicación se instalará automáticamente en tu dispositivo y mostrará:
- **AppBar:** "Mayor de 3 números"
- **3 campos de texto** para ingresar números
- **Botones:** Calcular Mayor, Resetear, Info
- **Tema morado** (#340A6B) con Material Design 3

## 🧪 Prueba Rápida

1. **Ingresa:** 25, 18, 42
2. **Presiona:** "Calcular Mayor"
3. **Resultado:** 42 (Tercer número) ✅

## 📞 Si Hay Problemas

1. **Flutter no instalado:** Ver `INSTALLATION_GUIDE.md`
2. **Dispositivo no detectado:** Verificar USB y permisos
3. **Errores de compilación:** Ejecutar `flutter clean && flutter pub get`
4. **Checklist completo:** Ver `VERIFICATION_CHECKLIST.md`

---

**¡Listo para usar! 📱✨**