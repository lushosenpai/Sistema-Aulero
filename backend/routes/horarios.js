const express = require('express');
const router = express.Router();
const db = require('../config/database');

// GET /api/horarios - Obtener horarios con filtros
router.get('/', async (req, res) => {
  try {
    const { carrera_id, anio, cuatrimestre, materia_id } = req.query;
    
    let query = `
      SELECT 
        h.id,
        h.dia_semana,
        h.hora_inicio,
        h.hora_fin,
        h.tipo_clase,
        m.id as materia_id,
        m.nombre as materia_nombre,
        m.codigo as materia_codigo,
        m.anio,
        m.cuatrimestre,
        a.id as aula_id,
        a.nombre as aula_nombre,
        a.capacidad,
        a.edificio,
        p.id as profesor_id,
        p.nombre as profesor_nombre,
        p.apellido as profesor_apellido,
        c.nombre as carrera_nombre
      FROM horarios h
      JOIN materias m ON h.materia_id = m.id
      JOIN aulas a ON h.aula_id = a.id
      LEFT JOIN profesores p ON h.profesor_id = p.id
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
      query += ` AND m.cuatrimestre = ?`;
      params.push(cuatrimestre);
    }
    
    if (materia_id) {
      query += ` AND m.id = ?`;
      params.push(materia_id);
    }
    
    query += ` ORDER BY h.dia_semana ASC, h.hora_inicio ASC`;
    
    const result = await db.query(query, params);
    
    // Procesar los datos para la grilla semanal
    const horariosProcesados = result.rows.map(row => ({
      id: row.id,
      dia_semana: row.dia_semana,
      hora_inicio: row.hora_inicio,
      hora_fin: row.hora_fin,
      tipo_clase: row.tipo_clase,
      materia: {
        id: row.materia_id,
        nombre: row.materia_nombre,
        codigo: row.materia_codigo,
        anio: row.anio,
        cuatrimestre: row.cuatrimestre
      },
      aula: {
        id: row.aula_id,
        nombre: row.aula_nombre,
        capacidad: row.capacidad,
        edificio: row.edificio
      },
      profesor: {
        id: row.profesor_id,
        nombre: row.profesor_nombre,
        apellido: row.profesor_apellido,
        nombre_completo: `${row.profesor_nombre} ${row.profesor_apellido}`
      },
      carrera_nombre: row.carrera_nombre
    }));
    
    res.json({
      success: true,
      data: horariosProcesados,
      count: horariosProcesados.length,
      filters: { carrera_id, anio, cuatrimestre, materia_id }
    });
  } catch (error) {
    console.error('Error al obtener horarios:', error);
    res.status(500).json({
      success: false,
      error: 'Error al obtener los horarios',
      message: error.message
    });
  }
});

// GET /api/horarios/grilla - Obtener horarios formateados para grilla semanal
router.get('/grilla', async (req, res) => {
  try {
    const { carrera_id, anio, cuatrimestre } = req.query;
    
    if (!carrera_id || !anio || !cuatrimestre) {
      return res.status(400).json({
        success: false,
        error: 'Faltan parámetros requeridos: carrera_id, anio, cuatrimestre'
      });
    }
    
    const result = await db.query(`
      SELECT 
        h.dia_semana,
        h.hora_inicio,
        h.hora_fin,
        h.tipo_clase,
        m.nombre as materia_nombre,
        m.codigo as materia_codigo,
        a.nombre as aula_nombre,
        p.nombre as profesor_nombre,
        p.apellido as profesor_apellido
      FROM horarios h
      JOIN materias m ON h.materia_id = m.id
      JOIN aulas a ON h.aula_id = a.id
      LEFT JOIN profesores p ON h.profesor_id = p.id
      WHERE m.carrera_id = ? AND m.anio = ? AND m.cuatrimestre = ?
      ORDER BY h.dia_semana ASC, h.hora_inicio ASC
    `, [carrera_id, anio, cuatrimestre]);
    
    // Crear grilla semanal
    const diasSemana = ['Lunes', 'Martes', 'Miércoles', 'Jueves', 'Viernes', 'Sábado'];
    const horasBase = ['07:00', '08:00', '09:00', '10:00', '11:00', '12:00', '13:00', '14:00', '15:00', '16:00', '17:00', '18:00', '19:00', '20:00', '21:00', '22:00'];
    
    const grilla = {};
    diasSemana.forEach(dia => {
      grilla[dia] = {};
      horasBase.forEach(hora => {
        grilla[dia][hora] = null;
      });
    });
    
    // Llenar la grilla con los horarios
    result.rows.forEach(horario => {
      const dia = diasSemana[horario.dia_semana - 1]; // dia_semana es 1-7
      const hora = horario.hora_inicio.substring(0, 5); // Convertir "18:00:00" a "18:00"
      
      if (grilla[dia] && grilla[dia].hasOwnProperty(hora)) {
        grilla[dia][hora] = {
          materia: horario.materia_nombre,
          codigo: horario.materia_codigo,
          aula: horario.aula_nombre,
          profesor: horario.profesor_nombre && horario.profesor_apellido 
            ? `${horario.profesor_nombre} ${horario.profesor_apellido}` 
            : 'Sin profesor asignado',
          tipo: horario.tipo_clase,
          hora_fin: horario.hora_fin
        };
      }
    });
    
    res.json({
      success: true,
      data: grilla,
      horarios_raw: result.rows,
      filters: { carrera_id, anio, cuatrimestre }
    });
  } catch (error) {
    console.error('Error al obtener grilla de horarios:', error);
    res.status(500).json({
      success: false,
      error: 'Error al obtener la grilla de horarios',
      message: error.message
    });
  }
});

// POST /api/horarios - Crear un nuevo horario
router.post('/', async (req, res) => {
  try {
    const { materia_id, profesor_id, aula_id, dia_semana, hora_inicio, hora_fin, tipo_clase } = req.body;
    
    // Validar campos requeridos (profesor_id es opcional)
    if (!materia_id || !aula_id || !dia_semana || !hora_inicio || !hora_fin) {
      return res.status(400).json({
        success: false,
        error: 'Faltan campos requeridos (materia, aula, día, hora inicio y hora fin)'
      });
    }

    // Validar que el día de la semana esté entre 1 y 7
    if (dia_semana < 1 || dia_semana > 7) {
      return res.status(400).json({
        success: false,
        error: 'El día de la semana debe estar entre 1 (Lunes) y 7 (Domingo)'
      });
    }

    // Verificar que no haya conflictos de horario en el aula
    const conflictosAula = await db.query(`
      SELECT COUNT(*) as count 
      FROM horarios 
      WHERE aula_id = ? 
      AND dia_semana = ? 
      AND (
        (hora_inicio < ? AND hora_fin > ?) OR
        (hora_inicio < ? AND hora_fin > ?) OR
        (hora_inicio >= ? AND hora_fin <= ?)
      )
    `, [aula_id, dia_semana, hora_fin, hora_inicio, hora_fin, hora_inicio, hora_inicio, hora_fin]);

    if (conflictosAula.rows[0].count > 0) {
      return res.status(409).json({
        success: false,
        error: 'Ya existe un horario en esa aula para ese día y horario'
      });
    }

    // Verificar que el profesor no tenga conflictos (solo si se asignó un profesor)
    if (profesor_id) {
      const conflictosProfesor = await db.query(`
        SELECT COUNT(*) as count 
        FROM horarios 
        WHERE profesor_id = ? 
        AND dia_semana = ? 
        AND (
          (hora_inicio < ? AND hora_fin > ?) OR
          (hora_inicio < ? AND hora_fin > ?) OR
          (hora_inicio >= ? AND hora_fin <= ?)
        )
      `, [profesor_id, dia_semana, hora_fin, hora_inicio, hora_fin, hora_inicio, hora_inicio, hora_fin]);

      if (conflictosProfesor.rows[0].count > 0) {
        return res.status(409).json({
          success: false,
          error: 'El profesor ya tiene un horario asignado en ese día y horario'
        });
      }
    }

    // Insertar el nuevo horario (convertir profesor_id vacío a NULL)
    const profesorIdFinal = profesor_id && profesor_id !== '' ? profesor_id : null;
    const result = await db.query(`
      INSERT INTO horarios (materia_id, profesor_id, aula_id, dia_semana, hora_inicio, hora_fin, tipo_clase)
      VALUES (?, ?, ?, ?, ?, ?, ?)
    `, [materia_id, profesorIdFinal, aula_id, dia_semana, hora_inicio, hora_fin, tipo_clase || 'Teórica']);

    res.status(201).json({
      success: true,
      message: 'Horario creado exitosamente',
      data: {
        id: result.insertId,
        materia_id,
        profesor_id,
        aula_id,
        dia_semana,
        hora_inicio,
        hora_fin,
        tipo_clase: tipo_clase || 'Teórica'
      }
    });
  } catch (error) {
    console.error('Error al crear horario:', error);
    res.status(500).json({
      success: false,
      error: 'Error al crear el horario',
      message: error.message
    });
  }
});

// DELETE /api/horarios/:id - Eliminar un horario
router.delete('/:id', async (req, res) => {
  try {
    const { id } = req.params;
    
    const result = await db.query('DELETE FROM horarios WHERE id = ?', [id]);
    
    if (result.affectedRows === 0) {
      return res.status(404).json({
        success: false,
        error: 'Horario no encontrado'
      });
    }
    
    res.json({
      success: true,
      message: 'Horario eliminado exitosamente'
    });
  } catch (error) {
    console.error('Error al eliminar horario:', error);
    res.status(500).json({
      success: false,
      error: 'Error al eliminar el horario',
      message: error.message
    });
  }
});

module.exports = router;