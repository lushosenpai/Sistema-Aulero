const express = require('express');
const router = express.Router();
const db = require('../config/database');

// GET /api/reservas - Obtener todas las reservas con filtros
router.get('/', async (req, res) => {
  try {
    const { fecha, aula_id, estado } = req.query;
    
    let query = `
      SELECT 
        r.id,
        r.solicitante_nombre,
        r.solicitante_email,
        r.solicitante_telefono,
        r.motivo,
        r.descripcion,
        r.fecha_reserva,
        r.hora_inicio,
        r.hora_fin,
        r.estado,
        r.observaciones,
        r.created_at,
        a.nombre as aula_nombre,
        a.edificio,
        a.capacidad,
        a.tipo_aula
      FROM reservas r
      JOIN aulas a ON r.aula_id = a.id
      WHERE 1=1
    `;
    
    const params = [];
    
    if (fecha) {
      query += ` AND r.fecha_reserva = ?`;
      params.push(fecha);
    }
    
    if (aula_id) {
      query += ` AND r.aula_id = ?`;
      params.push(aula_id);
    }
    
    if (estado) {
      query += ` AND r.estado = ?`;
      params.push(estado);
    }
    
    query += ` ORDER BY r.fecha_reserva DESC, r.hora_inicio ASC`;
    
    const result = await db.query(query, params);
    
    res.json({
      success: true,
      data: result.rows,
      total: result.rows.length
    });
  } catch (error) {
    console.error('Error al obtener reservas:', error);
    res.status(500).json({
      success: false,
      error: 'Error al obtener las reservas'
    });
  }
});

// GET /api/reservas/:id - Obtener una reserva específica
router.get('/:id', async (req, res) => {
  try {
    const { id } = req.params;
    
    const result = await db.query(`
      SELECT 
        r.*,
        a.nombre as aula_nombre,
        a.edificio,
        a.capacidad,
        a.tipo_aula
      FROM reservas r
      JOIN aulas a ON r.aula_id = a.id
      WHERE r.id = ?
    `, [id]);
    
    if (result.rows.length === 0) {
      return res.status(404).json({
        success: false,
        error: 'Reserva no encontrada'
      });
    }
    
    res.json({
      success: true,
      data: result.rows[0]
    });
  } catch (error) {
    console.error('Error al obtener reserva:', error);
    res.status(500).json({
      success: false,
      error: 'Error al obtener la reserva'
    });
  }
});

// POST /api/reservas - Crear nueva reserva
router.post('/', async (req, res) => {
  try {
    const {
      aula_id,
      solicitante_nombre,
      solicitante_email,
      solicitante_telefono,
      motivo,
      descripcion,
      fecha_reserva,
      hora_inicio,
      hora_fin
    } = req.body;
    
    // Validaciones básicas
    if (!aula_id || !solicitante_nombre || !solicitante_email || !motivo || !fecha_reserva || !hora_inicio || !hora_fin) {
      return res.status(400).json({
        success: false,
        error: 'Faltan campos requeridos'
      });
    }
    
    // Verificar disponibilidad del aula
    const conflictQuery = await db.query(`
      SELECT COUNT(*) as conflictos
      FROM reservas 
      WHERE aula_id = ? 
        AND fecha_reserva = ?
        AND estado != 'rechazada' 
        AND estado != 'cancelada'
        AND (
          (hora_inicio < ? AND hora_fin > ?) OR
          (hora_inicio < ? AND hora_fin > ?) OR
          (hora_inicio >= ? AND hora_fin <= ?)
        )
    `, [aula_id, fecha_reserva, hora_fin, hora_inicio, hora_fin, hora_inicio, hora_inicio, hora_fin]);
    
    if (conflictQuery.rows[0].conflictos > 0) {
      return res.status(409).json({
        success: false,
        error: 'El aula ya está reservada en ese horario'
      });
    }
    
    // Crear la reserva
    const result = await db.query(`
      INSERT INTO reservas (
        aula_id, solicitante_nombre, solicitante_email, solicitante_telefono,
        motivo, descripcion, fecha_reserva, hora_inicio, hora_fin
      ) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?)
    `, [aula_id, solicitante_nombre, solicitante_email, solicitante_telefono, motivo, descripcion, fecha_reserva, hora_inicio, hora_fin]);
    
    res.status(201).json({
      success: true,
      message: 'Reserva creada exitosamente',
      data: {
        id: result.insertId,
        estado: 'pendiente'
      }
    });
  } catch (error) {
    console.error('Error al crear reserva:', error);
    res.status(500).json({
      success: false,
      error: 'Error al crear la reserva'
    });
  }
});

// PUT /api/reservas/:id - Actualizar reserva
router.put('/:id', async (req, res) => {
  try {
    const { id } = req.params;
    const { estado, observaciones } = req.body;
    
    if (!estado) {
      return res.status(400).json({
        success: false,
        error: 'El estado es requerido'
      });
    }
    
    const result = await db.query(`
      UPDATE reservas 
      SET estado = ?, observaciones = ?, updated_at = CURRENT_TIMESTAMP
      WHERE id = ?
    `, [estado, observaciones || null, id]);
    
    if (result.affectedRows === 0) {
      return res.status(404).json({
        success: false,
        error: 'Reserva no encontrada'
      });
    }
    
    res.json({
      success: true,
      message: 'Reserva actualizada exitosamente'
    });
  } catch (error) {
    console.error('Error al actualizar reserva:', error);
    res.status(500).json({
      success: false,
      error: 'Error al actualizar la reserva'
    });
  }
});

// DELETE /api/reservas/:id - Cancelar reserva
router.delete('/:id', async (req, res) => {
  try {
    const { id } = req.params;
    
    const result = await db.query(`
      UPDATE reservas 
      SET estado = 'cancelada', updated_at = CURRENT_TIMESTAMP
      WHERE id = ?
    `, [id]);
    
    if (result.affectedRows === 0) {
      return res.status(404).json({
        success: false,
        error: 'Reserva no encontrada'
      });
    }
    
    res.json({
      success: true,
      message: 'Reserva cancelada exitosamente'
    });
  } catch (error) {
    console.error('Error al cancelar reserva:', error);
    res.status(500).json({
      success: false,
      error: 'Error al cancelar la reserva'
    });
  }
});

// GET /api/reservas/disponibilidad/:aula_id - Verificar disponibilidad de un aula
router.get('/disponibilidad/:aula_id', async (req, res) => {
  try {
    const { aula_id } = req.params;
    const { fecha } = req.query;
    
    if (!fecha) {
      return res.status(400).json({
        success: false,
        error: 'La fecha es requerida'
      });
    }
    
    const result = await db.query(`
      SELECT 
        hora_inicio,
        hora_fin,
        motivo,
        solicitante_nombre,
        estado
      FROM reservas 
      WHERE aula_id = ? 
        AND fecha_reserva = ?
        AND estado != 'rechazada'
        AND estado != 'cancelada'
      ORDER BY hora_inicio ASC
    `, [aula_id, fecha]);
    
    res.json({
      success: true,
      data: result.rows
    });
  } catch (error) {
    console.error('Error al verificar disponibilidad:', error);
    res.status(500).json({
      success: false,
      error: 'Error al verificar la disponibilidad'
    });
  }
});

module.exports = router;