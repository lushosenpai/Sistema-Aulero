# 📦 Carpeta de Backups

Esta carpeta contiene los backups de la base de datos del Sistema Aulero.

## 📋 Contenido

Los archivos de backup se generan con el siguiente formato:
```
backup_sistema_aulero_YYYY-MM-DD_HH-MM-SS.sql
```

Ejemplo:
```
backup_sistema_aulero_2025-10-09_14-30-45.sql
backup_sistema_aulero_2025-10-09_18-20-12.sql
```

## 🔧 Uso

### Crear nuevo backup:
```bash
# Windows
cd ..
crear-backup.bat

# Linux/Mac
cd ..
./crear-backup.sh
```

### Restaurar un backup:
```bash
# Windows
cd ..
restaurar-backup.bat

# Linux/Mac
mysql -u root -p sistema_aulero < backups/archivo.sql
```

## 📌 Notas Importantes

- **No editar manualmente** los archivos de backup
- **Guardar copias** en ubicaciones seguras (USB, nube, etc.)
- **Eliminar backups antiguos** periódicamente para ahorrar espacio
- Los backups contienen **toda la estructura y datos** de la base de datos

## 🔐 Seguridad

⚠️ Los backups pueden contener información sensible:
- Datos de usuarios
- Contraseñas encriptadas
- Información académica

**No compartir backups públicamente**

## 📊 Tamaño Estimado

Backup típico: 50 KB - 5 MB (dependiendo de la cantidad de datos)

## 🗑️ Limpieza

Se recomienda mantener solo los últimos 10-15 backups más recientes.

Para eliminar backups antiguos:
```bash
# Windows
del backup_sistema_aulero_2024-*.sql

# Linux/Mac
rm backup_sistema_aulero_2024-*.sql
```

---

**Sistema Aulero - UNSL**  
*Última actualización: 9 de Octubre, 2025*
