import axios from 'axios';

const API_BASE_URL = process.env.REACT_APP_API_URL || 'http://localhost:3001/api';

// Crear instancia de axios para auth
const authApi = axios.create({
  baseURL: API_BASE_URL,
  timeout: 10000,
  headers: {
    'Content-Type': 'application/json',
  },
});

// Interceptor para agregar token
authApi.interceptors.request.use(
  (config) => {
    const token = localStorage.getItem('token');
    if (token) {
      config.headers.Authorization = `Bearer ${token}`;
    }
    return config;
  },
  (error) => Promise.reject(error)
);

const authService = {
  // Login
  login: async (email, password) => {
    try {
      const response = await authApi.post('/auth/login', { email, password });
      if (response.data.success) {
        // Guardar token y usuario en localStorage
        localStorage.setItem('token', response.data.data.token);
        localStorage.setItem('user', JSON.stringify(response.data.data.user));
        return response.data;
      }
      return response.data;
    } catch (error) {
      throw error;
    }
  },

  // Register
  register: async (userData) => {
    try {
      const response = await authApi.post('/auth/register', userData);
      if (response.data.success) {
        // Guardar token y usuario en localStorage
        localStorage.setItem('token', response.data.data.token);
        localStorage.setItem('user', JSON.stringify(response.data.data.user));
        return response.data;
      }
      return response.data;
    } catch (error) {
      throw error;
    }
  },

  // Logout
  logout: async () => {
    try {
      const token = localStorage.getItem('token');
      if (token) {
        await authApi.post('/auth/logout');
      }
    } catch (error) {
      console.error('Error al cerrar sesión:', error);
    } finally {
      localStorage.removeItem('token');
      localStorage.removeItem('user');
    }
  },

  // Get current user
  getCurrentUser: () => {
    const userStr = localStorage.getItem('user');
    return userStr ? JSON.parse(userStr) : null;
  },

  // Get token
  getToken: () => {
    return localStorage.getItem('token');
  },

  // Check if user is authenticated
  isAuthenticated: () => {
    return !!localStorage.getItem('token');
  },

  // Check if user has specific role
  hasRole: (role) => {
    const user = authService.getCurrentUser();
    return user && user.rol === role;
  },

  // Check if user has any of the specified roles
  hasAnyRole: (roles) => {
    const user = authService.getCurrentUser();
    return user && roles.includes(user.rol);
  },

  // === DATI INTEGRATION ===
  
  // Check DATI session
  checkDatiSession: async () => {
    try {
      const response = await authApi.get('/dati/check-session', {
        withCredentials: true // Importante para enviar cookies de sesión PHP
      });
      
      if (response.data.authenticated) {
        // Guardar usuario y token de DATI
        const { user, token } = response.data.data;
        localStorage.setItem('token', token);
        localStorage.setItem('user', JSON.stringify(user));
        localStorage.setItem('dati_session', 'true');
        return response.data;
      }
      
      return response.data;
    } catch (error) {
      console.error('Error al verificar sesión DATI:', error);
      throw error;
    }
  },

  // Create test DATI session (solo desarrollo)
  createTestDatiSession: async () => {
    try {
      const response = await authApi.post('/dati/create-test-session', {});
      return response.data;
    } catch (error) {
      console.error('Error al crear sesión de prueba:', error);
      throw error;
    }
  },

  // Check if current user is from DATI
  isFromDati: () => {
    const user = authService.getCurrentUser();
    return user && user.from_dati === true;
  },

  // Get DATI roles
  getDatiRoles: () => {
    const user = authService.getCurrentUser();
    return user && user.roles_dati ? user.roles_dati : null;
  }
};

export default authService;
