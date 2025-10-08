import React, { useState, useEffect } from 'react';
import { Clock, Upload, AlertCircle, CheckCircle, X } from 'lucide-react';
import apiService from './services/api';
import authService from './services/auth';
import Header from './components/Header';
import TabNavigation from './components/TabNavigation';
import HorarioGrid from './components/HorarioGrid';
import SearchModal from './components/SearchModal';
import ExportModal from './components/ExportModal';
import FavoritesPanel from './components/FavoritesPanel';
import ReservasManager from './components/ReservasManager';
import HorarioUploader from './components/HorarioUploader';
import UserManagement from './components/UserManagement';
import Dashboard from './components/Dashboard';
import AulasPanel from './components/AulasPanel';
import MateriasPanel from './components/MateriasPanel';
import ProfesoresPanel from './components/ProfesoresPanel';
import Login from './components/Login';

function App() {
  const [user, setUser] = useState(null);
  const [isAuthenticated, setIsAuthenticated] = useState(false);
  const [carreras, setCarreras] = useState([]);
  const [selectedFacultad, setSelectedFacultad] = useState('');
  const [selectedCarrera, setSelectedCarrera] = useState('');
  const [selectedAnio, setSelectedAnio] = useState('');
  const [selectedCuatrimestre, setSelectedCuatrimestre] = useState('');
  const [horarios, setHorarios] = useState(null);
  const [loading, setLoading] = useState(false);
  const [error, setError] = useState(null);
  const [activeTab, setActiveTab] = useState('horarios');
  const [darkMode, setDarkMode] = useState(() => {
    return localStorage.getItem('theme') === 'dark' || 
           (!localStorage.getItem('theme') && window.matchMedia('(prefers-color-scheme: dark)').matches);
  });
  
  // Modales
  const [showSearchModal, setShowSearchModal] = useState(false);
  const [showExportModal, setShowExportModal] = useState(false);
  const [showFavorites, setShowFavorites] = useState(false);
  const [showHorarioUploader, setShowHorarioUploader] = useState(false);
  const [showLoginModal, setShowLoginModal] = useState(false);

  // Verificar autenticación al iniciar
  useEffect(() => {
    const currentUser = authService.getCurrentUser();
    if (currentUser) {
      setUser(currentUser);
      setIsAuthenticated(true);
    }
  }, []);

  // Cargar carreras al iniciar (disponible para todos, incluso invitados)
  useEffect(() => {
    loadCarreras();
  }, []);

  // Manejar tema oscuro
  useEffect(() => {
    if (darkMode) {
      document.documentElement.classList.add('dark');
      localStorage.setItem('theme', 'dark');
    } else {
      document.documentElement.classList.remove('dark');
      localStorage.setItem('theme', 'light');
    }
  }, [darkMode]);

  const loadCarreras = async () => {
    try {
      const response = await apiService.getCarreras();
      setCarreras(response.data || []);
    } catch (error) {
      setError('Error al cargar las carreras');
      console.error('Error:', error);
    }
  };

  const loadHorarios = async () => {
    if (!selectedCarrera || !selectedAnio || !selectedCuatrimestre) {
      setError('Por favor selecciona carrera, año y cuatrimestre');
      return;
    }

    setLoading(true);
    setError(null);

    try {
      const response = await apiService.getGrillaHorarios(
        selectedCarrera,
        selectedAnio,
        selectedCuatrimestre
      );
      setHorarios(response.data);
    } catch (error) {
      setError('Error al cargar los horarios');
      console.error('Error:', error);
    } finally {
      setLoading(false);
    }
  };

  const handleSearch = () => {
    setShowSearchModal(true);
  };

  const handleExport = () => {
    if (!horarios) {
      setError('No hay horarios para exportar');
      return;
    }
    setShowExportModal(true);
  };

  const toggleTheme = () => {
    setDarkMode(!darkMode);
  };

  const handleLoginSuccess = (userData) => {
    setUser(userData);
    setIsAuthenticated(true);
  };

  const handleLogout = async () => {
    await authService.logout();
    setUser(null);
    setIsAuthenticated(false);
    setActiveTab('horarios');
    resetFilters();
  };

  const resetFilters = () => {
    setSelectedFacultad('');
    setSelectedCarrera('');
    setSelectedAnio('');
    setSelectedCuatrimestre('');
    setHorarios(null);
    setError(null);
  };

  // Verificar si el usuario tiene permisos para ciertas acciones
  const canUploadHorarios = user && (user.rol === 'Administrador' || user.rol === 'Docente');
  const canManageReservas = user && (user.rol === 'Administrador' || user.rol === 'Docente');
  const isAdmin = user && user.rol === 'Administrador';

  // Filtrar carreras por facultad
  const carrerasFiltradas = selectedFacultad 
    ? carreras.filter(c => c.facultad === selectedFacultad)
    : carreras;

  // Obtener facultades únicas
  const facultades = [...new Set(carreras.map(c => c.facultad))].sort();

  const selectedCarreraName = carreras.find(c => c.id.toString() === selectedCarrera)?.nombre || '';

  // El sistema es público - NO requiere login para ver horarios
  // Solo se muestra el login cuando el usuario hace click en "Iniciar Sesión"

  return (
    <div className="min-h-screen bg-gray-50 dark:bg-gray-900 transition-colors duration-300">
      {/* Modern Header with UNSL Logo and User Info */}
      <Header 
        onSearch={handleSearch}
        onToggleFavorites={() => setShowFavorites(!showFavorites)}
        onExport={handleExport}
        onToggleTheme={toggleTheme}
        darkMode={darkMode}
        hasHorarios={!!horarios}
        user={user}
        onLogout={handleLogout}
        onShowLogin={() => setShowLoginModal(true)}
      />

      {/* Modern Tab Navigation */}
      <TabNavigation 
        activeTab={activeTab} 
        onTabChange={setActiveTab}
        permissions={{
          canUploadHorarios,
          canManageReservas,
          isAdmin
        }}
      />

      {/* Contenido principal */}
      <main className="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 py-8">
        {activeTab === 'horarios' ? (
          <>
            {/* Panel de filtros */}
            <div className="card p-6 mb-8">
              <h2 className="text-lg font-semibold text-gray-900 dark:text-white mb-4 flex items-center">
                <Clock className="h-5 w-5 mr-2 text-primary-600" />
                Seleccionar horarios
              </h2>
              
              <div className="grid grid-cols-1 md:grid-cols-5 gap-4">
                {/* Selector de Facultad */}
                <div>
                  <label htmlFor="facultad" className="block text-sm font-medium text-gray-700 dark:text-gray-300 mb-2">
                    Facultad
                  </label>
                  <select
                    id="facultad"
                    value={selectedFacultad}
                    onChange={(e) => {
                      setSelectedFacultad(e.target.value);
                      setSelectedCarrera(''); // Reset carrera cuando cambia facultad
                    }}
                    className="input-field"
                  >
                    <option value="">Todas las facultades</option>
                    {facultades.map((facultad) => (
                      <option key={facultad} value={facultad}>
                        {facultad}
                      </option>
                    ))}
                  </select>
                </div>

                {/* Selector de Carrera */}
                <div>
                  <label htmlFor="carrera" className="block text-sm font-medium text-gray-700 dark:text-gray-300 mb-2">
                    Carrera
                  </label>
                  <select
                    id="carrera"
                    value={selectedCarrera}
                    onChange={(e) => setSelectedCarrera(e.target.value)}
                    className="input-field"
                  >
                    <option value="">Selecciona una carrera</option>
                    {carrerasFiltradas.map((carrera) => (
                      <option key={carrera.id} value={carrera.id}>
                        {carrera.nombre}
                      </option>
                    ))}
                  </select>
                </div>

                {/* Selector de Año */}
                <div>
                  <label htmlFor="anio" className="block text-sm font-medium text-gray-700 dark:text-gray-300 mb-2">
                    Año
                  </label>
                  <select
                    id="anio"
                    value={selectedAnio}
                    onChange={(e) => setSelectedAnio(e.target.value)}
                    className="input-field"
                    disabled={!selectedCarrera}
                  >
                    <option value="">Selecciona el año</option>
                    {[1, 2, 3, 4, 5, 6].map((anio) => (
                      <option key={anio} value={anio}>
                        {anio}° Año
                      </option>
                    ))}
                  </select>
                </div>

                {/* Selector de Cuatrimestre */}
                <div>
                  <label htmlFor="cuatrimestre" className="block text-sm font-medium text-gray-700 dark:text-gray-300 mb-2">
                    Cuatrimestre
                  </label>
                  <select
                    id="cuatrimestre"
                    value={selectedCuatrimestre}
                    onChange={(e) => setSelectedCuatrimestre(e.target.value)}
                    className="input-field"
                    disabled={!selectedAnio}
                  >
                    <option value="">Selecciona el cuatrimestre</option>
                    <option value="1">1° Cuatrimestre</option>
                    <option value="2">2° Cuatrimestre</option>
                  </select>
                </div>

                {/* Botón Ver Horarios */}
                <div className="flex items-end">
                  <button
                    onClick={loadHorarios}
                    disabled={!selectedCarrera || !selectedAnio || !selectedCuatrimestre || loading}
                    className="btn-primary w-full"
                  >
                    {loading ? 'Cargando...' : 'Ver Horarios'}
                  </button>
                </div>
              </div>
              
              {/* Botón Limpiar */}
              {(selectedCarrera || selectedAnio || selectedCuatrimestre) && (
                <div className="mt-4 flex justify-between items-center">
                  {/* Botón Cargar Horario - Solo para Admin/Docente */}
                  {canUploadHorarios && (
                    <button
                      onClick={() => setShowHorarioUploader(true)}
                      className="btn-primary text-sm flex items-center space-x-2"
                      disabled={!selectedCarrera}
                    >
                      <Upload className="h-4 w-4" />
                      <span>Cargar Horario</span>
                    </button>
                  )}
                  
                  <button
                    onClick={resetFilters}
                    className={`btn-secondary text-sm ${!canUploadHorarios ? 'ml-auto' : ''}`}
                  >
                    Limpiar
                  </button>
                </div>
              )}
            </div>

            {/* Información de la carrera seleccionada */}
            {selectedCarreraName && selectedAnio && selectedCuatrimestre && (
              <div className="card p-4 mb-6 bg-blue-50 dark:bg-blue-900/20 border-blue-200 dark:border-blue-800">
                <h3 className="text-lg font-medium text-blue-900 dark:text-blue-100">
                  Horarios de {selectedCarreraName} - {selectedAnio}° Año - {selectedCuatrimestre}° Cuatrimestre
                </h3>
              </div>
            )}

            {/* Mensaje de error */}
            {error && (
              <div className="bg-red-50 dark:bg-red-900/20 border border-red-200 dark:border-red-800 rounded-lg p-4 mb-6">
                <p className="text-red-700 dark:text-red-400">{error}</p>
              </div>
            )}

            {/* Grilla de horarios */}
            <HorarioGrid horarios={horarios} loading={loading} error={error} />
          </>
        ) : activeTab === 'dashboard' ? (
          <Dashboard />
        ) : activeTab === 'aulas' ? (
          <AulasPanel />
        ) : activeTab === 'materias' ? (
          <MateriasPanel />
        ) : activeTab === 'profesores' ? (
          <ProfesoresPanel />
        ) : activeTab === 'reservas' ? (
          <ReservasManager />
        ) : activeTab === 'upload' ? (
          <div className="card p-6">
            <h2 className="text-lg font-semibold text-gray-900 dark:text-white mb-4 flex items-center">
              <Upload className="h-5 w-5 mr-2 text-primary-600" />
              Subir Horarios
            </h2>

            {/* Información sobre filtros requeridos */}
            {!selectedCarrera || !selectedAnio || !selectedCuatrimestre ? (
              <div className="bg-amber-50 dark:bg-amber-900/20 border border-amber-200 dark:border-amber-800 rounded-lg p-4 mb-4">
                <div className="flex items-start space-x-3">
                  <AlertCircle className="h-5 w-5 text-amber-600 dark:text-amber-400 flex-shrink-0 mt-0.5" />
                  <div>
                    <h4 className="text-sm font-medium text-amber-800 dark:text-amber-300">
                      Filtros Requeridos
                    </h4>
                    <p className="text-sm text-amber-700 dark:text-amber-400 mt-1">
                      Para cargar horarios específicos, primero selecciona:
                    </p>
                    <ul className="text-xs text-amber-600 dark:text-amber-400 mt-2 space-y-1">
                      {!selectedCarrera && <li>• Carrera</li>}
                      {!selectedAnio && <li>• Año académico</li>}
                      {!selectedCuatrimestre && <li>• Cuatrimestre</li>}
                    </ul>
                    <p className="text-xs text-amber-600 dark:text-amber-400 mt-2">
                      Esto asegura que solo se carguen materias del período específico.
                    </p>
                  </div>
                </div>
              </div>
            ) : (
              <div className="bg-green-50 dark:bg-green-900/20 border border-green-200 dark:border-green-800 rounded-lg p-4 mb-4">
                <div className="flex items-start space-x-3">
                  <CheckCircle className="h-5 w-5 text-green-600 dark:text-green-400 flex-shrink-0 mt-0.5" />
                  <div>
                    <h4 className="text-sm font-medium text-green-800 dark:text-green-300">
                      Filtros Configurados
                    </h4>
                    <p className="text-sm text-green-700 dark:text-green-400 mt-1">
                      <strong>{selectedCarreraName}</strong> - {selectedAnio}° Año - {selectedCuatrimestre}° Cuatrimestre
                    </p>
                    <p className="text-xs text-green-600 dark:text-green-400 mt-1">
                      Solo se mostrarán materias correspondientes a estos filtros.
                    </p>
                  </div>
                </div>
              </div>
            )}

            <p className="text-gray-600 dark:text-gray-400 mb-6">
              {selectedCarrera && selectedAnio && selectedCuatrimestre ? 
                'Ahora puedes cargar horarios específicos para el período seleccionado.' :
                'Los filtros aseguran que solo se carguen materias del año y cuatrimestre específicos.'
              }
            </p>

            <button
              onClick={() => setShowHorarioUploader(true)}
              disabled={!selectedCarrera || !selectedAnio || !selectedCuatrimestre}
              className={`flex items-center space-x-2 ${
                selectedCarrera && selectedAnio && selectedCuatrimestre 
                  ? 'btn-primary' 
                  : 'btn-secondary opacity-50 cursor-not-allowed'
              }`}
            >
              <Upload className="h-4 w-4" />
              <span>
                {selectedCarrera && selectedAnio && selectedCuatrimestre ? 
                  'Cargar Horario Específico' : 
                  'Selecciona Filtros Primero'
                }
              </span>
            </button>
          </div>
        ) : activeTab === 'reportes' ? (
          <UserManagement />
        ) : null}
      </main>

      {/* Panel de favoritos */}
      {showFavorites && (
        <FavoritesPanel onClose={() => setShowFavorites(false)} />
      )}

      {/* Modales */}
      {showSearchModal && (
        <SearchModal onClose={() => setShowSearchModal(false)} />
      )}
      
      {showExportModal && (
        <ExportModal 
          horarios={horarios}
          carrera={selectedCarreraName}
          anio={selectedAnio}
          cuatrimestre={selectedCuatrimestre}
          onClose={() => setShowExportModal(false)} 
        />
      )}

      {/* Modal de carga de horarios */}
      {showHorarioUploader && (
        <HorarioUploader
          carrera={carreras.find(c => c.id.toString() === selectedCarrera)}
          anio={selectedAnio}
          cuatrimestre={selectedCuatrimestre}
          onClose={() => setShowHorarioUploader(false)}
          onSuccess={() => {
            setShowHorarioUploader(false);
            if (selectedCarrera && selectedAnio && selectedCuatrimestre) {
              loadHorarios(); // Recargar horarios después de agregar uno nuevo
            }
          }}
        />
      )}

      {/* Modal de Login */}
      {showLoginModal && (
        <div className="fixed inset-0 bg-black bg-opacity-50 flex items-center justify-center z-50 p-4">
          <div className="relative max-w-md w-full">
            <button
              onClick={() => setShowLoginModal(false)}
              className="absolute -top-12 right-0 text-white hover:text-gray-300 transition-colors"
              title="Cerrar"
            >
              <X className="h-8 w-8" />
            </button>
            <Login 
              onLoginSuccess={(userData) => {
                handleLoginSuccess(userData);
                setShowLoginModal(false);
              }}
            />
          </div>
        </div>
      )}
    </div>
  );
}

export default App;