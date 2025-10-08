# Sistema de Autenticación - Documentación Técnica

## 🏗️ Arquitectura del Sistema

### Stack Tecnológico
- **Backend:** Node.js + Express.js
- **Frontend:** React 18
- **Base de Datos:** MySQL/MariaDB
- **Autenticación:** JWT (JSON Web Tokens)
- **Encriptación:** bcrypt
- **Estilos:** Tailwind CSS

---

## 🗄️ Estructura de Base de Datos

### Tabla: `usuarios`

```sql
CREATE TABLE usuarios (
  id INT AUTO_INCREMENT PRIMARY KEY,
  nombre VARCHAR(100) NOT NULL,
  apellido VARCHAR(100) NOT NULL,
  email VARCHAR(255) NOT NULL UNIQUE,
  password VARCHAR(255) NOT NULL,
  rol ENUM('Estudiante', 'Docente', 'Administrador') DEFAULT 'Estudiante',
  activo BOOLEAN DEFAULT TRUE,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  INDEX idx_email (email),
  INDEX idx_rol (rol)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
```

**Campos:**
- `id`: Identificador único del usuario
- `nombre`: Nombre del usuario (máx 100 caracteres)
- `apellido`: Apellido del usuario (máx 100 caracteres)
- `email`: Email único del usuario (usado para login)
- `password`: Hash bcrypt de la contraseña (255 caracteres)
- `rol`: Rol del usuario (ENUM: Estudiante, Docente, Administrador)
- `activo`: Estado del usuario (TRUE/FALSE)
- `created_at`: Fecha y hora de creación

**Índices:**
- `PRIMARY KEY` en `id`
- `UNIQUE` en `email`
- `INDEX` en `email` (búsquedas rápidas)
- `INDEX` en `rol` (filtros por rol)

### Tabla: `sesiones`

```sql
CREATE TABLE sesiones (
  id INT AUTO_INCREMENT PRIMARY KEY,
  usuario_id INT NOT NULL,
  token VARCHAR(500) NOT NULL,
  ip_address VARCHAR(45),
  user_agent TEXT,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  expires_at TIMESTAMP,
  FOREIGN KEY (usuario_id) REFERENCES usuarios(id) ON DELETE CASCADE,
  INDEX idx_usuario (usuario_id),
  INDEX idx_token (token(255))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
```

**Campos:**
- `id`: Identificador único de la sesión
- `usuario_id`: Relación con usuarios
- `token`: Token JWT completo
- `ip_address`: IP del usuario (IPv4/IPv6)
- `user_agent`: Información del navegador/dispositivo
- `created_at`: Fecha y hora de inicio de sesión
- `expires_at`: Fecha y hora de expiración del token

**Uso futuro:**
- Invalidación de tokens específicos
- Lista de sesiones activas por usuario
- Auditoría de accesos
- Cierre de sesión remoto

---

## 🔐 Sistema de Autenticación Backend

### Archivo: `middleware/auth.js`

#### 1. Función `generateToken(user)`

```javascript
const generateToken = (user) => {
  const payload = {
    id: user.id,
    nombre: user.nombre,
    apellido: user.apellido,
    email: user.email,
    rol: user.rol
  };

  return jwt.sign(payload, JWT_SECRET, { expiresIn: '24h' });
};
```

**Propósito:** Crear un token JWT con información del usuario

**Parámetros:**
- `user`: Objeto con datos del usuario

**Retorna:** String con el token JWT

**Payload incluido:**
- `id`: ID del usuario
- `nombre`: Nombre del usuario
- `apellido`: Apellido del usuario
- `email`: Email del usuario
- `rol`: Rol del usuario
- `iat`: Timestamp de emisión (automático)
- `exp`: Timestamp de expiración (automático)

**Configuración:**
- `JWT_SECRET`: Clave secreta (env var o default)
- `expiresIn`: 24 horas

#### 2. Middleware `authenticateToken(req, res, next)`

