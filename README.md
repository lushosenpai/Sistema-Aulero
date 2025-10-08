# 🎓 Sistema de Gestión de Horarios - UNSL

Sistema web completo para consulta y gestión de horarios universitarios con autenticación de usuarios, desarrollado con React + Tailwind CSS en el frontend y Node.js + Express + MySQL en el backend.

![Estado](https://img.shields.io---

## 📚 Documentación

### Documentación Principal
- **[QUICK_START_NEW.md](QUICK_START_NEW.md)** - Guía de inicio rápido con scripts automáticos
- **[README.md](README.md)** - Este archivo (documentación general)

### Documentación Técnica (📁 docs/)
- **[MANUAL_USUARIO_COMPLETO.md](docs/MANUAL_USUARIO_COMPLETO.md)** - Guía detallada para usuarios finales
- **[DOCUMENTACION_TECNICA_AUTH.md](docs/DOCUMENTACION_TECNICA_AUTH.md)** - Arquitectura y API completa
- **[IMPLEMENTACION_COMPLETADA.md](docs/IMPLEMENTACION_COMPLETADA.md)** - Resumen de implementación
- **[REFERENCIA_CAMPOS.md](docs/REFERENCIA_CAMPOS.md)** - Referencia de campos y API
- **[PERMISOS_POR_ROL.md](docs/PERMISOS_POR_ROL.md)** - Matriz de permisos por rol
- **[CREDENCIALES.md](docs/CREDENCIALES.md)** - Credenciales de acceso

### Guías de Funcionalidades (📁 docs/)
- **[INTEGRACION_DATI.md](docs/INTEGRACION_DATI.md)** - Integración con Sistema DATI
- **[GUIA_IMPLEMENTACION_RESERVAS.md](docs/GUIA_IMPLEMENTACION_RESERVAS.md)** - Sistema de reservas
- **[FILTRO_FACULTADES_CARRERAS.md](docs/FILTRO_FACULTADES_CARRERAS.md)** - Filtros jerárquicos
- **[SOLUCION_CARGA_MATERIAS.md](docs/SOLUCION_CARGA_MATERIAS.md)** - Carga de materias
- **[RESERVAS_MEJORADAS.md](docs/RESERVAS_MEJORADAS.md)** - Mejoras en reservas
- **[NUEVAS_FUNCIONALIDADES.md](docs/NUEVAS_FUNCIONALIDADES.md)** - Changelog de funcionalidades

### Solución de Problemas (📁 docs/)
- **[TROUBLESHOOTING_MODAL_HORARIOS.md](docs/TROUBLESHOOTING_MODAL_HORARIOS.md)** - Solución de errores comunes

### Base de Datos (📁 database/)
- **[PHPMYADMIN_GUIDE.md](database/PHPMYADMIN_GUIDE.md)** - Guía de phpMyAdmin
- **[schema.sql](database/schema.sql)** - Esquema completo de BD
- **[auth_system.sql](database/auth_system.sql)** - Sistema de autenticación

----Producción%20Ready-success)
![Versión](https://img.shields.io/badge/Versión-1.0.0-blue)
![Backend](https://img.shields.io/badge/Backend-Node.js%20%2B%20Express-green)
![Frontend](https://img.shields.io/badge/Frontend-React%2018-blue)
![DB](https://img.shields.io/badge/Database-MySQL-orange)
![Auth](https://img.shields.io/badge/Auth-JWT-red)

> **✨ Sistema listo para producción** - Sistema completo de gestión de horarios universitarios con autenticación, roles de usuario y reservas de aulas.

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
├── 📂 backend/                      # Servidor Node.js + Express
│   ├── config/
│   │   └── database.js              # Configuración de MySQL
│   ├── middleware/
│   │   └── auth.js                  # JWT authentication & authorization
│   ├── routes/                      # Rutas API
│   │   ├── auth.js                  # Login, registro, usuarios
│   │   ├── carreras.js              # Endpoints de carreras
│   │   ├── materias.js              # Endpoints de materias
│   │   ├── horarios.js              # Endpoints de horarios
│   │   ├── aulas.js                 # Endpoints de aulas
│   │   ├── profesores.js            # Endpoints de profesores
│   │   ├── reservas.js              # Endpoints de reservas
│   │   └── dati.js                  # Integración DATI
│   ├── server.js                    # Servidor principal
│   └── package.json
│
├── 📂 frontend/                     # React + Tailwind CSS
│   ├── public/
│   │   └── favicon.svg
│   ├── src/
│   │   ├── components/              # Componentes React
│   │   ├── services/                # Servicios API
│   │   └── App.js                   # App principal
│   ├── package.json
│   └── tailwind.config.js
│
├── 📂 database/                     # Scripts SQL
│   ├── schema.sql                   # Esquema completo
│   ├── auth_system.sql              # Tablas de auth
│   ├── PHPMYADMIN_GUIDE.md          # Guía phpMyAdmin
│   └── adaptar/                     # Scripts de adaptación
│
├── 📂 docs/                         # Documentación técnica
│   ├── MANUAL_USUARIO_COMPLETO.md
│   ├── DOCUMENTACION_TECNICA_AUTH.md
│   ├── IMPLEMENTACION_COMPLETADA.md
│   ├── REFERENCIA_CAMPOS.md
│   ├── PERMISOS_POR_ROL.md
│   ├── CREDENCIALES.md
│   ├── INTEGRACION_DATI.md
│   ├── GUIA_IMPLEMENTACION_RESERVAS.md
│   ├── FILTRO_FACULTADES_CARRERAS.md
│   ├── SOLUCION_CARGA_MATERIAS.md
│   ├── RESERVAS_MEJORADAS.md
│   ├── NUEVAS_FUNCIONALIDADES.md
│   └── TROUBLESHOOTING_MODAL_HORARIOS.md
│
├── 📂 implementacion/               # Guías de implementación
│   ├── GUIA_USO_PROMPT_IA.md
│   ├── INICIO_CON_IA.md
│   └── PROMPT_PARA_IA.md
│
├── 📄 README.md                     # Este archivo
├── 📄 QUICK_START_NEW.md            # Inicio rápido
├── 🚀 START.bat                     # Script inicio Windows
├── 🛑 STOP.bat                      # Script detener Windows
├── ⚙️ install.bat / install.sh      # Scripts instalación
└── 📦 package.json                  # Dependencias raíz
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

### Instalación Rápida (Recomendado)

#### Windows
```bash
# 1. Instalar dependencias
install.bat

# 2. Configurar base de datos (ver guía en database/PHPMYADMIN_GUIDE.md)

# 3. Iniciar sistema
START.bat

# El sistema se iniciará automáticamente en:
# - Backend: http://localhost:3001
# - Frontend: http://localhost:3000
```

#### Linux/Mac
```bash
# 1. Instalar dependencias
chmod +x install.sh
./install.sh

# 2. Configurar base de datos

# 3. Iniciar backend
cd backend && npm start

# 4. Iniciar frontend (nueva terminal)
cd frontend && npm start
```

### Configuración Detallada

Ver la guía completa en **[QUICK_START_NEW.md](QUICK_START_NEW.md)** para instrucciones paso a paso.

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

### Problemas Comunes

**Backend no inicia**
- Verificar que MySQL esté corriendo en XAMPP
- Verificar puerto 3001 disponible: `netstat -ano | findstr :3001`
- Verificar configuración en `backend/.env`

**Frontend no conecta**
- Verificar que backend esté corriendo en puerto 3001
- Abrir http://localhost:3001/api/health para verificar

**Error de autenticación**
- Verificar JWT_SECRET en `backend/.env`
- Hacer logout y login nuevamente
- Limpiar localStorage del navegador

**Base de datos no conecta**
- Verificar que MySQL esté corriendo
- Verificar credenciales en `backend/.env`
- Ver guía completa: `database/PHPMYADMIN_GUIDE.md`

### Documentación Adicional
- **Errores de horarios:** `docs/TROUBLESHOOTING_MODAL_HORARIOS.md`
- **Guía completa:** `docs/MANUAL_USUARIO_COMPLETO.md`

---

## 🔮 Roadmap - Mejoras Futuras

### Versión 1.1
- [ ] Recuperación de contraseña por email
- [ ] Cambio de contraseña desde perfil
- [ ] Notificaciones push para reservas
- [ ] Exportación de usuarios (Excel/PDF)

### Versión 1.2
- [ ] Historial de cambios en horarios
- [ ] Reportes y estadísticas de uso
- [ ] Dashboard para administradores mejorado
- [ ] Avatar personalizado con imagen

### Versión 2.0
- [ ] Integración con LDAP/Active Directory
- [ ] Autenticación de dos factores (2FA)
- [ ] OAuth (Google, Microsoft)
- [ ] App móvil (React Native)

---

## 📄 Licencia

Este proyecto es de uso interno para la Universidad Nacional de San Luis (UNSL).

---

## 👥 Contacto y Soporte

### Acceso al Sistema
- **Frontend:** http://localhost:3000
- **Backend API:** http://localhost:3001
- **phpMyAdmin:** http://localhost/phpmyadmin
- **Admin:** admin@sistema.com / admin123

### Puertos Utilizados
- Backend: `3001`
- Frontend: `3000`
- MySQL: `3306`
- Apache: `80`

---

## ⭐ Agradecimientos

Sistema desarrollado para facilitar la gestión de horarios universitarios en la UNSL.

---

**Versión:** 1.0.0  
**Estado:** ✅ Producción Ready  
**Última actualización:** Octubre 2025

---

**¡Gracias por usar el Sistema de Gestión de Horarios UNSL! 🎓🚀**