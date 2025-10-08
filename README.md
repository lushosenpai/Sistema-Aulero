# 🎓 Sistema de Gestión de Horarios - UNSL

Sistema web completo para consulta y gestión de horarios universitarios con autenticación de usuarios, desarrollado con React + Tailwind CSS en el frontend y Node.js + Express + MySQL en el backend.

![Estado](https://img.shields.io/badge/Estado-Producción%20Ready-success)
![Versión](https://img.shields.io/badge/Versión-1.0.0-blue)
![Backend](https://img.shields.io/badge/Backend-Node.js%20%2B%20Express-green)
![Frontend](https://img.shields.io/badge/Frontend-React%2018-blue)
![DB](https://img.shields.io/badge/Database-MySQL-orange)
![Auth](https://img.shields.io/badge/Auth-JWT-red)

---

## 🚀 Características Principales

### 🔐 Sistema de Autenticación (NUEVO)
- ✅ **4 Roles de Usuario:** Invitado, Estudiante, Docente, Administrador
- ✅ **Login y Registro** con validación de emails
- ✅ **JWT Tokens** con expiración de 24 horas
- ✅ **Contraseñas Encriptadas** con bcrypt
- ✅ **Acceso de Invitado** sin registro
- ✅ **Panel de Administración** para gestión de usuarios
- ✅ **Permisos por Rol** para cada funcionalidad
- ✅ **Sesión Persistente** con localStorage

### 📋 Gestión de Horarios
- ✅ Consulta de horarios por carrera, año y cuatrimestre
- ✅ Vista de grilla semanal (Lunes a Sábado, 7:00 - 22:00)
- ✅ Información detallada: Materia, Aula, Profesor, Tipo
- ✅ **Sistema de materias anuales** (aparecen en ambos cuatrimestres)
- ✅ **Profesor opcional** (puede quedar vacío)
- ✅ Carga masiva de horarios (Docente/Admin)

### 🏢 Gestión de Reservas
- ✅ Sistema de reservas de aulas
- ✅ Visualización de disponibilidad
- ✅ Crear, modificar y cancelar reservas
- ✅ Control de permisos (Estudiante/Docente/Admin)

### 👥 Administración de Usuarios (Solo Admin)
- ✅ CRUD completo de usuarios
- ✅ Búsqueda y filtros avanzados
- ✅ Activación/Desactivación de usuarios
- ✅ Asignación de roles
- ✅ Validación de emails únicos

### 🎨 Interfaz de Usuario
- ✅ Diseño minimalista y responsive
- ✅ **Modo claro/oscuro** con persistencia
- ✅ **Avatar personalizado** con color según rol
- ✅ Menú de usuario con información de perfil
- ✅ Navegación dinámica según permisos
- ✅ Exportación a PDF, Excel y JSON
- ✅ Buscador avanzado
- ✅ Sistema de favoritos

---

## 📊 Roles y Permisos

| Funcionalidad             | Invitado | Estudiante | Docente | Administrador |
|---------------------------|----------|------------|---------|---------------|
| Consultar Horarios        | ✅       | ✅         | ✅      | ✅            |
| Gestionar Reservas        | ❌       | ✅         | ✅      | ✅            |
| Subir Horarios            | ❌       | ❌         | ✅      | ✅            |
| Administrar Usuarios      | ❌       | ❌         | ❌      | ✅            |

---

## 🔑 Credenciales de Acceso

### Usuario Administrador
```
Email: admin@sistema.com
Password: admin123
```

### Acceso de Invitado
- Click en **"Continuar como invitado"** en la pantalla de login
- Solo puede consultar horarios (vista de solo lectura)

---

## 📁 Estructura del Proyecto

```
sistema-aulero/
├── backend/
│   ├── config/
│   │   └── database.js              # Configuración de MySQL
│   ├── middleware/
│   │   └── auth.js                  # JWT authentication & authorization
│   ├── routes/
│   │   ├── auth.js                  # Login, registro, gestión de usuarios
│   │   ├── carreras.js              # Endpoints de carreras
│   │   ├── materias.js              # Endpoints de materias (con anuales)
│   │   ├── horarios.js              # Endpoints de horarios (profesor opcional)
│   │   ├── aulas.js                 # Endpoints de aulas
│   │   ├── profesores.js            # Endpoints de profesores
│   │   └── reservas.js              # Endpoints de reservas
│   ├── server.js                    # Servidor principal
│   ├── package.json
│   └── .env                         # Variables de entorno
│
├── frontend/
│   ├── public/
│   │   ├── index.html
│   │   └── favicon.svg
│   ├── src/
│   │   ├── components/
│   │   │   ├── Login.js             # Pantalla de login/registro
│   │   │   ├── UserManagement.js    # Panel de admin de usuarios
│   │   │   ├── Header.js            # Header con menú de usuario
│   │   │   ├── TabNavigation.js     # Navegación con permisos
│   │   │   ├── HorarioGrid.js       # Grilla de horarios
│   │   │   ├── HorarioUploader.js   # Carga de horarios
│   │   │   ├── ReservasManager.js   # Gestión de reservas
│   │   │   ├── SearchModal.js       # Buscador avanzado
│   │   │   ├── ExportModal.js       # Exportación de datos
│   │   │   └── FavoritesPanel.js    # Panel de favoritos
│   │   ├── services/
│   │   │   ├── auth.js              # Servicio de autenticación
│   │   │   └── api.js               # Cliente Axios con interceptores
│   │   ├── App.js                   # Componente principal
│   │   ├── index.js
│   │   └── index.css
│   ├── package.json
│   └── tailwind.config.js
│
├── database/
│   ├── schema.sql                   # Esquema completo de BD
│   ├── auth_system.sql              # Tablas de autenticación
│   ├── sample_data.sql              # Datos de ejemplo
│   ├── reservas_schema.sql          # Schema de reservas
│   └── adaptar/
│       └── CORREGIR_ABOGACIA_FINAL.sql  # Corrección de materias
│
├── MANUAL_USUARIO_COMPLETO.md       # Guía para usuarios finales
├── DOCUMENTACION_TECNICA_AUTH.md    # Documentación técnica completa
├── CHECKLIST_AUTH.md                # Lista de verificación
├── RESUMEN_EJECUTIVO.md             # Resumen del proyecto
├── QUICK_START.md                   # Inicio rápido
└── README.md                        # Este archivo
```

---

## 🛠️ Tecnologías Utilizadas

### Backend
- **Node.js** 16+
- **Express.js** - Framework web
- **MySQL** - Base de datos
- **JWT (jsonwebtoken)** - Autenticación
- **bcryptjs** - Encriptación de contraseñas
- **CORS** - Manejo de peticiones cross-origin
- **dotenv** - Variables de entorno

### Frontend
- **React 18** - Librería de UI
- **Tailwind CSS** - Framework de estilos
- **Axios** - Cliente HTTP con interceptores
- **Lucide React** - Iconos modernos
- **jsPDF** - Generación de PDFs
- **XLSX** - Exportación a Excel

### Base de Datos
- **MySQL/MariaDB** (XAMPP)
- **phpMyAdmin** - Gestión visual de BD

---

## 🚀 Instalación y Configuración

### Prerrequisitos
- Node.js 16 o superior
- XAMPP (o MySQL standalone)
- npm o yarn

### 1. Clonar el Repositorio
```bash
git clone <url-del-repo>
cd sistema-aulero
```

### 2. Configurar Base de Datos

1. Iniciar XAMPP (Apache + MySQL)
2. Abrir phpMyAdmin: http://localhost/phpmyadmin
3. Crear base de datos:
   ```sql
   CREATE DATABASE sistema_aulero CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
   ```
4. Ejecutar scripts en orden:
   ```bash
   database/schema.sql                    # Esquema principal
   database/sample_data.sql               # Datos de ejemplo
   database/auth_system.sql               # Sistema de autenticación
   database/adaptar/CORREGIR_ABOGACIA_FINAL.sql  # Correcciones
   ```

### 3. Configurar Backend

1. Navegar a la carpeta backend:
   ```bash
   cd backend
   ```

2. Instalar dependencias:
   ```bash
   npm install
   ```

3. Crear archivo `.env`:
   ```env
   DB_HOST=localhost
   DB_USER=root
   DB_PASSWORD=
   DB_NAME=sistema_aulero
   DB_PORT=3306
   JWT_SECRET=tu_clave_secreta_super_segura
   PORT=3001
   ```

4. Iniciar servidor:
   ```bash
   node server.js
   ```
   
   ✅ Debe mostrar:
   ```
   🚀 Servidor corriendo en puerto 3001
   ✅ Conectado a MySQL
   ```

### 4. Configurar Frontend

1. Navegar a la carpeta frontend:
   ```bash
   cd ../frontend
   ```

2. Instalar dependencias:
   ```bash
   npm install
   ```

3. Iniciar aplicación:
   ```bash
   npm start
   ```
   
   ✅ Se abrirá automáticamente en http://localhost:3000

---

## 📖 Uso del Sistema

### Inicio Rápido

1. **Acceder a la aplicación:** http://localhost:3000

2. **Elegir modo de acceso:**
   - **Login:** Email y contraseña (admin@sistema.com / admin123)
   - **Registrarse:** Crear cuenta como Estudiante o Docente
   - **Invitado:** Click en "Continuar como invitado"

3. **Consultar horarios:**
   - Seleccionar Facultad, Carrera, Año y Cuatrimestre
   - Click en "Consultar horarios"
   - Ver grilla semanal completa

4. **Funciones según rol:**
   - **Invitado:** Solo consulta de horarios
   - **Estudiante:** Consulta + Reservas
   - **Docente:** Consulta + Reservas + Subir Horarios
   - **Admin:** Todo + Gestión de Usuarios

---

## � Documentación Completa

| Documento | Descripción |
|-----------|-------------|
| [MANUAL_USUARIO_COMPLETO.md](MANUAL_USUARIO_COMPLETO.md) | Guía detallada para usuarios finales |
| [DOCUMENTACION_TECNICA_AUTH.md](DOCUMENTACION_TECNICA_AUTH.md) | Arquitectura y API completa |
| [CHECKLIST_AUTH.md](CHECKLIST_AUTH.md) | Lista de verificación de funcionalidades |
| [RESUMEN_EJECUTIVO.md](RESUMEN_EJECUTIVO.md) | Resumen del proyecto y logros |
| [QUICK_START.md](QUICK_START.md) | Inicio rápido del sistema |

---

## 🔒 Seguridad

- ✅ Contraseñas encriptadas con **bcrypt** (10 salt rounds)
- ✅ Autenticación mediante **JWT** con expiración de 24h
- ✅ Rutas protegidas por rol en backend
- ✅ Middleware de autenticación y autorización
- ✅ Validación de emails y contraseñas
- ✅ Logout automático en tokens expirados
- ✅ SQL injection protegido (parameterized queries)
- ✅ CORS configurado
- ✅ Headers de seguridad

---

## 🧪 Testing

### Pruebas Funcionales
```bash
# Registro de usuario
curl -X POST http://localhost:3001/api/auth/register \
  -H "Content-Type: application/json" \
  -d '{"nombre":"Test","apellido":"User","email":"test@test.com","password":"test123"}'

# Login
curl -X POST http://localhost:3001/api/auth/login \
  -H "Content-Type: application/json" \
  -d '{"email":"admin@sistema.com","password":"admin123"}'

# Obtener usuario actual (con token)
curl -X GET http://localhost:3001/api/auth/me \
  -H "Authorization: Bearer <tu_token>"
```

---

## 🐛 Solución de Problemas

### Backend no inicia
```bash
# Verificar que MySQL esté corriendo
# En XAMPP: Apache y MySQL deben estar en verde

# Verificar puerto 3001 disponible
netstat -ano | findstr :3001

# Si está ocupado, cambiar PORT en .env
```

### Frontend no conecta con backend
```bash
# Verificar que backend esté corriendo en 3001
# Verificar CORS en backend/server.js
# Verificar URL en frontend/src/services/api.js
```

### Error de autenticación
```bash
# Verificar que JWT_SECRET esté configurado en .env
# Verificar que el token no haya expirado (24h)
# Hacer logout y login nuevamente
```

### Base de datos no conecta
```bash
# Verificar credenciales en backend/.env
# Verificar que MySQL esté corriendo
# Ejecutar scripts SQL en orden correcto
```

---

## 🔮 Roadmap - Mejoras Futuras

### Versión 1.1 (Próxima)
- [ ] Recuperación de contraseña por email
- [ ] Cambio de contraseña desde perfil
- [ ] Notificaciones push para reservas
- [ ] Exportación de usuarios (Excel/PDF)

### Versión 1.2
- [ ] Historial de cambios en horarios
- [ ] Reportes y estadísticas de uso
- [ ] Dashboard para administradores
- [ ] Avatar personalizado con imagen

### Versión 2.0
- [ ] Integración con LDAP/Active Directory
- [ ] Autenticación de dos factores (2FA)
- [ ] OAuth (Google, Microsoft)
- [ ] App móvil (React Native)
- [ ] API pública con Swagger

---

## 🤝 Contribución

### Flujo de Trabajo
1. Fork el repositorio
2. Crear rama de feature (`git checkout -b feature/NuevaFuncionalidad`)
3. Commit cambios (`git commit -m 'Agregar nueva funcionalidad'`)
4. Push a la rama (`git push origin feature/NuevaFuncionalidad`)
5. Crear Pull Request

### Convenciones de Código
- **Backend:** Usar camelCase para variables y funciones
- **Frontend:** Componentes en PascalCase
- **SQL:** UPPER_CASE para palabras clave
- **Commits:** Mensajes descriptivos en español

---

## 📝 Changelog

### v1.0.0 (Actual)
- ✅ Sistema de autenticación completo con JWT
- ✅ 4 roles de usuario (Invitado, Estudiante, Docente, Admin)
- ✅ Panel de administración de usuarios
- ✅ Navegación dinámica según permisos
- ✅ Corrección de distribución de materias de Abogacía
- ✅ Sistema de materias anuales
- ✅ Profesor opcional en horarios
- ✅ Documentación completa del sistema

---

## 📄 Licencia

Este proyecto es de uso interno para la Universidad Nacional de San Luis (UNSL).

---

## 👥 Equipo de Desarrollo

- **Sistema de Autenticación:** Implementado
- **Frontend:** React + Tailwind CSS
- **Backend:** Node.js + Express
- **Base de Datos:** MySQL

---

## 📞 Contacto y Soporte

### Acceso al Sistema
- **URL:** http://localhost:3000
- **Admin:** admin@sistema.com / admin123
- **phpMyAdmin:** http://localhost/phpmyadmin

### Puertos Utilizados
- **Backend:** 3001
- **Frontend:** 3000
- **MySQL:** 3306
- **Apache:** 80

---

## ⭐ Características Destacadas

- 🔐 **Autenticación robusta** con JWT y bcrypt
- 👥 **4 roles de usuario** con permisos específicos
- 🎨 **Interfaz moderna** y responsive
- 📊 **Panel de administración** completo
- 🔄 **Materias anuales** funcionando correctamente
- 📝 **Profesor opcional** en carga de horarios
- 📚 **Documentación completa** y detallada
- 🚀 **Listo para producción**

---

## 🎯 Estado del Proyecto

**✅ COMPLETO Y FUNCIONAL - PRODUCCIÓN READY**

- Todas las funcionalidades implementadas
- Sistema de autenticación operativo
- Base de datos estructurada y poblada
- Documentación completa generada
- Sin errores conocidos
- Listo para uso en producción

---

**Versión:** 1.0.0
**Última actualización:** 2024
**Estado:** ✅ Producción Ready

---

**¡Gracias por usar el Sistema de Gestión de Horarios UNSL! 🎓🚀**
│   ├── src/
│   │   ├── components/
│   │   │   ├── HorarioGrid.js   # Grilla de horarios
│   │   │   ├── SearchModal.js   # Modal de búsqueda
│   │   │   ├── ExportModal.js   # Modal de exportación
│   │   │   └── FavoritesPanel.js # Panel de favoritos
│   │   ├── services/
│   │   │   └── api.js           # Cliente API
│   │   ├── App.js               # Componente principal
│   │   ├── index.js
│   │   └── index.css            # Estilos Tailwind
│   ├── package.json
│   ├── tailwind.config.js
│   └── postcss.config.js
├── database/
│   ├── schema.sql               # Esquema de la base de datos
│   ├── sample_data.sql          # Datos de ejemplo
│   └── ejemplo_json.json        # JSON de ejemplo
└── README.md
```

## 🛠️ Instalación y Configuración

### Prerrequisitos
- Node.js (v16 o superior)
- MySQL / XAMPP con phpMyAdmin
- npm o yarn

### 1. Configurar Base de Datos

1. Iniciar XAMPP y MySQL
2. Abrir phpMyAdmin: http://localhost/phpmyadmin
3. Crear base de datos `sistema_aulero`
4. Importar schema:
```sql
-- En phpMyAdmin, importar archivo: database/schema.sql
```
5. Importar datos de ejemplo:
```sql
-- En phpMyAdmin, importar archivo: database/sample_data.sql
```

**Guía detallada**: Ver [PHPMYADMIN_GUIDE.md](PHPMYADMIN_GUIDE.md)

### 2. Configurar Backend

1. Navegar al directorio backend:
```bash
cd backend
```

2. Instalar dependencias:
```bash
npm install
```

3. Configurar variables de entorno (editar `.env`):
```env
NODE_ENV=development
PORT=3001
FRONTEND_URL=http://localhost:3000

# MySQL / XAMPP
DB_HOST=localhost
DB_PORT=3306
DB_NAME=sistema_aulero
DB_USER=root
DB_PASSWORD=
```

4. Iniciar servidor:
```bash
npm run dev
```

El backend estará disponible en `http://localhost:3001`

### 3. Configurar Frontend

1. Navegar al directorio frontend:
```bash
cd frontend
```

2. Instalar dependencias:
```bash
npm install
```

3. Iniciar aplicación:
```bash
npm start
```

El frontend estará disponible en `http://localhost:3000`

## 📡 API Endpoints

### Carreras
- `GET /api/carreras` - Obtener todas las carreras
- `GET /api/carreras/:id` - Obtener carrera por ID

### Materias
- `GET /api/materias` - Obtener materias (filtros: carrera_id, anio, cuatrimestre)
- `GET /api/materias/search` - Buscar materias por nombre/código

### Horarios
- `GET /api/horarios` - Obtener horarios con filtros
- `GET /api/horarios/grilla` - Grilla semanal formateada

### Profesores
- `GET /api/profesores` - Obtener profesores
- `GET /api/profesores/search` - Buscar profesores

### Aulas
- `GET /api/aulas` - Obtener aulas

### Health Check
- `GET /api/health` - Estado del servidor

## 💾 Ejemplo de Respuesta API

### GET /api/horarios/grilla?carrera_id=1&anio=1&cuatrimestre=1

```json
{
  "success": true,
  "data": {
    "Lunes": {
      "08:00": {
        "materia": "Análisis Matemático I",
        "codigo": "AM1",
        "aula": "A101",
        "profesor": "María López",
        "tipo": "Teórica",
        "hora_fin": "10:00"
      },
      "10:00": null
    },
    "Martes": {
      "08:00": null
    }
  }
}
```

## 🎨 Tecnologías Utilizadas

### Frontend
- **React 18** - Framework de UI
- **Tailwind CSS** - Framework de estilos
- **Lucide React** - Iconos
- **Axios** - Cliente HTTP
- **jsPDF** - Generación de PDFs
- **xlsx** - Exportación Excel

### Backend
- **Node.js** - Runtime JavaScript
- **Express** - Framework web
- **MySQL** - Base de datos
- **mysql2** - Driver MySQL
- **cors** - CORS middleware
- **helmet** - Seguridad
- **dotenv** - Variables de entorno

## 🚀 Funcionalidades Implementadas

✅ **Selectores de filtro**: Carrera, Año, Cuatrimestre  
✅ **Grilla semanal**: Vista de tabla Lunes a Sábado  
✅ **Información completa**: Materia, Aula, Profesor, Tipo  
✅ **Buscador avanzado**: Por materia y profesor  
✅ **Exportación múltiple**: PDF, Excel, JSON  
✅ **Materias favoritas**: Sistema de bookmarks local  
✅ **Modo oscuro/claro**: Toggle de tema  
✅ **Diseño responsive**: Adaptable a móviles  
✅ **Indicadores visuales**: Colores por tipo de clase  

## 📱 Uso de la Aplicación

1. **Seleccionar filtros**: Elegir carrera, año y cuatrimestre
2. **Ver horarios**: Click en "Ver Horarios" para cargar la grilla
3. **Buscar**: Usar el botón de búsqueda para encontrar materias/profesores
4. **Exportar**: Descargar horarios en PDF, Excel o JSON
5. **Favoritos**: Marcar materias favoritas para acceso rápido
6. **Tema**: Cambiar entre modo claro y oscuro

## 🔧 Scripts Disponibles

### Backend
```bash
npm start      # Iniciar servidor producción
npm run dev    # Iniciar servidor desarrollo (nodemon)
```

### Frontend
```bash
npm start      # Iniciar desarrollo
npm run build  # Build para producción
npm test       # Ejecutar tests
```

## 🗄️ Esquema de Base de Datos

### Tablas Principales
- **carreras**: Información de carreras universitarias
- **profesores**: Datos de docentes
- **aulas**: Espacios físicos y equipamiento
- **materias**: Asignaturas por carrera y año
- **horarios**: Programación de clases

### Relaciones
- `materias.carrera_id` → `carreras.id`
- `horarios.materia_id` → `materias.id`
- `horarios.profesor_id` → `profesores.id`
- `horarios.aula_id` → `aulas.id`

## 🎯 Próximas Mejoras

- [ ] Autenticación de usuarios
- [ ] Panel de administración
- [ ] Notificaciones de cambios
- [ ] Integración con calendario
- [ ] App móvil nativa
- [ ] Sistema de comentarios
- [ ] Estadísticas de uso

## 📄 Licencia

MIT License - Libre para uso educativo y comercial.

## 👨‍💻 Desarrollado por

Sistema de Aulero Universitario - Versión 1.0  
Desarrollado con ❤️ usando React, Node.js y PostgreSQL