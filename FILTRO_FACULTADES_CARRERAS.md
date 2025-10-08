# Filtro de Facultades en Selección de Carreras

## 🎯 Funcionalidad Implementada

Se agregó un **filtro por facultad** en la selección de carreras del formulario de reservas, permitiendo filtrar las carreras por FICA o FCEJS.

---

## 📸 Interfaz Visual

### Antes:
```
┌──────────────────────────────────────────┐
│ Carreras * (puede seleccionar múltiples) │
├──────────────────────────────────────────┤
│ ☐ Ingeniería en Computación (FICA)      │
│ ☐ Lic. en Cs. de la Computación (FICA)  │
│ ☐ Ingeniería Electrónica (FICA)         │
│ ☐ Contador Público (FCEJS)              │
│ ☐ Lic. en Administración (FCEJS)        │
│ ... (todas las carreras mezcladas)       │
└──────────────────────────────────────────┘
```

### Después:
```
┌──────────────────────────────────────────┐
│ Carreras * (puede seleccionar múltiples) │
├──────────────────────────────────────────┤
│  [Todas]  [FICA]  [FCEJS]  ← FILTRO     │
├──────────────────────────────────────────┤
│ ☐ Ingeniería en Computación (FICA)      │
│ ☐ Lic. en Cs. de la Computación (FICA)  │
│ ☐ Ingeniería Electrónica (FICA)         │
│ ... (solo carreras de facultad filtrada) │
└──────────────────────────────────────────┘
```

---

## ✨ Características

### **Tres Botones de Filtro:**

1. **[Todas]** (por defecto)
   - Muestra todas las carreras sin filtrar
   - Útil cuando se necesita seleccionar de ambas facultades

2. **[FICA]**
   - Filtra solo carreras de la Facultad de Ingeniería y Ciencias Agropecuarias
   - Ejemplo: Ingenierías, Licenciaturas en Computación, etc.

3. **[FCEJS]**
   - Filtra solo carreras de la Facultad de Ciencias Económicas, Jurídicas y Sociales
   - Ejemplo: Contador Público, Administración, Derecho, etc.

### **Comportamiento:**

- ✅ **Filtrado instantáneo**: Al hacer clic en un botón, la lista se actualiza inmediatamente
- ✅ **Estado visual**: El botón activo se resalta con color azul
- ✅ **Sin pérdida de selección**: Las carreras ya seleccionadas permanecen seleccionadas aunque se oculten por el filtro
- ✅ **Mensaje cuando vacío**: Si no hay carreras para una facultad, muestra mensaje informativo
- ✅ **Contador**: Sigue mostrando la cantidad total de carreras seleccionadas

---

## 🔧 Implementación Técnica

### **Nuevo Estado:**
```javascript
const [filtroFacultad, setFiltroFacultad] = useState(''); // '', 'FICA', o 'FCEJS'
```

### **Filtrado de Carreras:**
```javascript
carreras
  .filter(carrera => !filtroFacultad || carrera.facultad === filtroFacultad)
  .map(carrera => (
    // Renderizar checkbox de carrera
  ))
```

### **Botones de Filtro:**
```javascript
<button onClick={() => setFiltroFacultad('')}>Todas</button>
<button onClick={() => setFiltroFacultad('FICA')}>FICA</button>
<button onClick={() => setFiltroFacultad('FCEJS')}>FCEJS</button>
```

### **Reset del Filtro:**
El filtro se resetea automáticamente al:
- Cerrar el formulario
- Cancelar la reserva
- Crear una reserva exitosa

```javascript
const resetForm = () => {
  setFiltroFacultad(''); // ← Resetea filtro
  // ... resto del reset
};
```

---

## 🎨 Estilos

### **Botón No Seleccionado:**
```css
border-gray-300
text-gray-600
hover:border-blue-400
```

### **Botón Seleccionado:**
```css
border-blue-600
bg-blue-50
text-blue-700
font-semibold
```

---

## 📋 Casos de Uso

### Caso 1: Reserva para Programación I (FICA)
```
Usuario selecciona: [FICA]
Lista filtrada muestra:
  ☐ Ingeniería en Computación
  ☐ Lic. en Cs. de la Computación
  ☐ Ingeniería Electromecánica
  ... (solo FICA)
```

