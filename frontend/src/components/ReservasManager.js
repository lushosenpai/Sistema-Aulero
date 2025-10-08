import React, { useState, useEffect, useCallback } from 'react';
import { 
  Calendar, 
  Clock, 
  MapPin, 
  Plus, 
  Check, 
  X, 
  AlertCircle,
  Filter,
  BookOpen,
  GraduationCap
} from 'lucide-react';
import apiService from '../services/api';

const ReservasManager = () => {
  const [reservas, setReservas] = useState([]);
  const [aulas, setAulas] = useState([]);
  const [carreras, setCarreras] = useState([]);
  const [materias, setMaterias] = useState([]);
  const [loading, setLoading] = useState(false);
  const [error, setError] = useState(null);
  const [showForm, setShowForm] = useState(false);
  const [selectedFecha, setSelectedFecha] = useState('');
  const [selectedAula, setSelectedAula] = useState('');
  const [selectedEstado, setSelectedEstado] = useState('');

  // Estados del formulario
  const [tipoReserva, setTipoReserva] = useState('cuatrimestre'); // 'cuatrimestre' o 'eventual'
  const [filtroFacultad, setFiltroFacultad] = useState(''); // Filtro para carreras por facultad
  const [formData, setFormData] = useState({
    tipo_reserva: 'cuatrimestre',
    aula_id: '',
    solicitante_nombre: '',
    solicitante_email: '',
    solicitante_telefono: '',
    motivo: '',
    descripcion: '',
    
    // Para Préstamo Eventual
    fecha_inicio: '',
    fecha_fin: '',
    hora_inicio: '',
    hora_fin: '',
    
    // Para Reserva por Cuatrimestre
    cuatrimestre: '',
    anio: '',
    asignatura_id: '',
    carreras_ids: [] // Array de IDs de carreras (selección múltiple)
  });

  useEffect(() => {
    loadData();
  }, []);

  const loadData = async () => {
    try {
      const [reservasRes, aulasRes, carrerasRes] = await Promise.all([
        apiService.getReservas(),
        apiService.getAulas(),
        apiService.getCarreras()
      ]);
      setReservas(reservasRes.data || []);
      setAulas(aulasRes.data || []);
      setCarreras(carrerasRes.data || []);
    } catch (error) {
      setError('Error al cargar datos');
      console.error('Error:', error);
    }
  };

  // Cargar materias cuando se selecciona una carrera
  const loadMaterias = async (carreraId) => {
    try {
      const response = await apiService.getMaterias({ carrera_id: carreraId });
      setMaterias(response.data || []);
    } catch (error) {
      console.error('Error al cargar materias:', error);
    }
  };

  // Manejar cambio en selección múltiple de carreras
  const handleCarreraChange = (carreraId) => {
    const currentCarreras = formData.carreras_ids || [];
    let newCarreras;
    
    if (currentCarreras.includes(carreraId)) {
      // Quitar carrera
      newCarreras = currentCarreras.filter(id => id !== carreraId);
    } else {
      // Agregar carrera
      newCarreras = [...currentCarreras, carreraId];
    }
    
    setFormData({...formData, carreras_ids: newCarreras});
    
    // Cargar materias de la primera carrera seleccionada
    if (newCarreras.length > 0) {
      loadMaterias(newCarreras[0]);
    }
  };

  const loadReservas = useCallback(async () => {
    try {
      setLoading(true);
      const params = {};
      if (selectedFecha) params.fecha = selectedFecha;
      if (selectedAula) params.aula_id = selectedAula;
      if (selectedEstado) params.estado = selectedEstado;

      const response = await apiService.getReservas(params);
      setReservas(response.data || []);
    } catch (error) {
      setError('Error al cargar reservas');
      console.error('Error:', error);
    } finally {
      setLoading(false);
    }
  }, [selectedFecha, selectedAula, selectedEstado]);

  useEffect(() => {
    loadReservas();
  }, [loadReservas]);

  const handleSubmit = async (e) => {
    e.preventDefault();
    
    // Validaciones según tipo de reserva
    if (tipoReserva === 'eventual') {
      if (!formData.fecha_inicio || !formData.fecha_fin) {
        setError('Debe especificar fecha de inicio y fin para préstamo eventual');
        return;
      }
      if (new Date(formData.fecha_inicio) > new Date(formData.fecha_fin)) {
        setError('La fecha de inicio no puede ser posterior a la fecha de fin');
        return;
      }
    } else {
      // Cuatrimestre
      if (!formData.cuatrimestre || !formData.anio) {
        setError('Debe especificar cuatrimestre y año');
        return;
      }
      if (!formData.carreras_ids || formData.carreras_ids.length === 0) {
        setError('Debe seleccionar al menos una carrera');
        return;
      }
      if (!formData.asignatura_id) {
        setError('Debe seleccionar una asignatura');
        return;
      }
    }
    
    try {
      setLoading(true);
      setError(null);
      
      const dataToSend = {
        ...formData,
        tipo_reserva: tipoReserva,
        carreras_ids: JSON.stringify(formData.carreras_ids || [])
      };
      
      await apiService.createReserva(dataToSend);
      setShowForm(false);
      resetForm();
      loadReservas();
    } catch (error) {
      setError('Error al crear reserva: ' + (error.response?.data?.error || error.message));
    } finally {
      setLoading(false);
    }
  };

  const resetForm = () => {
    setTipoReserva('cuatrimestre');
    setFiltroFacultad('');
    setFormData({
      tipo_reserva: 'cuatrimestre',
      aula_id: '',
      solicitante_nombre: '',
      solicitante_email: '',
      solicitante_telefono: '',
      motivo: '',
      descripcion: '',
      fecha_inicio: '',
      fecha_fin: '',
      hora_inicio: '',
      hora_fin: '',
      cuatrimestre: '',
      anio: '',
      asignatura_id: '',
      carreras_ids: []
    });
    setMaterias([]);
  };

  const handleStatusChange = async (reservaId, nuevoEstado, observaciones = '') => {
    try {
      await apiService.updateReserva(reservaId, { 
        estado: nuevoEstado, 
        observaciones 
      });
      loadReservas();
    } catch (error) {
      setError('Error al actualizar reserva');
      console.error('Error:', error);
    }
  };

  const getStatusBadge = (estado) => {
    const statusConfig = {
      pendiente: { bg: 'bg-yellow-100', text: 'text-yellow-800', icon: Clock },
      aprobada: { bg: 'bg-green-100', text: 'text-green-800', icon: Check },
      rechazada: { bg: 'bg-red-100', text: 'text-red-800', icon: X },
      cancelada: { bg: 'bg-gray-100', text: 'text-gray-800', icon: X }
    };

    const config = statusConfig[estado] || statusConfig.pendiente;
    const Icon = config.icon;

    return (
      <span className={`inline-flex items-center px-2.5 py-0.5 rounded-full text-xs font-medium ${config.bg} ${config.text}`}>
        <Icon className="w-3 h-3 mr-1" />
        {estado.charAt(0).toUpperCase() + estado.slice(1)}
      </span>
    );
  };

  // Obtener fecha actual para el input date
  const today = new Date().toISOString().split('T')[0];

  return (
    <div className="space-y-6">
      {/* Header */}
      <div className="flex flex-col sm:flex-row justify-between items-start sm:items-center gap-4">
        <div>
          <h1 className="text-2xl font-bold text-gray-900 dark:text-white">
            Gestión de Reservas de Aulas
          </h1>
          <p className="text-gray-600 dark:text-gray-400 mt-1">
            Administra las reservas y disponibilidad de aulas
          </p>
        </div>
        
        <button
          onClick={() => setShowForm(true)}
          className="inline-flex items-center px-4 py-2 bg-blue-600 text-white rounded-lg hover:bg-blue-700 transition-colors"
        >
          <Plus className="w-4 h-4 mr-2" />
          Nueva Reserva
        </button>
      </div>

      {/* Error Alert */}
      {error && (
        <div className="flex items-center p-4 bg-red-50 dark:bg-red-900/20 border border-red-200 dark:border-red-800 rounded-lg">
          <AlertCircle className="w-5 h-5 text-red-600 dark:text-red-400 mr-3" />
          <span className="text-red-700 dark:text-red-300">{error}</span>
          <button
            onClick={() => setError(null)}
            className="ml-auto text-red-600 dark:text-red-400 hover:text-red-800 dark:hover:text-red-200"
          >
            <X className="w-4 h-4" />
          </button>
        </div>
      )}

      {/* Filtros */}
      <div className="bg-white dark:bg-gray-800 rounded-lg border border-gray-200 dark:border-gray-700 p-4">
        <div className="flex items-center gap-2 mb-4">
          <Filter className="w-4 h-4 text-gray-500" />
          <span className="font-medium text-gray-700 dark:text-gray-300">Filtros</span>
        </div>
        
        <div className="grid grid-cols-1 md:grid-cols-3 gap-4">
          <div>
            <label className="block text-sm font-medium text-gray-700 dark:text-gray-300 mb-1">
              Fecha
            </label>
            <input
              type="date"
              value={selectedFecha}
              onChange={(e) => setSelectedFecha(e.target.value)}
              className="w-full px-3 py-2 border border-gray-300 dark:border-gray-600 rounded-lg bg-white dark:bg-gray-700 text-gray-900 dark:text-white"
            />
          </div>
          
          <div>
            <label className="block text-sm font-medium text-gray-700 dark:text-gray-300 mb-1">
              Aula
            </label>
            <select
              value={selectedAula}
              onChange={(e) => setSelectedAula(e.target.value)}
              className="w-full px-3 py-2 border border-gray-300 dark:border-gray-600 rounded-lg bg-white dark:bg-gray-700 text-gray-900 dark:text-white"
            >
              <option value="">Todas las aulas</option>
              {aulas.map(aula => (
                <option key={aula.id} value={aula.id}>
                  {aula.nombre} - {aula.edificio}
                </option>
              ))}
            </select>
          </div>
          
          <div>
            <label className="block text-sm font-medium text-gray-700 dark:text-gray-300 mb-1">
              Estado
            </label>
            <select
              value={selectedEstado}
              onChange={(e) => setSelectedEstado(e.target.value)}
              className="w-full px-3 py-2 border border-gray-300 dark:border-gray-600 rounded-lg bg-white dark:bg-gray-700 text-gray-900 dark:text-white"
            >
              <option value="">Todos los estados</option>
              <option value="pendiente">Pendiente</option>
              <option value="aprobada">Aprobada</option>
              <option value="rechazada">Rechazada</option>
              <option value="cancelada">Cancelada</option>
            </select>
          </div>
        </div>
      </div>

      {/* Lista de Reservas */}
      <div className="bg-white dark:bg-gray-800 rounded-lg border border-gray-200 dark:border-gray-700">
        <div className="p-4 border-b border-gray-200 dark:border-gray-700">
          <h2 className="text-lg font-semibold text-gray-900 dark:text-white">
            Reservas Registradas ({reservas.length})
          </h2>
        </div>
        
        {loading ? (
          <div className="p-8 text-center">
            <div className="animate-spin rounded-full h-8 w-8 border-b-2 border-blue-600 mx-auto"></div>
            <p className="text-gray-500 dark:text-gray-400 mt-2">Cargando reservas...</p>
          </div>
        ) : reservas.length === 0 ? (
          <div className="p-8 text-center">
            <Calendar className="w-12 h-12 text-gray-400 mx-auto mb-4" />
            <p className="text-gray-500 dark:text-gray-400">No hay reservas registradas</p>
          </div>
        ) : (
          <div className="divide-y divide-gray-200 dark:divide-gray-700">
            {reservas.map(reserva => (
              <div key={reserva.id} className="p-4 hover:bg-gray-50 dark:hover:bg-gray-750 transition-colors">
                <div className="flex flex-col lg:flex-row lg:items-center lg:justify-between gap-4">
                  <div className="flex-1">
                    <div className="flex items-start justify-between mb-2">
                      <div>
                        <h3 className="font-semibold text-gray-900 dark:text-white">
                          {reserva.motivo}
                        </h3>
                        <p className="text-sm text-gray-600 dark:text-gray-400">
                          por {reserva.solicitante_nombre}
                        </p>
                      </div>
                      {getStatusBadge(reserva.estado)}
                    </div>
                    
                    <div className="grid grid-cols-1 md:grid-cols-3 gap-4 text-sm text-gray-600 dark:text-gray-400">
                      <div className="flex items-center">
                        <Calendar className="w-4 h-4 mr-2" />
                        {new Date(reserva.fecha_reserva).toLocaleDateString('es-ES')}
                      </div>
                      <div className="flex items-center">
                        <Clock className="w-4 h-4 mr-2" />
                        {reserva.hora_inicio} - {reserva.hora_fin}
                      </div>
                      <div className="flex items-center">
                        <MapPin className="w-4 h-4 mr-2" />
                        {reserva.aula_nombre} ({reserva.edificio})
                      </div>
                    </div>
                    
                    {reserva.descripcion && (
                      <p className="mt-2 text-sm text-gray-600 dark:text-gray-400">
                        {reserva.descripcion}
                      </p>
                    )}
                    
                    {reserva.observaciones && (
                      <p className="mt-2 text-sm text-blue-600 dark:text-blue-400 bg-blue-50 dark:bg-blue-900/20 p-2 rounded">
                        <strong>Observaciones:</strong> {reserva.observaciones}
                      </p>
                    )}
                  </div>
                  
                  {reserva.estado === 'pendiente' && (
                    <div className="flex gap-2">
                      <button
                        onClick={() => handleStatusChange(reserva.id, 'aprobada', 'Reserva aprobada')}
                        className="px-3 py-1 bg-green-600 text-white rounded text-sm hover:bg-green-700 transition-colors"
                      >
                        Aprobar
                      </button>
                      <button
                        onClick={() => handleStatusChange(reserva.id, 'rechazada', 'Reserva rechazada')}
                        className="px-3 py-1 bg-red-600 text-white rounded text-sm hover:bg-red-700 transition-colors"
                      >
                        Rechazar
                      </button>
                    </div>
                  )}
                </div>
              </div>
            ))}
          </div>
        )}
      </div>

      {/* Modal de Nueva Reserva */}
      {showForm && (
        <div className="fixed inset-0 bg-black bg-opacity-50 flex items-center justify-center p-4 z-50">
          <div className="bg-white dark:bg-gray-800 rounded-lg max-w-3xl w-full max-h-[90vh] overflow-y-auto">
            <div className="p-6">
              <div className="flex items-center justify-between mb-6">
                <h2 className="text-xl font-bold text-gray-900 dark:text-white">
                  Nueva Reserva de Aula
                </h2>
                <button
                  onClick={() => {
                    setShowForm(false);
                    resetForm();
                  }}
                  className="text-gray-400 hover:text-gray-600 dark:hover:text-gray-200"
                >
                  <X className="w-6 h-6" />
                </button>
              </div>
              
              {/* Selector de Tipo de Reserva */}
              <div className="mb-6 p-4 bg-blue-50 dark:bg-blue-900/20 rounded-lg border border-blue-200 dark:border-blue-800">
                <label className="block text-sm font-medium text-gray-700 dark:text-gray-300 mb-3">
                  Tipo de Reserva *
                </label>
                <div className="grid grid-cols-2 gap-4">
                  <button
                    type="button"
                    onClick={() => {
                      setTipoReserva('cuatrimestre');
                      setFormData({...formData, tipo_reserva: 'cuatrimestre'});
                    }}
                    className={`p-4 rounded-lg border-2 transition-all ${
                      tipoReserva === 'cuatrimestre'
                        ? 'border-blue-600 bg-blue-100 dark:bg-blue-900/40 text-blue-900 dark:text-blue-100'
                        : 'border-gray-300 dark:border-gray-600 hover:border-blue-400'
                    }`}
                  >
                    <Calendar className="w-6 h-6 mx-auto mb-2" />
                    <div className="font-semibold">Por Cuatrimestre</div>
                    <div className="text-xs mt-1 opacity-75">Reserva semestral para asignatura</div>
                  </button>
                  
                  <button
                    type="button"
                    onClick={() => {
                      setTipoReserva('eventual');
                      setFormData({...formData, tipo_reserva: 'eventual'});
                    }}
                    className={`p-4 rounded-lg border-2 transition-all ${
                      tipoReserva === 'eventual'
                        ? 'border-blue-600 bg-blue-100 dark:bg-blue-900/40 text-blue-900 dark:text-blue-100'
                        : 'border-gray-300 dark:border-gray-600 hover:border-blue-400'
                    }`}
                  >
                    <Clock className="w-6 h-6 mx-auto mb-2" />
                    <div className="font-semibold">Préstamo Eventual</div>
                    <div className="text-xs mt-1 opacity-75">Reserva con fecha específica</div>
                  </button>
                </div>
              </div>
              
              <form onSubmit={handleSubmit} className="space-y-4">
                {/* Información del Solicitante */}
                <div className="border-t border-gray-200 dark:border-gray-700 pt-4">
                  <h3 className="text-md font-semibold text-gray-900 dark:text-white mb-3 flex items-center">
                    <GraduationCap className="w-5 h-5 mr-2 text-blue-600" />
                    Información del Solicitante
                  </h3>
                  
                  <div className="grid grid-cols-1 md:grid-cols-2 gap-4">
                    <div>
                      <label className="block text-sm font-medium text-gray-700 dark:text-gray-300 mb-1">
                        Nombre Completo
                      </label>
                      <input
                        type="text"
                        value={formData.solicitante_nombre}
                        onChange={(e) => setFormData({...formData, solicitante_nombre: e.target.value})}
                        className="w-full px-3 py-2 border border-gray-300 dark:border-gray-600 rounded-lg bg-white dark:bg-gray-700 text-gray-900 dark:text-white"
                        placeholder="Nombre completo (opcional)"
                      />
                    </div>
                    
                    <div>
                      <label className="block text-sm font-medium text-gray-700 dark:text-gray-300 mb-1">
                        Email
                      </label>
                      <input
                        type="email"
                        value={formData.solicitante_email}
                        onChange={(e) => setFormData({...formData, solicitante_email: e.target.value})}
                        className="w-full px-3 py-2 border border-gray-300 dark:border-gray-600 rounded-lg bg-white dark:bg-gray-700 text-gray-900 dark:text-white"
                        placeholder="email@ejemplo.com (opcional)"
                      />
                    </div>
                    
                    <div>
                      <label className="block text-sm font-medium text-gray-700 dark:text-gray-300 mb-1">
                        Teléfono
                      </label>
                      <input
                        type="tel"
                        value={formData.solicitante_telefono}
                        onChange={(e) => setFormData({...formData, solicitante_telefono: e.target.value})}
                        className="w-full px-3 py-2 border border-gray-300 dark:border-gray-600 rounded-lg bg-white dark:bg-gray-700 text-gray-900 dark:text-white"
                        placeholder="Número de teléfono"
                      />
                    </div>
                  </div>
                </div>

                {/* Aula */}
                <div className="border-t border-gray-200 dark:border-gray-700 pt-4">
                  <h3 className="text-md font-semibold text-gray-900 dark:text-white mb-3 flex items-center">
                    <MapPin className="w-5 h-5 mr-2 text-blue-600" />
                    Selección de Aula
                  </h3>
                  
                  <div>
                    <label className="block text-sm font-medium text-gray-700 dark:text-gray-300 mb-1">
                      Aula *
                    </label>
                    <select
                      required
                      value={formData.aula_id}
                      onChange={(e) => setFormData({...formData, aula_id: e.target.value})}
                      className="w-full px-3 py-2 border border-gray-300 dark:border-gray-600 rounded-lg bg-white dark:bg-gray-700 text-gray-900 dark:text-white"
                    >
                      <option value="">Seleccionar aula</option>
                      {aulas.map(aula => (
                        <option key={aula.id} value={aula.id}>
                          {aula.nombre} - {aula.edificio} (Capacidad: {aula.capacidad})
                        </option>
                      ))}
                    </select>
                  </div>
                </div>

                {/* Campos específicos según tipo de reserva */}
                {tipoReserva === 'eventual' ? (
                  /* PRÉSTAMO EVENTUAL */
                  <div className="border-t border-gray-200 dark:border-gray-700 pt-4">
                    <h3 className="text-md font-semibold text-gray-900 dark:text-white mb-3 flex items-center">
                      <Clock className="w-5 h-5 mr-2 text-blue-600" />
                      Período del Préstamo
                    </h3>
                    
                    <div className="grid grid-cols-1 md:grid-cols-2 gap-4">
                      <div>
                        <label className="block text-sm font-medium text-gray-700 dark:text-gray-300 mb-1">
                          Fecha de Inicio *
                        </label>
                        <input
                          type="date"
                          required
                          min={today}
                          value={formData.fecha_inicio}
                          onChange={(e) => setFormData({...formData, fecha_inicio: e.target.value})}
                          className="w-full px-3 py-2 border border-gray-300 dark:border-gray-600 rounded-lg bg-white dark:bg-gray-700 text-gray-900 dark:text-white"
                        />
                      </div>
                      
                      <div>
                        <label className="block text-sm font-medium text-gray-700 dark:text-gray-300 mb-1">
                          Fecha de Fin *
                        </label>
                        <input
                          type="date"
                          required
                          min={formData.fecha_inicio || today}
                          value={formData.fecha_fin}
                          onChange={(e) => setFormData({...formData, fecha_fin: e.target.value})}
                          className="w-full px-3 py-2 border border-gray-300 dark:border-gray-600 rounded-lg bg-white dark:bg-gray-700 text-gray-900 dark:text-white"
                        />
                      </div>
                      
                      <div>
                        <label className="block text-sm font-medium text-gray-700 dark:text-gray-300 mb-1">
                          Hora de Inicio *
                        </label>
                        <input
                          type="time"
                          required
                          value={formData.hora_inicio}
                          onChange={(e) => setFormData({...formData, hora_inicio: e.target.value})}
                          className="w-full px-3 py-2 border border-gray-300 dark:border-gray-600 rounded-lg bg-white dark:bg-gray-700 text-gray-900 dark:text-white"
                        />
                      </div>
                      
                      <div>
                        <label className="block text-sm font-medium text-gray-700 dark:text-gray-300 mb-1">
                          Hora de Fin *
                        </label>
                        <input
                          type="time"
                          required
                          value={formData.hora_fin}
                          onChange={(e) => setFormData({...formData, hora_fin: e.target.value})}
                          className="w-full px-3 py-2 border border-gray-300 dark:border-gray-600 rounded-lg bg-white dark:bg-gray-700 text-gray-900 dark:text-white"
                        />
                      </div>
                    </div>
                  </div>
                ) : (
                  /* RESERVA POR CUATRIMESTRE */
                  <div className="border-t border-gray-200 dark:border-gray-700 pt-4">
                    <h3 className="text-md font-semibold text-gray-900 dark:text-white mb-3 flex items-center">
                      <BookOpen className="w-5 h-5 mr-2 text-blue-600" />
                      Información Académica
                    </h3>
                    
                    <div className="grid grid-cols-1 md:grid-cols-2 gap-4 mb-4">
                      <div>
                        <label className="block text-sm font-medium text-gray-700 dark:text-gray-300 mb-1">
                          Cuatrimestre *
                        </label>
                        <select
                          required
                          value={formData.cuatrimestre}
                          onChange={(e) => setFormData({...formData, cuatrimestre: e.target.value})}
                          className="w-full px-3 py-2 border border-gray-300 dark:border-gray-600 rounded-lg bg-white dark:bg-gray-700 text-gray-900 dark:text-white"
                        >
                          <option value="">Seleccionar cuatrimestre</option>
                          <option value="1">Primer Cuatrimestre</option>
                          <option value="2">Segundo Cuatrimestre</option>
                          <option value="anual">Anual</option>
                        </select>
                      </div>
                      
                      <div>
                        <label className="block text-sm font-medium text-gray-700 dark:text-gray-300 mb-1">
                          Año *
                        </label>
                        <select
                          required
                          value={formData.anio}
                          onChange={(e) => setFormData({...formData, anio: e.target.value})}
                          className="w-full px-3 py-2 border border-gray-300 dark:border-gray-600 rounded-lg bg-white dark:bg-gray-700 text-gray-900 dark:text-white"
                        >
                          <option value="">Seleccionar año</option>
                          <option value="1">1º Año</option>
                          <option value="2">2º Año</option>
                          <option value="3">3º Año</option>
                          <option value="4">4º Año</option>
                          <option value="5">5º Año</option>
                        </select>
                      </div>
                    </div>
                    
                    {/* Selección múltiple de carreras */}
                    <div className="mb-4">
                      <label className="block text-sm font-medium text-gray-700 dark:text-gray-300 mb-2">
                        Carreras * (puede seleccionar múltiples)
                      </label>
                      
                      {/* Filtro por Facultad */}
                      <div className="mb-3 flex gap-2">
                        <button
                          type="button"
                          onClick={() => setFiltroFacultad('')}
                          className={`flex-1 px-3 py-2 text-sm rounded-lg border-2 transition-all ${
                            filtroFacultad === ''
                              ? 'border-blue-600 bg-blue-50 dark:bg-blue-900/30 text-blue-700 dark:text-blue-300 font-semibold'
                              : 'border-gray-300 dark:border-gray-600 text-gray-600 dark:text-gray-400 hover:border-blue-400'
                          }`}
                        >
                          Todas
                        </button>
                        <button
                          type="button"
                          onClick={() => setFiltroFacultad('FICA')}
                          className={`flex-1 px-3 py-2 text-sm rounded-lg border-2 transition-all ${
                            filtroFacultad === 'FICA'
                              ? 'border-blue-600 bg-blue-50 dark:bg-blue-900/30 text-blue-700 dark:text-blue-300 font-semibold'
                              : 'border-gray-300 dark:border-gray-600 text-gray-600 dark:text-gray-400 hover:border-blue-400'
                          }`}
                        >
                          FICA
                        </button>
                        <button
                          type="button"
                          onClick={() => setFiltroFacultad('FCEJS')}
                          className={`flex-1 px-3 py-2 text-sm rounded-lg border-2 transition-all ${
                            filtroFacultad === 'FCEJS'
                              ? 'border-blue-600 bg-blue-50 dark:bg-blue-900/30 text-blue-700 dark:text-blue-300 font-semibold'
                              : 'border-gray-300 dark:border-gray-600 text-gray-600 dark:text-gray-400 hover:border-blue-400'
                          }`}
                        >
                          FCEJS
                        </button>
                      </div>
                      
                      <div className="border border-gray-300 dark:border-gray-600 rounded-lg p-3 max-h-48 overflow-y-auto bg-white dark:bg-gray-700">
                        {carreras
                          .filter(carrera => !filtroFacultad || carrera.facultad === filtroFacultad)
                          .map(carrera => (
                          <label
                            key={carrera.id}
                            className="flex items-center p-2 hover:bg-gray-100 dark:hover:bg-gray-600 rounded cursor-pointer"
                          >
                            <input
                              type="checkbox"
                              checked={(formData.carreras_ids || []).includes(carrera.id.toString())}
                              onChange={() => handleCarreraChange(carrera.id.toString())}
                              className="mr-3 h-4 w-4 text-blue-600 border-gray-300 rounded focus:ring-blue-500"
                            />
                            <div className="flex-1">
                              <div className="text-sm font-medium text-gray-900 dark:text-white">
                                {carrera.nombre}
                              </div>
                              <div className="text-xs text-gray-500 dark:text-gray-400">
                                {carrera.facultad}
                              </div>
                            </div>
                          </label>
                        ))}
                        {carreras.filter(carrera => !filtroFacultad || carrera.facultad === filtroFacultad).length === 0 && (
                          <p className="text-sm text-gray-500 dark:text-gray-400 text-center py-4">
                            No hay carreras disponibles para esta facultad
                          </p>
                        )}
                      </div>
                      {formData.carreras_ids && formData.carreras_ids.length > 0 && (
                        <p className="text-xs text-blue-600 dark:text-blue-400 mt-1">
                          {formData.carreras_ids.length} carrera(s) seleccionada(s)
                        </p>
                      )}
                    </div>
                    
                    {/* Asignatura (obligatoria) */}
                    <div>
                      <label className="block text-sm font-medium text-gray-700 dark:text-gray-300 mb-1">
                        Asignatura *
                      </label>
                      <select
                        required
                        value={formData.asignatura_id}
                        onChange={(e) => setFormData({...formData, asignatura_id: e.target.value})}
                        className="w-full px-3 py-2 border border-gray-300 dark:border-gray-600 rounded-lg bg-white dark:bg-gray-700 text-gray-900 dark:text-white"
                      >
                        <option value="">Seleccionar asignatura</option>
                        {materias.map(materia => (
                          <option key={materia.id} value={materia.id}>
                            {materia.nombre}
                          </option>
                        ))}
                      </select>
                      {materias.length === 0 && (
                        <p className="text-xs text-amber-600 dark:text-amber-400 mt-1">
                          ⚠️ Seleccione al menos una carrera para ver las asignaturas disponibles
                        </p>
                      )}
                    </div>
                    
                    <div className="grid grid-cols-1 md:grid-cols-2 gap-4 mt-4">
                      <div>
                        <label className="block text-sm font-medium text-gray-700 dark:text-gray-300 mb-1">
                          Hora de Inicio *
                        </label>
                        <input
                          type="time"
                          required
                          value={formData.hora_inicio}
                          onChange={(e) => setFormData({...formData, hora_inicio: e.target.value})}
                          className="w-full px-3 py-2 border border-gray-300 dark:border-gray-600 rounded-lg bg-white dark:bg-gray-700 text-gray-900 dark:text-white"
                        />
                      </div>
                      
                      <div>
                        <label className="block text-sm font-medium text-gray-700 dark:text-gray-300 mb-1">
                          Hora de Fin *
                        </label>
                        <input
                          type="time"
                          required
                          value={formData.hora_fin}
                          onChange={(e) => setFormData({...formData, hora_fin: e.target.value})}
                          className="w-full px-3 py-2 border border-gray-300 dark:border-gray-600 rounded-lg bg-white dark:bg-gray-700 text-gray-900 dark:text-white"
                        />
                      </div>
                    </div>
                  </div>
                )}
                
                {/* Motivo y Descripción */}
                <div className="border-t border-gray-200 dark:border-gray-700 pt-4">
                  <div>
                    <label className="block text-sm font-medium text-gray-700 dark:text-gray-300 mb-1">
                      Motivo de la Reserva *
                    </label>
                    <input
                      type="text"
                      required
                      value={formData.motivo}
                      onChange={(e) => setFormData({...formData, motivo: e.target.value})}
                      className="w-full px-3 py-2 border border-gray-300 dark:border-gray-600 rounded-lg bg-white dark:bg-gray-700 text-gray-900 dark:text-white"
                      placeholder="Ej: Clase de Programación, Reunión de estudio, etc."
                    />
                  </div>
                  
                  <div className="mt-4">
                    <label className="block text-sm font-medium text-gray-700 dark:text-gray-300 mb-1">
                      Descripción Adicional
                    </label>
                    <textarea
                      rows={3}
                      value={formData.descripcion}
                      onChange={(e) => setFormData({...formData, descripcion: e.target.value})}
                      className="w-full px-3 py-2 border border-gray-300 dark:border-gray-600 rounded-lg bg-white dark:bg-gray-700 text-gray-900 dark:text-white resize-none"
                      placeholder="Información adicional sobre la reserva..."
                    />
                  </div>
                </div>
                
                {/* Botones de acción */}
                <div className="flex justify-end gap-3 pt-4 border-t border-gray-200 dark:border-gray-700">
                  <button
                    type="button"
                    onClick={() => {
                      setShowForm(false);
                      resetForm();
                    }}
                    className="px-4 py-2 text-gray-700 dark:text-gray-300 border border-gray-300 dark:border-gray-600 rounded-lg hover:bg-gray-50 dark:hover:bg-gray-700 transition-colors"
                  >
                    Cancelar
                  </button>
                  <button
                    type="submit"
                    disabled={loading}
                    className="px-4 py-2 bg-blue-600 text-white rounded-lg hover:bg-blue-700 transition-colors disabled:opacity-50"
                  >
                    {loading ? 'Creando...' : 'Crear Reserva'}
                  </button>
                </div>
              </form>
            </div>
          </div>
        </div>
      )}
    </div>
  );
};

export default ReservasManager;