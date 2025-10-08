<?php
/**
 * DATI Session Bridge
 * Verifica sesiones del sistema DATI y las convierte a formato compatible con nuestro sistema
 */

header('Access-Control-Allow-Origin: http://localhost:3000');
header('Access-Control-Allow-Credentials: true');
header('Access-Control-Allow-Methods: GET, POST, OPTIONS');
header('Access-Control-Allow-Headers: Content-Type, Authorization');
header('Content-Type: application/json');

// Manejar preflight
if ($_SERVER['REQUEST_METHOD'] === 'OPTIONS') {
    http_response_code(200);
    exit();
}

// Configuración de sesión compatible con DATI
session_name('PHPSESSID'); // Nombre de sesión de DATI
session_start();

/**
 * Verificar si hay sesión activa de DATI
 */
function checkDatiSession() {
    // Verificar si existen las variables de sesión de DATI
    if (!isset($_SESSION['usuario_id']) || !isset($_SESSION['usuario_nombre'])) {
        return [
            'authenticated' => false,
            'message' => 'No hay sesión activa de DATI'
        ];
    }

    // Mapear roles de DATI a roles de nuestro sistema
    $rolSistema = mapearRolDati();

    return [
        'authenticated' => true,
        'user' => [
            'id' => $_SESSION['usuario_id'],
            'nombre' => $_SESSION['usuario_nombre'] ?? 'Usuario',
            'apellido' => $_SESSION['usuario_apellido'] ?? 'DATI',
            'email' => $_SESSION['usuario_email'] ?? '',
            'rol' => $rolSistema,
            'roles_dati' => [
                'es_admin' => isset($_SESSION['roles']['es_admin']) ? (int)$_SESSION['roles']['es_admin'] : 0,
                'es_admin_bm' => isset($_SESSION['roles']['es_admin_bm']) ? (int)$_SESSION['roles']['es_admin_bm'] : 0,
                'es_docente' => isset($_SESSION['roles']['es_docente']) ? (int)$_SESSION['roles']['es_docente'] : 0,
                'es_fica' => isset($_SESSION['roles']['es_fica']) ? (int)$_SESSION['roles']['es_fica'] : 0,
                'es_fcejs' => isset($_SESSION['roles']['es_fcejs']) ? (int)$_SESSION['roles']['es_fcejs'] : 0,
            ],
            'from_dati' => true
        ]
    ];
}

/**
 * Mapear roles de DATI a roles de nuestro sistema
 */
function mapearRolDati() {
    // Si es admin global de DATI, es Administrador en nuestro sistema
    if (isset($_SESSION['roles']['es_admin']) && $_SESSION['roles']['es_admin'] == 1) {
        return 'Administrador';
    }

    // Si es admin de sistema específico, es Administrador
    if (isset($_SESSION['roles']['es_admin_bm']) && $_SESSION['roles']['es_admin_bm'] == 1) {
        return 'Administrador';
    }

    // Si es docente en DATI, es Docente en nuestro sistema
    if (isset($_SESSION['roles']['es_docente']) && $_SESSION['roles']['es_docente'] == 1) {
        return 'Docente';
    }

    // Por defecto, es Estudiante
    return 'Estudiante';
}

/**
 * Crear sesión de DATI para testing (solo desarrollo)
 */
function createTestDatiSession() {
    $_SESSION['usuario_id'] = 999;
    $_SESSION['usuario_nombre'] = 'Usuario';
    $_SESSION['usuario_apellido'] = 'Test DATI';
    $_SESSION['usuario_email'] = 'test.dati@unsl.edu.ar';
    $_SESSION['roles'] = [
        'es_admin' => 0,
        'es_admin_bm' => 0,
        'es_docente' => 1,
        'es_fica' => 1,
        'es_fcejs' => 0,
    ];

    return [
        'success' => true,
        'message' => 'Sesión de prueba DATI creada',
        'session_id' => session_id()
    ];
}

// Procesar peticiones
$method = $_SERVER['REQUEST_METHOD'];

switch ($method) {
    case 'GET':
        // Verificar sesión activa
        $result = checkDatiSession();
        echo json_encode($result);
        break;

    case 'POST':
        // Crear sesión de prueba (solo para desarrollo)
        $input = json_decode(file_get_contents('php://input'), true);
        
        if (isset($input['action']) && $input['action'] === 'create_test_session') {
            $result = createTestDatiSession();
            echo json_encode($result);
        } else {
            echo json_encode([
                'success' => false,
                'message' => 'Acción no válida'
            ]);
        }
        break;

    default:
        http_response_code(405);
        echo json_encode([
            'success' => false,
            'message' => 'Método no permitido'
        ]);
        break;
}
?>
