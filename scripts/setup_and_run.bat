@echo off
echo ========================================
echo    MAX NUMBER APP - SETUP Y EJECUCION
echo ========================================
echo.

echo [1/6] Verificando Flutter...
flutter doctor
if %errorlevel% neq 0 (
    echo ERROR: Flutter no esta instalado correctamente
    pause
    exit /b 1
)

echo.
echo [2/6] Instalando dependencias...
flutter pub get
if %errorlevel% neq 0 (
    echo ERROR: No se pudieron instalar las dependencias
    pause
    exit /b 1
)

echo.
echo [3/6] Analizando codigo...
flutter analyze
if %errorlevel% neq 0 (
    echo ADVERTENCIA: Se encontraron problemas en el analisis de codigo
)

echo.
echo [4/6] Ejecutando pruebas unitarias...
flutter test
if %errorlevel% neq 0 (
    echo ERROR: Las pruebas unitarias fallaron
    pause
    exit /b 1
)

echo.
echo [5/6] Verificando dispositivos disponibles...
flutter devices

echo.
echo [6/6] Ejecutando aplicacion...
echo Presiona Ctrl+C para detener la aplicacion
flutter run

pause