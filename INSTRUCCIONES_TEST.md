# 🎯 Instrucciones para Ejecutar el Test DATI

**Fecha:** 7 de Octubre de 2025
**Estado:** ✅ Backend Funcionando en Puerto 3001

---

## ✅ Estado Actual del Sistema

```
✅ Backend Node.js: RUNNING en puerto 3001
✅ MySQL: CONECTADO
✅ Rutas DATI: ACTIVAS
✅ Puente PHP: FUNCIONANDO
```

---

## 🧪 Cómo Ejecutar el Test

### Opción 1: Navegador Web (RECOMENDADO)

La página de test ya debería estar abierta en tu navegador. Si no:

1. **Abrir en el navegador:**
   ```
   http://localhost/au/sistema-aulero/test-dati.html
   ```

2. **Ejecutar los tests en orden:**
   - Click en **"✅ Verificar Backend"** → Debe responder OK
   - Click en **"🔍 Verificar Sesión"** → Debe decir "No hay sesión activa"
   - Click en **"🎭 Crear Sesión DATI"** → Debe crear sesión
   - Click en **"🔄 Re-verificar Sesión"** → Debe mostrar usuario autenticado
   - Click en **"🚀 Ejecutar Test Completo"** → Ejecuta todo automáticamente

### Opción 2: Desde PowerShell

Si prefieres probar desde la línea de comandos:

```powershell
# Test 1: Verificar backend
Invoke-RestMethod -Uri "http://localhost:3001/api/health"

# Test 2: Verificar sesión (sin crear)
Invoke-RestMethod -Uri "http://localhost:3001/api/dati/check-session"

# Test 3: Crear sesión de prueba
Invoke-RestMethod -Uri "http://localhost:3001/api/dati/create-test-session" -Method POST

# Test 4: Verificar sesión (después de crear)
Invoke-RestMethod -Uri "http://localhost:3001/api/dati/check-session"
```

---

## 🔍 Resultados Esperados

### Test 1: Backend Health ✅
```json
{
    "status": "OK",
    "timestamp": "2025-10-07T...",
    "message": "Sistema de Aulero API funcionando correctamente"
}
```

### Test 2: Verificar Sesión (Sin Crear) ✅
```json
{
    "success": true,
    "authenticated": false,
    "message": "No hay sesión activa de DATI"
}
```

### Test 3: Crear Sesión ✅
```json
{
    "success": true,
    "message": "Sesión de prueba creada...",
    "data": {
        "success": true,
        "message": "Sesión de prueba DATI creada",
        "session_id": "abc123..."
    }
}
```

### Test 4: Verificar Sesión (Después de Crear) ✅
```json
{
    "success": true,
    "authenticated": true,
    "data": {
        "user": {
            "id": 999,
            "nombre": "Usuario",
            "apellido": "Prueba DATI",
            "email": "prueba.dati@unsl.edu.ar",
            "rol": "Docente",
            "roles_dati": {
                "es_admin": 0,
                "es_admin_bm": 0,
                "es_docente": 1,
                "es_fica": 1,
                "es_fcejs": 0
            },
            "from_dati": true
        },
        "token": "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9..."
    }
}
```

---

## ⚠️ Solución de Problemas

### Problema: "Failed to fetch"

**Causa:** El backend no está corriendo o hay un problema de CORS.

**Solución:**
```powershell
# 1. Verificar si el backend está corriendo
Invoke-RestMethod -Uri "http://localhost:3001/api/health"

# 2. Si no responde, reiniciar:
Get-Process -Name node | Where-Object {$_.Path -like "*sistema-aulero*"} | Stop-Process -Force

# 3. Iniciar backend:
cd c:\xampp\htdocs\au\sistema-aulero\backend
node server.js
```

### Problema: "No hay sesión activa" después de crear

**Causa:** Las cookies no se comparten entre diferentes orígenes en desarrollo local.

