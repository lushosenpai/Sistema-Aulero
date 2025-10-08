const express = require('express');
const router = express.Router();
const db = require('../config/database');

// GET /api/materias - Obtener materias (con filtro opcional por carrera)
router.get('/', async (req, res) => {
  try {
    const { carrera_id, anio, cuatrimestre } = req.query;
    
    let query = `
      SELECT 
        m.id,
        m.nombre,
        m.codigo,
        m.anio,
        m.cuatrimestre,
        m.horas_semanales,
        m.carrera_id,
        c.nombre as carrera_nombre
      FROM materias m
      JOIN carreras c ON m.carrera_id = c.id
      WHERE 1=1
    `;
    
    const params = [];
    let paramIndex = 1;
    
    if (carrera_id) {
      query += ` AND m.carrera_id = ?`;
      params.push(carrera_id);
    }
    
    if (anio) {
      query += ` AND m.anio = ?`;
      params.push(anio);
    }
    
    if (cuatrimestre) {
      // Incluir materias del cuatrimestre específico Y materias anuales
      // Las materias anuales se identifican por tener 'ANUAL' en el código o nombre
      query += ` AND (m.cuatrimestre = ? OR m.codigo LIKE '%ANUAL%' OR m.nombre LIKE '%Anual%')`;
      params.push(cuatrimestre);
    }
    
    query += ` ORDER BY m.anio ASC, m.cuatrimestre ASC, m.nombre ASC`;
    
    const result = await db.query(query, params);
    
    res.json({
      success: true,
      data: result.rows,
      count: result.rows.length,
      filters: { carrera_id, anio, cuatrimestre }
    });
  } catch (error) {
    console.error('Error al obtener materias:', error);
    res.status(500).json({
      success: false,
      error: 'Error al obtener las materias',
      message: error.message
    });
  }
});

// GET /api/materias/search - Buscar materias por nombre o código
router.get('/search', async (req, res) => {
  try {
    const { q, carrera_id } = req.query;
    
    if (!q || q.length < 2) {
      return res.status(400).json({
        success: false,
        error: 'El término de búsqueda debe tener al menos 2 caracteres'
      });
    }
    
    let query = `
      SELECT 
        m.id,
        m.nombre,
        m.codigo,
        m.anio,
        m.cuatrimestre,
        c.nombre as carrera_nombre
      FROM materias m
      JOIN carreras c ON m.carrera_id = c.id
      WHERE (LOWER(m.nombre) LIKE LOWER(?) OR LOWER(m.codigo) LIKE LOWER(?))
    `;
    
    const params = [`%${q}%`, `%${q}%`];
    
    if (carrera_id) {
      query += ` AND m.carrera_id = ?`;
      params.push(carrera_id);
    }
    
    query += ` ORDER BY m.nombre ASC LIMIT 20`;
    
    const result = await db.query(query, params);
    
    res.json({
      success: true,
      data: result.rows,
      count: result.rows.length,
      query: q
    });
  } catch (error) {
    console.error('Error al buscar materias:', error);
    res.status(500).json({
      success: false,
      error: 'Error al buscar materias',
      message: error.message
    });
  }
});

// GET /api/materias/:id - Obtener materia por ID
router.get('/:id', async (req, res) => {
  try {
    const { id } = req.params;
    const result = await db.query(`
      SELECT 
        m.id,
        m.nombre,
        m.codigo,
        m.anio,
        m.cuatrimestre,
        m.horas_semanales,
        m.carrera_id,
        m.tipo,
        c.nombre as carrera_nombre
      FROM materias m
      JOIN carreras c ON m.carrera_id = c.id
      WHERE m.id = ?
    `, [id]);
    
    if (result.rows.length === 0) {
      return res.status(404).json({
        success: false,
        error: 'Materia no encontrada'
      });
    }
    
    res.json({
      success: true,
      data: result.rows[0]
    });
  } catch (error) {
    console.error('Error al obtener materia:', error);
    res.status(500).json({
      success: false,
      error: 'Error al obtener la materia',
      message: error.message
    });
  }
});

