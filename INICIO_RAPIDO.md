# 🚀 Inicio Rápido - Sistema Aulero

## ⚡ Comandos de Inicio

### 1. Backend (Puerto 3001)
```powershell
cd backend
npm start
```

### 2. Frontend (Puerto 3000)
```powershell
cd frontend
npm start
```

### 3. Base de Datos
```sql
-- Asegúrate de que MySQL esté corriendo
-- Y que la base de datos 'reservas' exista
```

---

## 🔑 Credenciales de Prueba

### Administrador
```
Usuario: admin
Password: admin123
```

### Docente
```
Usuario: docente
Password: docente123
```

### Estudiante
```
Usuario: estudiante  
Password: estudiante123
```

---

## 🎯 Nuevas Funcionalidades

### Para Administradores

1. **Dashboard** 📊
   - Estadísticas generales del sistema
   - Gráficos de reservas
   - Ocupación de aulas
   - Alertas de reservas pendientes

2. **Gestión de Aulas** 🏢
   - Crear, editar y eliminar aulas
   - Gestionar equipamiento (proyector, computadoras, pizarra)
   - Control de estado activo/inactivo
   - Búsqueda por nombre o edificio

3. **Gestión de Materias** 📚
   - CRUD completo de materias
   - Asignación a carreras
   - Definir año y cuatrimestre
   - Tipo: obligatoria, optativa, electiva

4. **Gestión de Profesores** 👨‍🏫
   - Administrar profesores y docentes
   - Información de contacto
   - Especialidad
   - Búsqueda por nombre o email

---

## 📱 Navegación del Sistema

```
Horarios       → Todos pueden ver
Dashboard      → Solo Administradores
Aulas          → Solo Administradores
Materias       → Solo Administradores
Profesores     → Solo Administradores
Reservas       → Administradores y Docentes
Subir Horarios → Administradores y Docentes
Usuarios       → Solo Administradores
```

---

## ✅ Verificación de Funcionamiento

### Backend Running
```
✅ Puerto 3001 activo
✅ Conexión a MySQL establecida
✅ CORS configurado para localhost:3000
✅ Rutas API disponibles:
   - /api/auth
   - /api/dati
   - /api/carreras
   - /api/materias
   - /api/profesores
   - /api/aulas
   - /api/horarios
   - /api/reservas
```

### Frontend Running
```
✅ Puerto 3000 activo
✅ React compilando sin errores
✅ Conexión a API configurada (http://localhost:3001/api)
✅ Componentes cargando correctamente
```

---

## 🧪 Prueba Rápida

1. **Login**
   ```
   http://localhost:3000
   Usuario: admin
   Password: admin123
   ```

2. **Ir a Dashboard**
   - Debe mostrar estadísticas
   - Gráficos de reservas
   - Ocupación de aulas

3. **Crear un Aula**
   - Ir a tab "Aulas"
   - Click en "+ Nueva Aula"
   - Llenar formulario
   - Guardar
   - Verificar en la tabla

4. **Crear una Materia**
   - Ir a tab "Materias"
   - Click en "+ Nueva Materia"
   - Seleccionar carrera
   - Guardar

5. **Crear un Profesor**
   - Ir a tab "Profesores"
   - Click en "+ Nuevo Profesor"
   - Llenar datos de contacto
   - Guardar

---

## 🔧 Solución de Problemas

### Backend no inicia
```powershell
# Verificar puerto
netstat -an | findstr "3001"

# Reinstalar dependencias
cd backend
rm -rf node_modules
npm install
```

### Frontend no compila
```powershell
# Limpiar cache y reinstalar
cd frontend
rm -rf node_modules
npm install
npm start
```

### Error de conexión a MySQL
```sql
-- Verificar que MySQL esté corriendo
-- Verificar credenciales en backend/config/database.js
-- Verificar que la base de datos 'reservas' exista
```

### Error CORS
```javascript
// Verificar en backend/server.js:
origin: ['http://localhost:3000', 'http://localhost'],
credentials: true
```

---

## 📊 Endpoints API

### Aulas
```
GET    /api/aulas          - Listar todas
GET    /api/aulas/:id      - Obtener una
POST   /api/aulas          - Crear
PUT    /api/aulas/:id      - Actualizar
DELETE /api/aulas/:id      - Eliminar
```

### Materias
```
GET    /api/materias       - Listar todas
GET    /api/materias/:id   - Obtener una
POST   /api/materias       - Crear
PUT    /api/materias/:id   - Actualizar
DELETE /api/materias/:id   - Eliminar
GET    /api/materias/search?q=texto - Buscar
```

### Profesores
```
GET    /api/profesores       - Listar todos
GET    /api/profesores/:id   - Obtener uno
POST   /api/profesores       - Crear
PUT    /api/profesores/:id   - Actualizar
DELETE /api/profesores/:id   - Eliminar
GET    /api/profesores/search?q=texto - Buscar
```

---

## 💡 Tips

1. **Modo Oscuro**: Click en el ícono de luna/sol en el header
2. **Búsqueda**: Usa el campo de búsqueda en cada panel
3. **Editar**: Click en el ícono de lápiz en cada fila
4. **Eliminar**: Click en el ícono de papelera (verifica dependencias)
5. **Refrescar**: Los datos se actualizan automáticamente

---

## 📈 Estado del Sistema

- ✅ Autenticación: **FUNCIONANDO**
- ✅ Dashboard: **FUNCIONANDO**
- ✅ CRUD Aulas: **FUNCIONANDO**
- ✅ CRUD Materias: **FUNCIONANDO**
- ✅ CRUD Profesores: **FUNCIONANDO**
- ✅ Consulta Horarios: **FUNCIONANDO**
- ⏳ Reservas: **PENDIENTE COMPLETAR**
- ⏳ Export PDF: **PENDIENTE**

---

## 🎉 ¡Listo!

El sistema está completamente funcional y listo para usar.

**Próximo paso**: Probar todas las funcionalidades y reportar cualquier error.