```javascript
const authenticateToken = (req, res, next) => {
  const authHeader = req.headers['authorization'];
  const token = authHeader && authHeader.split(' ')[1];

  if (!token) {
    return res.status(401).json({
      success: false,
      error: 'Token de autenticación requerido'
    });
  }

  jwt.verify(token, JWT_SECRET, (err, user) => {
    if (err) {
      return res.status(403).json({
        success: false,
        error: 'Token inválido o expirado'
      });
    }

    req.user = user;
    next();
  });
};
```

**Propósito:** Verificar que el usuario está autenticado

**Proceso:**
1. Extrae el token del header `Authorization: Bearer <token>`
2. Verifica que existe un token
3. Valida el token con JWT
4. Agrega `req.user` con los datos del usuario
5. Llama a `next()` para continuar

**Respuestas de error:**
- `401`: Token no proporcionado
- `403`: Token inválido o expirado

**Uso:**
```javascript
router.get('/api/protected', authenticateToken, (req, res) => {
  // req.user contiene los datos del usuario
});
```

#### 3. Middleware `authorizeRoles(...roles)`

```javascript
const authorizeRoles = (...roles) => {
  return (req, res, next) => {
    if (!req.user) {
      return res.status(401).json({
        success: false,
        error: 'Usuario no autenticado'
      });
    }

    if (!roles.includes(req.user.rol)) {
      return res.status(403).json({
        success: false,
        error: 'No tienes permisos para acceder a este recurso'
      });
    }

    next();
  };
};
```

**Propósito:** Verificar que el usuario tiene el rol necesario

**Parámetros:**
- `...roles`: Array de roles permitidos ('Estudiante', 'Docente', 'Administrador')

**Proceso:**
1. Verifica que `req.user` existe (usuario autenticado)
2. Verifica que el rol del usuario está en la lista de roles permitidos
3. Llama a `next()` si tiene permiso

**Respuestas de error:**
- `401`: Usuario no autenticado
- `403`: Usuario sin permisos suficientes

**Uso:**
```javascript
router.delete('/api/users/:id', 
  authenticateToken, 
  authorizeRoles('Administrador'), 
  deleteUser
);
```

---

## 🛣️ Rutas de Autenticación

### Archivo: `routes/auth.js`

#### POST `/api/auth/register`

**Propósito:** Registrar un nuevo usuario

**Body:**
```json
{
  "nombre": "Juan",
  "apellido": "Pérez",
  "email": "juan@example.com",
  "password": "contraseña123",
  "rol": "Estudiante" // Opcional, default: Estudiante
}
```

**Validaciones:**
- Todos los campos requeridos
- Email formato válido
- Email único (no existe en BD)
- Password mínimo 6 caracteres
- Rol solo puede ser 'Estudiante' o 'Docente' (auto-registro)

**Respuesta exitosa (201):**
```json
{
  "success": true,
  "message": "Usuario registrado exitosamente",
  "data": {
    "user": {
      "id": 2,
      "nombre": "Juan",
      "apellido": "Pérez",
      "email": "juan@example.com",
      "rol": "Estudiante"
    },
    "token": "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9..."
  }
}
```

**Errores posibles:**
- `400`: Campos faltantes o inválidos
- `409`: Email ya registrado
- `500`: Error del servidor

#### POST `/api/auth/login`

**Propósito:** Iniciar sesión

**Body:**
```json
{
  "email": "admin@sistema.com",
  "password": "admin123"
}
```

**Validaciones:**
- Email y password requeridos
- Usuario existe en BD
- Usuario está activo
- Password coincide con el hash

**Respuesta exitosa (200):**
```json
{
  "success": true,
  "message": "Inicio de sesión exitoso",
  "data": {
    "user": {
      "id": 1,
      "nombre": "Admin",
      "apellido": "Sistema",
      "email": "admin@sistema.com",
      "rol": "Administrador"
    },
    "token": "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9..."
  }
}
```

**Errores posibles:**
- `400`: Campos faltantes
- `401`: Usuario no encontrado o contraseña incorrecta
- `403`: Usuario inactivo
- `500`: Error del servidor

