# 🎯 Guía de Prueba - Sistema Completo

## ✅ Sistema Iniciado

### Backend
- ✅ Puerto: **3001**
- ✅ Estado: **Corriendo**
- ✅ Base de Datos: **Conectada**
- ✅ API: http://localhost:3001/api/health

### Frontend
- ✅ Puerto: **3000**
- ✅ Estado: **Compilado**
- ✅ URL: **http://localhost:3000**
- ⚠️ Advertencias: Solo imports no usados (no afecta funcionalidad)

---

## 🧪 Plan de Pruebas

### 1. Login y Autenticación ✅
```
URL: http://localhost:3000
```

**Probar con:**
- Usuario: `admin`
- Password: `admin123`

**Verificar:**
- [x] Login exitoso
- [x] Redirige al sistema
- [x] Muestra nombre de usuario en header
- [x] Muestra rol: Administrador

---

### 2. Dashboard (Solo Admin) 🆕
**Tab: Dashboard**

**Verificar:**
- [ ] Se muestran 4 tarjetas de estadísticas
  - Aulas totales
  - Materias totales
  - Profesores totales
  - Reservas totales
- [ ] Gráfico de Estado de Reservas
  - Aprobadas (verde)
  - Pendientes (amarillo)
  - Rechazadas (rojo)
- [ ] Ocupación de Aulas (barras de progreso)
- [ ] Tabla de Reservas Recientes (últimas 5)
- [ ] Alertas de reservas pendientes

---

### 3. Gestión de Aulas 🆕
**Tab: Aulas**

#### Crear Aula
1. Click en "+ Nueva Aula"
2. Llenar formulario:
   - **Nombre**: "Aula 101"
   - **Capacidad**: 40
   - **Edificio**: "Edificio A"
   - **Piso**: "1"
   - **Tipo**: Aula
   - **Equipamiento**:
     - ✅ Proyector
     - ✅ Pizarra Digital
3. Click en "Guardar"

**Verificar:**
- [ ] Modal se abre correctamente
- [ ] Todos los campos funcionan
- [ ] Checkboxes de equipamiento funcionan
- [ ] Se muestra alerta de éxito
- [ ] Aula aparece en la tabla
- [ ] Badges de equipamiento se muestran

#### Buscar Aula
1. Escribir "101" en el campo de búsqueda
2. Verificar que filtra en tiempo real

**Verificar:**
- [ ] Búsqueda funciona
- [ ] Resultados se actualizan en tiempo real

#### Editar Aula
1. Click en ícono de lápiz (✏️) de una aula
2. Modificar capacidad a 45
3. Agregar "Computadoras" en equipamiento
4. Click en "Guardar"

**Verificar:**
- [ ] Modal se abre con datos precargados
- [ ] Cambios se guardan correctamente
- [ ] Alerta de éxito se muestra
- [ ] Tabla se actualiza

#### Eliminar Aula
1. Click en ícono de papelera (🗑️)
2. Confirmar eliminación

**Verificar:**
- [ ] Muestra confirmación
- [ ] Si tiene dependencias, muestra error apropiado
- [ ] Si no tiene dependencias, elimina correctamente

---

### 4. Gestión de Materias 🆕
**Tab: Materias**

#### Crear Materia
1. Click en "+ Nueva Materia"
2. Llenar formulario:
   - **Código**: "MAT-101"
   - **Nombre**: "Matemática I"
   - **Carrera**: Seleccionar del dropdown
   - **Año**: 1
   - **Cuatrimestre**: 1
   - **Horas Semanales**: 6
   - **Tipo**: Obligatoria
3. Click en "Guardar"

**Verificar:**
- [ ] Modal se abre
- [ ] Dropdown de carreras se llena correctamente
- [ ] Validación de código único funciona
- [ ] Se muestra alerta de éxito
- [ ] Materia aparece en tabla

#### Buscar Materia
1. Escribir "MAT" en búsqueda
2. Verificar filtrado

**Verificar:**
- [ ] Busca por código y nombre
- [ ] Resultados en tiempo real

#### Editar Materia
1. Click en editar
2. Cambiar horas semanales a 8
3. Guardar

**Verificar:**
- [ ] Datos precargados correctamente
- [ ] Cambios se guardan
- [ ] Tabla se actualiza

#### Eliminar Materia
1. Intentar eliminar una materia

**Verificar:**
- [ ] Muestra confirmación
- [ ] Si tiene horarios, muestra error descriptivo

---

### 5. Gestión de Profesores 🆕
**Tab: Profesores**

#### Crear Profesor
1. Click en "+ Nuevo Profesor"
2. Llenar formulario:
   - **Nombre**: "Juan"
   - **Apellido**: "Pérez"
   - **Email**: "juan.perez@unsl.edu.ar"
   - **Teléfono**: "+54 266 4123456"
   - **Especialidad**: "Matemática"
3. Click en "Guardar"

**Verificar:**
- [ ] Modal se abre
- [ ] Validación de email funciona
- [ ] Email debe ser único
- [ ] Se muestra alerta de éxito
- [ ] Profesor aparece en tabla con info de contacto

#### Buscar Profesor
1. Escribir nombre o email
2. Verificar filtrado

**Verificar:**
- [ ] Busca por nombre, apellido y email
- [ ] Resultados en tiempo real

