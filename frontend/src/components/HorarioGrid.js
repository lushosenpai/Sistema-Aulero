import React from 'react';

const HorarioGrid = ({ horarios, carrera, anio, cuatrimestre }) => {
  const diasSemana = ['Lunes', 'Martes', 'Miércoles', 'Jueves', 'Viernes', 'Sábado'];
  const horasBase = ['07:00', '08:00', '09:00', '10:00', '11:00', '12:00', '13:00', '14:00', '15:00', '16:00', '17:00', '18:00', '19:00', '20:00', '21:00', '22:00'];

  // Si no hay horarios, mostrar mensaje
  if (!horarios) {
    return (
      <div className="card p-6 text-center">
        <p className="text-gray-500 dark:text-gray-400">
          Selecciona una carrera, año y cuatrimestre para ver los horarios
        </p>
      </div>
    );
  }

  const getCellClass = (tipo) => {
    switch (tipo?.toLowerCase()) {
      case 'práctica':
        return 'materia-cell-practica';
      case 'laboratorio':
        return 'materia-cell-laboratorio';
      case 'seminario':
        return 'materia-cell-seminario';
      default:
        return 'materia-cell';
    }
  };

  const getTipoIcon = (tipo) => {
    switch (tipo?.toLowerCase()) {
      case 'práctica':
        return '🔧';
      case 'laboratorio':
        return '🧪';
      case 'seminario':
        return '💭';
      default:
        return '📖';
    }
  };

  return (
    <div className="card p-6">
      <div className="mb-4">
        <h3 className="text-xl font-semibold text-gray-900 dark:text-white mb-2">
          Grilla de Horarios
        </h3>
        <div className="flex flex-wrap gap-4 text-sm text-gray-600 dark:text-gray-400">
          <div className="flex items-center space-x-2">
            <div className="w-4 h-4 bg-primary-100 dark:bg-primary-900/20 border border-primary-200 dark:border-primary-800 rounded"></div>
            <span>📖 Teórica</span>
          </div>
          <div className="flex items-center space-x-2">
            <div className="w-4 h-4 bg-green-100 dark:bg-green-900/20 border border-green-200 dark:border-green-800 rounded"></div>
            <span>🔧 Práctica</span>
          </div>
          <div className="flex items-center space-x-2">
            <div className="w-4 h-4 bg-purple-100 dark:bg-purple-900/20 border border-purple-200 dark:border-purple-800 rounded"></div>
            <span>🧪 Laboratorio</span>
          </div>
          <div className="flex items-center space-x-2">
            <div className="w-4 h-4 bg-orange-100 dark:bg-orange-900/20 border border-orange-200 dark:border-orange-800 rounded"></div>
            <span>💭 Seminario</span>
          </div>
        </div>
      </div>

      {/* Tabla responsive */}
      <div className="overflow-x-auto">
        <table className="w-full border-collapse">
          <thead>
            <tr>
              <th className="table-header w-20">Hora</th>
              {diasSemana.map((dia) => (
                <th key={dia} className="table-header min-w-32">
                  {dia}
                </th>
              ))}
            </tr>
          </thead>
          <tbody>
            {horasBase.map((hora) => (
              <tr key={hora}>
                <td className="table-header font-medium text-center">
                  {hora}
                </td>
                {diasSemana.map((dia) => {
                  const materia = horarios[dia]?.[hora];
                  
                  if (!materia) {
                    return (
                      <td key={`${dia}-${hora}`} className="table-cell text-center text-gray-400 dark:text-gray-600">
                        -
                      </td>
                    );
                  }

                  return (
                    <td 
                      key={`${dia}-${hora}`} 
                      className={getCellClass(materia.tipo)}
                    >
                      <div className="p-1">
                        <div className="flex items-start justify-between mb-1">
                          <span className="text-xs font-semibold text-gray-800 dark:text-gray-200">
                            {materia.codigo}
                          </span>
                          <span className="text-xs">
                            {getTipoIcon(materia.tipo)}
                          </span>
                        </div>
                        
                        <div className="text-xs font-medium text-gray-900 dark:text-gray-100 mb-1 leading-tight">
                          {materia.materia}
                        </div>
                        
                        <div className="text-xs text-gray-600 dark:text-gray-400 mb-1">
                          📍 {materia.aula}
                        </div>
                        
                        <div className="text-xs text-gray-600 dark:text-gray-400 truncate">
                          👨‍🏫 {materia.profesor}
                        </div>
                        
                        {materia.hora_fin && (
                          <div className="text-xs text-gray-500 dark:text-gray-500 mt-1">
                            {hora} - {materia.hora_fin}
                          </div>
                        )}
                      </div>
                    </td>
                  );
                })}
              </tr>
            ))}
          </tbody>
        </table>
      </div>

      {/* Estadísticas */}
      <div className="mt-6 grid grid-cols-1 md:grid-cols-3 gap-4 pt-6 border-t border-gray-200 dark:border-gray-700">
        <div className="text-center">
          <div className="text-2xl font-bold text-primary-600 dark:text-primary-400">
            {Object.values(horarios).reduce((total, dia) => {
              return total + Object.values(dia).filter(Boolean).length;
            }, 0)}
          </div>
          <div className="text-sm text-gray-600 dark:text-gray-400">Total de clases</div>
        </div>
        
        <div className="text-center">
          <div className="text-2xl font-bold text-green-600 dark:text-green-400">
            {new Set(Object.values(horarios).flatMap(dia => 
              Object.values(dia).filter(Boolean).map(m => m.materia)
            )).size}
          </div>
          <div className="text-sm text-gray-600 dark:text-gray-400">Materias distintas</div>
        </div>
        
        <div className="text-center">
          <div className="text-2xl font-bold text-purple-600 dark:text-purple-400">
            {new Set(Object.values(horarios).flatMap(dia => 
              Object.values(dia).filter(Boolean).map(m => m.profesor)
            )).size}
          </div>
          <div className="text-sm text-gray-600 dark:text-gray-400">Profesores distintos</div>
        </div>
      </div>
    </div>
  );
};

export default HorarioGrid;