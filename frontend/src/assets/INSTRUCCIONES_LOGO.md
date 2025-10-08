# INSTRUCCIONES PARA AGREGAR EL LOGO DE LA UNSL

## ¿Dónde conseguir el logo oficial?

1. **Sitio web oficial de la UNSL**: https://www.unsl.edu.ar/
2. **Manual de identidad visual** (si está disponible en el sitio)
3. **Contactar a la oficina de comunicación institucional**

## Pasos para agregar el logo:

### 1. Descargar el logo
- Ve al sitio web de la UNSL
- Busca en la sección "Institucional" o "Identidad Visual"
- Descarga la versión **PNG con fondo transparente** si está disponible
- Tamaño recomendado: **200x200 px** o similar (cuadrado)
- Peso máximo: **50 KB** para carga rápida

### 2. Reemplazar el archivo
```bash
# Navega a la carpeta de imágenes
cd C:\xampp\htdocs\au\sistema-aulero\frontend\src\assets\images\

# Reemplaza el archivo placeholder con el logo real
# El archivo debe llamarse exactamente: UNSL_logo.png
```

### 3. Formatos alternativos aceptados
Si no encuentras PNG, estos formatos también funcionarán:
- `.jpg` o `.jpeg` (pero tendrás que editar el import en Header.js)
- `.svg` (vectorial, mejor para escalabilidad)
- `.webp` (más liviano)

### 4. Si cambias el formato del archivo:
Edita el archivo `src/components/Header.js` línea 2:
```javascript
// Cambiar de:
import unslLogo from '../assets/images/UNSL_logo.png';

// A (por ejemplo):
import unslLogo from '../assets/images/UNSL_logo.svg';
```

### 5. Verificar que funciona:
1. Inicia el servidor de desarrollo: `npm start`
2. Ve a http://localhost:3000
3. Deberías ver el logo en la esquina superior izquierda

## Estilos aplicados al logo:

- **Tamaño**: 60x60 px en pantalla
- **Fondo**: Blanco con bordes redondeados
- **Sombra**: Sutil para destacar
- **Hover**: Ligera animación de escala
- **Responsive**: Se reduce a 50px en móviles

## Troubleshooting:

### El logo no aparece:
1. Verifica que el archivo esté en la ruta correcta
2. Verifica que el nombre sea exacto: `UNSL_logo.png`
3. Verifica que el import en Header.js sea correcto
4. Reinicia el servidor de desarrollo

### El logo se ve mal:
1. Verifica que tenga fondo transparente
2. Ajusta el tamaño del archivo original (máximo 200x200px)
3. Comprime la imagen si es muy pesada

### Quieres cambiar el tamaño del logo:
Edita `src/components/Header.css` líneas 35-37:
```css
.unsl-logo {
  width: 80px;    /* Cambiar este valor */
  height: 80px;   /* Cambiar este valor */
  object-fit: contain;
  /* ... resto de estilos ... */
}
```