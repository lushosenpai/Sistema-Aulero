#!/bin/bash
# ============================================================
# SISTEMA AULERO - Crear Backup Automático
# ============================================================

# Colores
GREEN='\033[0;32m'
RED='\033[0;31m'
BLUE='\033[0;34m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

echo -e "${BLUE}"
echo "========================================"
echo "  SISTEMA AULERO - Crear Backup"
echo "========================================"
echo -e "${NC}"

# Crear carpeta de backups si no existe
if [ ! -d "database/backups" ]; then
    mkdir -p "database/backups"
    echo -e "${GREEN}✅ Carpeta de backups creada${NC}"
fi

# Generar nombre de archivo con fecha y hora
fecha=$(date +%Y-%m-%d_%H-%M-%S)
archivo="backup_sistema_aulero_$fecha.sql"

echo -e "📅 Fecha: $fecha"
echo -e "📁 Archivo: $archivo"
echo ""
echo -e "💾 Creando backup de la base de datos..."
echo ""

# Solicitar contraseña de MySQL
read -sp "🔐 Ingrese contraseña de MySQL (root): " password
echo ""

# Crear backup
mysqldump -u root -p"$password" --databases sistema_aulero --add-drop-database --add-drop-table --complete-insert --routines --triggers > "database/backups/$archivo" 2>&1

# Verificar si se creó correctamente
if [ $? -eq 0 ]; then
    echo ""
    echo -e "${GREEN}"
    echo "========================================"
    echo "  ✅ BACKUP CREADO EXITOSAMENTE"
    echo "========================================"
    echo -e "${NC}"
    echo ""
    echo -e "📂 Ubicación: database/backups/$archivo"
    
    # Mostrar tamaño del archivo
    size=$(du -h "database/backups/$archivo" | cut -f1)
    echo -e "📊 Tamaño: $size"
    
    # Contar archivos de backup
    count=$(ls -1 database/backups/*.sql 2>/dev/null | wc -l)
    echo -e "📦 Total de backups: $count"
    
    echo ""
    echo -e "${YELLOW}💡 Tip: Guarda este backup en un lugar seguro${NC}"
    echo -e "${YELLOW}   (USB, nube, otro servidor)${NC}"
else
    echo ""
    echo -e "${RED}"
    echo "========================================"
    echo "  ❌ ERROR AL CREAR BACKUP"
    echo "========================================"
    echo -e "${NC}"
    echo ""
    echo "Posibles causas:"
    echo "- MySQL no está iniciado"
    echo "- Base de datos 'sistema_aulero' no existe"
    echo "- Contraseña incorrecta"
    echo "- Permisos insuficientes"
    echo ""
    echo "Soluciones:"
    echo "1. Verificar que MySQL esté corriendo: sudo systemctl status mysql"
    echo "2. Iniciar MySQL: sudo systemctl start mysql"
    echo "3. Verificar que la BD existe: mysql -u root -p -e 'SHOW DATABASES;'"
fi

echo ""
echo "========================================"
read -p "Presione Enter para continuar..."
