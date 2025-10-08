import React, { useState, useEffect } from 'react';
import { 
  BarChart3, 
  Users, 
  Calendar, 
  Building2, 
  BookOpen, 
  Clock,
  TrendingUp,
  AlertCircle,
  CheckCircle,
  XCircle
} from 'lucide-react';
import apiService from '../services/api';

const Dashboard = () => {
  const [stats, setStats] = useState({
    totalAulas: 0,
    totalMaterias: 0,
    totalProfesores: 0,
    totalReservas: 0,
    reservasPendientes: 0,
    reservasAprobadas: 0,
    reservasRechazadas: 0,
    aulasDisponibles: 0,
    horariosActivos: 0
  });

  const [recentReservas, setRecentReservas] = useState([]);
  const [ocupacionAulas, setOcupacionAulas] = useState([]);
  const [loading, setLoading] = useState(true);

  useEffect(() => {
    loadDashboardData();
  }, []);

  const loadDashboardData = async () => {
    try {
      setLoading(true);

      // Cargar estadísticas en paralelo
      const [aulasRes, materiasRes, profesoresRes, reservasRes, horariosRes] = await Promise.all([
        apiService.getAulas(),
        apiService.getMaterias(),
        apiService.getProfesores(),
        apiService.getReservas(),
        apiService.getHorarios()
      ]);

      const aulas = aulasRes.data || [];
      const materias = materiasRes.data || [];
      const profesores = profesoresRes.data || [];
      const reservas = reservasRes.data || [];
      const horarios = horariosRes.data || [];

      // Calcular estadísticas
      const reservasPendientes = reservas.filter(r => r.estado === 'pendiente').length;
      const reservasAprobadas = reservas.filter(r => r.estado === 'aprobada').length;
      const reservasRechazadas = reservas.filter(r => r.estado === 'rechazada').length;

      setStats({
        totalAulas: aulas.length,
        totalMaterias: materias.length,
        totalProfesores: profesores.length,
        totalReservas: reservas.length,
        reservasPendientes,
        reservasAprobadas,
        reservasRechazadas,
        aulasDisponibles: aulas.filter(a => a.activo).length,
        horariosActivos: horarios.length
      });

      // Últimas 5 reservas
      setRecentReservas(reservas.slice(0, 5));

      // Calcular ocupación por aula (mock data por ahora)
      const ocupacion = aulas.slice(0, 5).map(aula => ({
        nombre: aula.nombre,
        ocupacion: Math.floor(Math.random() * 100)
      }));
      setOcupacionAulas(ocupacion);

    } catch (error) {
      console.error('Error al cargar dashboard:', error);
    } finally {
      setLoading(false);
    }
  };

  if (loading) {
    return (
      <div className="flex items-center justify-center h-64">
        <div className="animate-spin rounded-full h-12 w-12 border-b-2 border-primary-600"></div>
      </div>
    );
  }

  return (
    <div className="space-y-6">
      {/* Título */}
      <div>
        <h2 className="text-2xl font-bold text-gray-900 dark:text-white">
          Dashboard de Administración
        </h2>
        <p className="text-gray-600 dark:text-gray-400 mt-1">
          Vista general del sistema de gestión de horarios
        </p>
      </div>

      {/* Tarjetas de Estadísticas Principales */}
      <div className="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-4 gap-6">
        {/* Aulas */}
        <div className="card p-6 hover:shadow-lg transition-shadow">
          <div className="flex items-center justify-between">
            <div>
              <p className="text-sm font-medium text-gray-600 dark:text-gray-400">
                Total Aulas
              </p>
              <p className="text-3xl font-bold text-gray-900 dark:text-white mt-2">
                {stats.totalAulas}
              </p>
              <p className="text-sm text-green-600 dark:text-green-400 mt-1">
                {stats.aulasDisponibles} disponibles
              </p>
            </div>
            <div className="p-3 bg-blue-100 dark:bg-blue-900/30 rounded-lg">
              <Building2 className="w-8 h-8 text-blue-600 dark:text-blue-400" />
            </div>
          </div>
        </div>

        {/* Materias */}
        <div className="card p-6 hover:shadow-lg transition-shadow">
          <div className="flex items-center justify-between">
            <div>
              <p className="text-sm font-medium text-gray-600 dark:text-gray-400">
                Total Materias
              </p>
              <p className="text-3xl font-bold text-gray-900 dark:text-white mt-2">
                {stats.totalMaterias}
              </p>
              <p className="text-sm text-primary-600 dark:text-primary-400 mt-1">
                {stats.horariosActivos} horarios activos
              </p>
            </div>
            <div className="p-3 bg-purple-100 dark:bg-purple-900/30 rounded-lg">
              <BookOpen className="w-8 h-8 text-purple-600 dark:text-purple-400" />
            </div>
          </div>
        </div>

        {/* Profesores */}
        <div className="card p-6 hover:shadow-lg transition-shadow">
          <div className="flex items-center justify-between">
            <div>
              <p className="text-sm font-medium text-gray-600 dark:text-gray-400">
                Total Profesores
              </p>
              <p className="text-3xl font-bold text-gray-900 dark:text-white mt-2">
                {stats.totalProfesores}
              </p>
              <p className="text-sm text-gray-500 dark:text-gray-400 mt-1">
                Activos en el sistema
              </p>
            </div>
            <div className="p-3 bg-green-100 dark:bg-green-900/30 rounded-lg">
              <Users className="w-8 h-8 text-green-600 dark:text-green-400" />
            </div>
          </div>
        </div>

        {/* Reservas */}
        <div className="card p-6 hover:shadow-lg transition-shadow">
          <div className="flex items-center justify-between">
            <div>
              <p className="text-sm font-medium text-gray-600 dark:text-gray-400">
                Total Reservas
              </p>
              <p className="text-3xl font-bold text-gray-900 dark:text-white mt-2">
                {stats.totalReservas}
              </p>
              <p className="text-sm text-orange-600 dark:text-orange-400 mt-1">
                {stats.reservasPendientes} pendientes
              </p>
            </div>
            <div className="p-3 bg-orange-100 dark:bg-orange-900/30 rounded-lg">
              <Calendar className="w-8 h-8 text-orange-600 dark:text-orange-400" />
            </div>
          </div>
        </div>
      </div>

      {/* Gráficos y Detalles */}
      <div className="grid grid-cols-1 lg:grid-cols-2 gap-6">
        {/* Estado de Reservas */}
        <div className="card p-6">
          <h3 className="text-lg font-semibold text-gray-900 dark:text-white mb-4 flex items-center">
            <BarChart3 className="w-5 h-5 mr-2" />
            Estado de Reservas
          </h3>
          <div className="space-y-4">
            {/* Aprobadas */}
            <div>
              <div className="flex items-center justify-between mb-2">
                <div className="flex items-center">
                  <CheckCircle className="w-4 h-4 text-green-600 mr-2" />
                  <span className="text-sm font-medium text-gray-700 dark:text-gray-300">
                    Aprobadas
                  </span>
                </div>
                <span className="text-sm font-semibold text-gray-900 dark:text-white">
                  {stats.reservasAprobadas}
                </span>
              </div>
              <div className="w-full bg-gray-200 dark:bg-gray-700 rounded-full h-2">
                <div 
                  className="bg-green-600 h-2 rounded-full transition-all duration-500"
                  style={{ width: `${stats.totalReservas > 0 ? (stats.reservasAprobadas / stats.totalReservas * 100) : 0}%` }}
                ></div>
              </div>
            </div>

            {/* Pendientes */}
            <div>
              <div className="flex items-center justify-between mb-2">
                <div className="flex items-center">
                  <Clock className="w-4 h-4 text-orange-600 mr-2" />
                  <span className="text-sm font-medium text-gray-700 dark:text-gray-300">
                    Pendientes
                  </span>
                </div>
                <span className="text-sm font-semibold text-gray-900 dark:text-white">
                  {stats.reservasPendientes}
                </span>
              </div>
              <div className="w-full bg-gray-200 dark:bg-gray-700 rounded-full h-2">
                <div 
                  className="bg-orange-600 h-2 rounded-full transition-all duration-500"
                  style={{ width: `${stats.totalReservas > 0 ? (stats.reservasPendientes / stats.totalReservas * 100) : 0}%` }}
                ></div>
              </div>
            </div>

            {/* Rechazadas */}
            <div>
              <div className="flex items-center justify-between mb-2">
                <div className="flex items-center">
                  <XCircle className="w-4 h-4 text-red-600 mr-2" />
                  <span className="text-sm font-medium text-gray-700 dark:text-gray-300">
                    Rechazadas
                  </span>
                </div>
                <span className="text-sm font-semibold text-gray-900 dark:text-white">
                  {stats.reservasRechazadas}
                </span>
              </div>
              <div className="w-full bg-gray-200 dark:bg-gray-700 rounded-full h-2">
                <div 
                  className="bg-red-600 h-2 rounded-full transition-all duration-500"
                  style={{ width: `${stats.totalReservas > 0 ? (stats.reservasRechazadas / stats.totalReservas * 100) : 0}%` }}
                ></div>
              </div>
            </div>
          </div>
        </div>

        {/* Ocupación de Aulas */}
        <div className="card p-6">
          <h3 className="text-lg font-semibold text-gray-900 dark:text-white mb-4 flex items-center">
            <TrendingUp className="w-5 h-5 mr-2" />
            Ocupación de Aulas
          </h3>
          <div className="space-y-4">
            {ocupacionAulas.length > 0 ? (
              ocupacionAulas.map((aula, index) => (
                <div key={index}>
                  <div className="flex items-center justify-between mb-2">
                    <span className="text-sm font-medium text-gray-700 dark:text-gray-300">
                      {aula.nombre}
                    </span>
                    <span className="text-sm font-semibold text-gray-900 dark:text-white">
                      {aula.ocupacion}%
                    </span>
                  </div>
                  <div className="w-full bg-gray-200 dark:bg-gray-700 rounded-full h-2">
                    <div 
                      className={`h-2 rounded-full transition-all duration-500 ${
                        aula.ocupacion > 80 ? 'bg-red-600' :
                        aula.ocupacion > 50 ? 'bg-orange-600' :
                        'bg-green-600'
                      }`}
                      style={{ width: `${aula.ocupacion}%` }}
                    ></div>
                  </div>
                </div>
              ))
            ) : (
              <p className="text-sm text-gray-500 dark:text-gray-400 text-center py-4">
                No hay datos de ocupación disponibles
              </p>
            )}
          </div>
        </div>
      </div>

      {/* Últimas Reservas */}
      <div className="card p-6">
        <h3 className="text-lg font-semibold text-gray-900 dark:text-white mb-4 flex items-center">
          <Calendar className="w-5 h-5 mr-2" />
          Últimas Reservas
        </h3>
        {recentReservas.length > 0 ? (
          <div className="overflow-x-auto">
            <table className="w-full">
              <thead>
                <tr className="border-b border-gray-200 dark:border-gray-700">
                  <th className="text-left py-3 px-4 text-sm font-medium text-gray-600 dark:text-gray-400">
                    Aula
                  </th>
                  <th className="text-left py-3 px-4 text-sm font-medium text-gray-600 dark:text-gray-400">
                    Fecha
                  </th>
                  <th className="text-left py-3 px-4 text-sm font-medium text-gray-600 dark:text-gray-400">
                    Horario
                  </th>
                  <th className="text-left py-3 px-4 text-sm font-medium text-gray-600 dark:text-gray-400">
                    Estado
                  </th>
                </tr>
              </thead>
              <tbody>
                {recentReservas.map((reserva, index) => (
                  <tr key={index} className="border-b border-gray-100 dark:border-gray-800">
                    <td className="py-3 px-4 text-sm text-gray-900 dark:text-white">
                      {reserva.aula_nombre || 'N/A'}
                    </td>
                    <td className="py-3 px-4 text-sm text-gray-600 dark:text-gray-400">
                      {reserva.fecha || 'N/A'}
                    </td>
                    <td className="py-3 px-4 text-sm text-gray-600 dark:text-gray-400">
                      {reserva.hora_inicio} - {reserva.hora_fin}
                    </td>
                    <td className="py-3 px-4">
                      <span className={`inline-flex items-center px-2.5 py-0.5 rounded-full text-xs font-medium ${
                        reserva.estado === 'aprobada' ? 'bg-green-100 text-green-800 dark:bg-green-900/30 dark:text-green-400' :
                        reserva.estado === 'pendiente' ? 'bg-orange-100 text-orange-800 dark:bg-orange-900/30 dark:text-orange-400' :
                        'bg-red-100 text-red-800 dark:bg-red-900/30 dark:text-red-400'
                      }`}>
                        {reserva.estado || 'desconocido'}
                      </span>
                    </td>
                  </tr>
                ))}
              </tbody>
            </table>
          </div>
        ) : (
          <div className="text-center py-8">
            <AlertCircle className="w-12 h-12 text-gray-400 mx-auto mb-3" />
            <p className="text-gray-500 dark:text-gray-400">
              No hay reservas recientes
            </p>
          </div>
        )}
      </div>

      {/* Alertas */}
      {stats.reservasPendientes > 0 && (
        <div className="card p-4 bg-orange-50 dark:bg-orange-900/20 border-l-4 border-orange-500">
          <div className="flex items-center">
            <AlertCircle className="w-5 h-5 text-orange-600 dark:text-orange-400 mr-3" />
            <div>
              <p className="text-sm font-medium text-orange-800 dark:text-orange-300">
                Tienes {stats.reservasPendientes} reserva{stats.reservasPendientes > 1 ? 's' : ''} pendiente{stats.reservasPendientes > 1 ? 's' : ''} de aprobación
              </p>
              <p className="text-xs text-orange-600 dark:text-orange-400 mt-1">
                Revisa la sección de reservas para aprobar o rechazar solicitudes
              </p>
            </div>
          </div>
        </div>
      )}
    </div>
  );
};

export default Dashboard;
