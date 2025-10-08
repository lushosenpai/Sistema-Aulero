const express = require('express');
const router = express.Router();
const db = require('../config/database');

// GET /api/profesores - Obtener todos los profesores
router.get('/', async (req, res) => {
  try {
    const result = await db.query(`
      SELECT 
        id,
        nombre,
        apellido,
        email,
        telefono,
        departamento,
        titulo
      FROM profesores 
      ORDER BY apellido ASC, nombre ASC
    `);
    
    const profesores = result.rows.map(profesor => ({
      ...profesor,
      nombre_completo: `${profesor.nombre} ${profesor.apellido}`
    }));
    
    res.json({
      success: true,
      data: profesores,
      count: profesores.length
    });
  } catch (error) {
    console.error('Error al obtener profesores:', error);
    res.status(500).json({
      success: false,
      error: 'Error al obtener los profesores',
      message: error.message
    });
  }
});

// GET /api/profesores/search - Buscar profesores por nombre
router.get('/search', async (req, res) => {
  try {
    const { q } = req.query;
    
    if (!q || q.length < 2) {
      return res.status(400).json({
        success: false,
        error: 'El término de búsqueda debe tener al menos 2 caracteres'
      });
    }
    
    const result = await db.query(`
      SELECT 
        id,
        nombre,
        apellido,
        email,
        departamento,
        titulo
      FROM profesores 
      WHERE LOWER(nombre) LIKE LOWER(?) 
         OR LOWER(apellido) LIKE LOWER(?)
         OR LOWER(CONCAT(nombre, ' ', apellido)) LIKE LOWER(?)
      ORDER BY apellido ASC, nombre ASC
      LIMIT 20
    `, [`%${q}%`, `%${q}%`, `%${q}%`]);
    
    const profesores = result.rows.map(profesor => ({
      ...profesor,
      nombre_completo: `${profesor.nombre} ${profesor.apellido}`
    }));
    
    res.json({
      success: true,
      data: profesores,
      count: profesores.length,
      query: q
    });
  } catch (error) {
    console.error('Error al buscar profesores:', error);
    res.status(500).json({
      success: false,
      error: 'Error al buscar profesores',
      message: error.message
    });
  }
});

// GET /api/profesores/:id - Obtener profesor por ID
router.get('/:id', async (req, res) => {
  try {
    const { id } = req.params;
    const result = await db.query(`
      SELECT 
        id,
        nombre,
        apellido,
        email,
        telefono,
        departamento,
        titulo
      FROM profesores 
      WHERE id = ?
    `, [id]);
    
    if (result.rows.length === 0) {
      return res.status(404).json({
        success: false,
        error: 'Profesor no encontrado'
      });
    }
    
    const profesor = {
      ...result.rows[0],
      nombre_completo: `${result.rows[0].nombre} ${result.rows[0].apellido}`
    };
    
    res.json({
      success: true,
      data: profesor
    });
  } catch (error) {
    console.error('Error al obtener profesor:', error);
    res.status(500).json({
      success: false,
      error: 'Error al obtener el profesor',
      message: error.message
    });
  }
});

// POST /api/profesores - Crear nuevo profesor
router.post('/', async (req, res) => {
  try {
    const { 
      nombre, 
      apellido, 
      email, 
      telefono, 
      especialidad 
    } = req.body;

    // Validaciones
    if (!nombre || !apellido || !email) {
      return res.status(400).json({
        success: false,
        error: 'Nombre, apellido y email son requeridos'
      });
    }

    // Validar formato de email
    const emailRegex = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
    if (!emailRegex.test(email)) {
      return res.status(400).json({
        success: false,
        error: 'El formato del email no es válido'
      });
    }

    // Verificar que no exista otro profesor con el mismo email
    const checkResult = await db.query(
      'SELECT id FROM profesores WHERE email = ?',
      [email]
    );
    if (checkResult.rows.length > 0) {
      return res.status(400).json({
        success: false,
        error: 'Ya existe un profesor con ese email'
      });
    }

    const result = await db.query(`
      INSERT INTO profesores (nombre, apellido, email, telefono, departamento)
      VALUES (?, ?, ?, ?, ?)
    `, [
      nombre, 
      apellido, 
      email, 
      telefono || '', 
      especialidad || ''
    ]);

    res.status(201).json({
      success: true,
      message: 'Profesor creado exitosamente',
      data: {
        id: result.insertId,
        nombre,
        apellido,
        email,
        telefono,
        especialidad,
        nombre_completo: `${nombre} ${apellido}`
      }
    });
  } catch (error) {
    console.error('Error al crear profesor:', error);
    res.status(500).json({
      success: false,
      error: 'Error al crear el profesor',
      message: error.message
    });
  }
});

