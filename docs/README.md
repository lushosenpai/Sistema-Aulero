# 📚 Documentación - Sistema de Gestión de Horarios UNSL

> Índice completo de toda la documentación técnica y guías del sistema.

---

## 🚀 Inicio Rápido

- **[../QUICK_START_NEW.md](../QUICK_START_NEW.md)** - Guía de inicio rápido con scripts automáticos
- **[../README.md](../README.md)** - Documentación general del proyecto

---

## 📖 Documentación de Usuario

### Guías Principales
- **[MANUAL_USUARIO_COMPLETO.md](MANUAL_USUARIO_COMPLETO.md)**  
  Guía detallada para usuarios finales con capturas de pantalla e instrucciones paso a paso.

### Credenciales de Acceso
- **[CREDENCIALES.md](CREDENCIALES.md)**  
  Credenciales de acceso para diferentes roles de usuario.
  
- **[CREDENCIALES_DOCENTE.md](CREDENCIALES_DOCENTE.md)**  
  Información específica para docentes.

---

## 🔧 Documentación Técnica

### Arquitectura y API
- **[DOCUMENTACION_TECNICA_AUTH.md](DOCUMENTACION_TECNICA_AUTH.md)**  
  Arquitectura completa del sistema de autenticación, endpoints API, estructura de datos.

- **[REFERENCIA_CAMPOS.md](REFERENCIA_CAMPOS.md)**  
  Referencia completa de campos, tablas de base de datos y endpoints API.

### Implementación
- **[IMPLEMENTACION_COMPLETADA.md](IMPLEMENTACION_COMPLETADA.md)**  
  Resumen de la implementación completa del sistema, componentes creados y estado actual.

### Permisos y Seguridad
- **[PERMISOS_POR_ROL.md](PERMISOS_POR_ROL.md)**  
  Matriz detallada de permisos por rol de usuario (Invitado, Estudiante, Docente, Administrador).

---

## 🎯 Guías de Funcionalidades

### Integración DATI
- **[INTEGRACION_DATI.md](INTEGRACION_DATI.md)**  
  Integración con el Sistema DATI, sincronización de datos y funcionalidades.

### Sistema de Reservas
- **[GUIA_IMPLEMENTACION_RESERVAS.md](GUIA_IMPLEMENTACION_RESERVAS.md)**  
  Guía completa del sistema de reservas de aulas.

- **[RESERVAS_MEJORADAS.md](RESERVAS_MEJORADAS.md)**  
  Mejoras implementadas en el sistema de reservas.

### Filtros y Búsquedas
- **[FILTRO_FACULTADES_CARRERAS.md](FILTRO_FACULTADES_CARRERAS.md)**  
  Implementación de filtros jerárquicos por facultad, carrera y año.

### Carga de Datos
- **[SOLUCION_CARGA_MATERIAS.md](SOLUCION_CARGA_MATERIAS.md)**  
  Guía para la carga masiva de materias y horarios.

---

## 🆕 Nuevas Funcionalidades

- **[NUEVAS_FUNCIONALIDADES.md](NUEVAS_FUNCIONALIDADES.md)**  
  Changelog detallado de todas las funcionalidades implementadas por versión.

---

## 🔧 Solución de Problemas

- **[TROUBLESHOOTING_MODAL_HORARIOS.md](TROUBLESHOOTING_MODAL_HORARIOS.md)**  
  Solución a errores comunes en la visualización de horarios.

---

## 💾 Base de Datos

### Guías de Base de Datos
- **[../database/PHPMYADMIN_GUIDE.md](../database/PHPMYADMIN_GUIDE.md)**  
  Guía paso a paso para configurar la base de datos con phpMyAdmin.

### Scripts SQL
- **[../database/schema.sql](../database/schema.sql)** - Esquema completo de la base de datos
- **[../database/auth_system.sql](../database/auth_system.sql)** - Sistema de autenticación
- **[../database/adaptar/](../database/adaptar/)** - Scripts de adaptación por carrera

---

## 🛠️ Para Desarrolladores

### Guías de Implementación con IA
- **[../implementacion/GUIA_USO_PROMPT_IA.md](../implementacion/GUIA_USO_PROMPT_IA.md)**  
  Guía para usar prompts de IA en el desarrollo.

- **[../implementacion/INICIO_CON_IA.md](../implementacion/INICIO_CON_IA.md)**  
  Cómo iniciar el desarrollo con asistencia de IA.

- **[../implementacion/PROMPT_PARA_IA.md](../implementacion/PROMPT_PARA_IA.md)**  
  Prompts útiles para IA.

---

## 📊 Estructura de Documentación

```
docs/
├── README.md (este archivo)
├── 👤 Usuario
│   ├── MANUAL_USUARIO_COMPLETO.md
│   ├── CREDENCIALES.md
│   └── CREDENCIALES_DOCENTE.md
├── 🔧 Técnica
│   ├── DOCUMENTACION_TECNICA_AUTH.md
│   ├── REFERENCIA_CAMPOS.md
│   ├── IMPLEMENTACION_COMPLETADA.md
│   └── PERMISOS_POR_ROL.md
├── 🎯 Funcionalidades
│   ├── INTEGRACION_DATI.md
│   ├── GUIA_IMPLEMENTACION_RESERVAS.md
│   ├── RESERVAS_MEJORADAS.md
│   ├── FILTRO_FACULTADES_CARRERAS.md
│   ├── SOLUCION_CARGA_MATERIAS.md
│   └── NUEVAS_FUNCIONALIDADES.md
└── 🔧 Troubleshooting
    └── TROUBLESHOOTING_MODAL_HORARIOS.md
```

---

## 🔍 Búsqueda Rápida

### Por Tema

**Autenticación:**
- [DOCUMENTACION_TECNICA_AUTH.md](DOCUMENTACION_TECNICA_AUTH.md)
- [PERMISOS_POR_ROL.md](PERMISOS_POR_ROL.md)
- [CREDENCIALES.md](CREDENCIALES.md)

**Reservas:**
- [GUIA_IMPLEMENTACION_RESERVAS.md](GUIA_IMPLEMENTACION_RESERVAS.md)
- [RESERVAS_MEJORADAS.md](RESERVAS_MEJORADAS.md)

**Horarios:**
- [MANUAL_USUARIO_COMPLETO.md](MANUAL_USUARIO_COMPLETO.md)
- [TROUBLESHOOTING_MODAL_HORARIOS.md](TROUBLESHOOTING_MODAL_HORARIOS.md)

**Base de Datos:**
- [REFERENCIA_CAMPOS.md](REFERENCIA_CAMPOS.md)
- [../database/PHPMYADMIN_GUIDE.md](../database/PHPMYADMIN_GUIDE.md)

**Integración:**
- [INTEGRACION_DATI.md](INTEGRACION_DATI.md)
- [FILTRO_FACULTADES_CARRERAS.md](FILTRO_FACULTADES_CARRERAS.md)

---

## 📝 Notas

- Toda la documentación está actualizada a la versión 1.0.0 del sistema
- Los archivos están en formato Markdown (.md) para fácil lectura
- Se recomienda leer primero el README principal y QUICK_START_NEW.md
- Para desarrolladores, revisar DOCUMENTACION_TECNICA_AUTH.md

---

**Última actualización:** Octubre 2025  
**Versión del sistema:** 1.0.0
