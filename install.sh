#!/bin/bash

# Script de instalación automática para Sistema de Aulero Universitario
# Ejecutar desde el directorio raíz del proyecto

echo "🚀 Instalando Sistema de Aulero Universitario..."
echo ""

# Verificar Node.js
if ! command -v node &> /dev/null; then
    echo "❌ Node.js no está instalado. Por favor instala Node.js 16 o superior."
    exit 1
fi

# Verificar PostgreSQL
if ! command -v psql &> /dev/null; then
    echo "❌ PostgreSQL no está instalado. Por favor instala PostgreSQL 12 o superior."
    exit 1
fi

echo "✅ Prerrequisitos verificados"
echo ""

# Instalar dependencias del proyecto raíz
echo "📦 Instalando dependencias raíz..."
npm install

# Instalar dependencias del backend
echo "📦 Instalando dependencias del backend..."
cd backend
npm install
cd ..

# Instalar dependencias del frontend
echo "📦 Instalando dependencias del frontend..."
cd frontend
npm install
cd ..

echo ""
echo "✅ Dependencias instaladas correctamente"
echo ""

# Configurar base de datos
echo "🗄️  Configuración de base de datos:"
echo ""
echo "1. Crear base de datos 'sistema_aulero' en PostgreSQL"
echo "2. Ejecutar: psql -U postgres -d sistema_aulero -f database/schema.sql"
echo "3. Ejecutar: psql -U postgres -d sistema_aulero -f database/sample_data.sql"
echo "4. Configurar variables de entorno en backend/.env"
echo ""

echo "📝 Configuración de variables de entorno:"
echo ""
echo "Edita el archivo backend/.env con tus credenciales de PostgreSQL:"
echo "- DB_HOST=localhost"
echo "- DB_PORT=5432"
echo "- DB_NAME=sistema_aulero"
echo "- DB_USER=tu_usuario"
echo "- DB_PASSWORD=tu_password"
echo ""

echo "🎉 Instalación completada!"
echo ""
echo "Para iniciar el sistema:"
echo "  npm run dev          # Inicia frontend y backend"
echo "  npm run dev:backend  # Solo backend (puerto 3001)"
echo "  npm run dev:frontend # Solo frontend (puerto 3000)"
echo ""
echo "URLs:"
echo "  Frontend: http://localhost:3000"
echo "  Backend:  http://localhost:3001"
echo "  API:      http://localhost:3001/api"
echo ""