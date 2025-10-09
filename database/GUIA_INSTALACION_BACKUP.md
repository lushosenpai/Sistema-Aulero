# 📦 Guía de Instalación y Backup - Sistema Aulero

## 🎯 Contenido

1. [Instalación desde Cero](#instalación-desde-cero)
2. [Crear Backup](#crear-backup)
3. [Restaurar Backup](#restaurar-backup)
4. [Migración a Otro Servidor](#migración-a-otro-servidor)

---

## 📥 Instalación desde Cero

### Opción 1: Usando el Script de Backup (Recomendado)

#### **Windows - PHPMyAdmin:**

1. Abrir XAMPP Control Panel
2. Iniciar Apache y MySQL
3. Abrir navegador: `http://localhost/phpmyadmin`
4. Clic en pestaña **"SQL"**
5. Clic en **"Choose File"**
6. Seleccionar: `database/BACKUP_COMPLETO.sql`
7. Clic en **"Go"** o **"Continuar"**
8. ✅ ¡Listo! Base de datos instalada

#### **Windows - Línea de Comandos:**

```powershell
# Navegar a la carpeta del proyecto
cd c:\xampp\htdocs\au\sistema-aulero

# Importar backup (se pedirá contraseña, por defecto está vacía, solo presionar Enter)
C:\xampp\mysql\bin\mysql.exe -u root -p < database\BACKUP_COMPLETO.sql
```

#### **Linux/Mac - Terminal:**

```bash
# Navegar a la carpeta del proyecto
cd /ruta/al/sistema-aulero

# Importar backup
mysql -u root -p < database/BACKUP_COMPLETO.sql
```

### Opción 2: Scripts Separados (Manual)

Si prefieres instalar paso a paso:

```sql
-- 1. Crear estructura
SOURCE database/schema.sql;

-- 2. Insertar datos de ejemplo
SOURCE database/sample_data.sql;

-- 3. Aplicar actualizaciones de reservas
SOURCE database/UPDATE_RESERVAS_SCHEMA.sql;
```

---

## 💾 Crear Backup

### Método 1: PHPMyAdmin (Visual)

1. Abrir `http://localhost/phpmyadmin`
2. Seleccionar base de datos `sistema_aulero`
3. Clic en pestaña **"Exportar"**
4. Seleccionar método: **"Personalizado"**
5. Formato: **SQL**
6. Opciones recomendadas:
   - ☑ Estructura
   - ☑ Datos
   - ☑ CREATE DATABASE / USE statement
   - ☑ IF NOT EXISTS
   - ☑ AUTO_INCREMENT
7. Clic en **"Continuar"**
8. Guardar archivo: `backup_sistema_aulero_YYYY-MM-DD.sql`

### Método 2: Línea de Comandos (Automatizable)

#### **Windows:**

```powershell
# Crear backup completo con fecha
$fecha = Get-Date -Format "yyyy-MM-dd_HH-mm-ss"
$archivo = "backup_sistema_aulero_$fecha.sql"

C:\xampp\mysql\bin\mysqldump.exe -u root -p sistema_aulero > "database\backups\$archivo"

Write-Host "Backup creado: $archivo"
```

#### **Linux/Mac:**

```bash
# Crear backup completo con fecha
fecha=$(date +%Y-%m-%d_%H-%M-%S)
archivo="backup_sistema_aulero_$fecha.sql"

mysqldump -u root -p sistema_aulero > "database/backups/$archivo"

echo "Backup creado: $archivo"
```

### Método 3: Script Automático de Backup

Guardar como `crear-backup.bat` (Windows):

```batch
@echo off
echo ========================================
echo  SISTEMA AULERO - Crear Backup
echo ========================================
echo.

set fecha=%date:~-4,4%-%date:~-10,2%-%date:~-7,2%_%time:~0,2%-%time:~3,2%-%time:~6,2%
set fecha=%fecha: =0%
set archivo=backup_sistema_aulero_%fecha%.sql

echo Creando backup...
C:\xampp\mysql\bin\mysqldump.exe -u root sistema_aulero > "database\backups\%archivo%"

if %ERRORLEVEL% EQU 0 (
    echo.
    echo ✅ Backup creado exitosamente!
    echo 📁 Archivo: %archivo%
    echo 📂 Ubicación: database\backups\
) else (
    echo.
    echo ❌ Error al crear backup
)

echo.
pause
```

Guardar como `crear-backup.sh` (Linux/Mac):

```bash
#!/bin/bash
echo "========================================"
echo " SISTEMA AULERO - Crear Backup"
echo "========================================"
echo

fecha=$(date +%Y-%m-%d_%H-%M-%S)
archivo="backup_sistema_aulero_$fecha.sql"

echo "Creando backup..."
mysqldump -u root -p sistema_aulero > "database/backups/$archivo"

if [ $? -eq 0 ]; then
    echo
    echo "✅ Backup creado exitosamente!"
    echo "📁 Archivo: $archivo"
    echo "📂 Ubicación: database/backups/"
else
    echo
    echo "❌ Error al crear backup"
fi

echo
read -p "Presione Enter para continuar..."
```

---

## 🔄 Restaurar Backup

### Restaurar desde PHPMyAdmin

1. Abrir `http://localhost/phpmyadmin`
2. **ELIMINAR base de datos antigua** (si existe):
   - Seleccionar `sistema_aulero`
   - Clic en "Operaciones" → "Eliminar base de datos"
3. Crear nueva base de datos vacía:
   - Clic en "Nueva"
   - Nombre: `sistema_aulero`
   - Cotejamiento: `utf8mb4_unicode_ci`
4. Seleccionar la nueva base de datos
5. Clic en pestaña **"Importar"**
6. **"Seleccionar archivo"** → Elegir backup
7. Formato: **SQL**
8. Clic en **"Continuar"**
9. ✅ Base de datos restaurada

### Restaurar desde Línea de Comandos

#### **Windows:**

```powershell
# Restaurar backup específico
C:\xampp\mysql\bin\mysql.exe -u root -p sistema_aulero < "database\backups\backup_sistema_aulero_2025-10-09.sql"

# O restaurar el backup completo base
C:\xampp\mysql\bin\mysql.exe -u root -p < "database\BACKUP_COMPLETO.sql"
```

#### **Linux/Mac:**

```bash
# Restaurar backup específico
mysql -u root -p sistema_aulero < "database/backups/backup_sistema_aulero_2025-10-09.sql"

# O restaurar el backup completo base
mysql -u root -p < "database/BACKUP_COMPLETO.sql"
```

---

## 🚀 Migración a Otro Servidor

### Escenario: Mover el sistema a otra computadora/servidor

#### **Paso 1: Preparar en el servidor ORIGEN**

```bash
# 1. Crear backup de la base de datos
mysqldump -u root -p sistema_aulero > backup_migracion.sql

# 2. Comprimir todo el proyecto
tar -czf sistema-aulero-completo.tar.gz sistema-aulero/

# O en Windows:
# Comprimir carpeta completa con WinRAR/7zip
```

#### **Paso 2: Transferir archivos**

- **Opción A**: USB/Disco externo
- **Opción B**: FTP/SFTP
- **Opción C**: GitHub/GitLab
- **Opción D**: Servicios en la nube (Drive, Dropbox)

#### **Paso 3: Instalar en servidor DESTINO**

##### 3.1 Instalar Dependencias

**Windows:**
```powershell
# Instalar XAMPP (si no está instalado)
# Descargar desde: https://www.apachefriends.org/

# Instalar Node.js (si no está instalado)
# Descargar desde: https://nodejs.org/
```

**Linux:**
```bash
# Instalar LAMP stack
sudo apt update
sudo apt install apache2 mysql-server php php-mysql

# Instalar Node.js
sudo apt install nodejs npm
```

##### 3.2 Copiar Archivos del Proyecto

**Windows:**
```powershell
# Extraer archivos a:
C:\xampp\htdocs\au\sistema-aulero\
```

**Linux:**
```bash
# Extraer archivos a:
/var/www/html/sistema-aulero/
```

##### 3.3 Restaurar Base de Datos

```bash
# Navegar al proyecto
cd /ruta/al/sistema-aulero

# Importar backup
mysql -u root -p < backup_migracion.sql

# O usar el backup completo base
mysql -u root -p < database/BACKUP_COMPLETO.sql
```

##### 3.4 Instalar Dependencias del Proyecto

```bash
# Backend
cd backend
npm install

# Frontend
cd ../frontend
npm install
```

##### 3.5 Configurar Variables de Entorno

Editar `backend/.env`:
```env
DB_HOST=localhost
DB_USER=root
DB_PASSWORD=tu_password_mysql
DB_NAME=sistema_aulero
DB_PORT=3306

PORT=3001
JWT_SECRET=tu_clave_secreta_unica
```

##### 3.6 Iniciar el Sistema

**Windows:**
```powershell
# Ejecutar el script de inicio
START.bat

# O manualmente:
# Terminal 1 - Backend
cd backend
npm run dev

# Terminal 2 - Frontend
cd frontend
npm start
```

**Linux:**
```bash
# Terminal 1 - Backend
cd backend
npm run dev

# Terminal 2 - Frontend
cd frontend
npm start
```

##### 3.7 Verificar Instalación

1. Backend: `http://localhost:3001/api/health`
2. Frontend: `http://localhost:3000`
3. PHPMyAdmin: `http://localhost/phpmyadmin`

---

## 📋 Verificación Post-Instalación

### SQL de Verificación

```sql
USE sistema_aulero;

-- Verificar todas las tablas
SHOW TABLES;

-- Contar registros en cada tabla
SELECT 'Usuarios' as Tabla, COUNT(*) as Total FROM usuarios
UNION ALL
SELECT 'Aulas', COUNT(*) FROM aulas
UNION ALL
SELECT 'Carreras', COUNT(*) FROM carreras
UNION ALL
SELECT 'Materias', COUNT(*) FROM materias
UNION ALL
SELECT 'Profesores', COUNT(*) FROM profesores
UNION ALL
SELECT 'Horarios', COUNT(*) FROM horarios
UNION ALL
SELECT 'Reservas', COUNT(*) FROM reservas;

-- Verificar estructura de tabla reservas (nueva)
DESCRIBE reservas;
```

### Resultado Esperado

```
Tabla       | Total
------------|------
Usuarios    |   3
Aulas       |   8
Carreras    |   9
Materias    |  23
Profesores  |   7
Horarios    |   8
Reservas    |   2
```

---

## 🔐 Seguridad de Backups

### Recomendaciones:

1. **Crear backups regulares**:
   - Diario: Si hay cambios frecuentes
   - Semanal: Para sistemas estables
   - Antes de actualizaciones importantes

2. **Almacenamiento seguro**:
   - ✅ Múltiples ubicaciones
   - ✅ Servicio en la nube encriptado
   - ✅ Disco externo
   - ❌ Solo en el mismo servidor

3. **Nomenclatura clara**:
   ```
   backup_sistema_aulero_2025-10-09_14-30-00.sql
   backup_sistema_aulero_pre-actualizacion-v2.1.sql
   backup_sistema_aulero_fin-cuatrimestre-2025-1.sql
   ```

4. **Compresión** (opcional):
   ```bash
   # Comprimir backup
   gzip backup_sistema_aulero_2025-10-09.sql
   
   # Descomprimir cuando se necesite
   gunzip backup_sistema_aulero_2025-10-09.sql.gz
   ```

---

## 🆘 Solución de Problemas

### Error: "Access denied for user 'root'@'localhost'"

**Solución:**
```bash
# Resetear contraseña de MySQL (XAMPP)
# 1. Detener MySQL desde XAMPP Control Panel
# 2. Editar: C:\xampp\mysql\bin\my.ini
# 3. Agregar bajo [mysqld]: skip-grant-tables
# 4. Reiniciar MySQL
# 5. Ejecutar:
mysql -u root
UPDATE mysql.user SET Password=PASSWORD('') WHERE User='root';
FLUSH PRIVILEGES;
```

### Error: "Unknown database 'sistema_aulero'"

**Solución:**
```sql
-- La base de datos no existe, crearla primero
CREATE DATABASE sistema_aulero CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE sistema_aulero;
-- Luego importar el backup
```

### Error: "Table already exists"

**Solución:**
```sql
-- Eliminar todas las tablas primero
DROP DATABASE IF EXISTS sistema_aulero;
-- Luego importar el backup completo
```

### Backup muy grande para PHPMyAdmin

**Solución:**
```bash
# Usar línea de comandos en su lugar
mysql -u root -p sistema_aulero < backup_grande.sql

# O aumentar límites en PHP:
# Editar: C:\xampp\php\php.ini
upload_max_filesize = 128M
post_max_size = 128M
max_execution_time = 600
```

---

## 📞 Soporte

- **Documentación**: Ver archivos en `/database/`
- **Issues**: Reportar en el repositorio
- **Email**: contacto@sistema-aulero.com (ejemplo)

---

**Última actualización**: 9 de Octubre, 2025  
**Versión**: 2.1  
**Autor**: Sistema Aulero - UNSL
