@echo off
REM ============================================================
REM SISTEMA AULERO - Crear Backup Automático
REM ============================================================
chcp 65001 >nul
color 0B

echo.
echo ========================================
echo   SISTEMA AULERO - Crear Backup
echo ========================================
echo.

REM Crear carpeta de backups si no existe
if not exist "database\backups" (
    mkdir "database\backups"
    echo ✅ Carpeta de backups creada
)

REM Generar nombre de archivo con fecha y hora
for /f "tokens=2 delims==" %%a in ('wmic OS Get localdatetime /value') do set "dt=%%a"
set "fecha=%dt:~0,4%-%dt:~4,2%-%dt:~6,2%_%dt:~8,2%-%dt:~10,2%-%dt:~12,2%"
set "archivo=backup_sistema_aulero_%fecha%.sql"

echo 📅 Fecha: %fecha%
echo 📁 Archivo: %archivo%
echo.
echo 💾 Creando backup de la base de datos...
echo.

REM Crear backup
C:\xampp\mysql\bin\mysqldump.exe -u root --databases sistema_aulero --add-drop-database --add-drop-table --complete-insert --routines --triggers > "database\backups\%archivo%" 2>&1

REM Verificar si se creó correctamente
if %ERRORLEVEL% EQU 0 (
    echo.
    echo ========================================
    echo   ✅ BACKUP CREADO EXITOSAMENTE
    echo ========================================
    echo.
    echo 📂 Ubicación: database\backups\%archivo%
    
    REM Mostrar tamaño del archivo
    for %%A in ("database\backups\%archivo%") do (
        set size=%%~zA
        set /A sizeMB=%%~zA/1024/1024
    )
    echo 📊 Tamaño: !sizeMB! MB
    
    REM Contar archivos de backup
    set count=0
    for %%F in (database\backups\*.sql) do set /A count+=1
    echo 📦 Total de backups: !count!
    
    echo.
    echo 💡 Tip: Guarda este backup en un lugar seguro
    echo    (USB, nube, otro servidor)
) else (
    echo.
    echo ========================================
    echo   ❌ ERROR AL CREAR BACKUP
    echo ========================================
    echo.
    echo Posibles causas:
    echo - MySQL no está iniciado
    echo - Base de datos 'sistema_aulero' no existe
    echo - Permisos insuficientes
    echo.
    echo Soluciones:
    echo 1. Verificar que XAMPP MySQL esté corriendo
    echo 2. Abrir XAMPP Control Panel y iniciar MySQL
    echo 3. Verificar que la BD existe en PHPMyAdmin
)

echo.
echo ========================================
pause