### Caso 2: Reserva para Contabilidad (FCEJS)
```
Usuario selecciona: [FCEJS]
Lista filtrada muestra:
  ☐ Contador Público
  ☐ Lic. en Administración
  ☐ Abogacía
  ... (solo FCEJS)
```

### Caso 3: Reserva compartida entre facultades
```
Usuario selecciona: [Todas]
Lista muestra todas las carreras de ambas facultades
```

---

## 🚀 Ventajas

1. **✅ Mejor UX**: Menos scroll, búsqueda más rápida
2. **✅ Organización**: Agrupa carreras por facultad lógicamente
3. **✅ Eficiencia**: Facilita la selección cuando hay muchas carreras
4. **✅ Claridad**: Los usuarios ven solo lo relevante para su contexto
5. **✅ Flexibilidad**: Opción "Todas" mantiene funcionalidad completa

---

## 📊 Estructura Visual Completa

```
┌─────────────────────────────────────────────────────┐
│ 📖 Información Académica                            │
├─────────────────────────────────────────────────────┤
│ Cuatrimestre: [1º ▼]    Año: [2º ▼]               │
├─────────────────────────────────────────────────────┤
│ Carreras * (puede seleccionar múltiples)            │
│ ┌─────────────────────────────────────────────┐    │
│ │ [Todas] [FICA] [FCEJS]                      │    │
│ └─────────────────────────────────────────────┘    │
│ ┌─────────────────────────────────────────────┐    │
│ │ ☑ Ingeniería en Computación (FICA)         │    │
│ │ ☑ Lic. en Cs. de la Computación (FICA)     │    │
│ │ ☐ Ingeniería Electrónica (FICA)            │    │
│ │ ☐ Ingeniería Electromecánica (FICA)        │    │
│ │ ...                                         │    │
│ └─────────────────────────────────────────────┘    │
│ ℹ️ 2 carrera(s) seleccionada(s)                    │
├─────────────────────────────────────────────────────┤
│ Asignatura: [Programación I ▼] (opcional)          │
└─────────────────────────────────────────────────────┘
```

---

## 🔄 Flujo de Usuario

```mermaid
Usuario abre formulario
    ↓
Ve filtro: [Todas] [FICA] [FCEJS]
    ↓
Hace clic en "FICA"
    ↓
Lista se filtra → Solo carreras FICA
    ↓
Selecciona carreras necesarias
    ↓
(Opcional) Cambia a "FCEJS" o "Todas"
    ↓
Completa formulario y envía
    ↓
Filtro se resetea para próxima reserva
```

---

## 📝 Notas Importantes

- El filtro **NO afecta** las carreras ya seleccionadas (mantiene el estado)
- El filtro se basa en el campo `carrera.facultad` de la base de datos
- Los nombres de facultad deben coincidir exactamente: `'FICA'` o `'FCEJS'`
- Si se agregan más facultades en el futuro, simplemente agregar más botones

---

## 🎓 Testing

### Test 1: Filtro FICA
1. Abrir formulario de reserva
2. Ir a sección "Información Académica"
3. Hacer clic en botón **[FICA]**
4. ✅ Verificar que solo aparecen carreras de FICA

### Test 2: Filtro FCEJS
1. Hacer clic en botón **[FCEJS]**
2. ✅ Verificar que solo aparecen carreras de FCEJS

### Test 3: Cambio de filtro con selección
1. Seleccionar 2 carreras de FICA
2. Cambiar filtro a FCEJS
3. ✅ Las carreras FICA siguen seleccionadas (aunque ocultas)
4. Volver a "Todas"
5. ✅ Se ven las carreras FICA todavía seleccionadas

### Test 4: Sin carreras
1. Si una facultad no tiene carreras en DB
2. ✅ Muestra mensaje: "No hay carreras disponibles para esta facultad"

---

**Fecha de implementación**: 8 de Octubre, 2025  
**Versión**: 2.1  
**Archivo**: `frontend/src/components/ReservasManager.js`
