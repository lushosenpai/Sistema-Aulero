import React, { useState, useEffect } from 'react';
import { Heart, X, Trash2, BookOpen } from 'lucide-react';

const FavoritesPanel = ({ onClose }) => {
  const [favorites, setFavorites] = useState([]);

  useEffect(() => {
    loadFavorites();
  }, []);

  const loadFavorites = () => {
    const saved = localStorage.getItem('aulero_favorites');
    if (saved) {
      try {
        setFavorites(JSON.parse(saved));
      } catch (error) {
        console.error('Error al cargar favoritos:', error);
        setFavorites([]);
      }
    }
  };

  const saveFavorites = (newFavorites) => {
    localStorage.setItem('aulero_favorites', JSON.stringify(newFavorites));
    setFavorites(newFavorites);
  };

  const removeFavorite = (index) => {
    const newFavorites = favorites.filter((_, i) => i !== index);
    saveFavorites(newFavorites);
  };

  const clearAllFavorites = () => {
    if (window.confirm('¿Estás seguro de que quieres eliminar todos los favoritos?')) {
      saveFavorites([]);
    }
  };

  const addSampleFavorite = () => {
    const sampleFavorite = {
      id: Date.now(),
      materia: 'Análisis Matemático I',
      codigo: 'AM1',
      carrera: 'Ingeniería en Sistemas',
      anio: 1,
      cuatrimestre: 1,
      profesor: 'María López',
      aula: 'A101',
      horarios: ['Lunes 08:00-10:00', 'Miércoles 08:00-10:00', 'Viernes 08:00-10:00'],
      dateAdded: new Date().toLocaleDateString('es-ES')
    };
    
    const newFavorites = [...favorites, sampleFavorite];
    saveFavorites(newFavorites);
  };

  return (
    <div className="fixed inset-0 bg-black bg-opacity-50 flex items-center justify-center z-50 p-4">
      <div className="bg-white dark:bg-gray-800 rounded-xl shadow-2xl w-full max-w-2xl max-h-[80vh] flex flex-col">
        {/* Header */}
        <div className="p-6 border-b border-gray-200 dark:border-gray-700 flex justify-between items-center">
          <h2 className="text-xl font-semibold text-gray-900 dark:text-white flex items-center">
            <Heart className="h-5 w-5 mr-2 text-red-500" />
            Materias Favoritas
          </h2>
          <button
            onClick={onClose}
            className="p-2 hover:bg-gray-100 dark:hover:bg-gray-700 rounded-lg transition-colors"
          >
            <X className="h-5 w-5 text-gray-500" />
          </button>
        </div>

        {/* Content */}
        <div className="flex-1 overflow-auto p-6">
          {favorites.length === 0 ? (
            <div className="text-center py-12">
              <Heart className="h-16 w-16 text-gray-300 dark:text-gray-600 mx-auto mb-4" />
              <h3 className="text-lg font-medium text-gray-900 dark:text-white mb-2">
                No tienes materias favoritas
              </h3>
              <p className="text-gray-600 dark:text-gray-400 mb-6">
                Agrega materias a favoritos para acceso rápido a sus horarios
              </p>
              
              {/* Botón para agregar favorito de ejemplo */}
              <button
                onClick={addSampleFavorite}
                className="btn-primary"
              >
                Agregar ejemplo
              </button>
            </div>
          ) : (
            <>
              {/* Header con contador y botón limpiar */}
              <div className="flex justify-between items-center mb-6">
                <p className="text-sm text-gray-600 dark:text-gray-400">
                  {favorites.length} {favorites.length === 1 ? 'materia favorita' : 'materias favoritas'}
                </p>
                {favorites.length > 0 && (
                  <button
                    onClick={clearAllFavorites}
                    className="text-red-600 dark:text-red-400 hover:text-red-700 dark:hover:text-red-300 text-sm flex items-center"
                  >
                    <Trash2 className="h-4 w-4 mr-1" />
                    Limpiar todo
                  </button>
                )}
              </div>

              {/* Lista de favoritos */}
              <div className="space-y-4">
                {favorites.map((favorite, index) => (
                  <div
                    key={favorite.id || index}
                    className="border border-gray-200 dark:border-gray-700 rounded-lg p-4 hover:bg-gray-50 dark:hover:bg-gray-700 transition-colors"
                  >
                    <div className="flex justify-between items-start">
                      <div className="flex-1">
                        <div className="flex items-center mb-2">
                          <BookOpen className="h-4 w-4 text-primary-600 mr-2" />
                          <h3 className="font-medium text-gray-900 dark:text-white">
                            {favorite.materia}
                          </h3>
                          <span className="ml-2 bg-primary-100 dark:bg-primary-900/20 text-primary-700 dark:text-primary-400 px-2 py-1 rounded text-xs">
                            {favorite.codigo}
                          </span>
                        </div>
                        
                        <div className="text-sm text-gray-600 dark:text-gray-400 space-y-1">
                          <p>📚 {favorite.carrera}</p>
                          <p>📅 {favorite.anio}° Año - {favorite.cuatrimestre}° Cuatrimestre</p>
                          {favorite.profesor && <p>👨‍🏫 {favorite.profesor}</p>}
                          {favorite.aula && <p>📍 {favorite.aula}</p>}
                          {favorite.dateAdded && (
                            <p className="text-xs text-gray-500 dark:text-gray-500">
                              Agregado el {favorite.dateAdded}
                            </p>
                          )}
                        </div>

                        {/* Horarios */}
                        {favorite.horarios && favorite.horarios.length > 0 && (
                          <div className="mt-3">
                            <p className="text-xs font-medium text-gray-700 dark:text-gray-300 mb-1">
                              Horarios:
                            </p>
                            <div className="flex flex-wrap gap-1">
                              {favorite.horarios.map((horario, i) => (
                                <span
                                  key={i}
                                  className="bg-gray-100 dark:bg-gray-600 text-gray-700 dark:text-gray-300 px-2 py-1 rounded text-xs"
                                >
                                  {horario}
                                </span>
                              ))}
                            </div>
                          </div>
                        )}
                      </div>

                      <button
                        onClick={() => removeFavorite(index)}
                        className="ml-4 p-2 text-red-500 hover:text-red-700 dark:text-red-400 dark:hover:text-red-300 hover:bg-red-50 dark:hover:bg-red-900/20 rounded-lg transition-colors"
                        title="Eliminar de favoritos"
                      >
                        <Trash2 className="h-4 w-4" />
                      </button>
                    </div>
                  </div>
                ))}
              </div>
            </>
          )}
        </div>

        {/* Footer */}
        <div className="p-6 border-t border-gray-200 dark:border-gray-700">
          <div className="flex justify-between items-center">
            <p className="text-xs text-gray-500 dark:text-gray-400">
              Los favoritos se guardan localmente en tu navegador
            </p>
            <button
              onClick={onClose}
              className="btn-secondary"
            >
              Cerrar
            </button>
          </div>
        </div>
      </div>
    </div>
  );
};

export default FavoritesPanel;