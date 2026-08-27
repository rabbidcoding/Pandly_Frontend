#!/bin/bash
set -e

# ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
# PANDLY APK BUILD SCRIPT
# Genera un APK de release con Impeller habilitado
# ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

FLUTTER="/home/antoineceo/development/flutter/bin/flutter"
PROJECT_DIR="/home/antoineceo/Descargas/PANDLY"

# JDK 21 requerido — AGP 8.11.1 no es compatible con JDK 25
export JAVA_HOME="/usr/lib/jvm/java-21-openjdk"

cd "$PROJECT_DIR"

echo ""
echo "╔══════════════════════════════════════════════╗"
echo "║       🐼 PANDLY APK BUILD PIPELINE 🐼       ║"
echo "╚══════════════════════════════════════════════╝"
echo ""

# ── 1. Limpieza ──
echo "🧹 [1/6] Limpiando build anterior..."
$FLUTTER clean
echo "✅ Limpieza completada"
echo ""

# ── Crear directorios requeridos por l10n ──
mkdir -p build/l10n

# ── 2. Dependencias ──
echo "📦 [2/6] Resolviendo dependencias..."
$FLUTTER pub get
echo "✅ Dependencias resueltas"
echo ""

# ── 3. Generación de localización ──
echo "🌐 [3/6] Generando archivos de localización..."
$FLUTTER gen-l10n
echo "✅ Localización generada"
echo ""

# ── 4. Análisis estático ──
echo "🔍 [4/6] Ejecutando análisis estático..."
$FLUTTER analyze --fatal-infos --fatal-warnings
echo "✅ Análisis sin errores"
echo ""

# ── 5. Tests ──
echo "🧪 [5/6] Ejecutando suite de pruebas..."
$FLUTTER test
echo "✅ Todos los tests pasaron"
echo ""

# ── 6. Build APK ──
echo "🏗️  [6/6] Construyendo APK de release..."
$FLUTTER build apk --release
echo ""

APK_PATH="build/app/outputs/flutter-apk/app-release.apk"
APK_SIZE=$(du -h "$APK_PATH" | cut -f1)

echo "╔══════════════════════════════════════════════╗"
echo "║           ✅ BUILD EXITOSO ✅                ║"
echo "╚══════════════════════════════════════════════╝"
echo ""
echo "📱 APK: $APK_PATH"
echo "📦 Tamaño: $APK_SIZE"
echo ""
echo "Para instalar en un dispositivo conectado:"
echo "   flutter install"
echo ""
