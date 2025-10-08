# 🎓 Credenciales de Docente - Sistema Aulero

## 🔑 Credenciales

```
URL: http://localhost:3000

Email: juan.perez@docente.com
Password: docente123
Nombre: Juan Pérez
Rol: Docente
```

---

## ✅ Permisos del Rol Docente

### **Puede Acceder:**

1. **📅 Horarios** (Tab Horarios)
   - ✅ Consultar horarios por carrera, año y cuatrimestre
   - ✅ Ver grilla semanal completa
   - ✅ Ver estadísticas de materias

2. **🏛️ Reservas** (Tab Reservas)
   - ✅ Ver sus propias reservas
   - ✅ Crear nuevas reservas de aulas
   - ✅ Cancelar sus reservas
   - ✅ Ver estado (Pendiente, Aprobada, Rechazada)

3. **📤 Subir Horarios** (Tab Subir Horarios)
   - ✅ Cargar horarios específicos
   - ✅ Seleccionar carrera, año y cuatrimestre
   - ✅ Agregar horarios de materias

### **NO Puede Acceder:**

1. ❌ **Dashboard** - Solo para Administradores
2. ❌ **Aulas** - Solo para Administradores
3. ❌ **Materias** - Solo para Administradores
4. ❌ **Profesores** - Solo para Administradores
5. ❌ **Usuarios** - Solo para Administradores

---

## 🎯 ¿Qué puede hacer un Docente?

### 1. Consultar Horarios
```
1. Ir a tab "Horarios"
2. Seleccionar Facultad
3. Seleccionar Carrera
4. Seleccionar Año
5. Seleccionar Cuatrimestre
6. Click "Ver Horarios"
```

### 2. Reservar un Aula
```
1. Ir a tab "Reservas"
2. Click "Nueva Reserva"
3. Seleccionar Aula
4. Seleccionar Fecha y Hora
5. Indicar Motivo
6. Click "Reservar"
7. Esperar aprobación del Administrador
```

### 3. Subir un Horario
```
1. Ir a tab "Horarios"
2. Seleccionar Carrera, Año y Cuatrimestre
3. Ir a tab "Subir Horarios"
4. Click "Cargar Horario Específico"
5. Completar formulario:
   - Materia
   - Profesor
   - Aula
   - Día de la semana
   - Hora inicio y fin
   - Tipo (Teoría/Práctica/Laboratorio/Taller)
6. Click "Guardar"
```

---

## 📊 Diferencias entre Roles

| Funcionalidad | Invitado | Estudiante | **Docente** | Administrador |
|--------------|----------|------------|-------------|---------------|
| Ver Horarios | ✅ | ✅ | ✅ | ✅ |
| Reservar Aulas | ❌ | ❌ | **✅** | ✅ |
| Aprobar Reservas | ❌ | ❌ | ❌ | ✅ |
| Subir Horarios | ❌ | ❌ | **✅** | ✅ |
| Dashboard | ❌ | ❌ | ❌ | ✅ |
| Gestionar Aulas | ❌ | ❌ | ❌ | ✅ |
| Gestionar Materias | ❌ | ❌ | ❌ | ✅ |
| Gestionar Profesores | ❌ | ❌ | ❌ | ✅ |
| Gestionar Usuarios | ❌ | ❌ | ❌ | ✅ |

---

## 🎨 Interfaz para Docente

### Tabs Visibles:
```
┌─────────────────────────────────────────────┐
│  Horarios  │  Reservas  │  Subir Horarios  │
└─────────────────────────────────────────────┘
```

### Tabs NO Visibles:
```
❌ Dashboard
❌ Aulas
❌ Materias
❌ Profesores
❌ Usuarios
```

---

## 💡 Casos de Uso Típicos

### Caso 1: Reservar Aula para Consulta
```
Necesito el Aula 301 el viernes 10/10 de 14:00 a 16:00

1. Tab "Reservas"
2. "Nueva Reserva"
3. Aula: 301
4. Fecha: 10/10/2025
5. Hora Inicio: 14:00
6. Hora Fin: 16:00
7. Motivo: "Consulta para alumnos de Matemática I"
8. "Reservar"
9. Esperar aprobación del admin
```

### Caso 2: Subir Horario de mi Materia
```
Dicto Matemática I el Lunes de 10:00 a 12:00 en Aula 101

1. Tab "Horarios"
2. Seleccionar carrera, año, cuatrimestre
3. Tab "Subir Horarios"
4. "Cargar Horario Específico"
5. Materia: Matemática I
6. Profesor: (yo mismo)
7. Aula: 101
8. Día: Lunes
9. Hora Inicio: 10:00
10. Hora Fin: 12:00
11. Tipo: Teoría
12. "Guardar"
```

### Caso 3: Ver Horarios de Otra Carrera
```
Quiero ver qué horarios tiene Ingeniería

1. Tab "Horarios"
2. Facultad: FICA
3. Carrera: Ingeniería en Computación
4. Año: 3
5. Cuatrimestre: 1
6. "Ver Horarios"
7. Ver la grilla completa
```

---

## ⚠️ Limitaciones del Rol Docente

1. **No puede aprobar reservas** - Solo el admin puede hacerlo
2. **No puede gestionar recursos** - No puede crear/editar aulas, materias, profesores
3. **No puede ver estadísticas** - No tiene acceso al Dashboard
4. **No puede administrar usuarios** - No puede crear/editar otros usuarios
5. **Solo ve sus propias reservas** - No puede ver reservas de otros docentes

---

## 🔄 Flujo de Trabajo Docente

```
Login
  ↓
Ver Horarios (consulta)
  ↓
¿Necesito reservar aula?
  ├→ SÍ → Tab Reservas → Nueva Reserva → Esperar aprobación
  └→ NO → Continuar
  ↓
¿Necesito subir horario?
  ├→ SÍ → Tab Subir Horarios → Cargar horario
  └→ NO → Finalizar
  ↓
Logout
```

---

## 📝 Notas Importantes

1. **Las reservas requieren aprobación** - Un administrador debe aprobar tu reserva antes de que sea efectiva
2. **Verifica disponibilidad** - El sistema te indicará si el aula ya está reservada
3. **Conflictos de horarios** - El sistema previene que subas horarios que generen conflictos
4. **Permisos limitados** - Es normal que no veas todas las tabs del sistema

---

## 🆘 Problemas Comunes

### "No veo el Dashboard"
✅ **Normal** - El Dashboard solo es visible para Administradores

### "No puedo crear aulas"
✅ **Normal** - Solo los Administradores pueden gestionar recursos

### "Mi reserva está Pendiente"
✅ **Normal** - Espera a que un Administrador la apruebe

### "No puedo eliminar un horario"
❌ **Contacta al Administrador** - Solo ellos pueden eliminar horarios

---

## 🎯 Para Probar el Sistema como Docente

1. ✅ **Login:** http://localhost:3000 con `docente / docente123`
2. ✅ **Explorar tabs disponibles:** Horarios, Reservas, Subir Horarios
3. ✅ **Intentar crear una reserva**
4. ✅ **Ver que NO aparecen:** Dashboard, Aulas, Materias, Profesores, Usuarios
5. ✅ **Confirmar permisos limitados**

---

## 🔐 Otras Credenciales Disponibles

### Administrador (Acceso completo)
```
Email: admin@sistema.com
Password: admin123
```

### Estudiante (Solo consulta)
```
Email: maria.gonzalez@estudiante.com
Password: estudiante123
```

---

**¡Listo para usar el sistema como Docente!** 🎓

Para más información, consulta **GUIA_PRUEBAS.md** o **README.md**
