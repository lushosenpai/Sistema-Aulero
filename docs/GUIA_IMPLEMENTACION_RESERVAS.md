# 🚀 Guía de Implementación - Sistema de Reservas Mejorado

## 📋 Pasos para Implementar

### 1️⃣ **Actualizar Base de Datos**

Ejecutar el siguiente archivo SQL en PHPMyAdmin o MySQL:

```bash
database/UPDATE_RESERVAS_SCHEMA.sql
```

Este script:
- ✅ Agrega columna `tipo_reserva` (cuatrimestre/eventual)
- ✅ Agrega campos para préstamo eventual (`fecha_inicio`, `fecha_fin`)
- ✅ Agrega campos para cuatrimestre (`cuatrimestre`, `anio`, `asignatura_id`, `carreras_ids`)
- ✅ Crea índices para mejorar rendimiento
- ✅ Incluye datos de prueba (opcional)

### 2️⃣ **Verificar Archivos Actualizados**

Los siguientes archivos ya fueron modificados:

#### **Frontend:**
- ✅ `frontend/src/components/ReservasManager.js` - Formulario completo con dos modalidades

#### **Backend:**
- ✅ `backend/routes/reservas.js` - Endpoints actualizados
  - GET `/api/reservas` - Lista con filtro por tipo
  - GET `/api/reservas/:id` - Detalle individual
  - POST `/api/reservas` - Crear con validaciones por tipo

### 3️⃣ **Probar el Sistema**

#### **Test 1: Reserva por Cuatrimestre**

1. Ir a la pestaña "Reservas"
2. Click en "Nueva Reserva"
3. Seleccionar "Por Cuatrimestre"
4. Llenar:
   - Solicitante: Tu nombre
   - Email: tu@email.com
   - Aula: Seleccionar cualquiera
   - Cuatrimestre: Primer Cuatrimestre
   - Año: 2º Año
   - Carreras: Marcar 2 o 3 carreras (☑)
   - Horario: 08:00 - 10:00
   - Motivo: "Clase de prueba"
5. Click "Crear Reserva"

**Resultado esperado:** 
- ✅ Reserva creada exitosamente
- ✅ Aparece en la lista con toda la información

#### **Test 2: Préstamo Eventual**

1. Ir a la pestaña "Reservas"
2. Click en "Nueva Reserva"
3. Seleccionar "Préstamo Eventual"
4. Llenar:
   - Solicitante: Tu nombre
   - Email: tu@email.com
   - Aula: Seleccionar cualquiera
   - Fecha Inicio: Hoy
   - Fecha Fin: Mañana
   - Horario: 14:00 - 18:00
   - Motivo: "Reunión de prueba"
5. Click "Crear Reserva"

**Resultado esperado:**
- ✅ Reserva creada exitosamente
- ✅ Muestra el rango de fechas correctamente

---

## 🔍 Verificación de la Base de Datos

### Verificar estructura:
```sql
DESCRIBE reservas;
```

Deberías ver las columnas:
- `tipo_reserva` - ENUM('cuatrimestre', 'eventual')
- `fecha_inicio` - DATE
- `fecha_fin` - DATE
- `cuatrimestre` - VARCHAR(20)
- `anio` - VARCHAR(10)
- `asignatura_id` - INT
- `carreras_ids` - TEXT

### Ver reservas:
```sql
SELECT 
  id,
  tipo_reserva,
  motivo,
  CASE 
    WHEN tipo_reserva = 'cuatrimestre' THEN CONCAT('Cuatrimestre ', cuatrimestre, ' - Año ', anio)
    WHEN tipo_reserva = 'eventual' THEN CONCAT(fecha_inicio, ' al ', fecha_fin)
  END as periodo,
  estado
FROM reservas
ORDER BY created_at DESC;
```

---

## 🐛 Troubleshooting

### ❌ Error: "Faltan campos requeridos"
**Causa:** El frontend no está enviando todos los campos necesarios.

**Solución:**
```javascript
// Verificar en consola del navegador (F12):
console.log(formData);

// Debe incluir:
// - tipo_reserva
// - aula_id
// - solicitante_nombre
// - solicitante_email
// - hora_inicio, hora_fin
// Y según tipo:
// - eventual: fecha_inicio, fecha_fin
// - cuatrimestre: cuatrimestre, anio, carreras_ids
```

### ❌ Error: "Column 'tipo_reserva' not found"
**Causa:** La base de datos no fue actualizada.

