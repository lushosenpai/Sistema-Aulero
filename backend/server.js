const express = require('express');
const cors = require('cors');
const helmet = require('helmet');
require('dotenv').config();

const carrerasRoutes = require('./routes/carreras');
const materiasRoutes = require('./routes/materias');
const horariosRoutes = require('./routes/horarios');
const aulasRoutes = require('./routes/aulas');
const profesoresRoutes = require('./routes/profesores');
const reservasRoutes = require('./routes/reservas');
const authRoutes = require('./routes/auth');
const datiRoutes = require('./routes/dati');

const app = express();
const PORT = process.env.PORT || 5000;

// Middleware
app.use(helmet());
app.use(cors({
  origin: [
    'http://localhost:3000',  // Frontend React
    'http://localhost',        // Apache (para test-dati.html)
    process.env.FRONTEND_URL
  ].filter(Boolean),
  credentials: true
}));
app.use(express.json());
app.use(express.urlencoded({ extended: true }));

// Logging middleware
app.use((req, res, next) => {
  console.log(`${new Date().toISOString()} - ${req.method} ${req.path}`);
  next();
});

// Routes
app.use('/api/auth', authRoutes);
app.use('/api/dati', datiRoutes);
app.use('/api/carreras', carrerasRoutes);
app.use('/api/materias', materiasRoutes);
app.use('/api/horarios', horariosRoutes);
app.use('/api/aulas', aulasRoutes);
app.use('/api/profesores', profesoresRoutes);
app.use('/api/reservas', reservasRoutes);

// Health check
app.get('/api/health', (req, res) => {
  res.json({ 
    status: 'OK', 
    timestamp: new Date().toISOString(),
    message: 'Sistema de Aulero API funcionando correctamente'
  });
});

// Error handling middleware
app.use((err, req, res, next) => {
  console.error(err.stack);
  res.status(500).json({ 
    error: 'Error interno del servidor',
    message: process.env.NODE_ENV === 'development' ? err.message : 'Error interno'
  });
});

// 404 handler
app.use('*', (req, res) => {
  res.status(404).json({ error: 'Endpoint no encontrado' });
});

app.listen(PORT, () => {
  console.log(`🚀 Servidor corriendo en puerto ${PORT}`);
  console.log(`📊 Health check: http://localhost:${PORT}/api/health`);
});