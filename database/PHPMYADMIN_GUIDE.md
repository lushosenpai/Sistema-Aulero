# Instrucciones para phpMyAdmin

## Configuración Inicial

### 1. Acceder a phpMyAdmin
1. Abrir `http://localhost/phpmyadmin`
2. Usar credenciales de MySQL (por defecto: root sin contraseña)

### 2. Crear Base de Datos
1. Clic en "Nueva" en el panel izquierdo
2. Nombre: `aulero_universitario`
3. Cotejamiento: `utf8mb4_spanish_ci`
4. Clic en "Crear"

### 3. Importar Esquema
1. Seleccionar la base de datos `aulero_universitario`
2. Ir a la pestaña "Importar"
3. Seleccionar archivo `schema.sql`
4. Verificar que el formato sea "SQL"
5. Clic en "Continuar"

### 4. Importar Datos de Ejemplo
1. Si ya hay datos: Ir a pestaña "Importar" y seleccionar `clean_data.sql` primero
2. Después ir a "Importar" y seleccionar `sample_data.sql`
3. Clic en "Continuar"

## Solución de Problemas Comunes

### Error de Entrada Duplicada
Si aparece `#1062 - Entrada duplicada`:
1. Ejecutar primero `clean_data.sql` para limpiar datos existentes
2. Después ejecutar `sample_data.sql`

### Error de Codificación
Si aparecen caracteres extraños:
1. Verificar que la base de datos use `utf8mb4_spanish_ci`
2. En phpMyAdmin ir a "Operaciones" → "Cotejamiento" → Cambiar a `utf8mb4_spanish_ci`

### Error de Clave Foránea
Si aparecen errores de claves foráneas:
1. Verificar que todas las tablas se crearon correctamente con `schema.sql`
2. Usar `clean_data.sql` para resetear y después `sample_data.sql`

## Verificación de Instalación

### Verificar Tablas Creadas
```sql
SHOW TABLES;
```
Deberías ver: carreras, materias, horarios, profesores, aulas

### Verificar Datos
```sql
SELECT COUNT(*) as total_carreras FROM carreras;
SELECT COUNT(*) as total_materias FROM materias;
SELECT COUNT(*) as total_horarios FROM horarios;
```

### Verificar Estructura
```sql
DESCRIBE carreras;
DESCRIBE materias;
DESCRIBE horarios;
```

## Configuración del Backend

### Variables de Entorno
Verificar en `.env`:
```
DB_HOST=localhost
DB_PORT=3306
DB_USER=root
DB_PASSWORD=
DB_NAME=aulero_universitario
```

### Probar Conexión
Desde el directorio del backend:
```bash
npm test
```

O iniciar el servidor:
```bash
npm start
```

## Mantenimiento

### Backup de Datos
1. En phpMyAdmin, seleccionar la base de datos
2. Ir a "Exportar"
3. Seleccionar formato SQL
4. Descargar archivo

### Restaurar Backup
1. Usar `clean_data.sql` para limpiar
2. Importar el archivo de backup

### Agregar Nuevos Datos
Para agregar datos manualmente:
1. Ir a la tabla correspondiente
2. Clic en "Insertar"
3. Llenar formulario
4. Guardar

## URLs Importantes

- phpMyAdmin: `http://localhost/phpmyadmin`
- Backend API: `http://localhost:3001`
- Frontend: `http://localhost:3000`

## Comandos Útiles SQL

### Limpiar una tabla específica:
```sql
TRUNCATE TABLE nombre_tabla;
```

### Ver datos de una tabla:
```sql
SELECT * FROM nombre_tabla LIMIT 10;
```

### Buscar horarios por día:
```sql
SELECT h.*, m.nombre as materia, p.nombre as profesor 
FROM horarios h 
JOIN materias m ON h.materia_id = m.id 
JOIN profesores p ON h.profesor_id = p.id 
WHERE h.dia = 'Lunes';
```

### Buscar por carrera:
```sql
SELECT h.*, m.nombre as materia, c.nombre as carrera
FROM horarios h 
JOIN materias m ON h.materia_id = m.id 
JOIN carreras c ON m.carrera_id = c.id 
WHERE c.codigo = 'IS';
```