**Solución:**
1. Abrir PHPMyAdmin
2. Seleccionar la base de datos
3. Ejecutar `database/UPDATE_RESERVAS_SCHEMA.sql`
4. Verificar con `DESCRIBE reservas;`

### ❌ Error: "El aula ya está reservada"
**Causa:** Conflicto de horarios (esto es correcto).

**Solución:**
- Cambiar el aula, o
- Cambiar el horario, o
- Cambiar el período/fecha

### ❌ Las carreras no aparecen en el formulario
**Causa:** No hay carreras en la base de datos.

**Solución:**
```sql
-- Ver carreras existentes
SELECT * FROM carreras;

-- Si no hay, insertar algunas de prueba:
INSERT INTO carreras (nombre, facultad, duracion, tipo) VALUES
('Ingeniería en Computación', 'FICA', 5, 'Grado'),
('Licenciatura en Ciencias de la Computación', 'FICA', 5, 'Grado'),
('Profesorado en Ciencias de la Computación', 'FCEJS', 4, 'Grado');
```

---

## 📊 Campos de la Tabla Reservas

| Campo | Tipo | Uso | Requerido |
|-------|------|-----|-----------|
| `id` | INT | Identificador único | AUTO |
| `tipo_reserva` | ENUM | 'cuatrimestre' o 'eventual' | SÍ |
| `aula_id` | INT | ID del aula | SÍ |
| `solicitante_nombre` | VARCHAR | Nombre del solicitante | SÍ |
| `solicitante_email` | VARCHAR | Email del solicitante | SÍ |
| `solicitante_telefono` | VARCHAR | Teléfono (opcional) | NO |
| `motivo` | VARCHAR | Motivo de la reserva | SÍ |
| `descripcion` | TEXT | Descripción adicional | NO |
| `fecha_inicio` | DATE | Fecha inicio (eventual) | SI eventual |
| `fecha_fin` | DATE | Fecha fin (eventual) | SI eventual |
| `cuatrimestre` | VARCHAR | 1, 2 o 'anual' | SI cuatrimestre |
| `anio` | VARCHAR | Año académico (1-5) | SI cuatrimestre |
| `asignatura_id` | INT | ID de la asignatura | NO |
| `carreras_ids` | TEXT | JSON de IDs de carreras | SI cuatrimestre |
| `hora_inicio` | TIME | Hora de inicio | SÍ |
| `hora_fin` | TIME | Hora de fin | SÍ |
| `estado` | ENUM | pendiente/aprobada/rechazada/cancelada | AUTO |
| `observaciones` | TEXT | Observaciones del admin | NO |
| `created_at` | TIMESTAMP | Fecha de creación | AUTO |
| `updated_at` | TIMESTAMP | Última modificación | AUTO |

---

## 🎯 Ejemplos de Uso

### Ejemplo 1: Programación compartida por 3 carreras
```
Tipo: Cuatrimestre
Cuatrimestre: 1º
Año: 2º
Carreras:
  ☑ Ingeniería en Computación
  ☑ Lic. en Ciencias de la Computación
  ☑ Profesorado en Computación
Asignatura: Programación II
Aula: A-101
Horario: Lunes y Miércoles 08:00 - 10:00
```

### Ejemplo 2: Taller de 3 días
```
Tipo: Préstamo Eventual
Fecha Inicio: 20/10/2025
Fecha Fin: 22/10/2025
Horario: 09:00 - 17:00
Aula: Laboratorio 3
Motivo: Taller de Robótica
```

---

## ✅ Checklist de Implementación

- [ ] Ejecutar `UPDATE_RESERVAS_SCHEMA.sql` en la base de datos
- [ ] Verificar que la tabla `reservas` tenga todas las columnas nuevas
- [ ] Reiniciar el backend: `npm run dev` (en carpeta backend)
- [ ] Verificar que el frontend compile sin errores
- [ ] Crear una reserva por cuatrimestre de prueba
- [ ] Crear un préstamo eventual de prueba
- [ ] Verificar que las reservas aparezcan en la lista
- [ ] Probar selección múltiple de carreras
- [ ] Probar validaciones (fechas, campos requeridos)
- [ ] Aprobar/rechazar una reserva

---

## 📞 Soporte

Si encuentras problemas:

1. Verifica la consola del navegador (F12)
2. Revisa los logs del backend
3. Verifica la estructura de la base de datos con `DESCRIBE reservas`
4. Lee la documentación completa en `RESERVAS_MEJORADAS.md`

---

**Fecha:** 8 de Octubre, 2025  
**Versión:** 2.0  
**Estado:** ✅ Implementado y listo para probar
