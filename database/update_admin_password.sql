-- Actualizar contraseña del administrador
-- Password: admin123

UPDATE usuarios 
SET password = '$2b$10$YALUDbCQF/ZbMsgFIagCneOeTEO0tom8LdGVONlMjz8zSRi9R5HlC'
WHERE email = 'admin@sistema.com';

-- Verificar
SELECT id, email, LEFT(password, 30) as password_hash, rol, activo 
FROM usuarios 
WHERE email = 'admin@sistema.com';