#### GET `/api/auth/me`

**Propósito:** Obtener información del usuario actual

**Headers requeridos:**
```
Authorization: Bearer <token>
```

**Respuesta exitosa (200):**
```json
{
  "success": true,
  "data": {
    "id": 1,
    "nombre": "Admin",
    "apellido": "Sistema",
    "email": "admin@sistema.com",
    "rol": "Administrador",
    "activo": true,
    "created_at": "2024-01-15T10:30:00.000Z"
  }
}
```

**Errores posibles:**
- `401`: Token no proporcionado
- `403`: Token inválido o expirado
- `404`: Usuario no encontrado
- `500`: Error del servidor

#### POST `/api/auth/logout`

**Propósito:** Cerrar sesión (actualmente solo responde OK, no invalida el token)

**Headers requeridos:**
```
Authorization: Bearer <token>
```

**Respuesta exitosa (200):**
```json
{
  "success": true,
  "message": "Sesión cerrada exitosamente"
}
```

**Mejora futura:** Agregar el token a una lista negra en la tabla `sesiones`

---

## 👥 Rutas de Administración de Usuarios

### GET `/api/auth/users`

**Propósito:** Listar todos los usuarios (solo admin)

**Permisos:** Solo Administrador

**Headers requeridos:**
```
Authorization: Bearer <token>
```

**Respuesta exitosa (200):**
```json
{
  "success": true,
  "data": [
    {
      "id": 1,
      "nombre": "Admin",
      "apellido": "Sistema",
      "email": "admin@sistema.com",
      "rol": "Administrador",
      "activo": true,
      "created_at": "2024-01-15T10:30:00.000Z"
    },
    {
      "id": 2,
      "nombre": "Juan",
      "apellido": "Pérez",
      "email": "juan@example.com",
      "rol": "Estudiante",
      "activo": true,
      "created_at": "2024-01-16T14:20:00.000Z"
    }
  ]
}
```

**Errores posibles:**
- `401`: Token no proporcionado
- `403`: Usuario sin permisos de administrador
- `500`: Error del servidor

### PUT `/api/auth/users/:id`

**Propósito:** Actualizar un usuario existente (solo admin)

**Permisos:** Solo Administrador

**Headers requeridos:**
```
Authorization: Bearer <token>
```

**Body (todos los campos opcionales):**
```json
{
  "nombre": "Juan Carlos",
  "apellido": "Pérez García",
  "email": "juancarlos@example.com",
  "password": "nuevaContraseña123",
  "rol": "Docente",
  "activo": false
}
```

**Validaciones:**
- Usuario existe
- Email único (si se modifica)
- Password mínimo 6 caracteres (si se proporciona)

**Respuesta exitosa (200):**
```json
{
  "success": true,
  "message": "Usuario actualizado exitosamente"
}
```

**Errores posibles:**
- `400`: No hay campos para actualizar
- `401`: Token no proporcionado
- `403`: Usuario sin permisos
- `404`: Usuario no encontrado
- `409`: Email ya en uso por otro usuario
- `500`: Error del servidor

### DELETE `/api/auth/users/:id`

**Propósito:** Eliminar un usuario (solo admin)

**Permisos:** Solo Administrador

**Headers requeridos:**
```
Authorization: Bearer <token>
```

**Validaciones:**
- Usuario existe
- No puede eliminarse a sí mismo

**Respuesta exitosa (200):**
```json
{
  "success": true,
  "message": "Usuario eliminado exitosamente"
}
```

**Errores posibles:**
- `400`: Intento de auto-eliminación
- `401`: Token no proporcionado
- `403`: Usuario sin permisos
- `404`: Usuario no encontrado
- `500`: Error del servidor

---

## 💻 Frontend - Sistema de Autenticación

### Archivo: `services/auth.js`

**Propósito:** Servicio centralizado para manejo de autenticación en el cliente

#### Funciones principales:

