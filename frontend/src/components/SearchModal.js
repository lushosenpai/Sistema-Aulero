import React, { useState, useEffect, useRef, useCallback } from 'react';
import { Search, X, User, BookOpen, Eye } from 'lucide-react';
import apiService from '../services/api';

const SearchModal = ({ isOpen, onClose, onSelectItem }) => {
  const [searchTerm, setSearchTerm] = useState('');
  const [searchType, setSearchType] = useState('materias');
  const [results, setResults] = useState([]);
  const [loading, setLoading] = useState(false);
  const [selectedCarrera, setSelectedCarrera] = useState('');
  const [carreras, setCarreras] = useState([]);
  const searchInputRef = useRef(null);

  useEffect(() => {
    loadCarreras();
    // Focus en el input al abrir el modal
    setTimeout(() => {
      searchInputRef.current?.focus();
    }, 100);
  }, []);

  const loadCarreras = async () => {
    try {
      const response = await apiService.getCarreras();
      setCarreras(response.data || []);
    } catch (error) {
      console.error('Error al cargar carreras:', error);
    }
  };

  const performSearch = useCallback(async () => {
    setLoading(true);
    try {
      let response;
      if (searchType === 'materias') {
        response = await apiService.searchMaterias(searchTerm, selectedCarrera || null);
      } else {
        response = await apiService.searchProfesores(searchTerm);
      }
      setResults(response.data || []);
    } catch (error) {
      console.error('Error en búsqueda:', error);
      setResults([]);
    } finally {
      setLoading(false);
    }
  }, [searchTerm, searchType, selectedCarrera]);

  useEffect(() => {
    const delayedSearch = setTimeout(() => {
      if (searchTerm.length >= 2) {
        performSearch();
      } else {
        setResults([]);
      }
    }, 300);

    return () => clearTimeout(delayedSearch);
  }, [searchTerm, searchType, selectedCarrera, performSearch]);

  const handleKeyDown = (e) => {
    if (e.key === 'Escape') {
      onClose();
    }
  };

  const clearSearch = () => {
    setSearchTerm('');
    setResults([]);
  };

  const handleSelectItem = (item) => {
    onSelectItem(item);
    onClose();
  };

  if (!isOpen) return null;

  return (
    <div className="fixed inset-0 bg-black bg-opacity-50 flex items-center justify-center z-50">
      <div className="bg-white rounded-lg w-full max-w-2xl max-h-[80vh] overflow-hidden">
        {/* Header */}
        <div className="p-4 border-b">
          <div className="flex justify-between items-center mb-4">
            <h2 className="text-xl font-bold text-gray-800">Búsqueda Avanzada</h2>
            <button
              onClick={onClose}
              className="text-gray-500 hover:text-gray-700"
            >
              <X size={24} />
            </button>
          </div>

          {/* Tipo de búsqueda */}
          <div className="flex space-x-4 mb-4">
            <button
              onClick={() => {
                setSearchType('materias');
                setResults([]);
                setSearchTerm('');
              }}
              className={`px-4 py-2 rounded-lg font-medium ${
                searchType === 'materias'
                  ? 'bg-blue-500 text-white'
                  : 'bg-gray-100 text-gray-700 hover:bg-gray-200'
              }`}
            >
              <BookOpen className="inline mr-2" size={16} />
              Materias
            </button>
            <button
              onClick={() => {
                setSearchType('profesores');
                setResults([]);
                setSearchTerm('');
                setSelectedCarrera('');
              }}
              className={`px-4 py-2 rounded-lg font-medium ${
                searchType === 'profesores'
                  ? 'bg-blue-500 text-white'
                  : 'bg-gray-100 text-gray-700 hover:bg-gray-200'
              }`}
            >
              <User className="inline mr-2" size={16} />
              Profesores
            </button>
          </div>

          {/* Filtro por carrera (solo para materias) */}
          {searchType === 'materias' && (
            <div className="mb-4">
              <label className="block text-sm font-medium text-gray-700 mb-2">
                Filtrar por carrera (opcional)
              </label>
              <select
                value={selectedCarrera}
                onChange={(e) => setSelectedCarrera(e.target.value)}
                className="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-transparent"
              >
                <option value="">Todas las carreras</option>
                {carreras.map((carrera) => (
                  <option key={carrera.id} value={carrera.id}>
                    {carrera.nombre}
                  </option>
                ))}
              </select>
            </div>
          )}

          {/* Campo de búsqueda */}
          <div className="relative">
            <Search className="absolute left-3 top-1/2 transform -translate-y-1/2 text-gray-400" size={20} />
            <input
              ref={searchInputRef}
              type="text"
              placeholder={`Buscar ${searchType}...`}
              value={searchTerm}
              onChange={(e) => setSearchTerm(e.target.value)}
              onKeyDown={handleKeyDown}
              className="w-full pl-10 pr-10 py-3 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-transparent"
            />
            {searchTerm && (
              <button
                onClick={clearSearch}
                className="absolute right-3 top-1/2 transform -translate-y-1/2 text-gray-400 hover:text-gray-600"
              >
                <X size={20} />
              </button>
            )}
          </div>
        </div>

        {/* Resultados */}
        <div className="p-4 max-h-96 overflow-y-auto">
          {loading && (
            <div className="flex justify-center py-8">
              <div className="animate-spin rounded-full h-8 w-8 border-b-2 border-blue-500"></div>
            </div>
          )}

          {!loading && searchTerm.length >= 2 && results.length === 0 && (
            <div className="text-center py-8 text-gray-500">
              No se encontraron resultados para "{searchTerm}"
            </div>
          )}

          {!loading && searchTerm.length > 0 && searchTerm.length < 2 && (
            <div className="text-center py-8 text-gray-500">
              Ingrese al menos 2 caracteres para buscar
            </div>
          )}

          {!loading && results.length > 0 && (
            <div className="space-y-2">
              {results.map((item) => (
                <div
                  key={item.id}
                  onClick={() => handleSelectItem(item)}
                  className="p-3 border border-gray-200 rounded-lg hover:bg-blue-50 hover:border-blue-300 cursor-pointer transition-colors"
                >
                  {searchType === 'materias' ? (
                    <div>
                      <div className="font-medium text-gray-900">{item.nombre}</div>
                      <div className="text-sm text-gray-600">
                        Código: {item.codigo} | Carrera: {item.carrera_nombre}
                      </div>
                      {item.descripcion && (
                        <div className="text-sm text-gray-500 mt-1">{item.descripcion}</div>
                      )}
                    </div>
                  ) : (
                    <div>
                      <div className="font-medium text-gray-900">{item.nombre}</div>
                      <div className="text-sm text-gray-600">
                        {item.email && `Email: ${item.email}`}
                        {item.telefono && ` | Tel: ${item.telefono}`}
                      </div>
                      {item.especialidad && (
                        <div className="text-sm text-gray-500 mt-1">
                          Especialidad: {item.especialidad}
                        </div>
                      )}
                    </div>
                  )}
                  <div className="flex justify-end mt-2">
                    <button className="text-blue-500 hover:text-blue-700 text-sm font-medium">
                      <Eye className="inline mr-1" size={14} />
                      Ver horarios
                    </button>
                  </div>
                </div>
              ))}
            </div>
          )}
        </div>

        {/* Footer */}
        <div className="p-4 border-t bg-gray-50">
          <div className="flex justify-between items-center">
            <div className="text-sm text-gray-600">
              {results.length > 0 && (
                `${results.length} resultado${results.length !== 1 ? 's' : ''} encontrado${results.length !== 1 ? 's' : ''}`
              )}
            </div>
            <button
              onClick={onClose}
              className="px-4 py-2 bg-gray-500 text-white rounded-lg hover:bg-gray-600 transition-colors"
            >
              Cerrar
            </button>
          </div>
        </div>
      </div>
    </div>
  );
};

export default SearchModal;