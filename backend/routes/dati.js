const express = require('express');
const router = express.Router();
const axios = require('axios');
const { generateToken } = require('../middleware/auth');

// URL del puente PHP de DATI
const DATI_PHP_BRIDGE = process.env.DATI_BRIDGE_URL || 'http://localhost/au/sistema-aulero/backend/api/dati/check_session.php';

/**
 * GET /api/dati/check-session
 * Verifica si hay sesión activa de DATI y retorna los datos del usuario
 */
router.get('/check-session', async (req, res) => {
  try {
    // Enviar cookies al puente PHP
    const cookies = req.headers.cookie || '';
    
    const response = await axios.get(DATI_PHP_BRIDGE, {
      headers: {
        'Cookie': cookies
      },
      withCredentials: true
    });

    const datiData = response.data;

    if (datiData.authenticated) {
      // Usuario autenticado en DATI
      // Generar token JWT para nuestro sistema
      const user = datiData.user;
      const token = generateToken(user);

      res.json({
        success: true,
        authenticated: true,
        data: {
          user: user,
          token: token,
          from_dati: true
        }
      });
    } else {
      // No hay sesión de DATI activa
      res.json({
        success: true,
        authenticated: false,
        message: datiData.message || 'No hay sesión activa de DATI'
      });
    }

  } catch (error) {
    console.error('Error al verificar sesión DATI:', error);
    res.status(500).json({
      success: false,
      error: 'Error al comunicarse con el sistema DATI',
      details: error.message
    });
  }
});

/**
 * POST /api/dati/create-test-session
 * Crear sesión de prueba para desarrollo (solo en development)
 */
router.post('/create-test-session', async (req, res) => {
  try {
    if (process.env.NODE_ENV === 'production') {
      return res.status(403).json({
        success: false,
        error: 'Esta función solo está disponible en desarrollo'
      });
    }

    const response = await axios.post(DATI_PHP_BRIDGE, {
      action: 'create_test_session'
    });

    res.json({
      success: true,
      message: 'Sesión de prueba creada. Ahora puedes verificar con /api/dati/check-session',
      data: response.data
    });

  } catch (error) {
    console.error('Error al crear sesión de prueba:', error);
    res.status(500).json({
      success: false,
      error: 'Error al crear sesión de prueba',
      details: error.message
    });
  }
});

/**
 * GET /api/dati/logout
 * Cerrar sesión de DATI
 */
router.get('/logout', async (req, res) => {
  try {
    // En producción, esto redireccionaría al logout.php de DATI
    // Por ahora, solo confirmamos el logout local
    
    res.json({
      success: true,
      message: 'Para cerrar sesión completamente, visita el sistema DATI',
      dati_logout_url: 'https://sistemasdati.fica.unsl.edu.ar/logout.php'
    });

  } catch (error) {
    console.error('Error en logout DATI:', error);
    res.status(500).json({
      success: false,
      error: 'Error al procesar logout'
    });
  }
});

module.exports = router;
