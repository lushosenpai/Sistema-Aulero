const express = require('express');
const router = express.Router();
const db = require('../config/database');

// GET /api/aulas - Obtener todas las aulas
router.get('/', async (req, res) => {
  try {
    const result = await db.query(`
      SELECT 
        id,
        nombre,
        capacidad,
        edificio,
        piso,
        tipo_aula,
        equipamiento
      FROM aulas 
      ORDER BY edificio ASC, nombre ASC
    `);
    
    res.json({
      success: true,
      data: result.rows,
      count: result.rows.length
    });
  } catch (error) {
    console.error('Error al obtener aulas:', error);
    res.status(500).json({
      success: false,
      error: 'Error al obtener las aulas',
      message: error.message
    });
  }
});

// GET /api/aulas/:id - Obtener aula por ID
router.get('/:id', async (req, res) => {
  try {
    const { id } = req.params;
    const result = await db.query(`
      SELECT 
        id,
        nombre,
        capacidad,
        edificio,
        piso,
        tipo_aula,
        equipamiento
      FROM aulas 
      WHERE id = ?
    `, [id]);
    
    if (result.rows.length === 0) {
      return res.status(404).json({
        success: false,
        error: 'Aula no encontrada'
      });
    }
    
    res.json({
      success: true,
      data: result.rows[0]
    });
  } catch (error) {
    console.error('Error al obtener aula:', error);
    res.status(500).json({
      success: false,
      error: 'Error al obtener el aula',
      message: error.message
    });
  }
});

// POST /api/aulas - Crear nueva aula
router.post('/', async (req, res) => {
  try {
    const { 
      nombre, 
      capacidad, 
      edificio, 
      piso, 
      tipo, 
      tiene_proyector, 
      tiene_computadoras, 
      tiene_pizarra_digital,
      activa 
    } = req.body;

    // Validaciones
    if (!nombre || !capacidad || !edificio) {
      return res.status(400).json({
        success: false,
        error: 'Nombre, capacidad y edificio son requeridos'
      });
    }

    // Crear objeto de equipamiento
    const equipamiento = JSON.stringify({
      proyector: tiene_proyector || false,
      computadoras: tiene_computadoras || false,
      pizarra_digital: tiene_pizarra_digital || false
    });

    const result = await db.query(`
      INSERT INTO aulas (nombre, capacidad, edificio, piso, tipo_aula, equipamiento, activa)
      VALUES (?, ?, ?, ?, ?, ?, ?)
    `, [
      nombre, 
      capacidad, 
      edificio, 
      piso || '', 
      tipo || 'aula', 
      equipamiento,
      activa !== false
    ]);

    res.status(201).json({
      success: true,
      message: 'Aula creada exitosamente',
      data: {
        id: result.insertId,
        nombre,
        capacidad,
        edificio,
        piso,
        tipo,
        tiene_proyector,
        tiene_computadoras,
        tiene_pizarra_digital,
        activa
      }
    });
  } catch (error) {
    console.error('Error al crear aula:', error);
    res.status(500).json({
      success: false,
      error: 'Error al crear el aula',
      message: error.message
    });
  }
});

// PUT /api/aulas/:id - Actualizar aula
router.put('/:id', async (req, res) => {
  try {
    const { id } = req.params;
    const { 
      nombre, 
      capacidad, 
      edificio, 
      piso, 
      tipo, 
      tiene_proyector, 
      tiene_computadoras, 
      tiene_pizarra_digital,
      activa 
    } = req.body;

    // Verificar que el aula existe
    const checkResult = await db.query('SELECT id FROM aulas WHERE id = ?', [id]);
    if (checkResult.rows.length === 0) {
      return res.status(404).json({
        success: false,
        error: 'Aula no encontrada'
      });
    }

    // Crear objeto de equipamiento
    const equipamiento = JSON.stringify({
      proyector: tiene_proyector || false,
      computadoras: tiene_computadoras || false,
      pizarra_digital: tiene_pizarra_digital || false
    });

    await db.query(`
      UPDATE aulas 
      SET nombre = ?,
          capacidad = ?,
          edificio = ?,
          piso = ?,
          tipo_aula = ?,
          equipamiento = ?,
          activa = ?
      WHERE id = ?
    `, [
      nombre, 
      capacidad, 
      edificio, 
      piso || '', 
      tipo || 'aula', 
      equipamiento,
      activa !== false,
      id
    ]);

    res.json({
      success: true,
      message: 'Aula actualizada exitosamente',
      data: {
        id,
        nombre,
        capacidad,
        edificio,
        piso,
        tipo,
        tiene_proyector,
        tiene_computadoras,
        tiene_pizarra_digital,
        activa
      }
    });
  } catch (error) {
    console.error('Error al actualizar aula:', error);
    res.status(500).json({
      success: false,
      error: 'Error al actualizar el aula',
      message: error.message
    });
  }
});

// DELETE /api/aulas/:id - Eliminar aula
router.delete('/:id', async (req, res) => {
  try {
    const { id } = req.params;

    // Verificar que el aula existe
    const checkResult = await db.query('SELECT id FROM aulas WHERE id = ?', [id]);
    if (checkResult.rows.length === 0) {
      return res.status(404).json({
        success: false,
        error: 'Aula no encontrada'
      });
    }

    // Verificar si hay horarios usando esta aula
    const horariosResult = await db.query(
      'SELECT COUNT(*) as count FROM horarios WHERE aula_id = ?',
      [id]
    );
    
    if (horariosResult.rows[0].count > 0) {
      return res.status(400).json({
        success: false,
        error: 'No se puede eliminar el aula porque tiene horarios asignados',
        message: 'Primero elimine los horarios asociados a esta aula'
      });
    }

    // Verificar si hay reservas usando esta aula
    const reservasResult = await db.query(
      'SELECT COUNT(*) as count FROM reservas WHERE aula_id = ?',
      [id]
    );
    
    if (reservasResult.rows[0].count > 0) {
      return res.status(400).json({
        success: false,
        error: 'No se puede eliminar el aula porque tiene reservas asociadas',
        message: 'Primero elimine o cancele las reservas asociadas a esta aula'
      });
    }

    await db.query('DELETE FROM aulas WHERE id = ?', [id]);

    res.json({
      success: true,
      message: 'Aula eliminada exitosamente'
    });
  } catch (error) {
    console.error('Error al eliminar aula:', error);
    res.status(500).json({
      success: false,
      error: 'Error al eliminar el aula',
      message: error.message
    });
  }
});

module.exports = router;