# Guía de Inicio Rápido - Sistema de Aulero Universitario

## 🚀 Instalación Rápida

### 1. Clonar/Descargar el proyecto
El proyecto está ubicado en: `C:\xampp\htdocs\au\sistema-aulero`

### 2. Instalar dependencias
```bash
# Windows
install.bat

# Linux/Mac
chmod +x install.sh
./install.sh

# Manual
npm run install:all
```

### 3. Configurar MySQL

**Con XAMPP/phpMyAdmin**:
1. Iniciar XAMPP (Apache + MySQL)
2. Abrir phpMyAdmin: http://localhost/phpmyadmin
3. Crear base de datos: `sistema_aulero`
4. Importar: `database/schema.sql`
5. Importar: `database/sample_data.sql`

**Manual con MySQL**:
```sql
CREATE DATABASE sistema_aulero;
USE sistema_aulero;
SOURCE database/schema.sql;
SOURCE database/sample_data.sql;
```

### 4. Configurar variables de entorno

Editar `backend/.env`:
```env
DB_HOST=localhost
DB_PORT=3306
DB_NAME=sistema_aulero
DB_USER=root
DB_PASSWORD=
```

### 5. Iniciar aplicación
```bash
npm run dev
```

## 📱 Uso de la Aplicación

1. **Abrir**: http://localhost:3000
2. **Seleccionar**: Carrera → Año → Cuatrimestre
3. **Ver horarios**: Click en "Ver Horarios"
4. **Funciones extra**:
   - 🔍 Buscar materias/profesores
   - 📁 Exportar PDF/Excel
   - ❤️ Materias favoritas
   - 🌙 Modo oscuro

## 🎯 Datos de Ejemplo Incluidos

### Carreras disponibles:
- Ingeniería en Sistemas
- Licenciatura en Administración  
- Medicina
- Derecho
- Psicología
- Arquitectura

### Materias de ejemplo:
- **Ingeniería en Sistemas 1° Año**:
  - Análisis Matemático I
  - Álgebra y Geometría Analítica
  - Sistemas y Organizaciones
  - Arquitectura de Computadoras I

- **Administración 1° Año**:
  - Introducción a la Administración
  - Matemática I
  - Contabilidad I
  - Economía I

## 🔧 Resolución de Problemas

### Error de conexión a BD:
1. Verificar que MySQL/XAMPP esté corriendo
2. Comprobar credenciales en `.env`
3. Verificar que la base de datos existe en phpMyAdmin

### Error "Cannot find module":
```bash
npm run install:all
```

### Puerto en uso:
- Backend usa puerto 3001
- Frontend usa puerto 3000
- Cambiar en package.json si es necesario

### Error de CORS:
- Verificar FRONTEND_URL en backend/.env
- Por defecto: http://localhost:3000

## 📊 API Endpoints de Prueba

```bash
# Health check
curl http://localhost:3001/api/health

# Carreras
curl http://localhost:3001/api/carreras

# Horarios de Ingeniería 1° año 1° cuatrimestre
curl "http://localhost:3001/api/horarios/grilla?carrera_id=1&anio=1&cuatrimestre=1"
```

## 🎨 Personalización

### Cambiar colores:
Editar `frontend/tailwind.config.js`

### Agregar nuevas materias:
```sql
INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id) 
VALUES ('Nueva Materia', 'NM', 1, 1, 1);
```

### Modificar horarios:
```sql
INSERT INTO horarios (materia_id, profesor_id, aula_id, dia_semana, hora_inicio, hora_fin) 
VALUES (1, 1, 1, 1, '08:00', '10:00');
```

## 📞 Soporte

Si encuentras algún problema:
1. Revisar logs en la consola del navegador
2. Verificar logs del servidor backend
3. Comprobar estado de PostgreSQL
4. Consultar README.md completo

## ✅ Lista de Verificación

- [ ] Node.js instalado (v16+)
- [ ] XAMPP instalado con MySQL corriendo
- [ ] phpMyAdmin accesible en localhost/phpmyadmin
- [ ] Base de datos creada
- [ ] Schema y datos insertados
- [ ] Variables de entorno configuradas
- [ ] Dependencias instaladas
- [ ] Aplicación iniciada en localhost:3000

¡Tu Sistema de Aulero Universitario está listo para usar! 🎉