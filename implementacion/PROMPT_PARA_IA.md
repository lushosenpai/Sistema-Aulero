# 🤖 PROMPT PARA IA - Implementación React + DATI

## 📋 INSTRUCCIONES PARA USAR ESTE PROMPT

1. **Copia este prompt completo**
2. **Adjunta los documentos markdown** (especialmente `INTEGRACION_REACT_DATI.md`)
3. **Pégalo en tu IA preferida** (Claude, ChatGPT, etc.)
4. **Responde las preguntas** que te haga la IA
5. **Sigue las instrucciones** paso a paso

---

# 🎯 PROMPT PARA LA IA

Hola! Necesito tu ayuda para implementar un sistema React que se integre con mi sistema de autenticación existente llamado DATI.

## 📚 CONTEXTO

He adjuntado documentación completa sobre cómo integrar React con el sistema de autenticación DATI de la Universidad Nacional de San Luis (UNSL). Este sistema ya tiene:

- ✅ Login centralizado funcionando
- ✅ Sistema de roles y permisos
- ✅ Base de datos de usuarios
- ✅ Sesiones PHP activas
- ✅ Sistema de Becas como referencia de implementación

## 🎯 LO QUE NECESITO

Necesito que me ayudes a **adaptar mi aplicación React** para que:

1. **Use el login existente de DATI** (sin crear un login propio)
2. **Verifique la sesión PHP** del sistema principal
3. **Acceda a los roles del usuario** desde las sesiones PHP
4. **Mantenga la sesión sincronizada** entre PHP y React
5. **Proteja las rutas** según roles y permisos

## 📂 MI SITUACIÓN ACTUAL

[COMPLETA UNA DE LAS SIGUIENTES OPCIONES]

### Opción A: Tengo un sistema React funcionando con su propio login
- [ ] **Sí, tengo un sistema React con login propio**
  - Framework/Librería: [React con Vite / Create React App / Next.js / Otro]
  - Manejo estado: [Context API / Redux / Zustand / Otro]
  - Ubicación del proyecto: [Ruta en mi computadora]
  - Endpoints actuales: [Sí / No - describir si los hay]

### Opción B: Voy a crear un sistema React nuevo desde cero
- [ ] **Sí, voy a crear un sistema nuevo**
  - Propósito del sistema: [Describe brevemente qué hará]
  - Tecnologías preferidas: [Vite / CRA / Next.js]
  - Estilos: [CSS puro / Tailwind / MUI / Bootstrap / Otro]

### Opción C: Tengo un sistema React básico sin autenticación
- [ ] **Sí, tengo React básico sin login**
  - Estado actual: [Descripción breve]
  - Páginas/Componentes principales: [Listar]

## 🔍 INFORMACIÓN TÉCNICA DE MI ENTORNO

### Sistema DATI (Información del sistema existente):
- **URL Base**: `https://sistemasdati.fica.unsl.edu.ar/`
- **Login**: `index.php`
- **Menú**: `menu.php`
- **Logout**: `logout.php`
- **BD de usuarios**: MySQL - Base de datos `gestion_usuarios`
- **Archivo de autenticación de referencia**: `FICA/MB/config/shared_auth.php`

### Roles Disponibles en DATI:
```php
$_SESSION['roles'] = [
    'es_admin' => 0|1,        // Administrador global
    'es_admin_bm' => 0|1,     // Admin Sistema Becas
    'es_docente' => 0|1,      // Docente
    'es_fica' => 0|1,         // Usuario FICA
    'es_fcejs' => 0|1         // Usuario FCEJS
];
```

### Mi entorno de desarrollo:
- **SO**: [Windows 10/11 / Linux / Mac]
- **Servidor local**: [XAMPP / WAMP / Laragon / Apache nativo]
- **Node.js**: [Versión instalada o "no sé"]
- **PHP**: [Versión instalada o "no sé"]
- **Editor**: [VS Code / WebStorm / Otro]

## ❓ LO QUE NECESITO QUE ME AYUDES

Por favor, ayúdame con lo siguiente **en orden de prioridad**:

### 1. CONFIGURACIÓN INICIAL (Urgente)
- [ ] Revisar que tengo todo lo necesario instalado
- [ ] Crear la estructura de carpetas correcta
- [ ] Configurar el entorno de desarrollo

### 2. BACKEND PHP (Urgente)
- [ ] Crear/Revisar el archivo `index.php` punto de entrada
- [ ] Configurar `backend/config/cors.php`
- [ ] Crear `backend/api/auth/check_session.php`
- [ ] Verificar que `shared_auth.php` está correctamente copiado

### 3. FRONTEND REACT (Urgente)
- [ ] Implementar `AuthContext.jsx`
- [ ] Implementar `authService.js`
- [ ] Crear hook `useAuth.js`
- [ ] Crear componente `ProtectedRoute.jsx`
- [ ] Actualizar `App.jsx` con las rutas protegidas

