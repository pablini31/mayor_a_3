#!/bin/bash

echo "========================================"
echo "   MAX NUMBER APP - SETUP Y EJECUCION"
echo "========================================"
echo

echo "[1/6] Verificando Flutter..."
flutter doctor
if [ $? -ne 0 ]; then
    echo "ERROR: Flutter no está instalado correctamente"
    exit 1
fi

echo
echo "[2/6] Instalando dependencias..."
flutter pub get
if [ $? -ne 0 ]; then
    echo "ERROR: No se pudieron instalar las dependencias"
    exit 1
fi

echo
echo "[3/6] Analizando código..."
flutter analyze
if [ $? -ne 0 ]; then
    echo "ADVERTENCIA: Se encontraron problemas en el análisis de código"
fi

echo
echo "[4/6] Ejecutando pruebas unitarias..."
flutter test
if [ $? -ne 0 ]; then
    echo "ERROR: Las pruebas unitarias fallaron"
    exit 1
fi

echo
echo "[5/6] Verificando dispositivos disponibles..."
flutter devices

echo
echo "[6/6] Ejecutando aplicación..."
echo "Presiona Ctrl+C para detener la aplicación"
flutter run