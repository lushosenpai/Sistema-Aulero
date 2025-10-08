const express = require('express');
const router = express.Router();
const db = require('../config/database');

// GET /api/carreras - Obtener todas las carreras
router.get('/', async (req, res) => {
  try {
    const result = await db.query(`
      SELECT 
        id,
        nombre,
        codigo,
        duracion_anios,
        facultad
      FROM carreras 
      ORDER BY nombre ASC
    `);
    
    res.json({
      success: true,
      data: result.rows,
      count: result.rows.length
    });
  } catch (error) {
    console.error('Error al obtener carreras:', error);
    res.status(500).json({
      success: false,
      error: 'Error al obtener las carreras',
      message: error.message
    });
  }
});

// GET /api/carreras/:id - Obtener carrera por ID
router.get('/:id', async (req, res) => {
  try {
    const { id } = req.params;
    const result = await db.query(`
      SELECT 
        id,
        nombre,
        codigo,
        duracion_anios,
        facultad
      FROM carreras 
      WHERE id = ?
    `, [id]);
    
    if (result.rows.length === 0) {
      return res.status(404).json({
        success: false,
        error: 'Carrera no encontrada'
      });
    }
    
    res.json({
      success: true,
      data: result.rows[0]
    });
  } catch (error) {
    console.error('Error al obtener carrera:', error);
    res.status(500).json({
      success: false,
      error: 'Error al obtener la carrera',
      message: error.message
    });
  }
});

module.exports = router;