##### `login(email, password)`
```javascript
const login = async (email, password) => {
  const response = await apiService.post('/auth/login', { email, password });
  
  if (response.data.success) {
    localStorage.setItem('token', response.data.data.token);
    localStorage.setItem('user', JSON.stringify(response.data.data.user));
  }
  
  return response.data;
};
```

**Almacena en localStorage:**
- `token`: Token JWT
- `user`: Objeto con datos del usuario

##### `register(userData)`
```javascript
const register = async (userData) => {
  const response = await apiService.post('/auth/register', userData);
  
  if (response.data.success) {
    localStorage.setItem('token', response.data.data.token);
    localStorage.setItem('user', JSON.stringify(response.data.data.user));
  }
  
  return response.data;
};
```

##### `logout()`
```javascript
const logout = () => {
  localStorage.removeItem('token');
  localStorage.removeItem('user');
};
```

##### `getCurrentUser()`
```javascript
const getCurrentUser = () => {
  const userStr = localStorage.getItem('user');
  return userStr ? JSON.parse(userStr) : null;
};
```

##### `getToken()`
```javascript
const getToken = () => {
  return localStorage.getItem('token');
};
```

##### `isAuthenticated()`
```javascript
const isAuthenticated = () => {
  return !!getToken();
};
```

##### `hasRole(role)`
```javascript
const hasRole = (role) => {
  const user = getCurrentUser();
  return user && user.rol === role;
};
```

##### `hasAnyRole(roles)`
```javascript
const hasAnyRole = (roles) => {
  const user = getCurrentUser();
  return user && roles.includes(user.rol);
};
```

---

### Archivo: `services/api.js` - Interceptores

#### Request Interceptor

```javascript
apiInstance.interceptors.request.use(
  (config) => {
    const token = localStorage.getItem('token');
    if (token) {
      config.headers.Authorization = `Bearer ${token}`;
    }
    return config;
  },
  (error) => {
    return Promise.reject(error);
  }
);
```

**Propósito:** Agregar automáticamente el token JWT a todas las peticiones

**Proceso:**
1. Lee el token de localStorage
2. Si existe, agrega el header `Authorization: Bearer <token>`
3. Retorna la configuración modificada

#### Response Interceptor

```javascript
apiInstance.interceptors.response.use(
  (response) => response,
  (error) => {
    if (error.response && (error.response.status === 401 || error.response.status === 403)) {
      localStorage.removeItem('token');
      localStorage.removeItem('user');
      window.location.href = '/login';
    }
    return Promise.reject(error);
  }
);
```

**Propósito:** Manejar errores de autenticación automáticamente

**Proceso:**
1. Si la respuesta es exitosa, la retorna sin cambios
2. Si hay error 401 (No autorizado) o 403 (Prohibido):
   - Limpia localStorage (token y user)
   - Redirige a `/login`
3. Rechaza la promesa con el error

---

## 🎨 Componentes React

### Componente: `Login.js`

**Ubicación:** `frontend/src/components/Login.js`

**Props:**
- `onLoginSuccess`: Función callback al iniciar sesión exitosamente

**Estado interno:**
```javascript
const [activeTab, setActiveTab] = useState('login'); // 'login' o 'register'
const [formData, setFormData] = useState({
  email: '',
  password: '',
  nombre: '',
  apellido: '',
  confirmPassword: '',
  rol: 'Estudiante'
});
const [showPassword, setShowPassword] = useState(false);
const [error, setError] = useState('');
const [loading, setLoading] = useState(false);
```

**Funciones principales:**

##### `handleSubmit(e)`
- Previene submit default
- Valida campos según tab activo
- Llama a `authService.login()` o `authService.register()`
- Ejecuta `onLoginSuccess(user)`

##### `handleGuestAccess()`
- Establece usuario como invitado (null)
- Ejecuta `onLoginSuccess(null)`

**Características UI:**
- Tabs entre Login y Registro
- Toggle de visibilidad de contraseña
- Validación de confirmación de contraseña
- Selector de rol (solo Estudiante/Docente en registro público)
- Botón de acceso como invitado
- Mensajes de error
- Loading state

---

