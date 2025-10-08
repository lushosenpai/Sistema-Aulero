Compiled with problems:
×
ERROR in ./src/components/Header.js 4:0-54
Module not found: Error: Can't resolve '../assets/images/UNSL_logo.png' in 'C:\xampp\htdocs\au\sistema-aulero\frontend\src\components'@echo off
echo ========================================
echo  Sistema Aulero - Inicio Automatico
echo ========================================
echo.

echo [1/3] Deteniendo procesos Node existentes...
taskkill /F /IM node.exe 2>nul
timeout /t 2 /nobreak >nul

echo [2/3] Iniciando Backend (puerto 3001)...
start "Backend - Puerto 3001" cmd /k "cd /d %~dp0backend && npm start"
timeout /t 5 /nobreak >nul

echo [3/3] Iniciando Frontend (puerto 3000)...
start "Frontend - Puerto 3000" cmd /k "cd /d %~dp0frontend && npm start"

echo.
echo ========================================
echo  Servidores iniciados!
echo ========================================
echo  Backend:  http://localhost:3001/api/health
echo  Frontend: http://localhost:3000
echo ========================================
echo.
echo Presiona cualquier tecla para cerrar esta ventana...
pause >nul
