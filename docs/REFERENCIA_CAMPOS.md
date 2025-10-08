# 📋 Referencia de Campos - Formularios CRUD

## 🏢 Aulas

### Campos del Formulario

| Campo | Tipo | Requerido | Descripción | Ejemplo |
|-------|------|-----------|-------------|---------|
| **nombre** | texto | ✅ Sí | Nombre o código del aula | "Aula 101", "LAB-A" |
| **capacidad** | número | ✅ Sí | Cantidad máxima de personas | 30, 40, 50 |
| **edificio** | texto | ✅ Sí | Nombre del edificio | "Edificio A", "Pabellón 1" |
| **piso** | texto | ❌ No | Número de piso | "PB", "1", "2" |
| **tipo** | selección | ❌ No | Tipo de espacio | Aula, Laboratorio, Taller, Auditorio, Sala |
| **tiene_proyector** | checkbox | ❌ No | Si tiene proyector | true/false |
| **tiene_computadoras** | checkbox | ❌ No | Si tiene computadoras | true/false |
| **tiene_pizarra_digital** | checkbox | ❌ No | Si tiene pizarra digital | true/false |
| **activa** | boolean | ❌ No | Si está activa | true (default) |

### Validaciones
- ✅ Nombre no puede estar vacío
- ✅ Capacidad debe ser mayor a 0
- ✅ Edificio no puede estar vacío
- ✅ No puede eliminarse si tiene horarios o reservas asignados

### Ejemplo JSON (API)
```json
{
  "nombre": "Aula 101",
  "capacidad": 40,
  "edificio": "Edificio A",
  "piso": "1",
  "tipo": "aula",
  "tiene_proyector": true,
  "tiene_computadoras": false,
  "tiene_pizarra_digital": true,
  "activa": true
}
```

---

## 📚 Materias

### Campos del Formulario

| Campo | Tipo | Requerido | Descripción | Ejemplo |
|-------|------|-----------|-------------|---------|
| **codigo** | texto | ✅ Sí | Código único de la materia | "MAT-101", "FIS-201" |
| **nombre** | texto | ✅ Sí | Nombre completo de la materia | "Matemática I", "Física II" |
| **carrera_id** | selección | ✅ Sí | ID de la carrera | 1, 2, 3 (dropdown) |
| **anio** | selección | ✅ Sí | Año académico | 1, 2, 3, 4, 5 |
| **cuatrimestre** | selección | ✅ Sí | Cuatrimestre | 1, 2 |
| **horas_semanales** | número | ❌ No | Horas por semana | 4 (default), 6, 8 |
| **tipo** | selección | ❌ No | Tipo de materia | obligatoria, optativa, electiva |

### Validaciones
- ✅ Código debe ser único por carrera
- ✅ Nombre no puede estar vacío
- ✅ Carrera debe existir
- ✅ Año debe estar entre 1 y 5
- ✅ Cuatrimestre debe ser 1 o 2
- ✅ No puede eliminarse si tiene horarios asignados

### Ejemplo JSON (API)
```json
{
  "codigo": "MAT-101",
  "nombre": "Matemática I",
  "carrera_id": 1,
  "anio": 1,
  "cuatrimestre": 1,
  "horas_semanales": 6,
  "tipo": "obligatoria"
}
```

### Tipos de Materia
- **obligatoria**: Materia obligatoria del plan de estudios
- **optativa**: Materia optativa (el alumno puede elegir)
- **electiva**: Materia electiva (fuera del plan regular)

---

## 👨‍🏫 Profesores

### Campos del Formulario

| Campo | Tipo | Requerido | Descripción | Ejemplo |
|-------|------|-----------|-------------|---------|
| **nombre** | texto | ✅ Sí | Nombre del profesor | "Juan" |
| **apellido** | texto | ✅ Sí | Apellido del profesor | "Pérez" |
| **email** | email | ✅ Sí | Email institucional | "juan.perez@unsl.edu.ar" |
| **telefono** | texto | ❌ No | Teléfono de contacto | "+54 266 4XXXXXX" |
| **especialidad** | texto | ❌ No | Área de especialización | "Matemática", "Física" |

### Validaciones
- ✅ Nombre y apellido no pueden estar vacíos
- ✅ Email debe tener formato válido (xxx@xxx.xxx)
- ✅ Email debe ser único en el sistema
- ✅ No puede eliminarse si tiene horarios asignados

### Ejemplo JSON (API)
```json
{
  "nombre": "Juan",
  "apellido": "Pérez",
  "email": "juan.perez@unsl.edu.ar",
  "telefono": "+54 266 4123456",
  "especialidad": "Matemática Aplicada"
}
```

---

## 🎨 Componentes UI Comunes

### Botones de Acción

| Ícono | Acción | Color | Descripción |
|-------|--------|-------|-------------|
| ✏️ | Editar | Azul | Abre modal de edición |
| 🗑️ | Eliminar | Rojo | Muestra confirmación y elimina |
| ➕ | Agregar | Verde | Abre modal para crear nuevo |
| 🔍 | Buscar | Gris | Activa búsqueda |
| ❌ | Cancelar | Gris | Cierra modal |
| ✅ | Guardar | Verde | Guarda cambios |

### Badges de Estado

#### Aulas
- 🟢 **Activa**: Aula disponible para uso
- 🔴 **Inactiva**: Aula no disponible

