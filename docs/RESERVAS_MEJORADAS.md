# Sistema de Reservas Mejorado

## 🎯 Cambios Implementados

### 1. **Dos Modalidades de Reserva**

#### 📅 **Reserva por Cuatrimestre**
- **Uso**: Reservas semestrales para asignaturas
- **Campos requeridos**:
  - Cuatrimestre (1º, 2º o Anual)
  - Año (1º a 5º)
  - Carreras (selección múltiple)
  - Asignatura (opcional)
  - Hora de inicio y fin
  - Aula
  - Información del solicitante

#### ⏰ **Préstamo Eventual**
- **Uso**: Reservas puntuales con fechas específicas
- **Campos requeridos**:
  - Fecha de inicio
  - Fecha de fin
  - Hora de inicio y fin
  - Aula
  - Información del solicitante

---

## 🆕 Nuevas Funcionalidades

### ✅ **Selección Múltiple de Carreras**
- Permite seleccionar **una o más carreras** para la misma reserva
- Útil cuando una asignatura es compartida por varias carreras
- Interfaz con checkboxes para selección intuitiva
- Muestra la cantidad de carreras seleccionadas
- Agrupa por facultad (FICA, FCEJS, etc.)

### 📚 **Carga Dinámica de Asignaturas**
- Las asignaturas se cargan automáticamente según las carreras seleccionadas
- Filtra asignaturas por facultad (FICA o FCEJS)
- Campo opcional para especificar la asignatura

### 🎨 **Interfaz Mejorada**
- Selector visual de tipo de reserva (botones grandes con iconos)
- Formulario organizado por secciones:
  - 👤 Información del Solicitante
  - 📍 Selección de Aula
  - 📖 Información Académica (cuatrimestre) o ⏱️ Período del Préstamo (eventual)
  - 📝 Motivo y Descripción
- Validaciones en tiempo real
- Mensajes de error claros

---

## 📋 Estructura del Formulario

### **Para Reserva por Cuatrimestre:**
```
┌─────────────────────────────────────┐
│ Tipo: POR CUATRIMESTRE             │
├─────────────────────────────────────┤
│ 👤 Información del Solicitante     │
│   • Nombre completo                 │
│   • Email                           │
│   • Teléfono                        │
├─────────────────────────────────────┤
│ 📍 Selección de Aula               │
│   • Aula (con capacidad)            │
├─────────────────────────────────────┤
│ 📖 Información Académica           │
│   • Cuatrimestre (1º/2º/Anual)     │
│   • Año (1º a 5º)                  │
│   • Carreras (☑ múltiple)          │
│   • Asignatura (opcional)          │
│   • Hora inicio - Hora fin         │
├─────────────────────────────────────┤
│ 📝 Motivo y Descripción            │
│   • Motivo de la reserva           │
│   • Descripción adicional          │
└─────────────────────────────────────┘
```

### **Para Préstamo Eventual:**
```
┌─────────────────────────────────────┐
│ Tipo: PRÉSTAMO EVENTUAL            │
├─────────────────────────────────────┤
│ 👤 Información del Solicitante     │
│   • Nombre completo                 │
│   • Email                           │
│   • Teléfono                        │
├─────────────────────────────────────┤
│ 📍 Selección de Aula               │
│   • Aula (con capacidad)            │
├─────────────────────────────────────┤
│ ⏱️ Período del Préstamo            │
│   • Fecha de Inicio                 │
│   • Fecha de Fin                    │
│   • Hora de Inicio                  │
│   • Hora de Fin                     │
├─────────────────────────────────────┤
│ 📝 Motivo y Descripción            │
│   • Motivo de la reserva           │
│   • Descripción adicional          │
└─────────────────────────────────────┘
```

---

## 🔧 Cambios Técnicos

### **Frontend (`ReservasManager.js`)**

#### Nuevos estados:
```javascript
const [tipoReserva, setTipoReserva] = useState('cuatrimestre');
const [carreras, setCarreras] = useState([]);
const [materias, setMaterias] = useState([]);
```

#### Nuevos campos en formData:
```javascript
{
  tipo_reserva: 'cuatrimestre' | 'eventual',
  
  // Cuatrimestre
  cuatrimestre: '1' | '2' | 'anual',
  anio: '1' | '2' | '3' | '4' | '5',
  asignatura_id: number,
  carreras_ids: string[],  // Array de IDs
  
  // Eventual
  fecha_inicio: date,
  fecha_fin: date,
  hora_inicio: time,
  hora_fin: time
}
```