### Componente: `UserManagement.js`

**Ubicación:** `frontend/src/components/UserManagement.js`

**Permisos requeridos:** Solo Administrador

**Estado interno:**
```javascript
const [users, setUsers] = useState([]);
const [loading, setLoading] = useState(false);
const [error, setError] = useState(null);
const [success, setSuccess] = useState(null);
const [searchTerm, setSearchTerm] = useState('');
const [filterRol, setFilterRol] = useState('');
const [showModal, setShowModal] = useState(false);
const [editingUser, setEditingUser] = useState(null);
const [formData, setFormData] = useState({
  nombre: '',
  apellido: '',
  email: '',
  password: '',
  rol: 'Estudiante',
  activo: true
});
```

**Funciones principales:**

##### `loadUsers()`
```javascript
const loadUsers = async () => {
  setLoading(true);
  try {
    const response = await apiService.get('/auth/users');
    setUsers(response.data || []);
  } catch (error) {
    setError('Error al cargar los usuarios');
  } finally {
    setLoading(false);
  }
};
```

##### `handleSubmit(e)`
- Crea o actualiza usuario según `editingUser`
- POST `/auth/register` (crear)
- PUT `/auth/users/:id` (actualizar)

##### `handleDelete(userId)`
- Confirmación con `window.confirm()`
- DELETE `/auth/users/:id`

##### `handleToggleStatus(userId, currentStatus)`
- PUT `/auth/users/:id` con `{ activo: !currentStatus }`

**Características UI:**
- Tabla con lista de usuarios
- Búsqueda en tiempo real (nombre, apellido, email)
- Filtro por rol
- Botones de acción (Editar, Eliminar)
- Badge de rol con colores
- Toggle de estado activo/inactivo
- Modal para crear/editar
- Avatar con iniciales y color según rol

---

### Componente: `TabNavigation.js`

**Ubicación:** `frontend/src/components/TabNavigation.js`

**Props:**
- `activeTab`: ID del tab activo
- `onTabChange`: Función callback al cambiar de tab
- `permissions`: Objeto con permisos del usuario

**Configuración de tabs:**
```javascript
const allTabs = [
  {
    id: 'horarios',
    label: 'Horarios',
    icon: Calendar,
    description: 'Consultar horarios por carrera',
    requiresAuth: false // Todos pueden ver
  },
  {
    id: 'reservas',
    label: 'Reservas',
    icon: Building,
    description: 'Gestionar reservas de aulas',
    requiresAuth: true,
    requiresPermission: 'canManageReservas' // Estudiante, Docente, Admin
  },
  {
    id: 'upload',
    label: 'Subir Horarios',
    icon: Upload,
    description: 'Cargar nuevos horarios',
    requiresAuth: true,
    requiresPermission: 'canUploadHorarios' // Docente, Admin
  },
  {
    id: 'reportes',
    label: 'Usuarios',
    icon: Users,
    description: 'Administrar usuarios del sistema',
    requiresAuth: true,
    requiresPermission: 'isAdmin' // Solo Admin
  }
];
```

**Lógica de filtrado:**
```javascript
const tabs = allTabs.filter(tab => {
  if (!tab.requiresAuth) return true;
  if (!permissions) return false;
  if (tab.requiresPermission) {
    return permissions[tab.requiresPermission] === true;
  }
  return true;
});
```

---

### Componente: `Header.js`

**Modificaciones para autenticación:**

**Props agregadas:**
- `user`: Objeto con datos del usuario actual
- `onLogout`: Función callback para cerrar sesión

**Características:**
- Avatar con iniciales del usuario
- Color según rol:
  - Rojo: Administrador
  - Azul: Docente
  - Verde: Estudiante
- Dropdown con:
  - Nombre completo
  - Rol
  - Email
  - Botón de logout

---

### Componente: `App.js`

**Estado agregado para autenticación:**
```javascript
const [user, setUser] = useState(null);
const [isAuthenticated, setIsAuthenticated] = useState(false);
```

**Funciones agregadas:**

