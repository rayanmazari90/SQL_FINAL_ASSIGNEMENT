<template>
  <div class="query-runner">
    <h3>Business Intelligence Queries</h3>
    <p class="description">Execute predefined queries to analyze business performance</p>

    <div class="query-list">
      <button 
        v-for="query in queries" 
        :key="query.id"
        @click="runQuery(query.id)"
        :disabled="loading"
        class="query-button"
      >
        <div class="query-info">
          <div class="query-name">{{ query.name }}</div>
          <div class="query-desc">{{ query.description }}</div>
        </div>
        <span class="query-arrow">→</span>
      </button>
    </div>

    <div v-if="loading" class="loading">
      <div class="spinner"></div>
      Executing query...
    </div>

    <div v-if="error" class="error-message">
      {{ error }}
    </div>

    <div v-if="result" class="result-container fade-in">
      <div class="result-header">
        <h4>{{ result.query.name }}</h4>
        <span class="row-count">{{ result.rowCount }} rows</span>
      </div>

      <div class="result-table-wrapper">
        <table class="result-table">
          <thead>
            <tr>
              <th v-for="(value, key) in result.data[0]" :key="key">
                {{ key }}
              </th>
            </tr>
          </thead>
          <tbody>
            <tr v-for="(row, index) in result.data" :key="index">
              <td v-for="(value, key) in row" :key="key">
                {{ formatValue(value) }}
              </td>
            </tr>
          </tbody>
        </table>
      </div>
    </div>
  </div>
</template>

<script>
import { ref, onMounted } from 'vue'
import api from '../../api.js'

export default {
  name: 'QueryRunner',
  emits: ['query-executed'],
  setup(props, { emit }) {
    const queries = ref([])
    const loading = ref(false)
    const error = ref(null)
    const result = ref(null)

    const loadQueries = async () => {
      try {
        const response = await api.getQueryList()
        queries.value = response.data.data
      } catch (err) {
        error.value = 'Failed to load queries'
        console.error(err)
      }
    }

    const runQuery = async (queryId) => {
      try {
        loading.value = true
        error.value = null
        result.value = null

        const response = await api.executeQuery(queryId)
        
        if (response.data.success) {
          result.value = response.data
          emit('query-executed', response.data)
        }
      } catch (err) {
        error.value = err.response?.data?.error || 'Failed to execute query'
        console.error(err)
      } finally {
        loading.value = false
      }
    }

    const formatValue = (value) => {
      if (value === null || value === undefined) return '-'
      if (typeof value === 'number') {
        return value.toLocaleString('en-US', { maximumFractionDigits: 2 })
      }
      return value
    }

    onMounted(() => {
      loadQueries()
    })

    return {
      queries,
      loading,
      error,
      result,
      runQuery,
      formatValue
    }
  }
}
</script>

<style scoped>
.query-runner {
  max-width: 100%;
}

h3 {
  margin-bottom: 0.5rem;
  color: #1e293b;
}

.description {
  color: #64748b;
  margin-bottom: 1.5rem;
  font-size: 0.875rem;
}

.query-list {
  display: flex;
  flex-direction: column;
  gap: 0.75rem;
  margin-bottom: 2rem;
}

.query-button {
  display: flex;
  align-items: center;
  justify-content: space-between;
  padding: 1rem 1.25rem;
  background: white;
  border: 2px solid #e2e8f0;
  border-radius: 0.5rem;
  cursor: pointer;
  transition: all 0.2s;
  text-align: left;
}

.query-button:hover:not(:disabled) {
  border-color: #2563eb;
  background: #f8fafc;
  transform: translateX(4px);
}

.query-button:disabled {
  opacity: 0.5;
  cursor: not-allowed;
}

.query-info {
  flex: 1;
}

.query-name {
  font-weight: 600;
  color: #1e293b;
  margin-bottom: 0.25rem;
}

.query-desc {
  font-size: 0.875rem;
  color: #64748b;
}

.query-arrow {
  font-size: 1.5rem;
  color: #2563eb;
  transition: transform 0.2s;
}

.query-button:hover .query-arrow {
  transform: translateX(4px);
}

.loading {
  display: flex;
  align-items: center;
  justify-content: center;
  gap: 1rem;
  padding: 2rem;
  color: #64748b;
}

.spinner {
  width: 24px;
  height: 24px;
  border: 3px solid #e2e8f0;
  border-top-color: #2563eb;
  border-radius: 50%;
  animation: spin 0.6s linear infinite;
}

@keyframes spin {
  to { transform: rotate(360deg); }
}

.error-message {
  padding: 1rem;
  background: #fee2e2;
  border: 1px solid #fecaca;
  border-radius: 0.375rem;
  color: #991b1b;
}

.result-container {
  margin-top: 2rem;
}

.result-header {
  display: flex;
  justify-content: space-between;
  align-items: center;
  margin-bottom: 1rem;
}

.result-header h4 {
  font-size: 1.125rem;
  color: #1e293b;
}

.row-count {
  padding: 0.25rem 0.75rem;
  background: #dbeafe;
  color: #1e40af;
  border-radius: 1rem;
  font-size: 0.875rem;
  font-weight: 500;
}

.result-table-wrapper {
  overflow-x: auto;
  border: 1px solid #e2e8f0;
  border-radius: 0.5rem;
}

.result-table {
  width: 100%;
  border-collapse: collapse;
  font-size: 0.875rem;
}

.result-table thead {
  background: #f8fafc;
}

.result-table th {
  padding: 0.75rem;
  text-align: left;
  font-weight: 600;
  color: #475569;
  border-bottom: 2px solid #e2e8f0;
  white-space: nowrap;
}

.result-table td {
  padding: 0.75rem;
  border-bottom: 1px solid #f1f5f9;
}

.result-table tr:hover {
  background: #f8fafc;
}

.result-table tr:last-child td {
  border-bottom: none;
}
</style>

