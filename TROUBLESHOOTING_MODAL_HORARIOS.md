# 🔧 TROUBLESHOOTING - Modal de Carga de Horarios

## ❌ Problema: Las materias no se cargan en el modal

### 🔍 Diagnóstico

He agregado **logs de depuración extensivos** y **mejoras visuales** para identificar el problema.

---

## ✅ Mejoras Implementadas

### 1. **Logs de Consola Detallados**

El componente ahora muestra logs en la consola del navegador con:

```javascript
console.log('Cargando datos para carrera:', carrera);
console.log('Solicitando materias para carrera_id:', carrera.id);
console.log('Respuesta de materias:', materiasRes);
console.log('Materias encontradas:', materiasData.length);
```

**Cómo verlos:**
1. Abre el modal "Cargar Horario"
2. Presiona `F12` en tu navegador
3. Ve a la pestaña **Console**
4. Verás todos los logs indicando qué está pasando

---

### 2. **Indicadores Visuales**

**Mientras carga:**
- Mensaje "Cargando datos..."
- Selectores deshabilitados
- Texto "Cargando materias..." en el selector

**Cuando no hay datos:**
- Contador de elementos: "(X disponibles)"
- Mensaje de advertencia si no hay materias
- Texto explicativo en rojo

**Estados del selector de Materias:**
```
Cargando:    "Cargando materias..."
Sin datos:   "No hay materias disponibles" + mensaje de error
Con datos:   "Selecciona una materia" + (X disponibles)
```

---

### 3. **Manejo de Errores Mejorado**

**Antes:**
```javascript
setMessage({ type: 'error', text: 'Error al cargar datos' });
```

**Ahora:**
```javascript
setMessage({ type: 'error', text: 'Error al cargar datos: ' + error.message });
console.error('Error completo:', error);
console.error('Error response:', error.response);
```

---

## 🔎 Cómo Diagnosticar el Problema

### Paso 1: Abrir Consola del Navegador
1. En tu navegador, presiona `F12`
2. Ve a la pestaña **Console**

### Paso 2: Abrir el Modal
1. Selecciona una carrera en el sistema
2. Clic en "Cargar Horario"

### Paso 3: Revisar los Logs

Deberías ver algo como esto:

**✅ Si funciona correctamente:**
```
Cargando datos para carrera: {id: 7, nombre: "Abogacía", ...}
Solicitando materias para carrera_id: 7
Respuesta de materias: {success: true, data: Array(38), count: 38}
Materias encontradas: 38
Cargando profesores...
Respuesta de profesores: {success: true, data: Array(12), count: 12}
Cargando aulas...
Respuesta de aulas: {success: true, data: Array(65), count: 65}
Datos cargados exitosamente
```

**❌ Si hay un error, verás:**
```
Error completo: Error: Network Error
Error response: undefined
```
O
```
Error completo: Error: Request failed with status code 500
Error response: {data: {error: "..."}, status: 500}
```

---

## 🐛 Posibles Causas y Soluciones

### Causa 1: La carrera no tiene materias en la BD

**Síntoma:**
```
Materias encontradas: 0
```

**Solución:**
Verifica en phpMyAdmin o MySQL:
```sql
SELECT * FROM materias WHERE carrera_id = 7;
```

Si no hay resultados, necesitas importar las materias:
```bash
# Importar materias de FCEJS (Abogacía, CPN, etc.)
mysql -u root sistema_aulero < database/adaptar/03_adaptar_FCEJS_materias.sql

# Importar materias de FICA (Ingenierías)
mysql -u root sistema_aulero < database/adaptar/04_adaptar_FICA_materias.sql
```

O en phpMyAdmin:
1. Importar → Seleccionar archivo
2. `03_adaptar_FCEJS_materias.sql`
3. Continuar

---

### Causa 2: El backend no está corriendo

**Síntoma:**
```
Error completo: Error: Network Error
Error response: undefined
```

**Solución:**
```bash
cd backend
npm start
```

Verifica que veas:
```
✓ Servidor escuchando en http://localhost:5000
✓ Base de datos conectada exitosamente
```

---

### Causa 3: Error en la base de datos

**Síntoma:**
```
Error response: {data: {error: "Error al obtener las materias"}, status: 500}
```

**Solución:**
1. Revisa los logs del backend en la terminal
2. Verifica la conexión a MySQL:
```bash
# En Windows (XAMPP)
# Abre http://localhost/phpmyadmin
# Verifica que la BD sistema_aulero exista
```