##### `handleLoginSuccess(userData)`
```javascript
const handleLoginSuccess = (userData) => {
  setUser(userData);
  setIsAuthenticated(true);
};
```

##### `handleLogout()`
```javascript
const handleLogout = () => {
  authService.logout();
  setUser(null);
  setIsAuthenticated(false);
  setActiveTab('horarios');
};
```

**Permisos calculados:**
```javascript
const canUploadHorarios = user && (user.rol === 'Administrador' || user.rol === 'Docente');
const canManageReservas = user && (user.rol === 'Administrador' || user.rol === 'Docente');
const isAdmin = user && user.rol === 'Administrador';
```

**Renderizado condicional:**
```javascript
if (!isAuthenticated) {
  return <Login onLoginSuccess={handleLoginSuccess} />;
}

return (
  <div className="app">
    <Header 
      user={user}
      onLogout={handleLogout}
      // ... otras props
    />
    <TabNavigation 
      activeTab={activeTab}
      onTabChange={setActiveTab}
      permissions={{ canUploadHorarios, canManageReservas, isAdmin }}
    />
    {/* Contenido */}
  </div>
);
```

---

## 🔒 Flujo de Autenticación Completo

### 1. Registro de Usuario

```
Usuario → Formulario Registro
  ↓
authService.register(userData)
  ↓
POST /api/auth/register
  ↓
Backend valida datos
  ↓
bcrypt.hash(password)
  ↓
INSERT INTO usuarios
  ↓
generateToken(newUser)
  ↓
← Response { user, token }
  ↓
localStorage.setItem('token', token)
localStorage.setItem('user', user)
  ↓
onLoginSuccess(user)
  ↓
App actualiza estado
  ↓
Usuario autenticado ✓
```

### 2. Inicio de Sesión

```
Usuario → Formulario Login
  ↓
authService.login(email, password)
  ↓
POST /api/auth/login
  ↓
SELECT * FROM usuarios WHERE email = ?
  ↓
bcrypt.compare(password, hashedPassword)
  ↓
generateToken(user)
  ↓
← Response { user, token }
  ↓
localStorage.setItem('token', token)
localStorage.setItem('user', user)
  ↓
onLoginSuccess(user)
  ↓
App actualiza estado
  ↓
Usuario autenticado ✓
```

### 3. Petición Autenticada

```
Usuario → Acción en UI
  ↓
apiService.get('/endpoint')
  ↓
[Request Interceptor]
  token = localStorage.getItem('token')
  headers['Authorization'] = `Bearer ${token}`
  ↓
→ Request con token
  ↓
Backend → authenticateToken middleware
  ↓
jwt.verify(token, JWT_SECRET)
  ↓
req.user = decodedToken
  ↓
→ Continúa a route handler
  ↓
← Response con datos
  ↓
[Response Interceptor]
  Si 401/403 → logout automático
  ↓
← Data al componente
```

### 4. Verificación de Permisos

```
Backend → authorizeRoles('Administrador')
  ↓
Verifica req.user existe
  ↓
Verifica req.user.rol === 'Administrador'
  ↓
SI → next() (continúa)
NO → 403 Forbidden
```

### 5. Cierre de Sesión

```
Usuario → Click Logout
  ↓
handleLogout()
  ↓
authService.logout()
  ↓
localStorage.removeItem('token')
localStorage.removeItem('user')
  ↓
setUser(null)
setIsAuthenticated(false)
  ↓
← Muestra Login screen
```

---

## 🛡️ Seguridad Implementada

### Backend

#### 1. Encriptación de Contraseñas
```javascript
const salt = await bcrypt.genSalt(10);
const hashedPassword = await bcrypt.hash(password, salt);
```
- **Algoritmo:** bcrypt
- **Salt rounds:** 10
- **Resultado:** Hash irreversible de 60 caracteres

#### 2. JWT Tokens
```javascript
jwt.sign(payload, JWT_SECRET, { expiresIn: '24h' })
```
- **Algoritmo:** HS256 (HMAC SHA-256)
- **Duración:** 24 horas
- **Secret:** Variable de entorno o default