**Solución:** 
- ✅ Usar la página `test-dati.html` desde `http://localhost/` (Apache)
- ❌ NO usar desde `http://localhost:3000` (React dev server)
- ❌ NO usar desde `file://` (archivo local)

---

## 🎯 Endpoints Disponibles

### Backend Node.js (Puerto 3001)

| Método | Endpoint | Descripción |
|--------|----------|-------------|
| GET | `/api/health` | Verificar estado del servidor |
| GET | `/api/dati/check-session` | Verificar sesión DATI activa |
| POST | `/api/dati/create-test-session` | Crear sesión de prueba |
| GET | `/api/dati/logout` | Información de logout DATI |

### Puente PHP (Apache)

| Método | URL | Descripción |
|--------|-----|-------------|
| GET | `http://localhost/au/sistema-aulero/backend/api/dati/check_session.php` | Verificar sesión PHP |
| POST | `http://localhost/au/sistema-aulero/backend/api/dati/check_session.php` | Crear sesión de prueba |

---

## 📊 Verificación Rápida

Ejecuta este comando para verificar que todo está funcionando:

```powershell
# Verificación completa
Write-Host "🔍 Verificando Backend..." -ForegroundColor Cyan
$health = Invoke-RestMethod "http://localhost:3001/api/health"
Write-Host "✅ Backend: $($health.status)" -ForegroundColor Green

Write-Host "`n🔍 Verificando Rutas DATI..." -ForegroundColor Cyan
$dati = Invoke-RestMethod "http://localhost:3001/api/dati/check-session"
Write-Host "✅ DATI: $($dati.success)" -ForegroundColor Green

Write-Host "`n🎭 Creando Sesión de Prueba..." -ForegroundColor Cyan
$session = Invoke-RestMethod "http://localhost:3001/api/dati/create-test-session" -Method POST
Write-Host "✅ Sesión: $($session.data.session_id)" -ForegroundColor Green

Write-Host "`n✅ ¡TODO FUNCIONANDO!" -ForegroundColor Green
Write-Host "Abre: http://localhost/au/sistema-aulero/test-dati.html" -ForegroundColor Yellow
```

---

## 🚀 Para Probar el Frontend React

Si quieres ver la interfaz completa con el botón DATI:

```powershell
# Iniciar frontend (en una nueva ventana de PowerShell)
cd c:\xampp\htdocs\au\sistema-aulero\frontend
npm start

# Luego abrir:
# http://localhost:3000
```

En la pantalla de login verás:
- Tab "Iniciar Sesión"
- Tab "Registrarse"
- **Botón "Acceder con Sistema DATI (UNSL)"** ← NUEVO
- Botón "Continuar como Invitado"

---

## 📝 Notas Importantes

1. **Cookies en Desarrollo:**
   - Las cookies PHP NO se comparten entre `localhost:3000` y `localhost:3001`
   - Usa `test-dati.html` desde `http://localhost/` para testing completo
   - En producción con dominio único funcionará perfectamente

2. **NODE_ENV:**
   - Debe estar en `development` para que `create-test-session` funcione
   - En producción este endpoint se deshabilitará automáticamente

3. **XAMPP:**
   - Asegúrate que Apache esté corriendo
   - MySQL debe estar activo
   - PHP debe tener sesiones habilitadas

---

## ✅ Checklist de Testing

- [x] Backend corriendo en puerto 3001
- [x] Endpoint `/api/health` responde
- [x] Endpoint `/api/dati/check-session` responde
- [x] Endpoint `/api/dati/create-test-session` funciona
- [x] Puente PHP `check_session.php` accesible
- [x] Página `test-dati.html` creada
- [ ] Tests ejecutados desde navegador
- [ ] Usuario de prueba autenticado correctamente
- [ ] Token JWT generado
- [ ] Roles mapeados correctamente

---

**Estado:** ✅ SISTEMA LISTO PARA TESTING

**Próximo Paso:** Abre `http://localhost/au/sistema-aulero/test-dati.html` en tu navegador y ejecuta los tests.

---

_Documentación generada: 2025-10-07_