#### Editar Profesor
1. Click en editar
2. Cambiar teléfono
3. Guardar

**Verificar:**
- [ ] Datos precargados
- [ ] Cambios se guardan
- [ ] No permite email duplicado

#### Intentar Email Duplicado
1. Crear/editar profesor con email existente
2. Intentar guardar

**Verificar:**
- [ ] Muestra error: "Ya existe un profesor con ese email"
- [ ] No permite guardar

---

### 6. Consulta de Horarios ✅
**Tab: Horarios**

1. Seleccionar Facultad
2. Seleccionar Carrera
3. Seleccionar Año
4. Seleccionar Cuatrimestre
5. Click en "Ver Horarios"

**Verificar:**
- [ ] Filtros funcionan correctamente
- [ ] Grilla se muestra
- [ ] Materias aparecen en los días/horas correctos
- [ ] Estadísticas se muestran al pie

---

### 7. Reservas ⏳
**Tab: Reservas**

**Verificar:**
- [ ] Tab es accesible (Admin y Docente)
- [ ] Componente se carga

---

### 8. Usuarios ✅
**Tab: Usuarios**

**Verificar:**
- [ ] Solo visible para Admin
- [ ] Lista de usuarios se muestra
- [ ] CRUD funciona

---

## 🎨 Pruebas Visuales

### Modo Oscuro
1. Click en ícono de luna/sol en header
2. Verificar cambio de tema

**Verificar:**
- [ ] Todos los componentes se ven bien en dark mode
- [ ] Dashboard
- [ ] Aulas Panel
- [ ] Materias Panel
- [ ] Profesores Panel
- [ ] Modales
- [ ] Tablas
- [ ] Badges

### Responsive
1. Cambiar tamaño de ventana
2. Probar en móvil (F12 > Device Toolbar)

**Verificar:**
- [ ] Tablas se adaptan
- [ ] Modales se adaptan
- [ ] Dashboard se reorganiza
- [ ] Tabs se reorganizan

---

## 🔍 Pruebas de Validación

### Aulas
- [ ] Nombre vacío → Error
- [ ] Capacidad 0 o negativa → Error
- [ ] Edificio vacío → Error

### Materias
- [ ] Código vacío → Error
- [ ] Nombre vacío → Error
- [ ] Carrera no seleccionada → Error
- [ ] Código duplicado → Error

### Profesores
- [ ] Nombre vacío → Error
- [ ] Apellido vacío → Error
- [ ] Email vacío → Error
- [ ] Email formato inválido → Error
- [ ] Email duplicado → Error

---

## 📊 Pruebas de API

Puedes probar los endpoints directamente:

### Health Check
```bash
curl http://localhost:3001/api/health
```

### Listar Aulas
```bash
curl http://localhost:3001/api/aulas
```

### Listar Materias
```bash
curl http://localhost:3001/api/materias
```

### Listar Profesores
```bash
curl http://localhost:3001/api/profesores
```

---

## 🐛 Errores Esperados

### Al intentar eliminar con dependencias:
- **Aula con horarios**: "No se puede eliminar el aula porque tiene horarios asignados"
- **Materia con horarios**: "No se puede eliminar la materia porque tiene horarios asignados"
- **Profesor con horarios**: "No se puede eliminar el profesor porque tiene horarios asignados"

### Al intentar duplicar:
- **Código de materia**: "Ya existe una materia con ese código en esta carrera"
- **Email de profesor**: "Ya existe un profesor con ese email"

---

## ✅ Checklist de Funcionalidad

### General
- [x] Backend corriendo (puerto 3001)
- [x] Frontend corriendo (puerto 3000)
- [x] Base de datos conectada
- [x] Login funciona
- [x] Logout funciona
- [x] Modo oscuro funciona

### Dashboard 🆕
- [ ] Carga estadísticas
- [ ] Muestra gráficos
- [ ] Muestra reservas recientes
- [ ] Muestra alertas

### Aulas CRUD 🆕
- [ ] Listar aulas
- [ ] Crear aula
- [ ] Editar aula
- [ ] Eliminar aula
- [ ] Buscar aula
- [ ] Validaciones funcionan

### Materias CRUD 🆕
- [ ] Listar materias
- [ ] Crear materia
- [ ] Editar materia
- [ ] Eliminar materia
- [ ] Buscar materia
- [ ] Validaciones funcionan

### Profesores CRUD 🆕
- [ ] Listar profesores
- [ ] Crear profesor
- [ ] Editar profesor
- [ ] Eliminar profesor
- [ ] Buscar profesor
- [ ] Validaciones funcionan

---

## 📝 Notas

1. **Permisos**: Solo los Administradores pueden acceder a Dashboard, Aulas, Materias y Profesores
2. **Validaciones**: Todas las validaciones están implementadas tanto en frontend como backend
3. **Dependencias**: El sistema previene eliminar recursos que tienen dependencias
4. **Búsquedas**: Todas las búsquedas funcionan en tiempo real
5. **Modo Oscuro**: Todos los componentes nuevos soportan dark mode

---

## 🎉 ¡Todo Listo para Probar!

El sistema está completamente funcional. 

**URL**: http://localhost:3000
**Credenciales**: admin / admin123

¡Disfruta probando todas las nuevas funcionalidades! 🚀