// PUT /api/profesores/:id - Actualizar profesor
router.put('/:id', async (req, res) => {
  try {
    const { id } = req.params;
    const { 
      nombre, 
      apellido, 
      email, 
      telefono, 
      especialidad 
    } = req.body;

    // Verificar que el profesor existe
    const checkResult = await db.query('SELECT id FROM profesores WHERE id = ?', [id]);
    if (checkResult.rows.length === 0) {
      return res.status(404).json({
        success: false,
        error: 'Profesor no encontrado'
      });
    }

    // Validar formato de email
    const emailRegex = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
    if (email && !emailRegex.test(email)) {
      return res.status(400).json({
        success: false,
        error: 'El formato del email no es válido'
      });
    }

    // Verificar que no exista otro profesor con el mismo email (excluyendo el actual)
    const duplicateResult = await db.query(
      'SELECT id FROM profesores WHERE email = ? AND id != ?',
      [email, id]
    );
    if (duplicateResult.rows.length > 0) {
      return res.status(400).json({
        success: false,
        error: 'Ya existe otro profesor con ese email'
      });
    }

    await db.query(`
      UPDATE profesores 
      SET nombre = ?,
          apellido = ?,
          email = ?,
          telefono = ?,
          departamento = ?
      WHERE id = ?
    `, [
      nombre, 
      apellido, 
      email, 
      telefono || '', 
      especialidad || '',
      id
    ]);

    res.json({
      success: true,
      message: 'Profesor actualizado exitosamente',
      data: {
        id,
        nombre,
        apellido,
        email,
        telefono,
        especialidad,
        nombre_completo: `${nombre} ${apellido}`
      }
    });
  } catch (error) {
    console.error('Error al actualizar profesor:', error);
    res.status(500).json({
      success: false,
      error: 'Error al actualizar el profesor',
      message: error.message
    });
  }
});

// DELETE /api/profesores/:id - Eliminar profesor
router.delete('/:id', async (req, res) => {
  try {
    const { id } = req.params;

    // Verificar que el profesor existe
    const checkResult = await db.query('SELECT id FROM profesores WHERE id = ?', [id]);
    if (checkResult.rows.length === 0) {
      return res.status(404).json({
        success: false,
        error: 'Profesor no encontrado'
      });
    }

    // Verificar si hay horarios usando este profesor
    const horariosResult = await db.query(
      'SELECT COUNT(*) as count FROM horarios WHERE profesor_id = ?',
      [id]
    );
    
    if (horariosResult.rows[0].count > 0) {
      return res.status(400).json({
        success: false,
        error: 'No se puede eliminar el profesor porque tiene horarios asignados',
        message: 'Primero elimine los horarios asociados a este profesor'
      });
    }

    await db.query('DELETE FROM profesores WHERE id = ?', [id]);

    res.json({
      success: true,
      message: 'Profesor eliminado exitosamente'
    });
  } catch (error) {
    console.error('Error al eliminar profesor:', error);
    res.status(500).json({
      success: false,
      error: 'Error al eliminar el profesor',
      message: error.message
    });
  }
});

module.exports = router;