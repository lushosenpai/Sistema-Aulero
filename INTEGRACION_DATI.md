# 🔗 Integración con Sistema DATI - Documentación

## 📋 Resumen

Se ha implementado una **integración híbrida** que permite que el Sistema de Gestión de Horarios funcione tanto con su propio sistema de autenticación JWT como con el sistema DATI de la UNSL.

---

## 🎯 Características Implementadas

### ✅ Doble Sistema de Autenticación

El sistema ahora soporta:

1. **Autenticación JWT Propia** (actual)
   - Login/Registro con email y contraseña
   - Tokens JWT con expiración de 24 horas
   - Roles: Invitado, Estudiante, Docente, Administrador

2. **Autenticación DATI** (nuevo)
   - Integración con sesiones PHP de DATI
   - Verificación automática de sesión activa
   - Mapeo de roles DATI a roles del sistema
   - Sin necesidad de login adicional

### ✅ Mapeo de Roles

| Rol DATI | Rol Sistema | Permisos |
|----------|-------------|----------|
| es_admin = 1 | Administrador | Acceso completo |
| es_admin_bm = 1 | Administrador | Acceso completo |
| es_docente = 1 | Docente | Consulta + Reservas + Subir Horarios |
| Usuario DATI básico | Estudiante | Consulta + Reservas |

---

## 📁 Archivos Creados/Modificados

### Backend

#### 1. `backend/api/dati/check_session.php` (NUEVO)
**Propósito:** Puente PHP que verifica sesiones activas de DATI

**Funciones principales:**
- `checkDatiSession()` - Verifica si hay sesión PHP activa
- `mapearRolDati()` - Mapea roles de DATI a roles del sistema
- `createTestDatiSession()` - Crea sesión de prueba para desarrollo

**Endpoints:**
- `GET` - Verifica sesión activa
- `POST` - Crea sesión de prueba (solo desarrollo)

**Variables de sesión esperadas de DATI:**
```php
$_SESSION['usuario_id']
$_SESSION['usuario_nombre']
$_SESSION['usuario_apellido']
$_SESSION['usuario_email']
$_SESSION['roles'] = [
    'es_admin' => 0|1,
    'es_admin_bm' => 0|1,
    'es_docente' => 0|1,
    'es_fica' => 0|1,
    'es_fcejs' => 0|1
]
```

#### 2. `backend/routes/dati.js` (NUEVO)
**Propósito:** Rutas Node.js que comunican con el puente PHP

**Endpoints:**
- `GET /api/dati/check-session` - Verifica sesión DATI y retorna usuario + token JWT
- `POST /api/dati/create-test-session` - Crear sesión de prueba
- `GET /api/dati/logout` - Información de logout DATI

**Respuesta exitosa:**
```json
{
  "success": true,
  "authenticated": true,
  "data": {
    "user": {
      "id": 123,
      "nombre": "Juan",
      "apellido": "Pérez",
      "email": "juan.perez@unsl.edu.ar",
      "rol": "Docente",
      "roles_dati": {
        "es_admin": 0,
        "es_admin_bm": 0,
        "es_docente": 1,
        "es_fica": 1,
        "es_fcejs": 0
      },
      "from_dati": true
    },
    "token": "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9..."
  }
}
```

#### 3. `backend/server.js` (MODIFICADO)
**Cambios:**
- Importa `routes/dati.js`
- Registra rutas: `app.use('/api/dati', datiRoutes)`

### Frontend

#### 4. `frontend/src/components/Login.js` (MODIFICADO)
**Cambios:**
- Importa `Shield` icon
- Agrega `useEffect` para verificar sesión DATI al cargar
- Nueva función `checkDatiSession()` - Verifica automáticamente al montar
- Nueva función `handleDatiLogin()` - Redirige a login de DATI
- Nuevo botón "Acceder con Sistema DATI (UNSL)"
- UI actualizada con sección DATI separada

**Flujo de autenticación:**
```
1. Usuario abre página → useEffect se ejecuta
2. checkDatiSession() verifica sesión PHP
3. Si hay sesión activa:
   ✅ Usuario autenticado automáticamente
   ✅ Redirige a la aplicación
4. Si no hay sesión:
   ❌ Muestra opciones de login
```

#### 5. `frontend/src/services/auth.js` (MODIFICADO)
**Nuevas funciones:**

```javascript
// Verificar sesión DATI activa
checkDatiSession: async () => {
  const response = await api.get('/dati/check-session', {
    withCredentials: true // ⚠️ CRÍTICO: envía cookies PHP
  });
  // Guarda user + token si está autenticado
  return response.data;
}

// Crear sesión de prueba (desarrollo)
createTestDatiSession: async () => {
  const response = await api.post('/dati/create-test-session', {});
  return response.data;
}

// Verificar si usuario viene de DATI
isFromDati: () => {
  const user = getCurrentUser();
  return user && user.from_dati === true;
}

// Obtener roles específicos de DATI
getDatiRoles: () => {
  const user = getCurrentUser();
  return user && user.roles_dati ? user.roles_dati : null;
}
```

