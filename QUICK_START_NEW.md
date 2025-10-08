# ⚡ INICIO RÁPIDO - Sistema Aulero

## 🚀 Forma Más Fácil (Scripts Automáticos)

### Windows

```bash
# Iniciar todo el sistema
START.bat

# Detener todo el sistema  
STOP.bat
```

Los scripts hacen todo automáticamente:
1. ✅ Detienen procesos Node.js existentes
2. ✅ Inician el Backend (puerto 3001)
3. ✅ Inician el Frontend (puerto 3000)
4. ✅ Abren ventanas separadas para cada servidor

---

## 🌐 URLs del Sistema

- **Frontend:** http://localhost:3000
- **Backend API:** http://localhost:3001/api/health
- **Documentación API:** Ver `REFERENCIA_CAMPOS.md`

---

## 🔑 Credenciales de Prueba

### Administrador (Acceso completo)
```
Usuario: admin
Password: admin123
```

### Docente (Reservas + Subir Horarios)
```
Usuario: docente
Password: docente123
```

### Estudiante (Solo consulta)
```
Usuario: estudiante
Password: estudiante123
```

---

## 📋 Requisitos

- ✅ Node.js v14+ instalado
- ✅ MySQL/MariaDB corriendo
- ✅ Base de datos `sistema_aulero` creada
- ✅ Puertos 3000 y 3001 libres

---

## 🔧 Inicio Manual (Alternativa)

Si los scripts no funcionan, inicia manualmente:

### Terminal 1 - Backend
```powershell
cd backend
npm install  # Solo la primera vez
npm start
```

### Terminal 2 - Frontend
```powershell
cd frontend
npm install  # Solo la primera vez
npm start
```

---

## ✅ Verificar que Funciona

1. **Backend activo:** http://localhost:3001/api/health
   - Debe mostrar: `{"status":"OK","timestamp":"..."}`

2. **Frontend activo:** http://localhost:3000
   - Debe mostrar la pantalla de login

3. **Login exitoso:**
   - Usa `admin / admin123`
   - Debe redirigir al sistema

---

## 🆕 Nuevas Funcionalidades

### Para Administradores

1. **📊 Dashboard** (Tab Dashboard)
   - Estadísticas del sistema
   - Gráficos de reservas
   - Ocupación de aulas

2. **🏢 Gestión de Aulas** (Tab Aulas)
   - Crear, editar, eliminar aulas
   - Gestionar equipamiento
   - Búsqueda en tiempo real

3. **📚 Gestión de Materias** (Tab Materias)
   - CRUD completo de materias
   - Asignación a carreras
   - Validación de códigos

4. **👨‍🏫 Gestión de Profesores** (Tab Profesores)
   - CRUD completo de profesores
   - Información de contacto
   - Validación de emails

---

## 🧪 Probar Funcionalidades

### 1. Crear un Aula
```
Dashboard → Tab "Aulas" → "+ Nueva Aula"
- Nombre: Aula 101
- Capacidad: 40
- Edificio: Edificio A
- Equipamiento: ✅ Proyector, ✅ Pizarra Digital
→ Guardar
```

### 2. Crear una Materia
```
Dashboard → Tab "Materias" → "+ Nueva Materia"
- Código: MAT-101
- Nombre: Matemática I
- Carrera: (Seleccionar del dropdown)
- Año: 1
- Cuatrimestre: 1
→ Guardar
```

### 3. Crear un Profesor
```
Dashboard → Tab "Profesores" → "+ Nuevo Profesor"
- Nombre: Juan
- Apellido: Pérez
- Email: juan.perez@unsl.edu.ar
- Teléfono: +54 266 4123456
→ Guardar
```

---

## 🎨 Características

- ✨ Modo oscuro (click en 🌙/☀️)
- 📱 Responsive (funciona en móviles)
- 🔍 Búsquedas en tiempo real
- ✅ Validaciones completas
- 🔒 Control de permisos por roles
- 🛡️ Prevención de eliminación con dependencias

---

## 🐛 Solución de Problemas

### El sistema no inicia

```bash
# 1. Detener procesos existentes
STOP.bat

# 2. Esperar 5 segundos

# 3. Iniciar de nuevo
START.bat
```

### Puerto en uso

```bash
# Ver qué está usando el puerto 3001
netstat -ano | findstr "3001"

# Matar proceso (reemplaza PID)
taskkill /F /PID [número_pid]
```

### Error de conexión a MySQL

1. Verifica que MySQL esté corriendo
2. Verifica credenciales en `backend/.env`
3. Verifica que la base de datos exista:
   ```sql
   CREATE DATABASE IF NOT EXISTS sistema_aulero;
   ```

### Frontend no compila

```powershell
cd frontend
rm -rf node_modules
npm install
npm start
```

---

## 📚 Documentación Completa

- **README.md** - Documentación general del proyecto
- **IMPLEMENTACION_COMPLETA.md** - Detalles técnicos
- **REFERENCIA_CAMPOS.md** - Campos y validaciones
- **GUIA_PRUEBAS.md** - Plan de pruebas completo
- **INTEGRACION_DATI.md** - Integración con DATI (UNSL)

---

## 🎯 Siguientes Pasos

1. ✅ Ejecuta `START.bat`
2. ✅ Abre http://localhost:3000
3. ✅ Login con `admin / admin123`
4. ✅ Explora el Dashboard
5. ✅ Prueba crear Aulas, Materias y Profesores
6. ✅ Consulta horarios
7. ✅ Activa modo oscuro

---

## 💡 Tips Rápidos

- **Modo Oscuro:** Click en el ícono 🌙/☀️ en el header
- **Buscar:** Usa el campo de búsqueda en cada panel
- **Editar:** Click en el ícono ✏️ en cada fila
- **Eliminar:** Click en 🗑️ (verifica dependencias primero)
- **Refrescar:** Los datos se actualizan automáticamente

---

## ✅ Estado

- ✅ Backend: Funcionando en puerto 3001
- ✅ Frontend: Funcionando en puerto 3000
- ✅ Base de Datos: MySQL conectada
- ✅ Autenticación: JWT implementada
- ✅ CRUD: Aulas, Materias, Profesores completados
- ✅ Dashboard: Estadísticas en tiempo real
- ✅ Modo Oscuro: Implementado
- ✅ Responsive: Mobile-first design

---

**¡El sistema está listo para usar!** 🎉

Para más información, consulta la documentación completa en `README.md`.