// POST /api/materias - Crear nueva materia
router.post('/', async (req, res) => {
  try {
    const { 
      codigo, 
      nombre, 
      carrera_id, 
      anio, 
      cuatrimestre, 
      horas_semanales, 
      tipo 
    } = req.body;

    // Validaciones
    if (!codigo || !nombre || !carrera_id || !anio || !cuatrimestre) {
      return res.status(400).json({
        success: false,
        error: 'Código, nombre, carrera, año y cuatrimestre son requeridos'
      });
    }

    // Verificar que la carrera existe
    const carreraResult = await db.query('SELECT id FROM carreras WHERE id = ?', [carrera_id]);
    if (carreraResult.rows.length === 0) {
      return res.status(400).json({
        success: false,
        error: 'La carrera especificada no existe'
      });
    }

    // Verificar que no exista otra materia con el mismo código
    const checkResult = await db.query(
      'SELECT id FROM materias WHERE codigo = ? AND carrera_id = ?',
      [codigo, carrera_id]
    );
    if (checkResult.rows.length > 0) {
      return res.status(400).json({
        success: false,
        error: 'Ya existe una materia con ese código en esta carrera'
      });
    }

    const result = await db.query(`
      INSERT INTO materias (codigo, nombre, carrera_id, anio, cuatrimestre, horas_semanales, tipo)
      VALUES (?, ?, ?, ?, ?, ?, ?)
    `, [
      codigo, 
      nombre, 
      carrera_id, 
      anio, 
      cuatrimestre, 
      horas_semanales || 4, 
      tipo || 'obligatoria'
    ]);

    res.status(201).json({
      success: true,
      message: 'Materia creada exitosamente',
      data: {
        id: result.insertId,
        codigo,
        nombre,
        carrera_id,
        anio,
        cuatrimestre,
        horas_semanales,
        tipo
      }
    });
  } catch (error) {
    console.error('Error al crear materia:', error);
    res.status(500).json({
      success: false,
      error: 'Error al crear la materia',
      message: error.message
    });
  }
});

// PUT /api/materias/:id - Actualizar materia
router.put('/:id', async (req, res) => {
  try {
    const { id } = req.params;
    const { 
      codigo, 
      nombre, 
      carrera_id, 
      anio, 
      cuatrimestre, 
      horas_semanales, 
      tipo 
    } = req.body;

    // Verificar que la materia existe
    const checkResult = await db.query('SELECT id FROM materias WHERE id = ?', [id]);
    if (checkResult.rows.length === 0) {
      return res.status(404).json({
        success: false,
        error: 'Materia no encontrada'
      });
    }

    // Verificar que no exista otra materia con el mismo código (excluyendo la actual)
    const duplicateResult = await db.query(
      'SELECT id FROM materias WHERE codigo = ? AND carrera_id = ? AND id != ?',
      [codigo, carrera_id, id]
    );
    if (duplicateResult.rows.length > 0) {
      return res.status(400).json({
        success: false,
        error: 'Ya existe otra materia con ese código en esta carrera'
      });
    }

    await db.query(`
      UPDATE materias 
      SET codigo = ?,
          nombre = ?,
          carrera_id = ?,
          anio = ?,
          cuatrimestre = ?,
          horas_semanales = ?,
          tipo = ?
      WHERE id = ?
    `, [
      codigo, 
      nombre, 
      carrera_id, 
      anio, 
      cuatrimestre, 
      horas_semanales || 4, 
      tipo || 'obligatoria',
      id
    ]);

    res.json({
      success: true,
      message: 'Materia actualizada exitosamente',
      data: {
        id,
        codigo,
        nombre,
        carrera_id,
        anio,
        cuatrimestre,
        horas_semanales,
        tipo
      }
    });
  } catch (error) {
    console.error('Error al actualizar materia:', error);
    res.status(500).json({
      success: false,
      error: 'Error al actualizar la materia',
      message: error.message
    });
  }
});

// DELETE /api/materias/:id - Eliminar materia
router.delete('/:id', async (req, res) => {
  try {
    const { id } = req.params;

    // Verificar que la materia existe
    const checkResult = await db.query('SELECT id FROM materias WHERE id = ?', [id]);
    if (checkResult.rows.length === 0) {
      return res.status(404).json({
        success: false,
        error: 'Materia no encontrada'
      });
    }

    // Verificar si hay horarios usando esta materia
    const horariosResult = await db.query(
      'SELECT COUNT(*) as count FROM horarios WHERE materia_id = ?',
      [id]
    );
    
    if (horariosResult.rows[0].count > 0) {
      return res.status(400).json({
        success: false,
        error: 'No se puede eliminar la materia porque tiene horarios asignados',
        message: 'Primero elimine los horarios asociados a esta materia'
      });
    }

    await db.query('DELETE FROM materias WHERE id = ?', [id]);

    res.json({
      success: true,
      message: 'Materia eliminada exitosamente'
    });
  } catch (error) {
    console.error('Error al eliminar materia:', error);
    res.status(500).json({
      success: false,
      error: 'Error al eliminar la materia',
      message: error.message
    });
  }
});

module.exports = router;