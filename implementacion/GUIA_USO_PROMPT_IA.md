# 📘 GUÍA: Cómo Usar el Prompt con IAs

## 🎯 Objetivo

Esta guía te explica **cómo usar correctamente** el prompt con diferentes IAs para obtener la mejor ayuda posible.

---

## 📚 PASO 1: Preparar los Documentos

### Archivos OBLIGATORIOS para adjuntar:

1. **`PROMPT_PARA_IA.md`** ⭐ (Este es el prompt principal)
2. **`INTEGRACION_REACT_DATI.md`** ⭐ (Documento técnico completo)

### Archivos RECOMENDADOS para adjuntar:

3. **`ADAPTACION_SISTEMA_EXISTENTE.md`** (Si tienes un sistema React)
4. **`EJEMPLOS_PRACTICOS_REACT.md`** (Para ejemplos de código)
5. **`INICIO_RAPIDO_REACT.md`** (Para comandos rápidos)

### Opcional:
- `RESUMEN_EJECUTIVO_REACT.md` (Vista general)
- `README_DOCS_REACT.md` (Índice de documentación)

---

## 💬 PASO 2: Elegir tu IA

### Opción A: Claude (Anthropic) ⭐ RECOMENDADO
**Por qué es bueno**: 
- ✅ Excelente con documentación extensa
- ✅ Puede manejar múltiples archivos
- ✅ Muy bueno siguiendo instrucciones paso a paso
- ✅ Explica bien conceptos técnicos

**Cómo usarlo**:
```
1. Ve a: https://claude.ai
2. Crea una conversación nueva
3. Haz clic en 📎 (clip) para adjuntar archivos
4. Adjunta los .md uno por uno
5. Pega el prompt de PROMPT_PARA_IA.md
6. Completa tu información personal en el prompt
7. Envía
```

**Límites**:
- Archivos: Hasta 5 archivos por mensaje (suficiente)
- Tamaño: Hasta 10MB total (más que suficiente para .md)

---

### Opción B: ChatGPT (OpenAI)
**Por qué es bueno**:
- ✅ Muy accesible
- ✅ Bueno con código
- ✅ Rápido

**Limitación**:
- ⚠️ GPT-4 (de pago) permite archivos adjuntos
- ⚠️ GPT-3.5 (gratis) NO permite archivos

**Cómo usarlo**:

**Con GPT-4 (de pago)**:
```
1. Ve a: https://chat.openai.com
2. Selecciona GPT-4
3. Haz clic en 📎 para adjuntar
4. Adjunta los .md
5. Pega el prompt
6. Completa tu información
7. Envía
```

**Con GPT-3.5 (gratis) - SIN ARCHIVOS**:
```
1. Ve a: https://chat.openai.com
2. Copia el CONTENIDO de INTEGRACION_REACT_DATI.md
3. Pega en el chat con este prefijo:
   "Aquí está la documentación técnica: [pegar contenido]"
4. Luego pega el prompt de PROMPT_PARA_IA.md
5. Completa tu información
6. Envía
```

---

### Opción C: Copilot (Microsoft)
**Cómo usarlo**:
```
1. Ve a: https://copilot.microsoft.com
2. Sube archivos usando el botón de adjuntar
3. Pega el prompt
4. Completa información
5. Envía
```

---

### Opción D: Gemini (Google)
**Cómo usarlo**:
```
1. Ve a: https://gemini.google.com
2. Adjunta archivos si la versión lo permite
3. Pega el prompt
4. Completa información
5. Envía
```

---

## ✏️ PASO 3: Completar el Prompt

### Antes de enviar, DEBES completar estas secciones:

#### 1. Tu situación actual:
Marca UNA opción:
- [ ] Opción A: Tengo sistema React con login propio
- [ ] Opción B: Voy a crear sistema nuevo
- [ ] Opción C: Tengo React básico sin autenticación

#### 2. Tu entorno:
```
SO: Windows 11 (ejemplo)
Servidor local: XAMPP
Node.js: v18.17.0 (escribe: node --version en terminal)
PHP: 8.1.6 (escribe: php --version en terminal)
Editor: VS Code
```

#### 3. Marca los archivos adjuntados:
```
[x] INTEGRACION_REACT_DATI.md
[x] ADAPTACION_SISTEMA_EXISTENTE.md
[x] EJEMPLOS_PRACTICOS_REACT.md
[ ] etc.
```

#### 4. Tus preguntas específicas:
Escribe al menos 2-3 preguntas concretas que tengas.

---

## 🗣️ PASO 4: Interactuar con la IA

### ✅ MEJORES PRÁCTICAS:

**1. Sé Específico**
```
❌ "No funciona"
✅ "Al ejecutar npm run dev obtengo error: [copiar error exacto]"
```

**2. Proporciona Contexto**
```
❌ "Tengo un error"
✅ "Seguí el paso 5 de INTEGRACION_REACT_DATI.md y cuando ejecuto 
   el comando X obtengo el error Y"
```

**3. Comparte Código Cuando Haya Errores**
```
✅ "Este es mi authService.js actual:
   [pegar código]
   
   Y obtengo este error:
   [pegar error]"
```

**4. Verifica Cada Paso**
```
✅ "Completé el paso 3. Los archivos que creé son:
   - index.php ✓
   - cors.php ✓
   
   ¿Puedo continuar al paso 4?"
```

