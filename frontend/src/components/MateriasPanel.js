import React, { useState, useEffect } from 'react';
import { BookOpen, Plus, Edit, Trash2, Search, X, Save, AlertCircle } from 'lucide-react';
import apiService from '../services/api';

const MateriasPanel = () => {
  const [materias, setMaterias] = useState([]);
  const [carreras, setCarreras] = useState([]);
  const [loading, setLoading] = useState(true);
  const [searchTerm, setSearchTerm] = useState('');
  const [showModal, setShowModal] = useState(false);
  const [editingMateria, setEditingMateria] = useState(null);
  const [formData, setFormData] = useState({
    codigo: '',
    nombre: '',
    carrera_id: '',
    anio: '',
    cuatrimestre: '',
    horas_semanales: '',
    tipo: 'obligatoria'
  });
  const [error, setError] = useState(null);
  const [success, setSuccess] = useState(null);

  useEffect(() => {
    loadData();
  }, []);

  const loadData = async () => {
    try {
      setLoading(true);
      const [materiasRes, carrerasRes] = await Promise.all([
        apiService.getMaterias(),
        apiService.getCarreras()
      ]);
      setMaterias(materiasRes.data || []);
      setCarreras(carrerasRes.data || []);
    } catch (error) {
      setError('Error al cargar los datos');
      console.error(error);
    } finally {
      setLoading(false);
    }
  };

  const handleSubmit = async (e) => {
    e.preventDefault();
    setError(null);

    try {
      if (editingMateria) {
        await apiService.updateMateria(editingMateria.id, formData);
        setSuccess('Materia actualizada correctamente');
      } else {
        await apiService.createMateria(formData);
        setSuccess('Materia creada correctamente');
      }
      
      resetForm();
      loadData();
      setTimeout(() => setSuccess(null), 3000);
    } catch (error) {
      setError(error.response?.data?.error || 'Error al guardar la materia');
    }
  };

  const handleEdit = (materia) => {
    setEditingMateria(materia);
    setFormData({
      codigo: materia.codigo,
      nombre: materia.nombre,
      carrera_id: materia.carrera_id,
      anio: materia.anio,
      cuatrimestre: materia.cuatrimestre,
      horas_semanales: materia.horas_semanales || '',
      tipo: materia.tipo || 'obligatoria'
    });
    setShowModal(true);
  };

  const handleDelete = async (id) => {
    if (!window.confirm('¿Estás seguro de eliminar esta materia?')) return;

    try {
      await apiService.deleteMateria(id);
      setSuccess('Materia eliminada correctamente');
      loadData();
      setTimeout(() => setSuccess(null), 3000);
    } catch (error) {
      setError(error.response?.data?.error || 'Error al eliminar la materia');
    }
  };

  const resetForm = () => {
    setFormData({
      codigo: '',
      nombre: '',
      carrera_id: '',
      anio: '',
      cuatrimestre: '',
      horas_semanales: '',
      tipo: 'obligatoria'
    });
    setEditingMateria(null);
    setShowModal(false);
  };

  const filteredMaterias = materias.filter(materia =>
    materia.nombre?.toLowerCase().includes(searchTerm.toLowerCase()) ||
    materia.codigo?.toLowerCase().includes(searchTerm.toLowerCase())
  );

  if (loading) {
    return <div className="flex items-center justify-center h-64">
      <div className="animate-spin rounded-full h-12 w-12 border-b-2 border-primary-600"></div>
    </div>;
  }

  return (
    <div className="space-y-6">
      {/* Header */}
      <div className="flex items-center justify-between">
        <div>
          <h2 className="text-2xl font-bold text-gray-900 dark:text-white flex items-center">
            <BookOpen className="w-7 h-7 mr-2" />
            Gestión de Materias
          </h2>
          <p className="text-gray-600 dark:text-gray-400 mt-1">
            {materias.length} materia{materias.length !== 1 ? 's' : ''} registrada{materias.length !== 1 ? 's' : ''}
          </p>
        </div>
        <button onClick={() => setShowModal(true)} className="btn-primary flex items-center">
          <Plus className="w-5 h-5 mr-2" />
          Nueva Materia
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
            placeholder="Buscar por nombre o código..."
            value={searchTerm}
            onChange={(e) => setSearchTerm(e.target.value)}
            className="input-field pl-10 w-full"
          />
        </div>
      </div>

      {/* Tabla */}
      <div className="card p-6">
        <div className="overflow-x-auto">
          <table className="w-full">
            <thead>
              <tr className="border-b border-gray-200 dark:border-gray-700">
                <th className="text-left py-3 px-4 text-sm font-medium text-gray-600 dark:text-gray-400">Código</th>
                <th className="text-left py-3 px-4 text-sm font-medium text-gray-600 dark:text-gray-400">Nombre</th>
                <th className="text-left py-3 px-4 text-sm font-medium text-gray-600 dark:text-gray-400">Carrera</th>
                <th className="text-left py-3 px-4 text-sm font-medium text-gray-600 dark:text-gray-400">Año/Cuatr.</th>
                <th className="text-left py-3 px-4 text-sm font-medium text-gray-600 dark:text-gray-400">Tipo</th>
                <th className="text-right py-3 px-4 text-sm font-medium text-gray-600 dark:text-gray-400">Acciones</th>
              </tr>
            </thead>
            <tbody>
              {filteredMaterias.length > 0 ? (
                filteredMaterias.map((materia) => (
                  <tr key={materia.id} className="border-b border-gray-100 dark:border-gray-800 hover:bg-gray-50 dark:hover:bg-gray-800/50">
                    <td className="py-3 px-4 text-sm font-medium text-gray-900 dark:text-white">
                      {materia.codigo}
                    </td>
                    <td className="py-3 px-4 text-sm text-gray-600 dark:text-gray-400">
                      {materia.nombre}
                    </td>
                    <td className="py-3 px-4 text-sm text-gray-600 dark:text-gray-400">
                      {materia.carrera_nombre || 'N/A'}
                    </td>
                    <td className="py-3 px-4 text-sm text-gray-600 dark:text-gray-400">
                      {materia.anio}° año - {materia.cuatrimestre}° cuatr.
                    </td>
                    <td className="py-3 px-4">
                      <span className={`inline-flex px-2 py-1 text-xs font-medium rounded-full ${
                        materia.tipo === 'obligatoria' 
                          ? 'bg-blue-100 text-blue-800 dark:bg-blue-900/30 dark:text-blue-400'
                          : 'bg-purple-100 text-purple-800 dark:bg-purple-900/30 dark:text-purple-400'
                      }`}>
                        {materia.tipo}
                      </span>
                    </td>
                    <td className="py-3 px-4 text-right">
                      <button onClick={() => handleEdit(materia)} className="text-blue-600 hover:text-blue-800 dark:text-blue-400 mr-3">
                        <Edit className="w-4 h-4" />
                      </button>
                      <button onClick={() => handleDelete(materia.id)} className="text-red-600 hover:text-red-800 dark:text-red-400">
                        <Trash2 className="w-4 h-4" />
                      </button>
                    </td>
                  </tr>
                ))
              ) : (
                <tr>
                  <td colSpan="6" className="py-8 text-center text-gray-500 dark:text-gray-400">
                    {searchTerm ? 'No se encontraron materias' : 'No hay materias registradas'}
                  </td>
                </tr>
              )}
            </tbody>
          </table>
        </div>
      </div>

      {/* Modal */}
      {showModal && (
        <div className="fixed inset-0 bg-black bg-opacity-50 flex items-center justify-center p-4 z-50">
          <div className="bg-white dark:bg-gray-800 rounded-lg shadow-xl max-w-2xl w-full">
            <div className="p-6 border-b border-gray-200 dark:border-gray-700 flex items-center justify-between">
              <h3 className="text-xl font-semibold text-gray-900 dark:text-white">
                {editingMateria ? 'Editar Materia' : 'Nueva Materia'}
              </h3>
              <button onClick={resetForm} className="text-gray-400 hover:text-gray-600">
                <X className="w-5 h-5" />
              </button>
            </div>

            <form onSubmit={handleSubmit} className="p-6 space-y-4">
              <div className="grid grid-cols-2 gap-4">
                <div>
                  <label className="block text-sm font-medium text-gray-700 dark:text-gray-300 mb-2">Código *</label>
                  <input type="text" required value={formData.codigo} onChange={(e) => setFormData({ ...formData, codigo: e.target.value })} className="input-field w-full" placeholder="Ej: MAT101" />
                </div>
                <div>
                  <label className="block text-sm font-medium text-gray-700 dark:text-gray-300 mb-2">Carrera *</label>
                  <select required value={formData.carrera_id} onChange={(e) => setFormData({ ...formData, carrera_id: e.target.value })} className="input-field w-full">
                    <option value="">Seleccionar...</option>
                    {carreras.map(c => <option key={c.id} value={c.id}>{c.nombre}</option>)}
                  </select>
                </div>
              </div>

              <div>
                <label className="block text-sm font-medium text-gray-700 dark:text-gray-300 mb-2">Nombre *</label>
                <input type="text" required value={formData.nombre} onChange={(e) => setFormData({ ...formData, nombre: e.target.value })} className="input-field w-full" placeholder="Ej: Matemática I" />
              </div>

              <div className="grid grid-cols-3 gap-4">
                <div>
                  <label className="block text-sm font-medium text-gray-700 dark:text-gray-300 mb-2">Año *</label>
                  <select required value={formData.anio} onChange={(e) => setFormData({ ...formData, anio: e.target.value })} className="input-field w-full">
                    <option value="">Año...</option>
                    {[1,2,3,4,5].map(a => <option key={a} value={a}>{a}°</option>)}
                  </select>
                </div>
                <div>
                  <label className="block text-sm font-medium text-gray-700 dark:text-gray-300 mb-2">Cuatrimestre *</label>
                  <select required value={formData.cuatrimestre} onChange={(e) => setFormData({ ...formData, cuatrimestre: e.target.value })} className="input-field w-full">
                    <option value="">Cuatr...</option>
                    {[1,2].map(c => <option key={c} value={c}>{c}°</option>)}
                  </select>
                </div>
                <div>
                  <label className="block text-sm font-medium text-gray-700 dark:text-gray-300 mb-2">Horas/Sem</label>
                  <input type="number" value={formData.horas_semanales} onChange={(e) => setFormData({ ...formData, horas_semanales: e.target.value })} className="input-field w-full" placeholder="4" />
                </div>
              </div>

              <div>
                <label className="block text-sm font-medium text-gray-700 dark:text-gray-300 mb-2">Tipo</label>
                <select value={formData.tipo} onChange={(e) => setFormData({ ...formData, tipo: e.target.value })} className="input-field w-full">
                  <option value="obligatoria">Obligatoria</option>
                  <option value="optativa">Optativa</option>
                  <option value="electiva">Electiva</option>
                </select>
              </div>

              <div className="flex justify-end space-x-3 pt-4">
                <button type="button" onClick={resetForm} className="btn-secondary">Cancelar</button>
                <button type="submit" className="btn-primary flex items-center">
                  <Save className="w-4 h-4 mr-2" />
                  {editingMateria ? 'Actualizar' : 'Crear'}
                </button>
              </div>
            </form>
          </div>
        </div>
      )}
    </div>
  );
};

export default MateriasPanel;
