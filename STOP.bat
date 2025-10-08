@echo off
echo ========================================
echo  Sistema Aulero - Detener Servidores
echo ========================================
echo.

echo Deteniendo todos los procesos Node.js...
taskkill /F /IM node.exe 2>nul

if %ERRORLEVEL% EQU 0 (
    echo.
    echo ========================================
    echo  Servidores detenidos exitosamente!
    echo ========================================
) else (
    echo.
    echo ========================================
    echo  No hay servidores en ejecucion
    echo ========================================
)

echo.
echo Presiona cualquier tecla para cerrar...
pause >nul
