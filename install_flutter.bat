@echo off
echo ========================================
echo    INSTALANDO FLUTTER PARA WINDOWS
echo ========================================
echo.

echo [1/5] Creando directorio Flutter...
if not exist "C:\flutter" mkdir "C:\flutter"

echo [2/5] Descargando Flutter SDK...
echo Por favor descarga Flutter manualmente desde:
echo https://docs.flutter.dev/get-started/install/windows
echo.
echo O ejecuta este comando en PowerShell como Administrador:
echo Invoke-WebRequest -Uri "https://storage.googleapis.com/flutter_infra_release/releases/stable/windows/flutter_windows_3.24.3-stable.zip" -OutFile "flutter.zip"
echo.

echo [3/5] Instrucciones para configurar PATH:
echo 1. Presiona Win + R, escribe "sysdm.cpl" y presiona Enter
echo 2. Ve a la pestaña "Avanzado" y haz clic en "Variables de entorno"
echo 3. En "Variables del sistema", busca "Path" y haz clic en "Editar"
echo 4. Haz clic en "Nuevo" y agrega: C:\flutter\bin
echo 5. Haz clic en "Aceptar" en todas las ventanas
echo.

echo [4/5] Despues de configurar PATH, reinicia la terminal y ejecuta:
echo flutter doctor
echo.

echo [5/5] Una vez que Flutter este instalado, ejecuta:
echo flutter pub get
echo flutter run
echo.

pause