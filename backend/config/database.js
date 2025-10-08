const mysql = require('mysql2/promise');
require('dotenv').config();

const pool = mysql.createPool({
  host: process.env.DB_HOST || 'localhost',
  port: process.env.DB_PORT || 3306,
  user: process.env.DB_USER || 'root',
  password: process.env.DB_PASSWORD || '',
  database: process.env.DB_NAME || 'sistema_aulero',
  waitForConnections: true,
  connectionLimit: 10,
  queueLimit: 0,
  charset: 'utf8mb4',
  timezone: '+00:00'
});

// Test de conexión
pool.getConnection()
  .then(connection => {
    console.log('✅ Conectado a MySQL');
    connection.release();
  })
  .catch(error => {
    console.error('❌ Error en MySQL:', error.message);
  });

module.exports = {
  query: async (text, params = []) => {
    let connection;
    try {
      connection = await pool.getConnection();
      const [rows] = await connection.execute(text, params);
      return { rows };
    } catch (error) {
      console.error('Error en query MySQL:', error.message);
      if (error.code === 'PROTOCOL_CONNECTION_LOST') {
        console.log('Reconectando a MySQL...');
      }
      throw error;
    } finally {
      if (connection) connection.release();
    }
  },
  pool
};