#!/usr/bin/env python3
"""
Script Automatizado para Generar TODOS los Scripts de Migración FICA
Genera scripts 14-23 con TODAS las materias de las 10 carreras restantes
"""

import re
import os

# Mapeo de códigos de carrera
CARRERA_MAPPING = {
    'IAGR': 'Ingeniería Agronómica',
    'IE': 'Ingeniería Electrónica',
    'IEM': 'Ingeniería Electromecánica',
    'II': 'Ingeniería Industrial',
    'IM': 'Ingeniería Mecatrónica',
    'LBRO': 'Licenciatura en Bromatología',
    'IQ': 'Ingeniería Química',
    'BRO': 'Bromatología',
    'TUAI': 'Tec. Univ. Automatización Industrial',
    'TUMI': 'Tec. Univ. Mantenimiento Industrial'
}

# Orden de carreras para generar scripts 14-23
CARRERAS_ORDEN = ['IM', 'IAGR', 'IE', 'LBRO', 'II', 'IEM', 'IQ', 'BRO', 'TUMI', 'TUAI']

def leer_fica_asignaturas():
    """Lee el archivo FICA_asignaturas.sql y extrae todas las materias"""
    with open('FICA_asignaturas.sql', 'r', encoding='utf-8') as f:
        contenido = f.read()
    
    # Regex para extraer INSERTs
    pattern = r"INSERT INTO `FICA_asignaturas`.*?VALUES\((\d+), '([^']+)', '([^']+)', '([^']*)', (\d+), '[^']+', '([^']+)', 'FICA'\)"
    
    materias_por_carrera = {}
    for match in re.finditer(pattern, contenido):
        id_asig, num, nombre, anio, cuatrim, carrera = match.groups()
        cuatrim = int(cuatrim)
        
        if carrera not in materias_por_carrera:
            materias_por_carrera[carrera] = []
        
        # Convertir cuatrimestre 0 a 1 (materias anuales)
        if cuatrim == 0:
            cuatrim = 1
        
        # Limpiar año académico vacío
        if anio == '':
            anio = '0'
        
        materias_por_carrera[carrera].append({
            'codigo': num,
            'nombre': nombre,
            'anio': anio,
            'cuatrimestre': cuatrim
        })
    
    return materias_por_carrera

def generar_script_carrera(carrera_codigo, materias, numero_script):
    """Genera un script SQL completo para una carrera"""
    
    carrera_nombre = CARRERA_MAPPING.get(carrera_codigo, carrera_codigo)
    cantidad = len(materias)
    
    # Header
    script = f"""-- ============================================================
-- SCRIPT {numero_script:02d}: MIGRACIÓN COMPLETA DE MATERIAS
-- Carrera: {carrera_nombre} ({carrera_codigo})
-- Total materias: {cantidad}
-- ============================================================

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- Eliminar materias existentes de esta carrera para evitar duplicados
DELETE FROM materias 
WHERE carrera_id = (SELECT id FROM carreras WHERE codigo = '{carrera_codigo}' LIMIT 1);

"""
    
    # Generar INSERTs
    for i, materia in enumerate(materias, 1):
        nombre = materia['nombre'].replace("'", "''")  # Escapar comillas
        codigo = materia['codigo']
        anio = materia['anio'] if materia['anio'] != '0' else '1'
        cuatrim = materia['cuatrimestre']
        
        script += f"""-- {i}/{cantidad}: {materia['nombre']}
INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id)
SELECT '{nombre}', '{codigo}', {anio}, {cuatrim}, c.id
FROM carreras c
WHERE c.codigo = '{carrera_codigo}'
  AND NOT EXISTS (
    SELECT 1 FROM materias m2 
    WHERE m2.codigo = '{codigo}' 
      AND m2.carrera_id = c.id
  )
LIMIT 1;

"""
    
    # Footer con verificación
    script += f"""
SET FOREIGN_KEY_CHECKS = 1;

-- ============================================================
-- VERIFICACIÓN: {carrera_nombre}
-- ============================================================

-- Contar materias insertadas
SELECT 
    '{carrera_codigo}' as codigo_carrera,
    COUNT(*) as total_materias,
    '{cantidad}' as esperado
FROM materias m
JOIN carreras c ON m.carrera_id = c.id
WHERE c.codigo = '{carrera_codigo}';

-- Distribución por año
SELECT 
    anio,
    COUNT(*) as cantidad
FROM materias m
JOIN carreras c ON m.carrera_id = c.id
WHERE c.codigo = '{carrera_codigo}'
GROUP BY anio
ORDER BY anio;

-- Distribución por cuatrimestre
SELECT 
    CASE cuatrimestre 
        WHEN 1 THEN '1er Cuatrimestre'
        WHEN 2 THEN '2do Cuatrimestre'
        ELSE 'Anual'
    END as periodo,
    COUNT(*) as cantidad
FROM materias m
JOIN carreras c ON m.carrera_id = c.id
WHERE c.codigo = '{carrera_codigo}'
GROUP BY cuatrimestre
ORDER BY cuatrimestre;

-- ============================================================
-- ✅ Script {numero_script:02d} completado: {carrera_nombre}
-- ============================================================
"""
    
    return script

def main():
    """Función principal"""
    print("🚀 Generador Automático de Scripts FICA")
    print("=" * 60)
    
    # Leer materias
    print("\n📖 Leyendo FICA_asignaturas.sql...")
    materias = leer_fica_asignaturas()
    
    print(f"\n✅ Materias cargadas para {len(materias)} carreras:")
    for carrera, lista in materias.items():
        print(f"   - {carrera}: {len(lista)} materias")
    
    # Generar scripts 14-23
    print("\n🔧 Generando scripts SQL...")
    numero_script = 14
    
    for carrera_codigo in CARRERAS_ORDEN:
        if carrera_codigo not in materias:
            print(f"   ⚠️  {carrera_codigo}: No encontrada en fuente")
            continue
        
        carrera_nombre = CARRERA_MAPPING.get(carrera_codigo, carrera_codigo)
        cant_materias = len(materias[carrera_codigo])
        
        # Generar script
        script_contenido = generar_script_carrera(
            carrera_codigo,
            materias[carrera_codigo],
            numero_script
        )
        
        # Guardar archivo
        nombre_archivo = f"{numero_script:02d}_adaptar_{carrera_codigo}_materias.sql"
        with open(nombre_archivo, 'w', encoding='utf-8') as f:
            f.write(script_contenido)
        
        print(f"   ✅ Script {numero_script:02d}: {carrera_nombre} ({cant_materias} materias) → {nombre_archivo}")
        numero_script += 1
    
    print("\n" + "=" * 60)
    print("🎉 ¡GENERACIÓN COMPLETA!")
    print(f"   - 10 scripts creados (14-23)")
    print(f"   - Todas las carreras FICA incluidas")
    print(f"   - Listo para importar en phpMyAdmin")
    print("=" * 60)

if __name__ == '__main__':
    main()
