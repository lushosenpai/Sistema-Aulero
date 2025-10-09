# 📦 Sistema de Backup y Migración - Resumen Ejecutivo

## ✅ ¿Qué se creó?

### 1. **Backup Completo de la Base de Datos**
📁 `database/BACKUP_COMPLETO.sql`
- ✅ Estructura completa de todas las tablas
- ✅ Datos de ejemplo incluidos
- ✅ Índices y claves foráneas
- ✅ Listo para instalar en cualquier servidor
- 📊 Tamaño: ~100 KB

### 2. **Scripts Automatizados**

#### Windows:
- 📁 `database/crear-backup.bat` - Crear backups automáticos
- 📁 `database/restaurar-backup.bat` - Restaurar backups con menú interactivo

#### Linux/Mac:
- 📁 `database/crear-backup.sh` - Crear backups automáticos

### 3. **Documentación Completa**
- 📁 `database/GUIA_INSTALACION_BACKUP.md` - Guía detallada paso a paso
- 📁 `database/backups/README.md` - Información sobre carpeta de backups

### 4. **Carpeta de Backups**
- 📁 `database/backups/` - Almacenamiento de backups
- ✅ Incluye .gitignore para no subir backups a Git

---

## 🚀 Uso Rápido

### Crear Backup

**Windows:**
```cmd
cd database
crear-backup.bat
```

**Linux/Mac:**
```bash
cd database
chmod +x crear-backup.sh
./crear-backup.sh
```

El backup se guardará en: `database/backups/backup_sistema_aulero_YYYY-MM-DD_HH-MM-SS.sql`

### Restaurar Backup

**Windows:**
```cmd
cd database
restaurar-backup.bat
```
Selecciona el backup del menú interactivo.

**Linux/Mac:**
```bash
mysql -u root -p < database/backups/backup_sistema_aulero_2025-10-09.sql
```

### Instalar en Servidor Nuevo

**Opción 1: PHPMyAdmin (Visual)**
1. Abrir `http://localhost/phpmyadmin`
2. Pestaña "SQL"
3. Seleccionar archivo: `database/BACKUP_COMPLETO.sql`
4. Clic en "Go"
5. ✅ Listo!

**Opción 2: Línea de Comandos**
```bash
mysql -u root -p < database/BACKUP_COMPLETO.sql
```

---

## 📋 Contenido del Backup Completo

El archivo `BACKUP_COMPLETO.sql` incluye:

### Estructura (7 tablas):
1. ✅ **usuarios** - Sistema de autenticación
2. ✅ **aulas** - Aulas y laboratorios
3. ✅ **carreras** - Carreras de FICA y FCEJS
4. ✅ **profesores** - Docentes
5. ✅ **materias** - Asignaturas por carrera
6. ✅ **horarios** - Horarios de clases
7. ✅ **reservas** - Sistema de reservas (nuevo con 2 tipos)

### Datos de Ejemplo:
- 👥 3 usuarios (Admin, Docente, Estudiante)
- 🏛️ 8 aulas (incluye labs y aula magna)
- 🎓 9 carreras (FICA y FCEJS)
- 👨‍🏫 7 profesores
- 📚 23 materias
- 📅 8 horarios configurados
- 📝 2 reservas de ejemplo

---

## 🔄 Escenarios de Uso

### Escenario 1: Backup Regular
**Frecuencia:** Semanal o después de cambios importantes

```cmd
# Ejecutar script
crear-backup.bat

# Resultado: backup_sistema_aulero_2025-10-09_14-30-45.sql
```

### Escenario 2: Migración a Otro Servidor
**Pasos:**
1. Crear backup en servidor origen
2. Copiar archivo backup
3. Instalar XAMPP/LAMP en servidor destino
4. Copiar proyecto completo
5. Restaurar backup
6. Instalar dependencias (npm install)
7. Configurar .env
8. Iniciar sistema

### Escenario 3: Recuperación de Desastre
**Problema:** Base de datos corrupta o eliminada

**Solución:**
```cmd
# Restaurar último backup
restaurar-backup.bat
# Seleccionar backup más reciente
```

### Escenario 4: Entorno de Desarrollo Limpio
**Usar:** `BACKUP_COMPLETO.sql`

