@echo off
REM Script de instalación para Windows - Sistema de Aulero Universitario

echo 🚀 Instalando Sistema de Aulero Universitario...
echo.

REM Verificar Node.js
node --version >nul 2>&1
if %errorlevel% neq 0 (
    echo ❌ Node.js no está instalado. Por favor instala Node.js 16 o superior.
    pause
    exit /b 1
)

echo ✅ Node.js encontrado
echo.

REM Instalar dependencias del proyecto raíz
echo 📦 Instalando dependencias raíz...
npm install

REM Instalar dependencias del backend
echo 📦 Instalando dependencias del backend...
cd backend
npm install
cd ..

REM Instalar dependencias del frontend
echo 📦 Instalando dependencias del frontend...
cd frontend
npm install
cd ..

echo.
echo ✅ Dependencias instaladas correctamente
echo.

echo 🗄️ Configuración de base de datos:
echo.
echo 1. Iniciar XAMPP (Apache + MySQL)
echo 2. Abrir phpMyAdmin: http://localhost/phpmyadmin
echo 3. Crear base de datos 'sistema_aulero'
echo 4. Importar archivo: database\schema.sql
echo 5. Importar archivo: database\sample_data.sql
echo 6. Configurar variables de entorno en backend\.env
echo.

echo 📝 Configuración de variables de entorno:
echo.
echo Edita el archivo backend\.env con tus credenciales de MySQL:
echo - DB_HOST=localhost
echo - DB_PORT=3306
echo - DB_NAME=sistema_aulero
echo - DB_USER=root
echo - DB_PASSWORD=
echo.

echo 🎉 Instalación completada!
echo.
echo Para iniciar el sistema:
echo   npm run dev          # Inicia frontend y backend
echo   npm run dev:backend  # Solo backend (puerto 3001)
echo   npm run dev:frontend # Solo frontend (puerto 3000)
echo.
echo URLs:
echo   Frontend: http://localhost:3000
echo   Backend:  http://localhost:3001
echo   API:      http://localhost:3001/api
echo.

pause