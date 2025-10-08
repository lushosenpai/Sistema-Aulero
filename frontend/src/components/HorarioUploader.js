import React, { useState, useEffect } from 'react';
import { Upload, Plus, Trash2, Save, X, AlertCircle, CheckCircle } from 'lucide-react';
import apiService from '../services/api';

const HorarioUploader = ({ carrera, anio, cuatrimestre, onClose, onSuccess }) => {
  const [materias, setMaterias] = useState([]);
  const [profesores, setProfesores] = useState([]);
  const [aulas, setAulas] = useState([]);
  const [loading, setLoading] = useState(false);
  const [message, setMessage] = useState(null);
  
  const [formData, setFormData] = useState({
    materia_id: '',
    profesor_id: '',
    aula_id: '',
    dia_semana: '',
    hora_inicio: '',
    hora_fin: '',
    tipo_clase: 'Teórica'
  });

  const diasSemana = [
    { value: 1, label: 'Lunes' },
    { value: 2, label: 'Martes' },
    { value: 3, label: 'Miércoles' },
    { value: 4, label: 'Jueves' },
    { value: 5, label: 'Viernes' },
    { value: 6, label: 'Sábado' },
    { value: 7, label: 'Domingo' }
  ];

  const tiposClase = ['Teórica', 'Práctica', 'Teórico-Práctico', 'Laboratorio', 'Seminario'];

  useEffect(() => {
    loadData();
  }, [carrera, anio, cuatrimestre]);

  const loadData = async () => {
    try {
      setLoading(true);
      
      console.log('Cargando datos para carrera:', carrera, 'año:', anio, 'cuatrimestre:', cuatrimestre);
      
      // Cargar materias de la carrera seleccionada CON FILTROS de año y cuatrimestre
      if (carrera?.id && anio && cuatrimestre) {
        console.log('Solicitando materias para carrera_id:', carrera.id, 'año:', anio, 'cuatrimestre:', cuatrimestre);
        const materiasRes = await apiService.getMaterias({ 
          carrera_id: carrera.id,
          anio: anio,
          cuatrimestre: cuatrimestre
        });
        console.log('Respuesta de materias filtradas:', materiasRes);
        
        // Verificar estructura de la respuesta
        const materiasData = materiasRes.data || materiasRes || [];
        console.log('Materias filtradas encontradas:', materiasData.length);
        setMaterias(materiasData);
      } else {
        console.warn('Faltan filtros: carrera, año o cuatrimestre');
        setMaterias([]);
        if (!anio || !cuatrimestre) {
          setMessage({ 
            type: 'warning', 
            text: 'Por favor selecciona año y cuatrimestre para cargar las materias correspondientes' 
          });
        }
      }
      
      // Cargar profesores
      console.log('Cargando profesores...');
      const profesoresRes = await apiService.getProfesores();
      console.log('Respuesta de profesores:', profesoresRes);
      const profesoresData = profesoresRes.data || profesoresRes || [];
      setProfesores(profesoresData);
      
      // Cargar aulas
      console.log('Cargando aulas...');
      const aulasRes = await apiService.getAulas();
      console.log('Respuesta de aulas:', aulasRes);
      const aulasData = aulasRes.data || aulasRes || [];
      setAulas(aulasData);
      
      console.log('Datos cargados exitosamente');
      
    } catch (error) {
      setMessage({ type: 'error', text: 'Error al cargar datos: ' + error.message });
      console.error('Error completo:', error);
      console.error('Error response:', error.response);
    } finally {
      setLoading(false);
    }
  };

  const handleChange = (e) => {
    const { name, value } = e.target;
    setFormData(prev => ({
      ...prev,
      [name]: value
    }));
  };

  const handleSubmit = async (e) => {
    e.preventDefault();
    setMessage(null);

    // Validar campos obligatorios (profesor es opcional)
    if (!formData.materia_id || !formData.aula_id || 
        !formData.dia_semana || !formData.hora_inicio || !formData.hora_fin) {
      setMessage({ type: 'error', text: 'Por favor completa todos los campos obligatorios (*)' });
      return;
    }

    // Validar que hora_fin sea mayor a hora_inicio
    if (formData.hora_inicio >= formData.hora_fin) {
      setMessage({ type: 'error', text: 'La hora de fin debe ser posterior a la hora de inicio' });
      return;
    }

    try {
      setLoading(true);
      
      await apiService.createHorario(formData);
      
      setMessage({ type: 'success', text: 'Horario creado exitosamente' });
      
      // Limpiar formulario
      setFormData({
        materia_id: '',
        profesor_id: '',
        aula_id: '',
        dia_semana: '',
        hora_inicio: '',
        hora_fin: '',
        tipo_clase: 'Teórica'
      });

      // Notificar éxito
      if (onSuccess) {
        setTimeout(() => {
          onSuccess();
        }, 1000);
      }
      
    } catch (error) {
      const errorMsg = error.response?.data?.error || 'Error al crear el horario';
      setMessage({ type: 'error', text: errorMsg });
      console.error('Error:', error);
    } finally {
      setLoading(false);
    }
  };

  return (
    <div className="fixed inset-0 bg-black bg-opacity-50 flex items-center justify-center z-50 p-4">
      <div className="bg-white dark:bg-gray-800 rounded-lg shadow-xl max-w-2xl w-full max-h-[90vh] overflow-y-auto">
        {/* Header */}
        <div className="flex items-center justify-between p-6 border-b border-gray-200 dark:border-gray-700">
          <div className="flex items-center space-x-3">
            <Upload className="h-6 w-6 text-primary-600" />
            <div>
              <h2 className="text-xl font-semibold text-gray-900 dark:text-white">
                Cargar Horario
              </h2>
              {carrera && (
                <p className="text-sm text-gray-600 dark:text-gray-400">
                  {carrera.nombre}
                </p>
              )}
            </div>
          </div>
          <button
            onClick={onClose}
            className="text-gray-400 hover:text-gray-600 dark:hover:text-gray-300"
          >
            <X className="h-6 w-6" />
          </button>
        </div>

        {/* Mensaje de éxito/error */}
        {message && (
          <div className={`mx-6 mt-6 p-4 rounded-lg flex items-start space-x-3 ${
            message.type === 'success' 
              ? 'bg-green-50 dark:bg-green-900/20 text-green-800 dark:text-green-400' 
              : 'bg-red-50 dark:bg-red-900/20 text-red-800 dark:text-red-400'
          }`}>
            {message.type === 'success' ? (
              <CheckCircle className="h-5 w-5 flex-shrink-0" />
            ) : (
              <AlertCircle className="h-5 w-5 flex-shrink-0" />
            )}
            <p className="text-sm">{message.text}</p>
          </div>
        )}

        {/* Formulario */}
        <form onSubmit={handleSubmit} className="p-6 space-y-4">
          {/* Indicador de carga */}
          {loading && (
            <div className="text-center py-4">
              <p className="text-gray-600 dark:text-gray-400">Cargando datos...</p>
            </div>
          )}

          {/* Información de filtros */}
          {anio && cuatrimestre && (
            <div className="bg-blue-50 dark:bg-blue-900/20 border border-blue-200 dark:border-blue-800 rounded-lg p-4">
              <div className="flex items-start space-x-3">
                <AlertCircle className="h-5 w-5 text-blue-600 dark:text-blue-400 flex-shrink-0 mt-0.5" />
                <div>
                  <h4 className="text-sm font-medium text-blue-800 dark:text-blue-300">
                    Filtros Aplicados
                  </h4>
                  <p className="text-sm text-blue-700 dark:text-blue-400 mt-1">
                    Mostrando solo materias de <strong>{anio}° año</strong> y <strong>{cuatrimestre}° cuatrimestre</strong>
                  </p>
                  {materias.length > 0 && (
                    <p className="text-xs text-blue-600 dark:text-blue-400 mt-1">
                      {materias.length} materia(s) encontrada(s) para estos filtros
                    </p>
                  )}
                </div>
              </div>
            </div>
          )}

          {/* Materia */}
          <div>
            <label htmlFor="materia_id" className="block text-sm font-medium text-gray-700 dark:text-gray-300 mb-2">
              Materia * 
              {materias.length > 0 && (
                <span className="text-xs text-gray-500">
                  ({materias.length} disponible{materias.length !== 1 ? 's' : ''} para {anio}° año - {cuatrimestre}° cuatr.)
                </span>
              )}
            </label>
            <select
              id="materia_id"
              name="materia_id"
              value={formData.materia_id}
              onChange={handleChange}
              className="input-field"
              required
              disabled={loading}
            >
              <option value="">
                {loading ? 'Cargando materias...' : 
                 materias.length === 0 ? 
                   (anio && cuatrimestre ? 
                     `No hay materias para ${anio}° año - ${cuatrimestre}° cuatrimestre` : 
                     'Selecciona año y cuatrimestre primero'
                   ) : 
                   'Selecciona una materia'
                }
              </option>
              {materias.map((materia) => (
                <option key={materia.id} value={materia.id}>
                  {materia.codigo} - {materia.nombre}
                </option>
              ))}
            </select>
            {!loading && materias.length === 0 && anio && cuatrimestre && (
              <p className="text-xs text-red-600 dark:text-red-400 mt-1">
                No se encontraron materias para {anio}° año - {cuatrimestre}° cuatrimestre en esta carrera.
              </p>
            )}
            {!anio || !cuatrimestre && (
              <p className="text-xs text-amber-600 dark:text-amber-400 mt-1">
                Por favor selecciona año y cuatrimestre en los filtros principales para ver las materias disponibles.
              </p>
            )}
          </div>

          {/* Profesor */}
          <div>
            <label htmlFor="profesor_id" className="block text-sm font-medium text-gray-700 dark:text-gray-300 mb-2">
              Profesor (Opcional) {profesores.length > 0 && <span className="text-xs text-gray-500">({profesores.length} disponibles)</span>}
            </label>
            <select
              id="profesor_id"
              name="profesor_id"
              value={formData.profesor_id}
              onChange={handleChange}
              className="input-field"
              disabled={loading}
            >
              <option value="">
                {loading ? 'Cargando profesores...' : profesores.length === 0 ? 'No hay profesores disponibles' : 'Sin profesor asignado'}
              </option>
              {profesores.map((profesor) => (
                <option key={profesor.id} value={profesor.id}>
                  {profesor.nombre} {profesor.apellido}{profesor.titulo ? ` - ${profesor.titulo}` : ''}
                </option>
              ))}
            </select>
          </div>

          {/* Aula */}
          <div>
            <label htmlFor="aula_id" className="block text-sm font-medium text-gray-700 dark:text-gray-300 mb-2">
              Aula * {aulas.length > 0 && <span className="text-xs text-gray-500">({aulas.length} disponibles)</span>}
            </label>
            <select
              id="aula_id"
              name="aula_id"
              value={formData.aula_id}
              onChange={handleChange}
              className="input-field"
              required
              disabled={loading}
            >
              <option value="">
                {loading ? 'Cargando aulas...' : aulas.length === 0 ? 'No hay aulas disponibles' : 'Selecciona un aula'}
              </option>
              {aulas.map((aula) => (
                <option key={aula.id} value={aula.id}>
                  {aula.nombre} - {aula.edificio} (Cap: {aula.capacidad})
                </option>
              ))}
            </select>
          </div>

          {/* Día de la semana y Tipo de clase */}
          <div className="grid grid-cols-1 md:grid-cols-2 gap-4">
            <div>
              <label htmlFor="dia_semana" className="block text-sm font-medium text-gray-700 dark:text-gray-300 mb-2">
                Día de la semana *
              </label>
              <select
                id="dia_semana"
                name="dia_semana"
                value={formData.dia_semana}
                onChange={handleChange}
                className="input-field"
                required
              >
                <option value="">Selecciona un día</option>
                {diasSemana.map((dia) => (
                  <option key={dia.value} value={dia.value}>
                    {dia.label}
                  </option>
                ))}
              </select>
            </div>

            <div>
              <label htmlFor="tipo_clase" className="block text-sm font-medium text-gray-700 dark:text-gray-300 mb-2">
                Tipo de clase *
              </label>
              <select
                id="tipo_clase"
                name="tipo_clase"
                value={formData.tipo_clase}
                onChange={handleChange}
                className="input-field"
                required
              >
                {tiposClase.map((tipo) => (
                  <option key={tipo} value={tipo}>
                    {tipo}
                  </option>
                ))}
              </select>
            </div>
          </div>

          {/* Horarios */}
          <div className="grid grid-cols-1 md:grid-cols-2 gap-4">
            <div>
              <label htmlFor="hora_inicio" className="block text-sm font-medium text-gray-700 dark:text-gray-300 mb-2">
                Hora de inicio *
              </label>
              <input
                type="time"
                id="hora_inicio"
                name="hora_inicio"
                value={formData.hora_inicio}
                onChange={handleChange}
                className="input-field"
                required
              />
            </div>

            <div>
              <label htmlFor="hora_fin" className="block text-sm font-medium text-gray-700 dark:text-gray-300 mb-2">
                Hora de fin *
              </label>
              <input
                type="time"
                id="hora_fin"
                name="hora_fin"
                value={formData.hora_fin}
                onChange={handleChange}
                className="input-field"
                required
              />
            </div>
          </div>

          {/* Botones */}
          <div className="flex justify-end space-x-3 pt-4 border-t border-gray-200 dark:border-gray-700">
            <button
              type="button"
              onClick={onClose}
              className="btn-secondary"
              disabled={loading}
            >
              Cancelar
            </button>
            <button
              type="submit"
              className="btn-primary flex items-center space-x-2"
              disabled={loading}
            >
              <Save className="h-4 w-4" />
              <span>{loading ? 'Guardando...' : 'Guardar Horario'}</span>
            </button>
          </div>
        </form>
      </div>
    </div>
  );
};

export default HorarioUploader;
