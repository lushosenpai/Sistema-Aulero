import React from 'react';
import { Calendar, Building, Upload, Users, BarChart3, Building2, BookOpen, UserCog } from 'lucide-react';
import './TabNavigation.css';

const TabNavigation = ({ activeTab, onTabChange, permissions }) => {
  const allTabs = [
    {
      id: 'horarios',
      label: 'Horarios',
      icon: Calendar,
      description: 'Consultar horarios por carrera',
      requiresAuth: false // Accesible para todos incluyendo invitados
    },
    {
      id: 'dashboard',
      label: 'Dashboard',
      icon: BarChart3,
      description: 'Panel de administración y estadísticas',
      requiresAuth: true,
      requiresPermission: 'isAdmin'
    },
    {
      id: 'aulas',
      label: 'Aulas',
      icon: Building2,
      description: 'Gestionar aulas y espacios físicos',
      requiresAuth: true,
      requiresPermission: 'isAdmin'
    },
    {
      id: 'materias',
      label: 'Materias',
      icon: BookOpen,
      description: 'Administrar materias y asignaturas',
      requiresAuth: true,
      requiresPermission: 'isAdmin'
    },
    {
      id: 'profesores',
      label: 'Profesores',
      icon: UserCog,
      description: 'Gestionar profesores y docentes',
      requiresAuth: true,
      requiresPermission: 'isAdmin'
    },
    {
      id: 'reservas',
      label: 'Reservas',
      icon: Building,
      description: 'Gestionar reservas de aulas',
      requiresAuth: true, // Solo usuarios autenticados
      requiresPermission: 'canManageReservas'
    },
    {
      id: 'upload',
      label: 'Subir Horarios',
      icon: Upload,
      description: 'Cargar nuevos horarios',
      requiresAuth: true,
      requiresPermission: 'canUploadHorarios'
    },
    {
      id: 'reportes',
      label: 'Usuarios',
      icon: Users,
      description: 'Administrar usuarios del sistema',
      requiresAuth: true, // Solo usuarios autenticados
      requiresPermission: 'isAdmin' // Solo administradores
    }
  ];

  // Filtrar tabs según permisos del usuario
  const tabs = allTabs.filter(tab => {
    // Si no requiere autenticación, mostrar siempre
    if (!tab.requiresAuth) return true;
    
    // Si requiere autenticación y el usuario no está autenticado, ocultar
    if (!permissions) return false;
    
    // Si requiere permiso específico, verificar
    if (tab.requiresPermission) {
      return permissions[tab.requiresPermission] === true;
    }
    
    // Si solo requiere autenticación (sin permiso específico), mostrar
    return true;
  });

  return (
    <nav className="tab-navigation">
      <div className="tab-container">
        <div className="tab-list">
          {tabs.map((tab) => {
            const Icon = tab.icon;
            const isActive = activeTab === tab.id;
            
            return (
              <button
                key={tab.id}
                onClick={() => onTabChange(tab.id)}
                className={`tab-item ${isActive ? 'active' : ''}`}
                title={tab.description}
              >
                <div className="tab-content">
                  <Icon className="tab-icon" />
                  <span className="tab-label">{tab.label}</span>
                </div>
                {isActive && <div className="tab-indicator" />}
              </button>
            );
          })}
        </div>
        
        {/* Tab content indicator */}
        <div className="tab-info">
          <span className="tab-description">
            {tabs.find(tab => tab.id === activeTab)?.description}
          </span>
        </div>
      </div>
    </nav>
  );
};

export default TabNavigation;