Este archivo siempre contiene el estado inicial del sistema con datos de ejemplo.

---

## 📊 Comparación de Backups

| Tipo | Archivo | Uso | Contenido |
|------|---------|-----|-----------|
| **Base** | `BACKUP_COMPLETO.sql` | Instalación inicial | Estructura + Datos ejemplo |
| **Automático** | `backup_sistema_aulero_YYYY-MM-DD.sql` | Backups regulares | Estructura + Todos los datos |
| **Manual** | Desde PHPMyAdmin | Backup personalizado | Configurable |

---

## 🔐 Seguridad y Buenas Prácticas

### ✅ Hacer:
- ✅ Crear backups antes de actualizaciones importantes
- ✅ Guardar backups en múltiples ubicaciones
- ✅ Probar restauración periódicamente
- ✅ Documentar qué contiene cada backup importante
- ✅ Eliminar backups antiguos (mantener 10-15 recientes)

### ❌ Evitar:
- ❌ Subir backups a repositorios públicos (Git)
- ❌ Compartir backups con datos sensibles
- ❌ Guardar backups solo en el mismo servidor
- ❌ Olvidar hacer backups antes de cambios grandes

---

## 🛠️ Comandos Útiles

### Ver tamaño de backups:
```bash
# Windows
dir database\backups\*.sql

# Linux/Mac
ls -lh database/backups/*.sql
```

### Comprimir backup:
```bash
# Windows
powershell Compress-Archive database\backups\backup.sql database\backups\backup.zip

# Linux/Mac
gzip database/backups/backup.sql
```

### Eliminar backups antiguos (mantener últimos 10):
```bash
# Linux/Mac
cd database/backups
ls -t backup_*.sql | tail -n +11 | xargs rm
```

---

## 📞 Soporte

### Errores Comunes:

**"Access denied for user 'root'@'localhost'"**
- Solución: Verificar que MySQL esté corriendo
- En XAMPP Control Panel → Start MySQL

**"Unknown database 'sistema_aulero'"**
- Solución: La base de datos no existe
- Usar `BACKUP_COMPLETO.sql` que crea la BD automáticamente

**"Table already exists"**
- Solución: Eliminar BD existente primero
- En PHPMyAdmin: Drop Database → Importar backup

---

## 📈 Próximas Mejoras

- [ ] Script de backup programado (cron/task scheduler)
- [ ] Backup incremental
- [ ] Compresión automática
- [ ] Sincronización con servicios en la nube
- [ ] Notificaciones por email cuando se crea backup
- [ ] Dashboard de gestión de backups

---

## ✨ Ventajas del Sistema Implementado

1. **✅ Portabilidad Total**
   - Mover sistema a cualquier servidor fácilmente
   - Archivo único contiene todo

2. **✅ Recuperación Rápida**
   - Restaurar en minutos, no horas
   - Scripts automatizados

3. **✅ Seguridad**
   - Backups regulares protegen datos
   - .gitignore previene exposición

4. **✅ Facilidad de Uso**
   - Scripts con interfaz amigable
   - Documentación completa

5. **✅ Mantenimiento Simple**
   - Un comando para backup
   - Un comando para restaurar

---

## 🎓 Ejemplo de Flujo Completo

### Desarrollo Local → Servidor de Producción

```bash
# 1. En desarrollo (tu computadora)
cd sistema-aulero/database
crear-backup.bat
# Resultado: backup_sistema_aulero_2025-10-09_15-00-00.sql

# 2. Copiar archivos a servidor
# - Todo el proyecto
# - El backup SQL

# 3. En servidor de producción
cd sistema-aulero
mysql -u root -p < database/backups/backup_sistema_aulero_2025-10-09_15-00-00.sql

# 4. Instalar dependencias
cd backend && npm install
cd ../frontend && npm install

# 5. Configurar variables de entorno
nano backend/.env

# 6. Iniciar sistema
npm run dev (backend)
npm start (frontend)

# ✅ Sistema funcionando en producción
```

---

**Sistema Aulero - UNSL**  
**Fecha:** 9 de Octubre, 2025  
**Versión:** 2.1  
**Estado:** ✅ Sistema de Backup Completo Operativo