#### Nuevas funciones:
- `loadMaterias(carreraId)` - Carga asignaturas por carrera
- `handleCarreraChange(carreraId)` - Maneja selección múltiple
- `resetForm()` - Limpia formulario completamente

#### Validaciones:
- ✅ Fecha inicio no puede ser posterior a fecha fin
- ✅ Al menos una carrera seleccionada (modo cuatrimestre)
- ✅ Campos obligatorios según tipo de reserva
- ✅ Fechas futuras para préstamos eventuales

---

## 🎯 Casos de Uso

### Ejemplo 1: Clase de Programación I
```
Tipo: Reserva por Cuatrimestre
Cuatrimestre: 1º
Año: 2º
Carreras: 
  ☑ Ingeniería en Computación
  ☑ Licenciatura en Ciencias de la Computación
Asignatura: Programación I
Aula: A-101
Horario: Lunes 08:00 - 10:00
```

### Ejemplo 2: Reunión de Estudiantes
```
Tipo: Préstamo Eventual
Fecha Inicio: 15/10/2025
Fecha Fin: 15/10/2025
Horario: 14:00 - 18:00
Aula: Aula Magna
Motivo: Reunión de Centro de Estudiantes
```

### Ejemplo 3: Taller Extracurricular
```
Tipo: Préstamo Eventual
Fecha Inicio: 20/10/2025
Fecha Fin: 22/10/2025
Horario: 09:00 - 17:00
Aula: Laboratorio 3
Motivo: Taller de Robótica
```

---

## 📊 Base de Datos (Campos Requeridos)

La tabla `reservas` debe tener los siguientes campos:

```sql
CREATE TABLE reservas (
  id INT PRIMARY KEY AUTO_INCREMENT,
  tipo_reserva ENUM('cuatrimestre', 'eventual') NOT NULL DEFAULT 'cuatrimestre',
  
  -- Información básica
  aula_id INT NOT NULL,
  solicitante_nombre VARCHAR(255) NOT NULL,
  solicitante_email VARCHAR(255) NOT NULL,
  solicitante_telefono VARCHAR(50),
  motivo VARCHAR(255) NOT NULL,
  descripcion TEXT,
  
  -- Para préstamo eventual
  fecha_inicio DATE,
  fecha_fin DATE,
  hora_inicio TIME NOT NULL,
  hora_fin TIME NOT NULL,
  
  -- Para reserva por cuatrimestre
  cuatrimestre VARCHAR(20),
  anio VARCHAR(10),
  asignatura_id INT,
  carreras_ids TEXT,  -- JSON array de IDs
  
  -- Estado
  estado ENUM('pendiente', 'aprobada', 'rechazada', 'cancelada') DEFAULT 'pendiente',
  observaciones TEXT,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  
  FOREIGN KEY (aula_id) REFERENCES aulas(id),
  FOREIGN KEY (asignatura_id) REFERENCES materias(id)
);
```

---

## ✨ Ventajas del Nuevo Sistema

1. **Flexibilidad**: Soporta tanto reservas puntuales como semestrales
2. **Precisión**: Campos específicos para cada tipo de reserva
3. **Eficiencia**: Selección múltiple de carreras evita duplicar reservas
4. **Usabilidad**: Interfaz intuitiva con validaciones claras
5. **Escalabilidad**: Fácil agregar nuevos tipos de reserva en el futuro

---

## 🚀 Próximos Pasos

### Backend (`backend/routes/reservas.js`)
- [ ] Actualizar endpoint POST `/api/reservas` para manejar nuevos campos
- [ ] Validar `tipo_reserva` y campos según tipo
- [ ] Guardar `carreras_ids` como JSON string
- [ ] Actualizar endpoint GET para filtrar por tipo de reserva

### Base de Datos
- [ ] Ejecutar migración para agregar nuevos campos
- [ ] Actualizar índices si es necesario
- [ ] Crear vistas para reportes por tipo de reserva

### Testing
- [ ] Probar creación de reserva por cuatrimestre
- [ ] Probar creación de préstamo eventual
- [ ] Verificar selección múltiple de carreras
- [ ] Validar restricciones de fechas

---

## 📝 Notas Importantes

- Los campos de fecha solo aparecen en **préstamo eventual**
- Los campos de cuatrimestre/año/carreras solo en **reserva por cuatrimestre**
- La selección múltiple de carreras es obligatoria para cuatrimestres
- Las asignaturas se cargan dinámicamente según facultad de la primera carrera seleccionada
- El campo `carreras_ids` se envía al backend como JSON string

---

**Fecha de implementación**: 8 de Octubre, 2025  
**Desarrollador**: Sistema Aulero UNSL  
**Versión**: 2.0
