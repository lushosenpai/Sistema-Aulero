import axios from 'axios';

const API_BASE_URL = process.env.REACT_APP_API_URL || 'http://localhost:3001/api';

const api = axios.create({
  baseURL: API_BASE_URL,
  timeout: 10000,
  headers: {
    'Content-Type': 'application/json',
  },
});

// Interceptor para agregar token de autenticación
api.interceptors.request.use(
  (config) => {
    const token = localStorage.getItem('token');
    if (token) {
      config.headers.Authorization = `Bearer ${token}`;
    }
    return config;
  },
  (error) => {
    return Promise.reject(error);
  }
);

// Interceptor para manejo de errores
api.interceptors.response.use(
  (response) => response,
  (error) => {
    console.error('API Error:', error);
    
    // Si el token expiró o es inválido, redirigir al login
    if (error.response?.status === 401 || error.response?.status === 403) {
      localStorage.removeItem('token');
      localStorage.removeItem('user');
      // Solo redirigir si no estamos ya en login
      if (!window.location.pathname.includes('/login')) {
        window.location.href = '/login';
      }
    }
    
    if (error.response?.status === 500) {
      console.error('Error del servidor:', error.response.data);
    }
    return Promise.reject(error);
  }
);

export const apiService = {
  // Carreras
  async getCarreras() {
    try {
      const response = await api.get('/carreras');
      return response.data;
    } catch (error) {
      console.error('Error al obtener carreras:', error);
      throw error;
    }
  },

  async getCarrera(id) {
    try {
      const response = await api.get(`/carreras/${id}`);
      return response.data;
    } catch (error) {
      console.error('Error al obtener carrera:', error);
      throw error;
    }
  },

  // Materias
  async getMaterias(params = {}) {
    try {
      const response = await api.get('/materias', { params });
      return response.data;
    } catch (error) {
      console.error('Error al obtener materias:', error);
      throw error;
    }
  },

  async getMateria(id) {
    try {
      const response = await api.get(`/materias/${id}`);
      return response.data;
    } catch (error) {
      console.error('Error al obtener materia:', error);
      throw error;
    }
  },

  async createMateria(materiaData) {
    try {
      const response = await api.post('/materias', materiaData);
      return response.data;
    } catch (error) {
      console.error('Error al crear materia:', error);
      throw error;
    }
  },

  async updateMateria(id, materiaData) {
    try {
      const response = await api.put(`/materias/${id}`, materiaData);
      return response.data;
    } catch (error) {
      console.error('Error al actualizar materia:', error);
      throw error;
    }
  },

  async deleteMateria(id) {
    try {
      const response = await api.delete(`/materias/${id}`);
      return response.data;
    } catch (error) {
      console.error('Error al eliminar materia:', error);
      throw error;
    }
  },

  async searchMaterias(query, carrera_id = null) {
    try {
      const params = { q: query };
      if (carrera_id) params.carrera_id = carrera_id;
      
      const response = await api.get('/materias/search', { params });
      return response.data;
    } catch (error) {
      console.error('Error al buscar materias:', error);
      throw error;
    }
  },

  // Profesores
  async getProfesores() {
    try {
      const response = await api.get('/profesores');
      return response.data;
    } catch (error) {
      console.error('Error al obtener profesores:', error);
      throw error;
    }
  },

  async getProfesor(id) {
    try {
      const response = await api.get(`/profesores/${id}`);
      return response.data;
    } catch (error) {
      console.error('Error al obtener profesor:', error);
      throw error;
    }
  },

  async createProfesor(profesorData) {
    try {
      const response = await api.post('/profesores', profesorData);
      return response.data;
    } catch (error) {
      console.error('Error al crear profesor:', error);
      throw error;
    }
  },

  async updateProfesor(id, profesorData) {
    try {
      const response = await api.put(`/profesores/${id}`, profesorData);
      return response.data;
    } catch (error) {
      console.error('Error al actualizar profesor:', error);
      throw error;
    }
  },

  async deleteProfesor(id) {
    try {
      const response = await api.delete(`/profesores/${id}`);
      return response.data;
    } catch (error) {
      console.error('Error al eliminar profesor:', error);
      throw error;
    }
  },

  async searchProfesores(query) {
    try {
      const response = await api.get('/profesores/search', { 
        params: { q: query } 
      });
      return response.data;
    } catch (error) {
      console.error('Error al buscar profesores:', error);
      throw error;
    }
  },

  // Aulas
  async getAulas() {
    try {
      const response = await api.get('/aulas');
      return response.data;
    } catch (error) {
      console.error('Error al obtener aulas:', error);
      throw error;
    }
  },

  async getAula(id) {
    try {
      const response = await api.get(`/aulas/${id}`);
      return response.data;
    } catch (error) {
      console.error('Error al obtener aula:', error);
      throw error;
    }
  },

  async createAula(aulaData) {
    try {
      const response = await api.post('/aulas', aulaData);
      return response.data;
    } catch (error) {
      console.error('Error al crear aula:', error);
      throw error;
    }
  },

  async updateAula(id, aulaData) {
    try {
      const response = await api.put(`/aulas/${id}`, aulaData);
      return response.data;
    } catch (error) {
      console.error('Error al actualizar aula:', error);
      throw error;
    }
  },

  async deleteAula(id) {
    try {
      const response = await api.delete(`/aulas/${id}`);
      return response.data;
    } catch (error) {
      console.error('Error al eliminar aula:', error);
      throw error;
    }
  },

  // Horarios
  async getHorarios(params = {}) {
    try {
      const response = await api.get('/horarios', { params });
      return response.data;
    } catch (error) {
      console.error('Error al obtener horarios:', error);
      throw error;
    }
  },

  async getGrillaHorarios(carrera_id, anio, cuatrimestre) {
    try {
      const response = await api.get('/horarios/grilla', {
        params: { carrera_id, anio, cuatrimestre }
      });
      return response.data;
    } catch (error) {
      console.error('Error al obtener grilla de horarios:', error);
      throw error;
    }
  },

  async createHorario(horarioData) {
    try {
      const response = await api.post('/horarios', horarioData);
      return response.data;
    } catch (error) {
      console.error('Error al crear horario:', error);
      throw error;
    }
  },

  async deleteHorario(id) {
    try {
      const response = await api.delete(`/horarios/${id}`);
      return response.data;
    } catch (error) {
      console.error('Error al eliminar horario:', error);
      throw error;
    }
  },

  // Reservas
  async getReservas(params = {}) {
    try {
      const response = await api.get('/reservas', { params });
      return response.data;
    } catch (error) {
      console.error('Error al obtener reservas:', error);
      throw error;
    }
  },

  async getReserva(id) {
    try {
      const response = await api.get(`/reservas/${id}`);
      return response.data;
    } catch (error) {
      console.error('Error al obtener reserva:', error);
      throw error;
    }
  },

  async createReserva(reservaData) {
    try {
      const response = await api.post('/reservas', reservaData);
      return response.data;
    } catch (error) {
      console.error('Error al crear reserva:', error);
      throw error;
    }
  },

  async updateReserva(id, updateData) {
    try {
      const response = await api.put(`/reservas/${id}`, updateData);
      return response.data;
    } catch (error) {
      console.error('Error al actualizar reserva:', error);
      throw error;
    }
  },

  async cancelReserva(id) {
    try {
      const response = await api.delete(`/reservas/${id}`);
      return response.data;
    } catch (error) {
      console.error('Error al cancelar reserva:', error);
      throw error;
    }
  },

  async getDisponibilidadAula(aulaId, fecha) {
    try {
      const response = await api.get(`/reservas/disponibilidad/${aulaId}`, {
        params: { fecha }
      });
      return response.data;
    } catch (error) {
      console.error('Error al verificar disponibilidad:', error);
      throw error;
    }
  },

  // Health check
  async healthCheck() {
    try {
      const response = await api.get('/health');
      return response.data;
    } catch (error) {
      console.error('Error en health check:', error);
      throw error;
    }
  }
};

export default apiService;