#### 3. Validaciones de Input

**Email:**
```javascript
const emailRegex = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
if (!emailRegex.test(email)) {
  throw new Error('Email inválido');
}
```

**Password:**
```javascript
if (password.length < 6) {
  throw new Error('Mínimo 6 caracteres');
}
```

**Rol:**
```javascript
const rolFinal = (rol === 'Docente') ? 'Docente' : 'Estudiante';
// Admin solo puede ser asignado por otro admin
```

#### 4. Protección contra SQL Injection
```javascript
// Uso de parameterized queries
await db.query('SELECT * FROM usuarios WHERE email = ?', [email]);
// NO usar string concatenation
```

#### 5. CORS Configurado
```javascript
app.use(cors({
  origin: 'http://localhost:3000',
  credentials: true
}));
```

### Frontend

#### 1. LocalStorage para Tokens
- No usar cookies sensibles sin httpOnly
- LocalStorage accesible solo desde el dominio
- Tokens se limpian al cerrar sesión

#### 2. Interceptores Axios
- Token se envía en headers (no en URL)
- Logout automático en errores 401/403
- Previene uso de tokens expirados

#### 3. Validación en Cliente
- Confirmar contraseña antes de enviar
- Formato de email verificado
- Longitud mínima de password

#### 4. Rutas Protegidas
- Renderizado condicional según autenticación
- Tabs ocultos sin permisos
- Redireccionamiento a login si no autenticado

---

## 🧪 Testing del Sistema

### Pruebas Manuales

#### 1. Registro de Usuario
```bash
# Test con Postman/cURL
curl -X POST http://localhost:3001/api/auth/register \
  -H "Content-Type: application/json" \
  -d '{
    "nombre": "Test",
    "apellido": "User",
    "email": "test@example.com",
    "password": "test123",
    "rol": "Estudiante"
  }'
```

**Verificar:**
- ✅ Usuario creado en BD
- ✅ Password encriptado
- ✅ Token JWT válido retornado
- ❌ Error si email duplicado

#### 2. Login
```bash
curl -X POST http://localhost:3001/api/auth/login \
  -H "Content-Type: application/json" \
  -d '{
    "email": "admin@sistema.com",
    "password": "admin123"
  }'
```

**Verificar:**
- ✅ Token retornado
- ✅ Datos de usuario correctos
- ❌ Error si contraseña incorrecta
- ❌ Error si usuario inactivo

#### 3. Acceso a Ruta Protegida
```bash
curl -X GET http://localhost:3001/api/auth/me \
  -H "Authorization: Bearer <token>"
```

**Verificar:**
- ✅ Datos de usuario retornados con token válido
- ❌ Error 401 sin token
- ❌ Error 403 con token expirado

#### 4. Gestión de Usuarios (Admin)
```bash
# Listar usuarios
curl -X GET http://localhost:3001/api/auth/users \
  -H "Authorization: Bearer <admin_token>"

# Actualizar usuario
curl -X PUT http://localhost:3001/api/auth/users/2 \
  -H "Authorization: Bearer <admin_token>" \
  -H "Content-Type: application/json" \
  -d '{
    "rol": "Docente",
    "activo": true
  }'

# Eliminar usuario
curl -X DELETE http://localhost:3001/api/auth/users/2 \
  -H "Authorization: Bearer <admin_token>"
```

**Verificar:**
- ✅ Solo admin puede acceder
- ❌ Error 403 con usuario no admin
- ✅ Cambios reflejados en BD
- ❌ Admin no puede eliminarse a sí mismo

---

## 📊 Diagrama de Arquitectura