---

## 🚀 Cómo Usar

### Para Usuarios de DATI (UNSL)

1. **En Producción:**
   ```
   1. Usuario accede a: https://sistema-horarios.unsl.edu.ar
   2. Click en "Acceder con Sistema DATI (UNSL)"
   3. Redirige a: https://sistemasdati.fica.unsl.edu.ar/
   4. Usuario se loguea en DATI
   5. Después del login, volver al sistema de horarios
   6. Sesión detectada automáticamente ✅
   ```

2. **En Desarrollo Local:**
   ```
   1. Abrir consola del navegador (F12)
   2. Crear sesión de prueba:
      
      fetch('http://localhost:3001/api/dati/create-test-session', {
        method: 'POST',
        headers: { 'Content-Type': 'application/json' }
      }).then(r => r.json()).then(console.log)

   3. Recargar página
   4. Sesión detectada automáticamente ✅
   ```

### Para Usuarios Sin DATI

Los usuarios pueden seguir usando el sistema normalmente con:
- Login con email/contraseña (JWT)
- Registro como Estudiante o Docente
- Acceso como Invitado

---

## 🔧 Configuración

### Variables de Entorno

Agregar en `backend/.env`:

```env
# DATI Integration
DATI_BRIDGE_URL=http://localhost/au/sistema-aulero/backend/api/dati/check_session.php

# En producción:
# DATI_BRIDGE_URL=https://tu-servidor/backend/api/dati/check_session.php
```

### CORS

El archivo `check_session.php` ya tiene configurado CORS para desarrollo:

```php
header('Access-Control-Allow-Origin: http://localhost:3000');
header('Access-Control-Allow-Credentials: true');
```

**⚠️ En producción**, cambiar a:

```php
header('Access-Control-Allow-Origin: https://tu-dominio.com');
header('Access-Control-Allow-Credentials: true');
```

---

## 🧪 Testing

### Prueba 1: Verificar Sesión DATI

```bash
# Con sesión activa de DATI
curl -X GET 'http://localhost:3001/api/dati/check-session' \
  -H 'Cookie: PHPSESSID=tu_session_id' \
  --include
```

**Respuesta esperada:**
```json
{
  "success": true,
  "authenticated": true,
  "data": {
    "user": { ... },
    "token": "..."
  }
}
```

### Prueba 2: Crear Sesión de Prueba

```bash
curl -X POST 'http://localhost:3001/api/dati/create-test-session' \
  -H 'Content-Type: application/json'
```

**Respuesta esperada:**
```json
{
  "success": true,
  "message": "Sesión de prueba creada. Ahora puedes verificar con /api/dati/check-session",
  "data": {
    "success": true,
    "message": "Sesión de prueba DATI creada",
    "session_id": "abc123..."
  }
}
```

### Prueba 3: Flujo Completo en Navegador

1. Abrir http://localhost:3000
2. Abrir DevTools → Console
3. Ejecutar:
   ```javascript
   // Crear sesión de prueba
   await fetch('http://localhost:3001/api/dati/create-test-session', {
     method: 'POST',
     credentials: 'include'
   }).then(r => r.json())

   // Verificar sesión
   await fetch('http://localhost:3001/api/dati/check-session', {
     credentials: 'include'
   }).then(r => r.json())
   ```
4. Recargar página
5. Debería detectar sesión automáticamente

---

## ⚠️ Puntos Críticos

### 1. Cookies y CORS

**MUY IMPORTANTE:** Para que las cookies de PHP se envíen desde React:

```javascript
// En TODOS los fetch/axios a endpoints DATI
{
  credentials: 'include',  // ⚠️ OBLIGATORIO
  withCredentials: true    // ⚠️ Para axios
}
```

### 2. Sesiones PHP

El nombre de sesión debe coincidir con DATI:
```php
session_name('PHPSESSID'); // En check_session.php
```

### 3. Variables de Sesión

Las variables de sesión deben ser exactamente las que usa DATI:
- `$_SESSION['usuario_id']`
- `$_SESSION['usuario_nombre']`
- `$_SESSION['usuario_apellido']`
- `$_SESSION['usuario_email']`
- `$_SESSION['roles']` (array con es_admin, es_docente, etc.)

---

## 🔄 Flujo de Autenticación Completo

### Flujo DATI

