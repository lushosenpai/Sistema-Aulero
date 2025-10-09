@echo off
REM ============================================================
REM SISTEMA AULERO - Restaurar Backup
REM ============================================================
chcp 65001 >nul
color 0E

echo.
echo ========================================
echo   SISTEMA AULERO - Restaurar Backup
echo ========================================
echo.

REM Verificar si existe carpeta de backups
if not exist "database\backups" (
    echo ❌ No se encontró la carpeta de backups
    echo.
    echo Crear la carpeta: database\backups
    echo Y colocar el archivo de backup ahí
    goto :end
)

REM Listar backups disponibles
echo 📂 Backups disponibles:
echo.
set count=0
for %%F in (database\backups\*.sql) do (
    set /A count+=1
    echo [!count!] %%~nxF
    set "backup!count!=%%F"
)

REM Verificar si hay backups
if %count% EQU 0 (
    echo ❌ No se encontraron archivos de backup
    echo.
    echo Coloque archivos .sql en: database\backups\
    goto :end
)

echo.
echo [0] Usar backup completo base (BACKUP_COMPLETO.sql)
echo.

REM Solicitar selección
set /p opcion="Seleccione el número del backup a restaurar: "

REM Determinar archivo a usar
if "%opcion%"=="0" (
    set "archivo=database\BACKUP_COMPLETO.sql"
    echo.
    echo ✅ Usando backup base del sistema
) else (
    call set "archivo=%%backup%opcion%%%"
    if not defined archivo (
        echo ❌ Opción inválida
        goto :end
    )
)

echo.
echo ⚠️  ADVERTENCIA: Esta acción sobrescribirá la base de datos actual
echo.
set /p confirmar="¿Está seguro que desea continuar? (S/N): "

if /i not "%confirmar%"=="S" (
    echo.
    echo ❌ Operación cancelada
    goto :end
)

echo.
echo 🔄 Restaurando backup...
echo.
echo Archivo: %archivo%
echo.

REM Restaurar backup
C:\xampp\mysql\bin\mysql.exe -u root < "%archivo%" 2>&1

REM Verificar resultado
if %ERRORLEVEL% EQU 0 (
    echo.
    echo ========================================
    echo   ✅ BACKUP RESTAURADO EXITOSAMENTE
    echo ========================================
    echo.
    echo La base de datos ha sido restaurada correctamente
    echo.
    echo Próximos pasos:
    echo 1. Reiniciar el backend: cd backend ^& npm run dev
    echo 2. Verificar en PHPMyAdmin: http://localhost/phpmyadmin
    echo 3. Probar la aplicación: http://localhost:3000
) else (
    echo.
    echo ========================================
    echo   ❌ ERROR AL RESTAURAR BACKUP
    echo ========================================
    echo.
    echo Posibles causas:
    echo - MySQL no está iniciado
    echo - Archivo de backup corrupto
    echo - Permisos insuficientes
    echo.
    echo Soluciones:
    echo 1. Verificar que XAMPP MySQL esté corriendo
    echo 2. Intentar con otro archivo de backup
    echo 3. Restaurar manualmente desde PHPMyAdmin
)

:end
echo.
echo ========================================
pause
