-- =====================================================
-- SISTEMA DE AUTENTICACIÓN Y USUARIOS
-- =====================================================

-- Crear tabla de usuarios
CREATE TABLE IF NOT EXISTS usuarios (
  id INT(11) NOT NULL AUTO_INCREMENT,
  nombre VARCHAR(100) NOT NULL,
  apellido VARCHAR(100) NOT NULL,
  email VARCHAR(255) NOT NULL UNIQUE,
  password VARCHAR(255) NOT NULL,
  rol ENUM('Estudiante', 'Docente', 'Administrador') NOT NULL DEFAULT 'Estudiante',
  activo BOOLEAN DEFAULT TRUE,
  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (id),
  KEY idx_email (email),
  KEY idx_rol (rol)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='Tabla de usuarios del sistema';

-- Crear usuario administrador por defecto
-- Password: admin123 (deberá cambiarse en producción)
INSERT INTO usuarios (nombre, apellido, email, password, rol) 
VALUES ('Admin', 'Sistema', 'admin@sistema.com', '$2b$10$rQZ8j3qKX3vN1YL1Q6Y8XuKJ7FZqN.hE7YxQ5xJ8qN7vH3YxQN7vH', 'Administrador');

-- Crear algunos usuarios de ejemplo
INSERT INTO usuarios (nombre, apellido, email, password, rol) VALUES
('Juan', 'Pérez', 'juan.perez@docente.com', '$2b$10$rQZ8j3qKX3vN1YL1Q6Y8XuKJ7FZqN.hE7YxQ5xJ8qN7vH3YxQN7vH', 'Docente'),
('María', 'González', 'maria.gonzalez@estudiante.com', '$2b$10$rQZ8j3qKX3vN1YL1Q6Y8XuKJ7FZqN.hE7YxQ5xJ8qN7vH3YxQN7vH', 'Estudiante'),
('Pedro', 'López', 'pedro.lopez@estudiante.com', '$2b$10$rQZ8j3qKX3vN1YL1Q6Y8XuKJ7FZqN.hE7YxQ5xJ8qN7vH3YxQN7vH', 'Estudiante');

-- Crear tabla de sesiones (opcional, para invalidar tokens)
CREATE TABLE IF NOT EXISTS sesiones (
  id INT(11) NOT NULL AUTO_INCREMENT,
  usuario_id INT(11) NOT NULL,
  token VARCHAR(500) NOT NULL,
  ip_address VARCHAR(45),
  user_agent TEXT,
  expira_en TIMESTAMP NOT NULL,
  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (id),
  KEY idx_usuario (usuario_id),
  KEY idx_token (token(255)),
  FOREIGN KEY (usuario_id) REFERENCES usuarios(id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='Tabla de sesiones activas';

SELECT 'Sistema de autenticacion creado exitosamente' as mensaje;
SELECT 'Usuario admin creado - Email: admin@sistema.com - Password: admin123' as credenciales_admin;