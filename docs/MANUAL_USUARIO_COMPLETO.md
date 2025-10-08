# Sistema de Gestión de Horarios - Manual del Usuario

## 🔐 Sistema de Autenticación Completado

### Credenciales de Acceso

#### Usuario Administrador (Acceso Completo)
```
Email: admin@sistema.com
Password: admin123
```

#### Acceso de Invitado
- Disponible sin registro
- Solo puede consultar horarios (vista de solo lectura)
- Click en "Continuar como invitado" en la pantalla de login

### Roles del Sistema

#### 1️⃣ **Invitado** (Sin registro)
- ✅ Consultar horarios por carrera, año y cuatrimestre
- ❌ Sin acceso a otras funcionalidades

#### 2️⃣ **Estudiante**
- ✅ Consultar horarios
- ✅ Gestionar reservas de aulas
- ❌ No puede cargar horarios
- ❌ No puede administrar usuarios

#### 3️⃣ **Docente**
- ✅ Consultar horarios
- ✅ Gestionar reservas de aulas
- ✅ Cargar nuevos horarios
- ❌ No puede administrar usuarios

#### 4️⃣ **Administrador**
- ✅ Acceso completo a todas las funcionalidades
- ✅ Consultar horarios
- ✅ Gestionar reservas
- ✅ Cargar horarios
- ✅ Administrar usuarios del sistema

---

## 📋 Funcionalidades por Tab

### Tab 1: Horarios
**Accesible para:** Todos (incluyendo invitados)

**Características:**
- Selección de Facultad, Carrera, Año y Cuatrimestre
- Visualización de grilla horaria (Lunes a Sábado, 7:00 - 22:00)
- Información de aulas y profesores
- Búsqueda de materias
- Exportar horarios a PDF/Excel
- Panel de favoritos

**Funcionalidad especial:**
- Las materias **ANUALES** (cuatrimestre = 0) aparecen tanto en cuatrimestre 1 como en cuatrimestre 2

### Tab 2: Reservas
**Accesible para:** Estudiantes, Docentes y Administradores

**Características:**
- Gestión de reservas de aulas
- Visualización de disponibilidad
- Crear nuevas reservas
- Modificar/Cancelar reservas existentes

### Tab 3: Subir Horarios
**Accesible para:** Docentes y Administradores

**Características:**
- Carga masiva de horarios
- Validación de datos
- Asociación automática con carrera, año y cuatrimestre
- **Campo "Profesor" es OPCIONAL** (puede quedar vacío)

**Requisitos previos:**
- Seleccionar Carrera, Año y Cuatrimestre en el filtro principal
- Esto asegura que los horarios se carguen en el contexto correcto

### Tab 4: Usuarios
**Accesible para:** Solo Administradores

**Características:**
- Lista completa de usuarios del sistema
- Búsqueda por nombre, apellido o email
- Filtrado por rol (Estudiante, Docente, Administrador)
- Crear nuevos usuarios
- Editar usuarios existentes (nombre, apellido, email, contraseña, rol)
- Activar/Desactivar usuarios
- Eliminar usuarios
- **No se puede eliminar el administrador que está logueado**

**Campos del formulario:**
- Nombre (requerido)
- Apellido (requerido)
- Email (requerido, único)
- Contraseña (mínimo 6 caracteres)
- Rol (Estudiante, Docente, Administrador)
- Estado (Activo/Inactivo)

---

## 🔧 Características Técnicas Implementadas

### Backend (Node.js + Express)
- ✅ Autenticación JWT con tokens de 24 horas
- ✅ Encriptación de contraseñas con bcrypt (10 salt rounds)
- ✅ Middleware de autenticación (`authenticateToken`)
- ✅ Middleware de autorización por roles (`authorizeRoles`)
- ✅ Rutas protegidas según rol del usuario
- ✅ Validación de emails y contraseñas
- ✅ CRUD completo de usuarios (solo para administradores)
- ✅ Campo `profesor_id` opcional en horarios (permite NULL)

### Frontend (React)
- ✅ Pantalla de Login/Registro con tabs
- ✅ Opción de "Continuar como invitado"
- ✅ Gestión de tokens en localStorage
- ✅ Interceptor automático de Axios para agregar token a todas las peticiones
- ✅ Manejo de errores 401/403 (logout automático)
- ✅ Navegación dinámica según permisos del usuario
- ✅ Tabs visibles/ocultas según rol
- ✅ Menú de usuario con información de perfil
- ✅ Avatar con color según rol (Rojo=Admin, Azul=Docente, Verde=Estudiante)
- ✅ Panel de administración de usuarios con tabla completa

