const express = require('express');
const router = express.Router();
const db = require('../config/database');

// GET /api/reservas - Obtener todas las reservas con filtros
router.get('/', async (req, res) => {
  try {
    const { fecha, aula_id, estado, tipo_reserva } = req.query;
    
    let query = `
      SELECT 
        r.id,
        r.tipo_reserva,
        r.solicitante_nombre,
        r.solicitante_email,
        r.solicitante_telefono,
        r.motivo,
        r.descripcion,
        r.fecha_reserva,
        r.fecha_inicio,
        r.fecha_fin,
        r.cuatrimestre,
        r.anio,
        r.asignatura_id,
        r.carreras_ids,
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
      query += ` AND (r.fecha_reserva = ? OR (r.fecha_inicio <= ? AND r.fecha_fin >= ?))`;
      params.push(fecha, fecha, fecha);
    }
    
    if (aula_id) {
      query += ` AND r.aula_id = ?`;
      params.push(aula_id);
    }
    
    if (estado) {
      query += ` AND r.estado = ?`;
      params.push(estado);
    }
    
    if (tipo_reserva) {
      query += ` AND r.tipo_reserva = ?`;
      params.push(tipo_reserva);
    }
    
    query += ` ORDER BY r.created_at DESC`;
    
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
    
    // Parsear carreras_ids si existe
    const reserva = result.rows[0];
    if (reserva.carreras_ids) {
      try {
        reserva.carreras_ids = JSON.parse(reserva.carreras_ids);
      } catch (e) {
        reserva.carreras_ids = [];
      }
    }
    
    res.json({
      success: true,
      data: reserva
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
      tipo_reserva,
      aula_id,
      solicitante_nombre,
      solicitante_email,
      solicitante_telefono,
      motivo,
      descripcion,
      // Para eventual
      fecha_inicio,
      fecha_fin,
      // Para cuatrimestre
      cuatrimestre,
      anio,
      asignatura_id,
      carreras_ids,
      // Común
      hora_inicio,
      hora_fin
    } = req.body;
    
    // Validaciones básicas (nombre y email ahora opcionales, asignatura obligatoria para cuatrimestre)
    if (!aula_id || !motivo || !hora_inicio || !hora_fin) {
      return res.status(400).json({
        success: false,
        error: 'Faltan campos requeridos básicos'
      });
    }

    // Validaciones según tipo de reserva
    const tipoReservaActual = tipo_reserva || 'cuatrimestre';
    
    if (tipoReservaActual === 'eventual') {
      if (!fecha_inicio || !fecha_fin) {
        return res.status(400).json({
          success: false,
          error: 'Para préstamo eventual se requiere fecha de inicio y fin'
        });
      }
      
      // Validar que fecha_inicio <= fecha_fin
      if (new Date(fecha_inicio) > new Date(fecha_fin)) {
        return res.status(400).json({
          success: false,
          error: 'La fecha de inicio no puede ser posterior a la fecha de fin'
        });
      }
    } else if (tipoReservaActual === 'cuatrimestre') {
      if (!cuatrimestre || !anio) {
        return res.status(400).json({
          success: false,
          error: 'Para reserva por cuatrimestre se requiere cuatrimestre y año'
        });
      }
      
      if (!carreras_ids || carreras_ids === '[]') {
        return res.status(400).json({
          success: false,
          error: 'Debe seleccionar al menos una carrera'
        });
      }
      
      if (!asignatura_id) {
        return res.status(400).json({
          success: false,
          error: 'Debe seleccionar una asignatura'
        });
      }
    }
    
    // Verificar disponibilidad del aula
    // Para eventual: verificar en el rango de fechas
    // Para cuatrimestre: verificar en todo el cuatrimestre (se puede mejorar)
    let conflictQuery;
    
    if (tipoReservaActual === 'eventual') {
      conflictQuery = await db.query(`
        SELECT COUNT(*) as conflictos
        FROM reservas 
        WHERE aula_id = ? 
          AND tipo_reserva = 'eventual'
          AND estado != 'rechazada' 
          AND estado != 'cancelada'
          AND (
            (fecha_inicio <= ? AND fecha_fin >= ?) OR
            (fecha_inicio <= ? AND fecha_fin >= ?) OR
            (fecha_inicio >= ? AND fecha_fin <= ?)
          )
          AND (
            (hora_inicio < ? AND hora_fin > ?) OR
            (hora_inicio < ? AND hora_fin > ?) OR
            (hora_inicio >= ? AND hora_fin <= ?)
          )
      `, [
        aula_id, 
        fecha_fin, fecha_inicio,
        fecha_fin, fecha_inicio,
        fecha_inicio, fecha_fin,
        hora_fin, hora_inicio,
        hora_fin, hora_inicio,
        hora_inicio, hora_fin
      ]);
    } else {
      // Para cuatrimestre, verificar si ya hay reserva para ese aula en ese cuatrimestre/año
      conflictQuery = await db.query(`
        SELECT COUNT(*) as conflictos
        FROM reservas 
        WHERE aula_id = ? 
          AND tipo_reserva = 'cuatrimestre'
          AND cuatrimestre = ?
          AND anio = ?
          AND estado != 'rechazada' 
          AND estado != 'cancelada'
          AND (
            (hora_inicio < ? AND hora_fin > ?) OR
            (hora_inicio < ? AND hora_fin > ?) OR
            (hora_inicio >= ? AND hora_fin <= ?)
          )
      `, [
        aula_id, 
        cuatrimestre,
        anio,
        hora_fin, hora_inicio,
        hora_fin, hora_inicio,
        hora_inicio, hora_fin
      ]);
    }
    
    if (conflictQuery.rows[0].conflictos > 0) {
      return res.status(409).json({
        success: false,
        error: 'El aula ya está reservada en ese horario y período'
      });
    }
    
    // Crear la reserva
    const insertQuery = `
      INSERT INTO reservas (
        tipo_reserva,
        aula_id, 
        solicitante_nombre, 
        solicitante_email, 
        solicitante_telefono,
        motivo, 
        descripcion, 
        fecha_inicio,
        fecha_fin,
        cuatrimestre,
        anio,
        asignatura_id,
        carreras_ids,
        hora_inicio, 
        hora_fin
      ) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)
    `;
    
    const result = await db.query(insertQuery, [
      tipoReservaActual,
      aula_id, 
      solicitante_nombre, 
      solicitante_email, 
      solicitante_telefono || null,
      motivo, 
      descripcion || null,
      fecha_inicio || null,
      fecha_fin || null,
      cuatrimestre || null,
      anio || null,
      asignatura_id || null,
      carreras_ids || null,
      hora_inicio, 
      hora_fin
    ]);
    
    res.status(201).json({
      success: true,
      message: 'Reserva creada exitosamente',
      data: {
        id: result.insertId,
        tipo_reserva: tipoReservaActual,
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