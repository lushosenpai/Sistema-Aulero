# Guía de Instalación con phpMyAdmin y MySQL

## 🚀 Instalación con XAMPP y phpMyAdmin

### 1. Configurar XAMPP

1. **Iniciar XAMPP**:
   - Abrir XAMPP Control Panel
   - Iniciar Apache
   - Iniciar MySQL

2. **Verificar que funciona**:
   - Apache: http://localhost
   - phpMyAdmin: http://localhost/phpmyadmin

### 2. Crear Base de Datos con phpMyAdmin

1. **Abrir phpMyAdmin**: http://localhost/phpmyadmin

2. **Crear base de datos**:
   - Click en "Nueva" (New)
   - Nombre: `sistema_aulero`
   - Cotejamiento: `utf8mb4_unicode_ci`
   - Click "Crear"

3. **Importar esquema**:
   - Seleccionar base de datos `sistema_aulero`
   - Click en pestaña "Importar"
   - Seleccionar archivo: `database/schema.sql`
   - Click "Continuar"

4. **Importar datos**:
   - Click en pestaña "Importar"
   - Seleccionar archivo: `database/sample_data.sql`
   - Click "Continuar"

### 3. Configurar Backend

1. **Instalar dependencias**:
```bash
cd backend
npm install
```

2. **Configurar .env** (ya está configurado para XAMPP):
```env
NODE_ENV=development
PORT=3001
FRONTEND_URL=http://localhost:3000

# MySQL con XAMPP
DB_HOST=localhost
DB_PORT=3306
DB_NAME=sistema_aulero
DB_USER=root
DB_PASSWORD=
```

3. **Iniciar backend**:
```bash
npm run dev
```

### 4. Configurar Frontend

1. **Instalar dependencias**:
```bash
cd frontend
npm install
```

2. **Iniciar frontend**:
```bash
npm start
```

## 📊 Verificar Instalación

### Verificar Base de Datos
1. Abrir phpMyAdmin: http://localhost/phpmyadmin
2. Seleccionar base de datos `sistema_aulero`
3. Verificar que existen 5 tablas:
   - `carreras` (6 registros)
   - `profesores` (12 registros)
   - `aulas` (12 registros)
   - `materias` (32 registros)
   - `horarios` (20+ registros)

### Verificar Backend
1. Abrir: http://localhost:3001/api/health
2. Debería mostrar: `{"status":"OK",...}`

### Verificar Frontend
1. Abrir: http://localhost:3000
2. Seleccionar: Ingeniería en Sistemas → 1° Año → 1° Cuatrimestre
3. Click "Ver Horarios"
4. Debería mostrar la grilla con horarios

## 🔧 Comandos Útiles

### Scripts de instalación automática
```bash
# Windows
install.bat

# Instalar solo dependencias
npm run install:all
```

### Iniciar todo el sistema
```bash
npm run dev  # Frontend + Backend
```

### Solo backend
```bash
cd backend
npm run dev
```

### Solo frontend
```bash
cd frontend
npm start
```

## 🗄️ Gestión de Datos con phpMyAdmin

### Agregar nueva carrera
1. Ir a tabla `carreras`
2. Click "Insertar"
3. Completar datos y guardar

### Agregar nueva materia
1. Ir a tabla `materias`
2. Click "Insertar"
3. Seleccionar `carrera_id` de la lista
4. Completar datos y guardar

### Agregar horario
1. Ir a tabla `horarios`
2. Click "Insertar"
3. Seleccionar IDs de materia, profesor y aula
4. Configurar día (1=Lunes, 2=Martes, etc.)
5. Configurar horarios

### Consultas útiles en phpMyAdmin

**Ver horarios de una carrera**:
```sql
SELECT 
    h.dia_semana,
    h.hora_inicio,
    h.hora_fin,
    m.nombre as materia,
    a.nombre as aula,
    CONCAT(p.nombre, ' ', p.apellido) as profesor
FROM horarios h
JOIN materias m ON h.materia_id = m.id
JOIN aulas a ON h.aula_id = a.id
JOIN profesores p ON h.profesor_id = p.id
WHERE m.carrera_id = 1 AND m.anio = 1 AND m.cuatrimestre = 1
ORDER BY h.dia_semana, h.hora_inicio;
```

**Buscar materias**:
```sql
SELECT m.*, c.nombre as carrera 
FROM materias m 
JOIN carreras c ON m.carrera_id = c.id 
WHERE m.nombre LIKE '%matemática%';
```

## 🚨 Solución de Problemas

### Error "Base de datos no encontrada"
1. Verificar que MySQL esté corriendo en XAMPP
2. Verificar que existe la base de datos `sistema_aulero`
3. Verificar credenciales en `.env`

### Error "Cannot find module mysql2"
```bash
cd backend
npm install mysql2
```

### Puerto ocupado
- Backend usa puerto 3001
- Frontend usa puerto 3000
- Cambiar en archivo `.env` si es necesario

### phpMyAdmin no carga
1. Verificar que Apache y MySQL estén iniciados
2. Ir a http://localhost/phpmyadmin
3. Si hay error, revisar logs de XAMPP

## 📱 URLs del Sistema

- **Frontend**: http://localhost:3000
- **Backend**: http://localhost:3001
- **API Health**: http://localhost:3001/api/health
- **phpMyAdmin**: http://localhost/phpmyadmin
- **XAMPP Panel**: Ejecutar xampp-control.exe

## 🎯 Características MySQL/phpMyAdmin

✅ **Compatibilidad total con XAMPP**  
✅ **Interfaz gráfica con phpMyAdmin**  
✅ **Sin configuración compleja de PostgreSQL**  
✅ **Gestión visual de datos**  
✅ **Importación fácil de SQL**  
✅ **Respaldos simples desde phpMyAdmin**  

¡Tu Sistema de Aulero con MySQL y phpMyAdmin está listo! 🎉