```mermaid
Usuario → Frontend React
  ↓
Click "Acceder con DATI"
  ↓
Redirige a: https://sistemasdati.fica.unsl.edu.ar/
  ↓
Login en DATI (PHP crea sesión)
  ↓
Usuario vuelve al sistema de horarios
  ↓
useEffect → checkDatiSession()
  ↓
GET /api/dati/check-session (con cookies)
  ↓
Node.js → check_session.php (envía cookies)
  ↓
PHP verifica $_SESSION
  ↓
SI hay sesión:
  ↓
  PHP retorna datos de usuario
  ↓
  Node.js genera Token JWT
  ↓
  Frontend guarda user + token
  ↓
  Usuario autenticado ✅

NO hay sesión:
  ↓
  Muestra pantalla de login
```

### Flujo JWT (actual)

```
Usuario → Login Form
  ↓
POST /api/auth/login
  ↓
Backend verifica credenciales
  ↓
Genera Token JWT
  ↓
Frontend guarda token
  ↓
Usuario autenticado ✅
```

---

## 🎨 Interfaz de Usuario

La pantalla de login ahora tiene 4 opciones:

1. **Tab "Iniciar Sesión"** - Login JWT
2. **Tab "Registrarse"** - Registro JWT
3. **Botón "Acceder con Sistema DATI (UNSL)"** - Integración DATI
4. **Botón "Continuar como Invitado"** - Acceso sin login

---

## 📊 Comparación de Sistemas

| Característica | JWT (Propio) | DATI (UNSL) |
|----------------|--------------|-------------|
| **Login** | Email + Password | Sistema centralizado |
| **Registro** | Público (Estudiante/Docente) | Administrado por UNSL |
| **Sesión** | Token JWT (24h) | Sesión PHP (hasta logout) |
| **Roles** | 4 roles propios | Roles de DATI mapeados |
| **Base de datos** | Propia (sistema_aulero) | UNSL (gestion_usuarios) |
| **Independencia** | ✅ Total | ⚠️ Requiere DATI activo |

---

## 🚀 Despliegue en Producción

### Checklist

- [ ] Cambiar CORS en `check_session.php` al dominio real
- [ ] Actualizar `DATI_BRIDGE_URL` en `.env`
- [ ] Verificar que PHP puede acceder a sesiones de DATI
- [ ] Deshabilitar `create-test-session` en producción
- [ ] Probar flujo completo con usuario real de DATI
- [ ] Configurar SSL/HTTPS
- [ ] Documentar URL de redirección al sistema después de login DATI

### Configuración PHP en Producción

```php
// check_session.php - Producción
header('Access-Control-Allow-Origin: https://sistema-horarios.unsl.edu.ar');
header('Access-Control-Allow-Credentials: true');

// Deshabilitar testing
if ($_POST && isset($_POST['action']) && $_POST['action'] === 'create_test_session') {
    http_response_code(403);
    echo json_encode(['error' => 'No disponible en producción']);
    exit();
}
```

---

## 🆘 Troubleshooting

### Problema 1: "No hay sesión activa de DATI"

**Causa:** Usuario no está logueado en DATI
**Solución:**
1. Ir a https://sistemasdati.fica.unsl.edu.ar/
2. Iniciar sesión
3. Volver al sistema de horarios
4. Debería detectarse automáticamente

### Problema 2: Cookies no se envían

**Causa:** Falta `credentials: 'include'`
**Solución:**
```javascript
// Verificar en authService.js
const response = await api.get('/dati/check-session', {
  withCredentials: true  // ← DEBE estar presente
});
```

### Problema 3: CORS Error

**Causa:** `check_session.php` no permite el origen
**Solución:**
```php
// En check_session.php
header('Access-Control-Allow-Origin: http://localhost:3000'); // Desarrollo
// O
header('Access-Control-Allow-Origin: https://tu-dominio.com'); // Producción
header('Access-Control-Allow-Credentials: true'); // ← OBLIGATORIO
```

### Problema 4: Usuario no se autentica automáticamente

**Causa:** `useEffect` no se ejecuta
**Solución:**
- Verificar que `Login.js` tenga el `useEffect`
- Verificar console del navegador para errores
- Verificar Network tab que la petición se haga

---

## 📚 Referencias

- Sistema DATI: https://sistemasdati.fica.unsl.edu.ar/
- Documentación original: Ver archivos en `implementacion/`
- Sistema de Becas (referencia): `FICA/MB/config/shared_auth.php`

---

## ✅ Estado Actual

- ✅ Puente PHP creado y funcional
- ✅ Rutas Node.js implementadas
- ✅ Frontend actualizado con botón DATI
- ✅ Verificación automática de sesión
- ✅ Mapeo de roles completo
- ✅ Testing en desarrollo configurado
- ⏳ Pendiente: Pruebas con DATI real
- ⏳ Pendiente: Configuración de producción

---

**Última actualización:** $(Get-Date -Format "yyyy-MM-dd HH:mm")
**Versión:** 1.0.0
**Estado:** ✅ Implementación Completa para Testing
