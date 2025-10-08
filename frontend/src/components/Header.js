import React, { useState } from 'react';
import { Search, Download, Heart, Moon, Sun, Calendar, Building, Menu, X, User, Settings, LogOut } from 'lucide-react';
import unslLogoLight from '../assets/images/UNSL_logo_letras-negras.png';
import unslLogoDark from '../assets/images/UNSL_logo_letras-Blanco-360x203.png';
import './Header.css';

const Header = ({ 
  onSearch, 
  onToggleFavorites, 
  onExport, 
  onToggleTheme, 
  darkMode, 
  hasHorarios,
  user,
  onLogout,
  onShowLogin
}) => {
  const [isMenuOpen, setIsMenuOpen] = useState(false);
  const [showUserMenu, setShowUserMenu] = useState(false);

  const actionItems = [
    { 
      id: 'search', 
      label: 'Buscar', 
      icon: Search, 
      action: onSearch,
      tooltip: 'Buscar materias y profesores'
    },
    { 
      id: 'favorites', 
      label: 'Favoritos', 
      icon: Heart, 
      action: onToggleFavorites,
      tooltip: 'Ver materias favoritas'
    },
    { 
      id: 'export', 
      label: 'Exportar', 
      icon: Download, 
      action: onExport,
      disabled: !hasHorarios,
      tooltip: 'Exportar horarios a PDF/Excel'
    },
  ];

  return (
    <>
      {/* Main Header */}
      <header className="modern-header">
        <div className="header-content">
          {/* Logo Section */}
          <div className="logo-brand" tabIndex="0" role="button" aria-label="Ir al inicio">
            <div className="logo-container">
              <img 
                src={darkMode ? unslLogoDark : unslLogoLight} 
                alt="Universidad Nacional de San Luis" 
                className="logo-image"
                onError={(e) => {
                  e.target.style.display = 'none';
                  e.target.nextSibling.style.display = 'flex';
                }}
              />
              <div 
                className="logo-fallback" 
                style={{
                  display: 'none',
                  alignItems: 'center',
                  justifyContent: 'center',
                  width: '100%',
                  height: '100%',
                  background: 'linear-gradient(135deg, #1e40af 0%, #3b82f6 50%, #60a5fa 100%)',
                  color: 'white',
                  fontSize: '2.5rem',
                  fontWeight: '900',
                  textShadow: '0 3px 6px rgba(0,0,0,0.4)',
                  borderRadius: '20px',
                  border: '3px solid rgba(255,255,255,0.3)',
                  boxShadow: 'inset 0 3px 6px rgba(255,255,255,0.3)'
                }}
              >
                🏛️
              </div>
            </div>
            <div className="brand-text">
              <h1 className="brand-title">Sistema Aulero</h1>
              <span className="brand-subtitle">UNSL - Gestión de Horarios</span>
            </div>
          </div>

          {/* Actions Section */}
          <div className="header-actions">
            {/* Quick Actions - Desktop */}
            <div className="quick-actions desktop-only">
              {actionItems.map((item) => {
                const Icon = item.icon;
                return (
                  <button
                    key={item.id}
                    onClick={item.action}
                    disabled={item.disabled}
                    className="action-btn"
                    title={item.tooltip}
                  >
                    <Icon className="action-icon" />
                    <span className="action-label">{item.label}</span>
                  </button>
                );
              })}
            </div>

            {/* Theme Toggle */}
            <button
              onClick={onToggleTheme}
              className="theme-toggle"
              title={darkMode ? 'Activar modo claro' : 'Activar modo oscuro'}
            >
              {darkMode ? <Sun className="theme-icon" /> : <Moon className="theme-icon" />}
            </button>

            {/* User Menu o Botón Login */}
            {user ? (
              <div className="user-menu">
                <button 
                  onClick={() => setShowUserMenu(!showUserMenu)}
                  className="user-btn"
                  title="Perfil de usuario"
                >
                  <div className="user-avatar-container">
                    <div className={`user-avatar ${
                      user?.rol === 'Administrador' ? 'bg-red' :
                      user?.rol === 'Docente' ? 'bg-blue' :
                      'bg-green'
                    }`}>
                      {user?.nombre?.charAt(0) || 'I'}
                    </div>
                    <div className="user-info desktop-only">
                      <div className="user-name">
                        {user?.nombre || 'Invitado'} {user?.apellido || ''}
                      </div>
                      <div className="user-role">
                        {user?.rol || 'Estudiante'}
                      </div>
                    </div>
                  </div>
                </button>

                {/* Dropdown Menu */}
                {showUserMenu && (
                  <div className="user-dropdown">
                    <div className="user-dropdown-header">
                      <p className="user-dropdown-name">
                        {user?.nombre} {user?.apellido}
                      </p>
                      <p className="user-dropdown-email">
                        {user?.email}
                      </p>
                    </div>
                    <button
                      onClick={() => {
                        setShowUserMenu(false);
                        onLogout();
                      }}
                      className="user-dropdown-logout"
                    >
                      <LogOut className="logout-icon" />
                      <span>Cerrar Sesión</span>
                    </button>
                  </div>
                )}
              </div>
            ) : (
              /* Botón de Login para usuarios no autenticados */
              <button
                onClick={onShowLogin}
                className="login-btn"
                title="Iniciar Sesión (Admin/Docente)"
              >
                <User className="login-icon" />
                <span className="login-label desktop-only">Iniciar Sesión</span>
              </button>
            )}

            {/* Mobile Menu Button */}
            <button
              onClick={() => setIsMenuOpen(!isMenuOpen)}
              className="mobile-menu-btn mobile-only"
              title="Menú"
            >
              {isMenuOpen ? <X className="menu-icon" /> : <Menu className="menu-icon" />}
            </button>
          </div>
        </div>
      </header>

      {/* Mobile Menu Overlay */}
      {isMenuOpen && (
        <div className="mobile-menu-overlay">
          <div className="mobile-menu">
            <div className="mobile-menu-header">
              <h3>Acciones Rápidas</h3>
              <button onClick={() => setIsMenuOpen(false)} className="close-btn">
                <X className="close-icon" />
              </button>
            </div>

            <div className="mobile-actions">
              {actionItems.map((item) => {
                const Icon = item.icon;
                return (
                  <button
                    key={item.id}
                    onClick={() => {
                      item.action?.();
                      setIsMenuOpen(false);
                    }}
                    disabled={item.disabled}
                    className="mobile-action-item"
                  >
                    <Icon className="mobile-action-icon" />
                    <span>{item.label}</span>
                  </button>
                );
              })}
            </div>
          </div>
        </div>
      )}
    </>
  );
};

export default Header;