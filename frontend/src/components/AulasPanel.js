import React, { useState, useEffect } from 'react';
import { Building2, Plus, Edit, Trash2, Search, X, Save, AlertCircle } from 'lucide-react';
import apiService from '../services/api';

const AulasPanel = () => {
  const [aulas, setAulas] = useState([]);
  const [loading, setLoading] = useState(true);
  const [searchTerm, setSearchTerm] = useState('');
  const [showModal, setShowModal] = useState(false);
  const [editingAula, setEditingAula] = useState(null);
  const [formData, setFormData] = useState({
    nombre: '',
    capacidad: '',
    edificio: '',
    piso: '',
    tipo: 'aula',
    tiene_proyector: false,
    tiene_computadoras: false,
    tiene_pizarra_digital: false,
    activo: true
  });
  const [error, setError] = useState(null);
  const [success, setSuccess] = useState(null);

  useEffect(() => {
    loadAulas();
  }, []);

  const loadAulas = async () => {
    try {
      setLoading(true);
      const response = await apiService.getAulas();
      setAulas(response.data || []);
    } catch (error) {
      setError('Error al cargar las aulas');
      console.error(error);
    } finally {
      setLoading(false);
    }
  };

  const handleSubmit = async (e) => {
    e.preventDefault();
    setError(null);

    try {
      if (editingAula) {
        await apiService.updateAula(editingAula.id, formData);
        setSuccess('Aula actualizada correctamente');
      } else {
        await apiService.createAula(formData);
        setSuccess('Aula creada correctamente');
      }
      
      resetForm();
      loadAulas();
      setTimeout(() => setSuccess(null), 3000);
    } catch (error) {
      setError(error.response?.data?.error || 'Error al guardar el aula');
    }
  };

  const handleEdit = (aula) => {
    setEditingAula(aula);
    setFormData({
      nombre: aula.nombre,
      capacidad: aula.capacidad,
      edificio: aula.edificio || '',
      piso: aula.piso || '',
      tipo: aula.tipo || 'aula',
      tiene_proyector: Boolean(aula.tiene_proyector),
      tiene_computadoras: Boolean(aula.tiene_computadoras),
      tiene_pizarra_digital: Boolean(aula.tiene_pizarra_digital),
      activo: aula.activo !== undefined ? Boolean(aula.activo) : true
    });
    setShowModal(true);
  };

  const handleDelete = async (id) => {
    if (!window.confirm('¿Estás seguro de eliminar esta aula?')) return;

    try {
      await apiService.deleteAula(id);
      setSuccess('Aula eliminada correctamente');
      loadAulas();
      setTimeout(() => setSuccess(null), 3000);
    } catch (error) {
      setError(error.response?.data?.error || 'Error al eliminar el aula');
    }
  };

  const resetForm = () => {
    setFormData({
      nombre: '',
      capacidad: '',
      edificio: '',
      piso: '',
      tipo: 'aula',
      tiene_proyector: false,
      tiene_computadoras: false,
      tiene_pizarra_digital: false,
      activo: true
    });
    setEditingAula(null);
    setShowModal(false);
  };

  const filteredAulas = aulas.filter(aula =>
    aula.nombre?.toLowerCase().includes(searchTerm.toLowerCase()) ||
    aula.edificio?.toLowerCase().includes(searchTerm.toLowerCase())
  );

  if (loading) {
    return (
      <div className="flex items-center justify-center h-64">
        <div className="animate-spin rounded-full h-12 w-12 border-b-2 border-primary-600"></div>
      </div>
    );
  }

  return (
    <div className="space-y-6">
      {/* Header */}
      <div className="flex items-center justify-between">
        <div>
          <h2 className="text-2xl font-bold text-gray-900 dark:text-white flex items-center">
            <Building2 className="w-7 h-7 mr-2" />
            Gestión de Aulas
          </h2>
          <p className="text-gray-600 dark:text-gray-400 mt-1">
            {aulas.length} aula{aulas.length !== 1 ? 's' : ''} registrada{aulas.length !== 1 ? 's' : ''}
          </p>
        </div>
        <button
          onClick={() => setShowModal(true)}
          className="btn-primary flex items-center"
        >
          <Plus className="w-5 h-5 mr-2" />
          Nueva Aula
        </button>
      </div>

      {/* Alertas */}
      {error && (
        <div className="bg-red-50 dark:bg-red-900/20 border-l-4 border-red-500 p-4 rounded">
          <div className="flex items-center">
            <AlertCircle className="w-5 h-5 text-red-600 dark:text-red-400 mr-2" />
            <p className="text-sm text-red-800 dark:text-red-300">{error}</p>
          </div>
        </div>
      )}

      {success && (
        <div className="bg-green-50 dark:bg-green-900/20 border-l-4 border-green-500 p-4 rounded">
          <p className="text-sm text-green-800 dark:text-green-300">{success}</p>
        </div>
      )}

      {/* Búsqueda */}
      <div className="card p-4">
        <div className="relative">
          <Search className="absolute left-3 top-1/2 transform -translate-y-1/2 text-gray-400 w-5 h-5" />
          <input
            type="text"
            placeholder="Buscar por nombre o edificio..."
            value={searchTerm}
            onChange={(e) => setSearchTerm(e.target.value)}
            className="input-field pl-10 w-full"
          />
        </div>
      </div>

      {/* Tabla de Aulas */}
      <div className="card p-6">
        <div className="overflow-x-auto">
          <table className="w-full">
            <thead>
              <tr className="border-b border-gray-200 dark:border-gray-700">
                <th className="text-left py-3 px-4 text-sm font-medium text-gray-600 dark:text-gray-400">
                  Nombre
                </th>
                <th className="text-left py-3 px-4 text-sm font-medium text-gray-600 dark:text-gray-400">
                  Edificio/Piso
                </th>
                <th className="text-left py-3 px-4 text-sm font-medium text-gray-600 dark:text-gray-400">
                  Capacidad
                </th>
                <th className="text-left py-3 px-4 text-sm font-medium text-gray-600 dark:text-gray-400">
                  Equipamiento
                </th>
                <th className="text-left py-3 px-4 text-sm font-medium text-gray-600 dark:text-gray-400">
                  Estado
                </th>
                <th className="text-right py-3 px-4 text-sm font-medium text-gray-600 dark:text-gray-400">
                  Acciones
                </th>
              </tr>
            </thead>
            <tbody>
              {filteredAulas.length > 0 ? (
                filteredAulas.map((aula) => (
                  <tr key={aula.id} className="border-b border-gray-100 dark:border-gray-800 hover:bg-gray-50 dark:hover:bg-gray-800/50">
                    <td className="py-3 px-4">
                      <div className="text-sm font-medium text-gray-900 dark:text-white">
                        {aula.nombre}
                      </div>
                      <div className="text-xs text-gray-500 dark:text-gray-400">
                        {aula.tipo || 'Aula'}
                      </div>
                    </td>
                    <td className="py-3 px-4 text-sm text-gray-600 dark:text-gray-400">
                      {aula.edificio && <div>{aula.edificio}</div>}
                      {aula.piso && <div className="text-xs">Piso {aula.piso}</div>}
                    </td>
                    <td className="py-3 px-4 text-sm text-gray-600 dark:text-gray-400">
                      {aula.capacidad} personas
                    </td>
                    <td className="py-3 px-4">
                      <div className="flex gap-1">
                        {aula.tiene_proyector && (
                          <span className="text-xs bg-blue-100 text-blue-800 dark:bg-blue-900/30 dark:text-blue-400 px-2 py-1 rounded">
                            📽️ Proyector
                          </span>
                        )}
                        {aula.tiene_computadoras && (
                          <span className="text-xs bg-green-100 text-green-800 dark:bg-green-900/30 dark:text-green-400 px-2 py-1 rounded">
                            💻 PCs
                          </span>
                        )}
                        {aula.tiene_pizarra_digital && (
                          <span className="text-xs bg-purple-100 text-purple-800 dark:bg-purple-900/30 dark:text-purple-400 px-2 py-1 rounded">
                            📱 Pizarra
                          </span>
                        )}
                      </div>
                    </td>
                    <td className="py-3 px-4">
                      <span className={`inline-flex px-2 py-1 text-xs font-medium rounded-full ${
                        aula.activo 
                          ? 'bg-green-100 text-green-800 dark:bg-green-900/30 dark:text-green-400'
                          : 'bg-red-100 text-red-800 dark:bg-red-900/30 dark:text-red-400'
                      }`}>
                        {aula.activo ? 'Activa' : 'Inactiva'}
                      </span>
                    </td>
                    <td className="py-3 px-4 text-right">
                      <button
                        onClick={() => handleEdit(aula)}
                        className="text-blue-600 hover:text-blue-800 dark:text-blue-400 dark:hover:text-blue-300 mr-3"
                      >
                        <Edit className="w-4 h-4" />
                      </button>
                      <button
                        onClick={() => handleDelete(aula.id)}
                        className="text-red-600 hover:text-red-800 dark:text-red-400 dark:hover:text-red-300"
                      >
                        <Trash2 className="w-4 h-4" />
                      </button>
                    </td>
                  </tr>
                ))
              ) : (
                <tr>
                  <td colSpan="6" className="py-8 text-center text-gray-500 dark:text-gray-400">
                    {searchTerm ? 'No se encontraron aulas' : 'No hay aulas registradas'}
                  </td>
                </tr>
              )}
            </tbody>
          </table>
        </div>
      </div>

      {/* Modal Crear/Editar */}
      {showModal && (
        <div className="fixed inset-0 bg-black bg-opacity-50 flex items-center justify-center p-4 z-50">
          <div className="bg-white dark:bg-gray-800 rounded-lg shadow-xl max-w-2xl w-full max-h-[90vh] overflow-y-auto">
            <div className="p-6 border-b border-gray-200 dark:border-gray-700 flex items-center justify-between">
              <h3 className="text-xl font-semibold text-gray-900 dark:text-white">
                {editingAula ? 'Editar Aula' : 'Nueva Aula'}
              </h3>
              <button onClick={resetForm} className="text-gray-400 hover:text-gray-600">
                <X className="w-5 h-5" />
              </button>
            </div>

            <form onSubmit={handleSubmit} className="p-6 space-y-4">
              {/* Nombre */}
              <div>
                <label className="block text-sm font-medium text-gray-700 dark:text-gray-300 mb-2">
                  Nombre del Aula *
                </label>
                <input
                  type="text"
                  required
                  value={formData.nombre}
                  onChange={(e) => setFormData({ ...formData, nombre: e.target.value })}
                  className="input-field w-full"
                  placeholder="Ej: Aula 101"
                />
              </div>

              {/* Capacidad y Tipo */}
              <div className="grid grid-cols-2 gap-4">
                <div>
                  <label className="block text-sm font-medium text-gray-700 dark:text-gray-300 mb-2">
                    Capacidad *
                  </label>
                  <input
                    type="number"
                    required
                    min="1"
                    value={formData.capacidad}
                    onChange={(e) => setFormData({ ...formData, capacidad: e.target.value })}
                    className="input-field w-full"
                    placeholder="30"
                  />
                </div>
                <div>
                  <label className="block text-sm font-medium text-gray-700 dark:text-gray-300 mb-2">
                    Tipo
                  </label>
                  <select
                    value={formData.tipo}
                    onChange={(e) => setFormData({ ...formData, tipo: e.target.value })}
                    className="input-field w-full"
                  >
                    <option value="aula">Aula</option>
                    <option value="laboratorio">Laboratorio</option>
                    <option value="taller">Taller</option>
                    <option value="auditorio">Auditorio</option>
                    <option value="sala">Sala</option>
                  </select>
                </div>
              </div>

              {/* Edificio y Piso */}
              <div className="grid grid-cols-2 gap-4">
                <div>
                  <label className="block text-sm font-medium text-gray-700 dark:text-gray-300 mb-2">
                    Edificio
                  </label>
                  <input
                    type="text"
                    value={formData.edificio}
                    onChange={(e) => setFormData({ ...formData, edificio: e.target.value })}
                    className="input-field w-full"
                    placeholder="Ej: Edificio A"
                  />
                </div>
                <div>
                  <label className="block text-sm font-medium text-gray-700 dark:text-gray-300 mb-2">
                    Piso
                  </label>
                  <input
                    type="text"
                    value={formData.piso}
                    onChange={(e) => setFormData({ ...formData, piso: e.target.value })}
                    className="input-field w-full"
                    placeholder="Ej: 1"
                  />
                </div>
              </div>

              {/* Equipamiento */}
              <div>
                <label className="block text-sm font-medium text-gray-700 dark:text-gray-300 mb-3">
                  Equipamiento
                </label>
                <div className="space-y-2">
                  <label className="flex items-center">
                    <input
                      type="checkbox"
                      checked={formData.tiene_proyector}
                      onChange={(e) => setFormData({ ...formData, tiene_proyector: e.target.checked })}
                      className="rounded text-primary-600 focus:ring-primary-500"
                    />
                    <span className="ml-2 text-sm text-gray-700 dark:text-gray-300">
                      Proyector
                    </span>
                  </label>
                  <label className="flex items-center">
                    <input
                      type="checkbox"
                      checked={formData.tiene_computadoras}
                      onChange={(e) => setFormData({ ...formData, tiene_computadoras: e.target.checked })}
                      className="rounded text-primary-600 focus:ring-primary-500"
                    />
                    <span className="ml-2 text-sm text-gray-700 dark:text-gray-300">
                      Computadoras
                    </span>
                  </label>
                  <label className="flex items-center">
                    <input
                      type="checkbox"
                      checked={formData.tiene_pizarra_digital}
                      onChange={(e) => setFormData({ ...formData, tiene_pizarra_digital: e.target.checked })}
                      className="rounded text-primary-600 focus:ring-primary-500"
                    />
                    <span className="ml-2 text-sm text-gray-700 dark:text-gray-300">
                      Pizarra Digital
                    </span>
                  </label>
                </div>
              </div>

              {/* Estado */}
              <div>
                <label className="flex items-center">
                  <input
                    type="checkbox"
                    checked={formData.activo}
                    onChange={(e) => setFormData({ ...formData, activo: e.target.checked })}
                    className="rounded text-primary-600 focus:ring-primary-500"
                  />
                  <span className="ml-2 text-sm text-gray-700 dark:text-gray-300">
                    Aula activa
                  </span>
                </label>
              </div>

              {/* Botones */}
              <div className="flex justify-end space-x-3 pt-4">
                <button
                  type="button"
                  onClick={resetForm}
                  className="btn-secondary"
                >
                  Cancelar
                </button>
                <button
                  type="submit"
                  className="btn-primary flex items-center"
                >
                  <Save className="w-4 h-4 mr-2" />
                  {editingAula ? 'Actualizar' : 'Crear'} Aula
                </button>
              </div>
            </form>
          </div>
        </div>
      )}
    </div>
  );
};

export default AulasPanel;