**5. Pide Aclaraciones**
```
✅ "No entiendo qué significa 'credentials: include'. 
   ¿Puedes explicarlo más simple o con un ejemplo?"
```

---

## 🎯 PASO 5: Seguir las Instrucciones

### La IA te dará instrucciones paso a paso. Por cada paso:

1. **Lee** la instrucción completa
2. **Ejecuta** exactamente lo que dice
3. **Verifica** que funcionó
4. **Reporta** el resultado a la IA
5. **Espera** confirmación antes de continuar

### Ejemplo de conversación ideal:

**IA**: "Primero, crea el archivo index.php con este contenido: [código]"

**Tú**: "✅ Creé index.php en la ruta raíz. El archivo está listo. ¿Continúo?"

**IA**: "Perfecto. Ahora crea la carpeta backend/config..."

**Tú**: "✅ Carpetas creadas. ¿Siguiente paso?"

---

## ⚠️ ERRORES COMUNES Y CÓMO REPORTARLOS

### Error 1: Comando en terminal no funciona

**Reporta así**:
```
Ejecuté: npm install
En: C:\Users\lucho\Desktop\mi-sistema\frontend
Error: [copiar error completo]
```

### Error 2: Archivo no encontrado

**Reporta así**:
```
Intenté acceder a: http://localhost/mi-sistema/backend/api/auth/check_session.php
Respuesta: 404 Not Found
Ubicación del archivo: C:\xampp\htdocs\mi-sistema\backend\api\auth\check_session.php
(adjunta captura si es posible)
```

### Error 3: CORS Error

**Reporta así**:
```
Error en consola del navegador:
[copiar error CORS completo]

Mi cors.php está en: [ruta]
Contenido de cors.php: [pegar código]
```

### Error 4: "No autenticado" en React

**Reporta así**:
```
React dice "Usuario no autenticado"

Verifiqué:
- XAMPP está corriendo ✓
- Puedo acceder al login de DATI ✓
- Me logueo correctamente ✓
- Al ir a mi sistema me dice "no autenticado"

Cookies en DevTools: [adjuntar captura]
```

---

## 📸 CAPTURAS ÚTILES

Si la IA puede ver imágenes, adjunta:

1. **DevTools → Network Tab** mostrando la petición a check_session.php
2. **DevTools → Application → Cookies** mostrando PHPSESSID
3. **Consola del navegador** con errores (si los hay)
4. **Terminal** con errores de npm/php

---

## 💡 TIPS PARA MEJORES RESULTADOS

### ✅ SÍ hacer:
- ✅ Adjuntar INTEGRACION_REACT_DATI.md siempre
- ✅ Completar toda tu información en el prompt
- ✅ Copiar errores exactos
- ✅ Mencionar qué paso estás siguiendo
- ✅ Ser paciente y seguir instrucciones
- ✅ Hacer preguntas si no entiendes

### ❌ NO hacer:
- ❌ Saltar pasos "porque crees que no son necesarios"
- ❌ Decir solo "no funciona" sin detalles
- ❌ Modificar el código sin decirle a la IA
- ❌ Intentar arreglar cosas por tu cuenta sin consultar
- ❌ Impacientarse - la IA está para ayudarte

---

## 🔄 REINICIAR SI ES NECESARIO

Si la conversación se complica o hay muchos errores:

1. **Guarda** lo que ya hiciste (haz backup)
2. **Inicia** nueva conversación
3. **Adjunta** los archivos .md nuevamente
4. **Explica** lo que ya hiciste y dónde te quedaste
5. **Pide** empezar desde ese punto específico

Ejemplo:
```
"Hola, intenté implementar React con DATI siguiendo la documentación 
(adjunta). Completé hasta el paso 7 pero tengo un error en el paso 8 
con check_session.php. ¿Puedes ayudarme desde ahí?"
```

---

## ⏱️ TIEMPO ESTIMADO

- **Preparación**: 10 minutos (completar prompt)
- **Primera conversación**: 30-60 minutos
- **Implementación con guía**: 2-4 horas (según tu nivel)
- **Debug y ajustes**: 1-2 horas

**Total**: ~4-7 horas para tener el sistema funcionando

---

## ✅ CHECKLIST FINAL

Antes de enviar a la IA:

- [ ] Tengo los archivos .md listos
- [ ] Completé TODA mi información en el prompt
- [ ] Marqué qué archivos adjunté
- [ ] Escribí mis preguntas específicas
- [ ] Tengo mi entorno listo (XAMPP, Node, etc.)
- [ ] Tengo tiempo para seguir instrucciones (al menos 1 hora)
- [ ] Estoy listo para compartir errores y código

**¡Todo listo! Ahora envía el prompt a tu IA favorita y empieza la implementación!**

---

## 🆘 SI TODO FALLA

Si después de intentar con la IA sigues teniendo problemas:

1. Revisa la sección "Problemas Comunes" en `ADAPTACION_SISTEMA_EXISTENTE.md`
2. Verifica el Sistema de Becas como referencia: `FICA/MB/`
3. Compara tu código con los ejemplos de `EJEMPLOS_PRACTICOS_REACT.md`
4. Verifica que XAMPP esté corriendo y PHP funcione
5. Verifica que Node.js y npm funcionen: `npm --version`

---

**¡Éxito con tu implementación! 🚀**
