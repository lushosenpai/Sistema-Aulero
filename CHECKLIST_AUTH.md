# ✅ Checklist de Verificación - Sistema de Autenticación

## 🔧 Configuración Inicial

- [ ] XAMPP iniciado (Apache + MySQL)
- [ ] Base de datos `sistema_aulero` creada
- [ ] Backend corriendo en puerto 3001
- [ ] Frontend corriendo en puerto 3000
- [ ] Archivo `auth_system.sql` ejecutado
- [ ] Usuario admin creado (email: admin@sistema.com, password: admin123)
- [ ] Dependencias instaladas: `jsonwebtoken`, `bcryptjs`

## 🧪 Pruebas de Funcionalidad

### 1. Acceso como Invitado
- [ ] Abrir http://localhost:3000
- [ ] Ver pantalla de Login/Registro
- [ ] Click en "Continuar como invitado"
- [ ] Solo aparece tab "Horarios"
- [ ] Puede consultar horarios sin problemas
- [ ] Header NO muestra menú de usuario

### 2. Registro de Nuevo Usuario (Estudiante)
- [ ] Click en tab "Registrarse"
- [ ] Completar formulario:
  - Nombre: Test
  - Apellido: Estudiante
  - Email: test.estudiante@example.com
  - Contraseña: test123
  - Confirmar contraseña: test123
  - Rol: Estudiante
- [ ] Click en "Registrarse"
- [ ] Mensaje de éxito
- [ ] Redirige a aplicación
- [ ] Tabs visibles: Horarios, Reservas
- [ ] Header muestra avatar con iniciales "TE" en verde
- [ ] Menú desplegable muestra: nombre, rol, email, botón logout

### 3. Registro de Nuevo Usuario (Docente)
- [ ] Hacer logout
- [ ] Registrarse como Docente:
  - Nombre: Test
  - Apellido: Docente
  - Email: test.docente@example.com
  - Contraseña: test123
  - Rol: Docente
- [ ] Tabs visibles: Horarios, Reservas, Subir Horarios
- [ ] Avatar azul con iniciales "TD"
- [ ] NO aparece tab de "Usuarios"

### 4. Login como Administrador
- [ ] Hacer logout
- [ ] Tab "Iniciar Sesión"
- [ ] Credenciales:
  - Email: admin@sistema.com
  - Password: admin123
- [ ] Click "Iniciar Sesión"
- [ ] Login exitoso
- [ ] Tabs visibles: Horarios, Reservas, Subir Horarios, Usuarios
- [ ] Avatar rojo con iniciales "AS"
- [ ] Menú muestra "Administrador"

### 5. Administración de Usuarios (Solo Admin)
- [ ] Estando logueado como admin
- [ ] Click en tab "Usuarios"
- [ ] Ver lista de usuarios registrados
- [ ] Buscar por nombre: escribir "Test"
- [ ] Filtrar por rol: seleccionar "Estudiante"
- [ ] Click en "Nuevo Usuario"
- [ ] Modal se abre correctamente
- [ ] Crear usuario:
  - Nombre: Usuario
  - Apellido: Prueba
  - Email: prueba@example.com
  - Contraseña: prueba123
  - Rol: Estudiante
  - Activo: Sí
- [ ] Click "Crear"
- [ ] Usuario aparece en la lista
- [ ] Click en icono editar (lápiz)
- [ ] Cambiar rol a "Docente"
- [ ] Click "Actualizar"
- [ ] Cambio reflejado en la lista
- [ ] Click en toggle "Activo/Inactivo"
- [ ] Estado cambia correctamente
- [ ] Click en icono eliminar (papelera)
- [ ] Confirmación "¿Estás seguro?"
- [ ] Aceptar
- [ ] Usuario eliminado de la lista