### Base de Datos (MySQL)
- ✅ Tabla `usuarios` con campos: id, nombre, apellido, email, password, rol, activo, created_at
- ✅ Tabla `sesiones` para registro de tokens (preparado para futuras mejoras)
- ✅ Usuario administrador por defecto creado
- ✅ Rol ENUM: 'Estudiante', 'Docente', 'Administrador'
- ✅ Campo `profesor_id` en `horarios` permite NULL

---

## 🚀 Cómo Probar el Sistema

### 1. Como Invitado
1. Abrir http://localhost:3000
2. Click en "Continuar como invitado"
3. Solo verás el tab de "Horarios"
4. Consulta horarios libremente

### 2. Como Estudiante
1. En la pantalla de login, ir a "Registrarse"
2. Completar datos: Nombre, Apellido, Email, Contraseña
3. Seleccionar Rol: "Estudiante"
4. Click en "Registrarse"
5. Verás tabs: Horarios y Reservas

### 3. Como Docente
1. Registrarse seleccionando Rol: "Docente"
2. O que un administrador cree tu usuario
3. Verás tabs: Horarios, Reservas y Subir Horarios

### 4. Como Administrador
1. Iniciar sesión con:
   - Email: admin@sistema.com
   - Password: admin123
2. Verás TODOS los tabs: Horarios, Reservas, Subir Horarios y Usuarios
3. Podrás administrar todos los usuarios del sistema

---

## 📝 Datos Importantes

### Correcciones Implementadas en Abogacía
- **1° Año 1° Cuatrimestre:** ABO_1 a ABO_4
- **1° Año 2° Cuatrimestre:** ABO_5 a ABO_8
- **2° Año 1° Cuatrimestre:** ABO_9 a ABO_11
- **2° Año 2° Cuatrimestre:** ABO_12 a ABO_15
- **3° Año 1° Cuatrimestre:** ABO_16 a ABO_19
- **3° Año 2° Cuatrimestre:** ABO_20 a ABO_23
- **4° Año 1° Cuatrimestre:** ABO_24 a ABO_27 + ABO_OPT1
- **4° Año 2° Cuatrimestre:** ABO_28 a ABO_32
- **5° Año 1° Cuatrimestre:** ABO_33 a ABO_35
- **5° Año 2° Cuatrimestre:** ABO_36 a ABO_38

### Materias Anuales
Las siguientes materias tienen `cuatrimestre = 0` y aparecen en ambos filtros:
- Idioma (Anual) - Para Abogacía

---

## 🔒 Seguridad

### Tokens JWT
- Duración: 24 horas
- Contiene: id, nombre, apellido, email, rol
- Se invalida automáticamente al hacer logout
- Almacenado en localStorage del navegador

### Contraseñas
- Encriptadas con bcrypt
- 10 salt rounds
- Nunca se devuelven en respuestas de API
- Mínimo 6 caracteres requeridos

### Validaciones
- Email único en el sistema
- Formato de email validado
- Usuarios inactivos no pueden hacer login
- Solo administradores pueden cambiar roles
- Solo administradores pueden gestionar usuarios

---

## 🎯 Próximos Pasos (Opcionales)

### Mejoras Posibles
1. **Recuperación de contraseña** por email
2. **Cambio de contraseña** desde el perfil de usuario
3. **Notificaciones** de reservas
4. **Historial de cambios** en horarios
5. **Reportes y estadísticas** de uso
6. **Exportación de usuarios** (Excel/CSV)
7. **Permisos granulares** más específicos
8. **Sesiones múltiples** con lista de dispositivos activos
9. **Logs de auditoría** para acciones administrativas
10. **Integración con LDAP/Active Directory** de la universidad

---

## 📞 Soporte

Si tienes problemas:
1. Verifica que MySQL esté corriendo (XAMPP)
2. Verifica que el backend esté en puerto 3001
3. Verifica que el frontend esté en puerto 3000
4. Revisa la consola del navegador (F12) para errores
5. Revisa la consola del backend para errores de servidor

---

## ✅ Resumen de Completado

### ✅ Sistema de Autenticación
- [x] Tabla de usuarios en base de datos
- [x] Encriptación de contraseñas
- [x] JWT tokens
- [x] Rutas protegidas
- [x] Login/Registro UI
- [x] Gestión de sesiones
- [x] Roles implementados

### ✅ Panel de Administración
- [x] CRUD de usuarios
- [x] Búsqueda y filtros
- [x] Cambio de estados
- [x] Validaciones completas

### ✅ Permisos por Rol
- [x] Tabs visibles según rol
- [x] Funcionalidades restringidas
- [x] UI adaptada al usuario

### ✅ Correcciones Anteriores
- [x] Abogacía materias distribuidas correctamente
- [x] Profesor opcional en horarios
- [x] Materias anuales funcionando

---

**¡El sistema está completamente funcional y listo para usar! 🎉**

Última actualización: $(Get-Date -Format "yyyy-MM-dd HH:mm")