3. Verifica que las tablas tengan datos:
```sql
SELECT COUNT(*) FROM materias;  -- Debe ser > 0
SELECT COUNT(*) FROM carreras;  -- Debe ser > 0
SELECT COUNT(*) FROM aulas;     -- Debe ser > 0
SELECT COUNT(*) FROM profesores; -- Debe ser > 0
```

---

### Causa 4: Problema con la API

**Síntoma:**
```
Respuesta de materias: undefined
```
O
```
TypeError: Cannot read property 'data' of undefined
```

**Solución:**
Verifica la ruta del endpoint:

1. Abre `frontend/src/services/api.js`
2. Verifica la constante:
```javascript
const API_BASE_URL = process.env.REACT_APP_API_URL || 'http://localhost:5000/api';
```

3. Prueba manualmente el endpoint en tu navegador:
```
http://localhost:5000/api/materias?carrera_id=7
```

Deberías ver un JSON con las materias.

---

### Causa 5: CORS o puerto incorrecto

**Síntoma:**
```
Access to XMLHttpRequest at 'http://localhost:5000/api/materias' 
from origin 'http://localhost:3000' has been blocked by CORS policy
```

**Solución:**
Verifica en `backend/server.js` que tenga:
```javascript
const cors = require('cors');
app.use(cors());
```

---

## 🧪 Pruebas Manuales

### Test 1: Verificar API directamente

En tu navegador, abre:
```
http://localhost:5000/api/materias?carrera_id=7
```

**Respuesta esperada:**
```json
{
  "success": true,
  "data": [
    {
      "id": 1,
      "nombre": "Introducción a los Estudios Universitarios",
      "codigo": "1",
      "anio": 1,
      "cuatrimestre": 1,
      "horas_semanales": 4,
      "carrera_id": 7,
      "carrera_nombre": "Abogacía"
    },
    ...
  ],
  "count": 38
}
```

### Test 2: Verificar en Network Tab

1. F12 → Pestaña **Network**
2. Abre el modal "Cargar Horario"
3. Filtra por "materias"
4. Revisa la petición:
   - **Status:** Debe ser 200
   - **Response:** Debe tener array con materias
   - **Request URL:** Debe incluir `?carrera_id=X`

---

## 📊 Verificación Visual en el Modal

Con las mejoras implementadas, ahora verás:

### ✅ Funcionando correctamente:
```
Materia * (38 disponibles)
[Selecciona una materia ▼]
  1 - Introducción a los Estudios Universitarios (1° Año - 1° Cuatr.)
  2 - Introducción al Derecho (1° Año - 1° Cuatr.)
  ...
```

### ❌ Sin materias:
```
Materia * (0 disponibles)
[No hay materias disponibles ▼]
⚠️ No se encontraron materias para esta carrera. 
   Verifica que la carrera tenga materias cargadas en la base de datos.
```

### ⏳ Cargando:
```
Materia *
[Cargando materias... ▼]
```

---

## 🔄 Reinicio Completo (Si nada funciona)

```bash
# 1. Detener todo
# Cierra terminal del backend
# Cierra terminal del frontend

# 2. Verificar MySQL
# En XAMPP Control Panel: MySQL debe estar en "Running"

# 3. Verificar datos en BD
# Abre phpMyAdmin → sistema_aulero
# Ejecuta: SELECT COUNT(*) FROM materias;
# Si es 0, importa los scripts de adaptación

# 4. Reiniciar backend
cd backend
npm install  # Por si acaso
npm start

# 5. Reiniciar frontend
cd frontend
npm install  # Por si acaso
npm start

# 6. Abrir navegador en modo incógnito
# Para evitar cache
# http://localhost:3000
```

---

## 📞 Qué Reportar

Si el problema persiste, necesito que me compartas:

1. **Los logs de la consola del navegador** (Copia todo el texto)
2. **La respuesta de la Network Tab** (Pestaña Response)
3. **La tabla de materias en tu BD:**
```sql
SELECT carrera_id, COUNT(*) as cantidad 
FROM materias 
GROUP BY carrera_id;
```
4. **Screenshot del modal** mostrando el selector vacío

Con esa información podré identificar exactamente qué está pasando.

---

## ✨ Archivos Actualizados

### `frontend/src/components/HorarioUploader.js`

**Cambios:**
- ✅ Logs detallados en loadData()
- ✅ Manejo de errores mejorado
- ✅ Indicador de carga visual
- ✅ Contador de elementos disponibles
- ✅ Mensaje de advertencia cuando no hay datos
- ✅ Selectores deshabilitados durante carga
- ✅ Validación de estructura de respuesta

**Total de mejoras:** 10+

---

**Prueba ahora y comparte los logs de la consola para ayudarte mejor.** 🔍