#### Equipamiento
- 📽️ **Proyector**: Tiene proyector
- 💻 **Computadoras**: Tiene computadoras
- 🖥️ **Pizarra Digital**: Tiene pizarra digital

#### Materias
- 🔵 **Obligatoria**: Materia obligatoria
- 🟡 **Optativa**: Materia optativa
- 🟢 **Electiva**: Materia electiva

---

## 🔍 Búsquedas

### Aulas
```
Busca en:
- nombre (ej: "101", "lab")
- edificio (ej: "A", "Pabellón")
```

### Materias
```
Busca en:
- nombre (ej: "Matemática", "Física")
- codigo (ej: "MAT-101")
```

### Profesores
```
Busca en:
- nombre (ej: "Juan")
- apellido (ej: "Pérez")
- email (ej: "@unsl.edu.ar")
```

---

## ⚠️ Restricciones de Eliminación

### No se puede eliminar un Aula si:
- ❌ Tiene horarios asignados
- ❌ Tiene reservas activas o futuras

### No se puede eliminar una Materia si:
- ❌ Tiene horarios asignados

### No se puede eliminar un Profesor si:
- ❌ Tiene horarios asignados

**Solución**: Primero elimine los horarios/reservas asociados, luego podrá eliminar el recurso.

---

## 🗂️ Base de Datos - Campos Técnicos

### Tabla: aulas
```sql
CREATE TABLE aulas (
  id INT PRIMARY KEY AUTO_INCREMENT,
  nombre VARCHAR(100) NOT NULL,
  capacidad INT NOT NULL,
  edificio VARCHAR(100) NOT NULL,
  piso VARCHAR(10),
  tipo_aula VARCHAR(50) DEFAULT 'aula',
  equipamiento TEXT,  -- JSON
  activa BOOLEAN DEFAULT TRUE,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);
```

### Tabla: materias
```sql
CREATE TABLE materias (
  id INT PRIMARY KEY AUTO_INCREMENT,
  codigo VARCHAR(50) NOT NULL,
  nombre VARCHAR(200) NOT NULL,
  carrera_id INT NOT NULL,
  anio INT NOT NULL,
  cuatrimestre INT NOT NULL,
  horas_semanales INT DEFAULT 4,
  tipo VARCHAR(50) DEFAULT 'obligatoria',
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  FOREIGN KEY (carrera_id) REFERENCES carreras(id),
  UNIQUE KEY unique_codigo_carrera (codigo, carrera_id)
);
```

### Tabla: profesores
```sql
CREATE TABLE profesores (
  id INT PRIMARY KEY AUTO_INCREMENT,
  nombre VARCHAR(100) NOT NULL,
  apellido VARCHAR(100) NOT NULL,
  email VARCHAR(200) NOT NULL UNIQUE,
  telefono VARCHAR(20),
  departamento VARCHAR(200),  -- usado para especialidad
  titulo VARCHAR(100),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);
```

---

## 📝 Mapeo de Campos

### Frontend → Backend

#### Aulas
```javascript
Frontend               Backend
------------------------
nombre          →      nombre
capacidad       →      capacidad
edificio        →      edificio
piso            →      piso
tipo            →      tipo_aula
tiene_proyector →      equipamiento.proyector
tiene_computadoras →   equipamiento.computadoras
tiene_pizarra_digital → equipamiento.pizarra_digital
activa          →      activa
```

#### Profesores
```javascript
Frontend        Backend
------------------------
especialidad → departamento
```

---

## 🎯 Valores por Defecto

### Aulas
- **tipo**: "aula"
- **activa**: true
- **tiene_proyector**: false
- **tiene_computadoras**: false
- **tiene_pizarra_digital**: false

### Materias
- **horas_semanales**: 4
- **tipo**: "obligatoria"

### Profesores
- **telefono**: "" (vacío)
- **especialidad**: "" (vacío)

---

## 💡 Tips para Formularios

1. **Campos Requeridos**: Marcados con asterisco (*) rojo
2. **Validación en Tiempo Real**: Se valida mientras escribes
3. **Mensajes de Error**: Aparecen debajo del campo
4. **Confirmación**: Se pide confirmación antes de eliminar
5. **Auto-guardado**: No hay auto-guardado, debes hacer click en "Guardar"
6. **Escape**: Presiona ESC para cerrar modales
7. **Enter**: En campos de búsqueda, presiona Enter para buscar

---

## 🔐 Permisos

### Por Rol

| Acción | Invitado | Estudiante | Docente | Admin |
|--------|----------|------------|---------|-------|
| Ver Aulas | ❌ | ❌ | ❌ | ✅ |
| Crear Aulas | ❌ | ❌ | ❌ | ✅ |
| Editar Aulas | ❌ | ❌ | ❌ | ✅ |
| Eliminar Aulas | ❌ | ❌ | ❌ | ✅ |
| Ver Materias | ❌ | ❌ | ❌ | ✅ |
| Crear Materias | ❌ | ❌ | ❌ | ✅ |
| Editar Materias | ❌ | ❌ | ❌ | ✅ |
| Eliminar Materias | ❌ | ❌ | ❌ | ✅ |
| Ver Profesores | ❌ | ❌ | ❌ | ✅ |
| Crear Profesores | ❌ | ❌ | ❌ | ✅ |
| Editar Profesores | ❌ | ❌ | ❌ | ✅ |
| Eliminar Profesores | ❌ | ❌ | ❌ | ✅ |

**Nota**: Solo los Administradores tienen acceso a los paneles CRUD.
