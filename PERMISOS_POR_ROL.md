# 🔐 Permisos por Rol - Sistema Aulero

## 📊 Matriz de Permisos

| Funcionalidad | 🟢 Estudiante | 🔵 Docente | 🔴 Admin |
|--------------|--------------|-----------|---------|
| **Ver Horarios** | ✅ SÍ | ✅ SÍ | ✅ SÍ |
| **Buscar Materias/Profesores** | ✅ SÍ | ✅ SÍ | ✅ SÍ |
| **Exportar Horarios** | ✅ SÍ | ✅ SÍ | ✅ SÍ |
| **Favoritos** | ✅ SÍ | ✅ SÍ | ✅ SÍ |
| **Subir Horarios** | ❌ NO | ✅ SÍ | ✅ SÍ |
| **Gestionar Reservas** | ❌ NO | ✅ SÍ | ✅ SÍ |
| **Dashboard** | ❌ NO | ❌ NO | ✅ SÍ |
| **Gestionar Aulas** | ❌ NO | ❌ NO | ✅ SÍ |
| **Gestionar Materias** | ❌ NO | ❌ NO | ✅ SÍ |
| **Gestionar Profesores** | ❌ NO | ❌ NO | ✅ SÍ |
| **Gestionar Usuarios** | ❌ NO | ❌ NO | ✅ SÍ |

---

## 🟢 ROL: ESTUDIANTE

### ✅ **Puede Hacer:**
- Ver horarios de todas las carreras
- Buscar materias y profesores
- Exportar horarios a PDF/Excel
- Marcar materias como favoritas
- Cambiar tema (dark/light mode)

### ❌ **NO Puede Hacer:**
- Subir o modificar horarios
- Crear o gestionar reservas de aulas
- Acceder al Dashboard administrativo
- Gestionar aulas, materias, profesores
- Administrar usuarios del sistema

### 🎯 **Tabs Visibles:**
- **Horarios** (único tab disponible)

### 📝 **Notas:**
- Es el rol con **menos permisos**
- Solo modo **lectura/consulta**
- Ideal para alumnos que solo necesitan ver horarios

---

## 🔵 ROL: DOCENTE

### ✅ **Puede Hacer:**
- **Todo lo que puede hacer un Estudiante, MÁS:**
- ✅ **Subir horarios** (carga de nuevos horarios)
- ✅ **Gestionar reservas de aulas** (crear/modificar/cancelar)

### ❌ **NO Puede Hacer:**
- Acceder al Dashboard administrativo
- Gestionar aulas, materias, profesores
- Administrar usuarios del sistema

### 🎯 **Tabs Visibles:**
1. **Horarios**
2. **Reservas** ⬅️ Nuevo
3. **Subir Horarios** ⬅️ Nuevo

### 📝 **Notas:**
- Rol **intermedio** con permisos de gestión limitados
- Puede cargar horarios de sus materias
- Puede reservar aulas para clases

---

## 🔴 ROL: ADMINISTRADOR

### ✅ **Puede Hacer:**
- **TODO** lo que pueden hacer Estudiantes y Docentes, MÁS:
- ✅ **Acceso al Dashboard** (estadísticas del sistema)
- ✅ **Gestionar Aulas** (CRUD completo)
- ✅ **Gestionar Materias** (CRUD completo)
- ✅ **Gestionar Profesores** (CRUD completo)
- ✅ **Administrar Usuarios** (crear, editar, eliminar usuarios)
- ✅ **Aprobar/Rechazar Reservas** de docentes

### 🎯 **Tabs Visibles:**
1. **Horarios**
2. **Dashboard** ⬅️ Exclusivo
3. **Aulas** ⬅️ Exclusivo
4. **Materias** ⬅️ Exclusivo
5. **Profesores** ⬅️ Exclusivo
6. **Reservas**
7. **Subir Horarios**
8. **Usuarios** ⬅️ Exclusivo

### 📝 **Notas:**
- Rol con **máximos privilegios**
- Control total del sistema
- Único que puede gestionar usuarios

---

## 🔧 Configuración Técnica

### **Archivo:** `frontend/src/App.js`

```javascript
// Verificar permisos del usuario
const canUploadHorarios = user && (user.rol === 'Administrador' || user.rol === 'Docente');
const canManageReservas = user && (user.rol === 'Administrador' || user.rol === 'Docente');
const isAdmin = user && user.rol === 'Administrador';
```

### **Archivo:** `frontend/src/components/TabNavigation.js`

```javascript
// Cada tab tiene configuración de permisos
{
  id: 'upload',
  label: 'Subir Horarios',
  icon: Upload,
  requiresAuth: true,
  requiresPermission: 'canUploadHorarios'  // Solo Admin y Docente
}
```

---