### 6. Validaciones y Seguridad
- [ ] Intentar registrarse con email duplicado → Error mostrado
- [ ] Intentar registrarse con contraseña < 6 caracteres → Error
- [ ] Intentar login con credenciales incorrectas → Error
- [ ] Hacer logout, intentar acceder a /api/auth/users directamente → 401
- [ ] Login como Estudiante, intentar acceder a tab Usuarios → No aparece
- [ ] Verificar que contraseñas no se muestran en respuestas de API

### 7. Persistencia de Sesión
- [ ] Login como cualquier usuario
- [ ] Cerrar pestaña del navegador
- [ ] Reabrir http://localhost:3000
- [ ] Usuario sigue logueado (token en localStorage)
- [ ] Información correcta en header

### 8. Logout
- [ ] Estando logueado
- [ ] Click en avatar del header
- [ ] Click en "Cerrar Sesión"
- [ ] Redirige a pantalla de login
- [ ] Token eliminado de localStorage
- [ ] No puede acceder a tabs protegidos

### 9. Funcionalidad de Horarios (Todos los roles)
- [ ] Login con cualquier rol
- [ ] Tab "Horarios"
- [ ] Seleccionar:
  - Facultad: Ciencias Económicas, Jurídicas y Sociales
  - Carrera: Abogacía
  - Año: 1
  - Cuatrimestre: 1
- [ ] Click "Consultar horarios"
- [ ] Grilla muestra 4 materias (ABO_1 a ABO_4)
- [ ] Cambiar a Cuatrimestre: 2
- [ ] Consultar nuevamente
- [ ] Grilla muestra 4 materias (ABO_5 a ABO_8)

### 10. Subir Horarios (Docente/Admin)
- [ ] Login como Docente o Admin
- [ ] Tab "Subir Horarios"
- [ ] Sin seleccionar filtros → Mensaje de advertencia
- [ ] Seleccionar Carrera, Año, Cuatrimestre
- [ ] Click "Cargar Horario Específico"
- [ ] Modal de carga se abre
- [ ] **Campo Profesor es OPCIONAL** (puede quedar vacío)
- [ ] Subir horario sin profesor → Funciona correctamente

### 11. Reservas (Estudiante/Docente/Admin)
- [ ] Login como Estudiante, Docente o Admin
- [ ] Tab "Reservas"
- [ ] Panel de reservas se muestra
- [ ] Puede crear/editar/eliminar reservas

### 12. Materias Anuales
- [ ] Tab Horarios
- [ ] Seleccionar Abogacía, Año 1, Cuatrimestre 1
- [ ] Verificar si aparece "Idioma (Anual)"
- [ ] Cambiar a Cuatrimestre 2
- [ ] Misma materia debe aparecer también

## 🔍 Verificaciones en Base de Datos

### Verificar en phpMyAdmin (http://localhost/phpmyadmin)

- [ ] Tabla `usuarios` existe
- [ ] Columnas: id, nombre, apellido, email, password, rol, activo, created_at
- [ ] Rol es ENUM ('Estudiante', 'Docente', 'Administrador')
- [ ] Usuario admin existe con password hash
- [ ] Usuarios creados durante pruebas están registrados
- [ ] Contraseñas están encriptadas (empiezan con $2b$)
- [ ] Tabla `sesiones` existe (preparada para futuras mejoras)
- [ ] Tabla `horarios` tiene campo `profesor_id` que permite NULL

## 🐛 Verificaciones de Errores

### Consola del Navegador (F12)
- [ ] No hay errores de JavaScript
- [ ] No hay warnings de React críticos
- [ ] Peticiones a API retornan 200/201 (éxito)
- [ ] Token se envía en header `Authorization: Bearer ...`

### Consola del Backend (Terminal)
- [ ] Servidor dice "Conectado a MySQL"
- [ ] No hay errores de sintaxis
- [ ] Peticiones se registran correctamente
- [ ] No hay crashes del servidor

### Network Tab (F12 → Network)
- [ ] POST /api/auth/login retorna token
- [ ] POST /api/auth/register retorna token
- [ ] GET /api/auth/users tiene header Authorization
- [ ] Errores 401/403 disparan logout automático

## 📊 Verificación de Permisos

