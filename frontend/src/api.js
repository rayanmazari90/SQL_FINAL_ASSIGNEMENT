import axios from 'axios'

const API_BASE_URL = import.meta.env.VITE_API_URL || 'http://localhost:3001'

const api = axios.create({
  baseURL: API_BASE_URL,
  headers: {
    'Content-Type': 'application/json'
  }
})

// Request interceptor
api.interceptors.request.use(
  config => {
    console.log(`API Request: ${config.method.toUpperCase()} ${config.url}`)
    return config
  },
  error => {
    return Promise.reject(error)
  }
)

// Response interceptor
api.interceptors.response.use(
  response => {
    return response
  },
  error => {
    console.error('API Error:', error.response?.data || error.message)
    return Promise.reject(error)
  }
)

export default {
  // Health check
  health() {
    return api.get('/health')
  },

  // Tickets
  createTicket(ticketData) {
    return api.post('/api/tickets', ticketData)
  },
  getTickets(params = {}) {
    return api.get('/api/tickets', { params })
  },
  getTicket(id) {
    return api.get(`/api/tickets/${id}`)
  },

  // Queries
  getQueryList() {
    return api.get('/api/queries')
  },
  executeQuery(queryId) {
    return api.get(`/api/queries/${queryId}`)
  },
  executeAllQueries() {
    return api.get('/api/queries/all')
  },

  // Tables
  getTableList() {
    return api.get('/api/tables')
  },
  getTableData(tableName, params = {}) {
    return api.get(`/api/tables/${tableName}`, { params })
  },
  getTableSchema(tableName) {
    return api.get(`/api/tables/${tableName}/schema`)
  },

  // Metadata
  getTableCounts() {
    return api.get('/api/metadata/counts')
  },
  getERDStructure() {
    return api.get('/api/metadata/erd')
  },
  getDatabaseStats() {
    return api.get('/api/metadata/stats')
  },
  getMenuItems() {
    return api.get('/api/metadata/menu-items')
  },
  getLookupData() {
    return api.get('/api/metadata/lookup')
  }
}