### 4. INTEGRACIÓN (Importante)
- [ ] Configurar variables de entorno (`.env`)
- [ ] Configurar `vite.config.js` (o webpack si aplica)
- [ ] Asegurar que las cookies se envíen correctamente
- [ ] Probar la comunicación entre React y PHP

### 5. PRUEBAS Y DEBUG (Importante)
- [ ] Verificar que el login funciona
- [ ] Comprobar que los roles se obtienen correctamente
- [ ] Probar rutas protegidas
- [ ] Verificar que el logout funciona

### 6. ENDPOINTS ADICIONALES (Opcional)
- [ ] Crear endpoints para mi funcionalidad específica
- [ ] Implementar servicios en React para consumir APIs
- [ ] Agregar manejo de errores

## 📋 PREGUNTAS ESPECÍFICAS QUE TENGO

[COMPLETA AQUÍ TUS DUDAS ESPECÍFICAS]

Ejemplos:
- ¿Cómo hago para que las cookies de PHP se envíen desde React en desarrollo local?
- ¿Dónde exactamente coloco el archivo `shared_auth.php`?
- ¿Cómo adapto mi componente `Login.jsx` actual?
- ¿Cómo puedo verificar que la sesión está activa?
- Otro: [Tu pregunta]

## 🎯 FORMATO DE RESPUESTA PREFERIDO

Por favor, dame las respuestas de la siguiente manera:

1. **Primero**: Un resumen de los pasos que vamos a seguir
2. **Luego**: Paso a paso con código completo para cada archivo
3. **Incluye**: Explicaciones breves de qué hace cada parte del código
4. **Marca**: Los puntos críticos o donde suele haber errores
5. **Dame**: Comandos exactos para ejecutar en terminal

## ⚠️ PUNTOS CRÍTICOS QUE SÉ QUE SON IMPORTANTES

He leído la documentación y sé que debo:
- ✅ NO crear un login propio (usar el de DATI)
- ✅ Usar `credentials: 'include'` en todos los fetch
- ✅ Copiar exactamente `shared_auth.php` del Sistema Becas
- ✅ Configurar CORS correctamente
- ✅ Verificar que las sesiones PHP estén activas

## 📁 ARCHIVOS QUE HE ADJUNTADO

He adjuntado la siguiente documentación:
- [ ] `INTEGRACION_REACT_DATI.md` - Documento principal (OBLIGATORIO)
- [ ] `ADAPTACION_SISTEMA_EXISTENTE.md` - Guía de migración
- [ ] `EJEMPLOS_PRACTICOS_REACT.md` - Ejemplos de código
- [ ] `INICIO_RAPIDO_REACT.md` - Inicio rápido
- [ ] `RESUMEN_EJECUTIVO_REACT.md` - Vista general
- [ ] Otros: [Especificar]

## 🚀 EMPECEMOS

Basándote en la documentación adjunta y mi situación descrita arriba:

1. **Confirma** que entiendes mi escenario
2. **Dime** qué necesitas saber adicional (si algo)
3. **Empieza** a guiarme paso a paso con la implementación
4. **Verifica** conmigo después de cada paso antes de continuar
5. **Ayúdame** a resolver cualquier error que encuentre

**¿Por dónde empezamos?**

---

## 💡 NOTA PARA LA IA

Si en algún momento necesitas información adicional de mi parte:
- **Pregúntame** específicamente qué necesitas
- **Espera** mi respuesta antes de continuar
- **Sé paciente** si no entiendo algo técnico
- **Explica** con ejemplos cuando sea posible
- **Dame alternativas** si algo no funciona

¡Gracias por tu ayuda! 🙏

---

# 📎 INFORMACIÓN ADICIONAL (Opcional)

## Mi nivel técnico:
- React: [Principiante / Intermedio / Avanzado]
- PHP: [Principiante / Intermedio / Avanzado]
- APIs REST: [Principiante / Intermedio / Avanzado]
- Git: [Principiante / Intermedio / Avanzado]

## Tiempo disponible:
- Puedo dedicar: [X horas por día / Esta semana completa / Solo fines de semana]
- Urgencia: [Muy urgente / Esta semana / Sin prisa]

## Preferencias:
- Explicaciones: [Muy detalladas / Normales / Solo código]
- Lenguaje: [Español / Inglés]
- Estilo de código: [Comentado / Limpio sin comentarios]

---

# ✅ CHECKLIST FINAL ANTES DE ENVIAR

Antes de enviar este prompt a la IA, verifica:

- [ ] Completé mi situación actual (Opción A, B o C)
- [ ] Llené la información de mi entorno de desarrollo
- [ ] Marqué qué documentos adjunté
- [ ] Escribí mis preguntas específicas
- [ ] Describí mi nivel técnico
- [ ] Adjunté los archivos .md necesarios

**¡Todo listo! Ahora copia este prompt y los archivos MD y envíalos a tu IA preferida!**