## 📋 Tipos de Clase Disponibles

Al **subir horarios**, los usuarios con permiso pueden elegir:

1. **Teórica** - Clases de teoría
2. **Práctica** - Clases prácticas
3. **Teórico-Práctico** ⬅️ **NUEVO** (Mixto)
4. **Laboratorio** - Prácticas de laboratorio
5. **Seminario** - Seminarios y talleres

### 💡 **Cambio Reciente:**
Se agregó la opción **"Teórico-Práctico"** para clases que combinan teoría y práctica en la misma sesión.

**Archivo modificado:** `frontend/src/components/HorarioUploader.js`

```javascript
const tiposClase = [
  'Teórica', 
  'Práctica', 
  'Teórico-Práctico',  // ← NUEVO
  'Laboratorio', 
  'Seminario'
];
```

---

## 🎓 Ejemplos de Uso por Rol

### **Caso 1: Estudiante - María González**
```
Usuario: maria.gonzalez@estudiante.com
Puede: Ver horarios de Contador Público
NO Puede: Subir horarios ni reservar aulas
Tabs: Solo "Horarios"
```

### **Caso 2: Docente - Juan Pérez**
```
Usuario: juan.perez@docente.com
Puede: Ver horarios + Subir horarios + Reservar aulas
NO Puede: Gestionar materias ni usuarios
Tabs: "Horarios", "Reservas", "Subir Horarios"
```

### **Caso 3: Admin - Sistema**
```
Usuario: admin@sistema.com
Puede: TODO (control total del sistema)
Tabs: Todos los 8 tabs disponibles
```

---

## 🔐 Seguridad

### **Validación en el Frontend:**
- Los tabs se ocultan automáticamente según permisos
- Los botones de acción se deshabilitan para usuarios sin permiso

### **Validación en el Backend:**
- Todas las rutas verifican el rol del usuario
- Los endpoints sensibles requieren token JWT válido
- El rol se verifica en cada petición

### **Middleware de Backend:**
```javascript
// backend/middleware/auth.js
const requireRole = (roles) => {
  return (req, res, next) => {
    if (!roles.includes(req.user.rol)) {
      return res.status(403).json({ 
        success: false, 
        error: 'No tienes permisos para esta acción' 
      });
    }
    next();
  };
};
```

---

## 📊 Resumen Visual

```
┌─────────────────────────────────────────────────────┐
│                 NIVELES DE ACCESO                   │
├─────────────────────────────────────────────────────┤
│                                                     │
│  🟢 ESTUDIANTE  →  Solo Lectura                    │
│       └── Ver Horarios                              │
│                                                     │
│  🔵 DOCENTE     →  Lectura + Carga                 │
│       ├── Ver Horarios                              │
│       ├── Subir Horarios                            │
│       └── Gestionar Reservas                        │
│                                                     │
│  🔴 ADMIN       →  Control Total                   │
│       ├── Ver Horarios                              │
│       ├── Subir Horarios                            │
│       ├── Gestionar Reservas                        │
│       ├── Dashboard                                 │
│       ├── Gestionar Aulas                           │
│       ├── Gestionar Materias                        │
│       ├── Gestionar Profesores                      │
│       └── Administrar Usuarios                      │
│                                                     │
└─────────────────────────────────────────────────────┘
```

---

## ✅ Cambios Implementados

### 1. **Permisos de Estudiantes** ✅
- Los estudiantes **NO ven** el tab "Subir Horarios"
- Solo tienen acceso al tab "Horarios"
- Ya estaba correctamente implementado

### 2. **Tipo de Clase "Mixto"** ✅
- Agregado "Teórico-Práctico" a las opciones
- Disponible en el modal de carga de horarios
- Para Admin y Docentes que suben horarios

---

## 🧪 Testing

### **Para verificar permisos:**

1. **Login como Estudiante:**
   ```
   Email: maria.gonzalez@estudiante.com
   Password: estudiante123
   Resultado: Solo ve tab "Horarios"
   ```

2. **Login como Docente:**
   ```
   Email: juan.perez@docente.com
   Password: docente123
   Resultado: Ve "Horarios", "Reservas", "Subir Horarios"
   ```

3. **Login como Admin:**
   ```
   Email: admin@sistema.com
   Password: admin123
   Resultado: Ve todos los tabs (8 tabs)
   ```

### **Para verificar tipo de clase:**

1. Login como Docente o Admin
2. Ir a tab "Subir Horarios"
3. Abrir formulario de nuevo horario
4. En "Tipo de clase" debe aparecer:
   - Teórica
   - Práctica
   - **Teórico-Práctico** ⬅️ NUEVO
   - Laboratorio
   - Seminario

---

**Última actualización:** 8 de octubre de 2025
**Sistema:** Sistema Aulero UNSL v1.0