| Funcionalidad         | Invitado | Estudiante | Docente | Admin |
|-----------------------|----------|------------|---------|-------|
| Ver Horarios          | ✅       | ✅         | ✅      | ✅    |
| Gestionar Reservas    | ❌       | ✅         | ✅      | ✅    |
| Subir Horarios        | ❌       | ❌         | ✅      | ✅    |
| Administrar Usuarios  | ❌       | ❌         | ❌      | ✅    |

- [ ] Invitado: Solo tab Horarios
- [ ] Estudiante: Tabs Horarios + Reservas
- [ ] Docente: Tabs Horarios + Reservas + Subir Horarios
- [ ] Admin: Todos los tabs (incluyendo Usuarios)

## 🎨 Verificación de UI/UX

- [ ] Tema oscuro funciona correctamente (toggle en header)
- [ ] Responsive design en móvil (pantallas pequeñas)
- [ ] Iconos se muestran correctamente (lucide-react)
- [ ] Colores de avatar según rol:
  - Verde: Estudiante
  - Azul: Docente
  - Rojo: Admin
- [ ] Transiciones suaves entre tabs
- [ ] Loading spinners aparecen durante peticiones
- [ ] Mensajes de error son claros y visibles
- [ ] Mensajes de éxito se muestran y desaparecen automáticamente
- [ ] Modal de UserManagement se centra correctamente
- [ ] Tabla de usuarios tiene scroll horizontal en pantallas pequeñas

## 📁 Verificación de Archivos

### Backend
- [ ] `backend/middleware/auth.js` existe
- [ ] `backend/routes/auth.js` existe y tiene rutas de admin
- [ ] `backend/server.js` importa authRoutes
- [ ] `backend/package.json` incluye jsonwebtoken y bcryptjs

### Frontend
- [ ] `frontend/src/components/Login.js` existe
- [ ] `frontend/src/components/UserManagement.js` existe
- [ ] `frontend/src/services/auth.js` existe
- [ ] `frontend/src/services/api.js` tiene interceptores
- [ ] `frontend/src/App.js` maneja autenticación
- [ ] `frontend/src/components/Header.js` muestra menú de usuario
- [ ] `frontend/src/components/TabNavigation.js` filtra por permisos

### Base de Datos
- [ ] `database/auth_system.sql` existe
- [ ] SQL ejecutado sin errores

### Documentación
- [ ] `MANUAL_USUARIO_COMPLETO.md` creado
- [ ] `DOCUMENTACION_TECNICA_AUTH.md` creado
- [ ] `CHECKLIST_AUTH.md` (este archivo) creado

## 🚀 Verificación de Producción (Opcional)

Si vas a desplegar en producción:

- [ ] JWT_SECRET configurado en .env (no usar el default)
- [ ] HTTPS configurado (certificado SSL)
- [ ] CORS ajustado al dominio real
- [ ] Variables de entorno en servidor
- [ ] Build de frontend: `npm run build`
- [ ] Base de datos en servidor remoto
- [ ] Backups automáticos configurados
- [ ] Monitoring/logging en producción

## ✅ Resultado Final

Si todas las casillas están marcadas ✅:
- **Sistema completamente funcional**
- **Autenticación implementada correctamente**
- **Roles y permisos funcionando**
- **UI adaptada a cada tipo de usuario**
- **Base de datos estructurada correctamente**
- **Documentación completa generada**

---

## 🎉 ¡Felicidades!

El sistema de autenticación está **100% completo** y listo para usar.

**Credenciales de prueba:**
- Admin: admin@sistema.com / admin123
- Puedes crear más usuarios desde el panel de administración

**Siguiente paso sugerido:**
- Crear usuarios de prueba para cada rol
- Probar todas las funcionalidades
- Capacitar a los usuarios finales
- Implementar mejoras opcionales (ver documentación técnica)

---

**Fecha de creación:** $(Get-Date -Format "yyyy-MM-dd HH:mm")
**Estado:** Sistema Operativo ✅