```
┌─────────────────────────────────────────────────────────────┐
│                         Frontend (React)                     │
├─────────────────────────────────────────────────────────────┤
│                                                              │
│  ┌──────────┐  ┌──────────────┐  ┌──────────────────────┐  │
│  │  Login   │  │ UserManagement│  │   TabNavigation      │  │
│  │Component │  │  Component    │  │   (Role-based)       │  │
│  └────┬─────┘  └──────┬───────┘  └─────────┬────────────┘  │
│       │               │                     │                │
│  ┌────▼───────────────▼────────────────────▼────────────┐  │
│  │           authService + apiService                    │  │
│  │  (Token management + Axios interceptors)              │  │
│  └────┬──────────────────────────────────────────────────┘  │
│       │ Authorization: Bearer <token>                        │
└───────┼──────────────────────────────────────────────────────┘
        │
        │ HTTP/JSON
        ▼
┌───────────────────────────────────────────────────────────┐
│                    Backend (Express.js)                    │
├───────────────────────────────────────────────────────────┤
│                                                            │
│  ┌─────────────────────────────────────────────────────┐ │
│  │               Middleware Stack                       │ │
│  │  authenticateToken → authorizeRoles → routeHandler  │ │
│  └──────────────────┬──────────────────────────────────┘ │
│                     │                                     │
│  ┌──────────────────▼───────────────────────────────┐   │
│  │              Routes                               │   │
│  │  /api/auth/register                               │   │
│  │  /api/auth/login                                  │   │
│  │  /api/auth/me                                     │   │
│  │  /api/auth/users (CRUD)                          │   │
│  └──────────────────┬───────────────────────────────┘   │
│                     │                                     │
│  ┌──────────────────▼───────────────────────────────┐   │
│  │           Database Connection                     │   │
│  │  (MySQL Connection Pool)                          │   │
│  └──────────────────┬───────────────────────────────┘   │
└────────────────────┼─────────────────────────────────────┘
                     │
                     ▼
          ┌──────────────────────┐
          │   MySQL Database     │
          ├──────────────────────┤
          │  - usuarios          │
          │  - sesiones          │
          │  - horarios          │
          │  - materias          │
          │  - ... etc           │
          └──────────────────────┘
```

---

## 🚀 Despliegue y Variables de Entorno

### Backend - `.env`

```env
# Base de datos
DB_HOST=localhost
DB_USER=root
DB_PASSWORD=
DB_NAME=sistema_aulero
DB_PORT=3306

# JWT
JWT_SECRET=tu_clave_secreta_super_segura_aqui

# Puerto del servidor
PORT=3001

# CORS
FRONTEND_URL=http://localhost:3000

# Entorno
NODE_ENV=development
```

### Frontend - `.env`

```env
REACT_APP_API_URL=http://localhost:3001/api
```

### Configuración de Producción

**Backend:**
1. Usar un JWT_SECRET fuerte y único
2. Configurar HTTPS
3. Ajustar CORS al dominio de producción
4. Configurar conexión segura a BD
5. Implementar rate limiting
6. Agregar logging completo

**Frontend:**
1. Build de producción: `npm run build`
2. Configurar REACT_APP_API_URL al backend real
3. Implementar HTTPS
4. Configurar headers de seguridad
5. Optimizar assets

---

## 📝 Notas Adicionales

### Mejoras Futuras

1. **Refresh Tokens:** Implementar tokens de actualización para sesiones más largas
2. **2FA:** Autenticación de dos factores
3. **OAuth:** Login con Google/Microsoft
4. **Rate Limiting:** Prevenir ataques de fuerza bruta
5. **Auditoría:** Log de todas las acciones de admin
6. **Sesiones múltiples:** Manejo de múltiples dispositivos
7. **Recuperación de contraseña:** Email con token temporal
8. **Cambio de contraseña:** Opción en perfil de usuario

### Consideraciones de Seguridad

1. **HTTPS obligatorio en producción**
2. **Rotar JWT_SECRET periódicamente**
3. **Monitorear intentos de login fallidos**
4. **Implementar CAPTCHA en formularios públicos**
5. **Validar y sanitizar TODOS los inputs**
6. **Mantener dependencias actualizadas**
7. **No exponer información sensible en errores**

---

**Documentación actualizada:** 2024
**Autor:** Sistema de Gestión de Horarios UNSL
**Versión:** 1.0.0
