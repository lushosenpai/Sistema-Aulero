# 🔐 CREDENCIALES DEL SISTEMA - Todos los Usuarios

## 📧 Importante: El sistema usa EMAIL para login, no usuario

---

## 👥 Usuarios Disponibles

### 🔴 ADMINISTRADOR (Acceso Total)
```
Email:    admin@sistema.com
Password: admin123
Nombre:   Admin Sistema
Rol:      Administrador
```

**Permisos:**
- ✅ Dashboard (estadísticas)
- ✅ Gestionar Aulas
- ✅ Gestionar Materias
- ✅ Gestionar Profesores
- ✅ Gestionar Reservas (aprobar/rechazar)
- ✅ Subir Horarios
- ✅ Gestionar Usuarios
- ✅ Acceso total al sistema

---

### 🟢 DOCENTE (Permisos Intermedios)
```
Email:    juan.perez@docente.com
Password: docente123
Nombre:   Juan Pérez
Rol:      Docente
```

**Permisos:**
- ✅ Ver Horarios
- ✅ Crear Reservas (requiere aprobación)
- ✅ Subir Horarios
- ❌ No tiene acceso a Dashboard
- ❌ No puede gestionar Aulas/Materias/Profesores
- ❌ No puede administrar usuarios

---

### 🔵 ESTUDIANTE (Solo Lectura)
```
Email:    maria.gonzalez@estudiante.com
Password: estudiante123
Nombre:   María González
Rol:      Estudiante
```

**Permisos:**
- ✅ Ver Horarios
- ❌ No puede crear reservas
- ❌ No puede subir horarios
- ❌ Solo consulta

---

### ⚪ ESTUDIANTE 2 (Solo Lectura)
```
Email:    pedro.lopez@estudiante.com
Password: estudiante123
Nombre:   Pedro López
Rol:      Estudiante
```

**Permisos:**
- ✅ Ver Horarios
- ❌ No puede crear reservas
- ❌ No puede subir horarios
- ❌ Solo consulta

---

## 🚀 Cómo Hacer Login

1. **Abrir:** http://localhost:3000

2. **En la pantalla de login:**
   - Campo "Email": Ingresa el **email** (no usuario)
   - Campo "Password": Ingresa la contraseña
   - Click "Iniciar Sesión"

3. **Ejemplo para Docente:**
   ```
   Email: juan.perez@docente.com
   Password: docente123
   ```

---

## 📊 Comparación de Permisos

| Funcionalidad | Estudiante | Docente | Admin |
|--------------|-----------|---------|-------|
| Ver Horarios | ✅ | ✅ | ✅ |
| Dashboard | ❌ | ❌ | ✅ |
| Crear Reservas | ❌ | ✅ | ✅ |
| Aprobar Reservas | ❌ | ❌ | ✅ |
| Subir Horarios | ❌ | ✅ | ✅ |
| Gestionar Aulas | ❌ | ❌ | ✅ |
| Gestionar Materias | ❌ | ❌ | ✅ |
| Gestionar Profesores | ❌ | ❌ | ✅ |
| Gestionar Usuarios | ❌ | ❌ | ✅ |

---

## 💡 Tips

1. **Olvidé la contraseña:**
   - Usa las contraseñas por defecto arriba
   - O contacta al administrador del sistema

2. **No puedo hacer login:**
   - Verifica que uses **EMAIL**, no usuario
   - Verifica que el backend esté corriendo (puerto 3001)
   - Verifica que el frontend esté corriendo (puerto 3000)

3. **No veo todas las tabs:**
   - Es normal, cada rol tiene permisos diferentes
   - Los docentes NO ven Dashboard, Aulas, Materias, Profesores
   - Los estudiantes solo ven Horarios

4. **Quiero cambiar contraseña:**
   - Contacta al administrador
   - O modifica directamente en la base de datos (requiere hash bcrypt)

---

## 🔧 Para Desarrolladores

### Hashear una nueva contraseña:

```javascript
const bcrypt = require('bcrypt');
const password = 'mi_nueva_password';
bcrypt.hash(password, 10).then(hash => console.log(hash));
```

### Insertar nuevo usuario:

```sql
INSERT INTO usuarios (nombre, apellido, email, password, rol) 
VALUES ('Nombre', 'Apellido', 'email@ejemplo.com', '$2b$10$hash...', 'Docente');
```

---

## 🎯 Testing Rápido

### Test 1: Login Admin
```
Email: admin@sistema.com
Password: admin123
Resultado esperado: Acceso a todas las tabs
```

### Test 2: Login Docente
```
Email: juan.perez@docente.com
Password: docente123
Resultado esperado: Solo Horarios, Reservas, Subir Horarios
```

### Test 3: Login Estudiante
```
Email: maria.gonzalez@estudiante.com
Password: estudiante123
Resultado esperado: Solo Horarios (lectura)
```

---

## ⚠️ Seguridad

### En Producción:

1. **Cambiar TODAS las contraseñas por defecto**
2. **Eliminar usuarios de ejemplo**
3. **Usar contraseñas fuertes**
4. **Habilitar HTTPS**
5. **Implementar rate limiting**
6. **Agregar 2FA (autenticación de dos factores)**
7. **Revisar logs regularmente**

### Contraseñas Actuales (Desarrollo):

⚠️ **TODAS las contraseñas de ejemplo son:**
- Admin: `admin123`
- Docente: `docente123`
- Estudiantes: `estudiante123`

🔴 **¡CAMBIAR EN PRODUCCIÓN!**

---

## 📝 Notas

- Todos los passwords están hasheados con bcrypt (salt rounds: 10)
- Los tokens JWT expiran en 24 horas
- La sesión se guarda en localStorage del navegador
- Al cerrar sesión se elimina el token localmente

---

**¡Usa las credenciales correctas con EMAIL para hacer login!** 📧

Para más información, consulta:
- `CREDENCIALES_DOCENTE.md` - Detalles del rol Docente
- `README.md` - Documentación general
- `GUIA_PRUEBAS.md` - Plan de pruebas completo
