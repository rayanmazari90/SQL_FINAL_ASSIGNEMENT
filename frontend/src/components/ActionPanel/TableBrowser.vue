<template>
  <div class="table-browser">
    <h3>Database Table Browser</h3>
    <p class="description">Browse all tables in the database</p>

    <div class="table-selector">
      <select v-model="selectedTable" @change="loadTableData">
        <option value="">-- Select a table --</option>
        <option v-for="table in tables" :key="table" :value="table">
          {{ table }}
        </option>
      </select>
    </div>

    <div v-if="loading" class="loading">
      <div class="spinner"></div>
      Loading data...
    </div>

    <div v-else-if="tableData" class="data-container fade-in">
      <div class="data-header">
        <h4>{{ tableData.table }}</h4>
        <div class="pagination-info">
          Showing {{ tableData.data.length }} of {{ tableData.pagination.total }} rows
        </div>
      </div>

      <div class="table-wrapper">
        <table class="data-table">
          <thead>
            <tr>
              <th v-for="col in tableData.columns" :key="col.name">
                {{ col.name }}
                <span v-if="col.key === 'PRI'" class="key-badge">PK</span>
                <span v-if="col.key === 'MUL'" class="key-badge fk">FK</span>
              </th>
            </tr>
          </thead>
          <tbody>
            <tr v-for="(row, index) in tableData.data" :key="index">
              <td v-for="col in tableData.columns" :key="col.name">
                {{ formatValue(row[col.name]) }}
              </td>
            </tr>
          </tbody>
        </table>
      </div>

      <div class="pagination" v-if="tableData.pagination.total > tableData.data.length">
        <button 
          @click="previousPage" 
          :disabled="currentOffset === 0"
          class="pagination-btn"
        >
          Previous
        </button>
        <span class="page-info">
          Page {{ Math.floor(currentOffset / pageSize) + 1 }} of {{ Math.ceil(tableData.pagination.total / pageSize) }}
        </span>
        <button 
          @click="nextPage" 
          :disabled="!tableData.pagination.hasMore"
          class="pagination-btn"
        >
          Next
        </button>
      </div>
    </div>

    <div v-else-if="!loading && selectedTable" class="empty-state">
      No data available
    </div>
  </div>
</template>

<script>
import { ref, onMounted } from 'vue'
import api from '../../api.js'

export default {
  name: 'TableBrowser',
  setup() {
    const tables = ref([])
    const selectedTable = ref('')
    const tableData = ref(null)
    const loading = ref(false)
    const currentOffset = ref(0)
    const pageSize = ref(50)

    const loadTables = async () => {
      try {
        const response = await api.getTableList()
        tables.value = response.data.data
      } catch (err) {
        console.error('Failed to load tables:', err)
      }
    }

    const loadTableData = async () => {
      if (!selectedTable.value) return

      try {
        loading.value = true
        tableData.value = null
        currentOffset.value = 0

        const response = await api.getTableData(selectedTable.value, {
          limit: pageSize.value,
          offset: currentOffset.value
        })

        tableData.value = response.data
      } catch (err) {
        console.error('Failed to load table data:', err)
      } finally {
        loading.value = false
      }
    }

    const nextPage = async () => {
      currentOffset.value += pageSize.value
      await loadPage()
    }

    const previousPage = async () => {
      currentOffset.value = Math.max(0, currentOffset.value - pageSize.value)
      await loadPage()
    }

    const loadPage = async () => {
      try {
        loading.value = true
        const response = await api.getTableData(selectedTable.value, {
          limit: pageSize.value,
          offset: currentOffset.value
        })
        tableData.value = response.data
      } catch (err) {
        console.error('Failed to load page:', err)
      } finally {
        loading.value = false
      }
    }

    const formatValue = (value) => {
      if (value === null) return 'NULL'
      if (value === undefined) return '-'
      if (typeof value === 'boolean') return value ? 'TRUE' : 'FALSE'
      if (typeof value === 'number') return value.toLocaleString()
      return value
    }

    onMounted(() => {
      loadTables()
    })

    return {
      tables,
      selectedTable,
      tableData,
      loading,
      currentOffset,
      pageSize,
      loadTableData,
      nextPage,
      previousPage,
      formatValue
    }
  }
}
</script>

<style scoped>
.table-browser {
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

.table-selector {
  margin-bottom: 1.5rem;
}

.table-selector select {
  width: 100%;
  max-width: 400px;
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

.data-container {
  margin-top: 1.5rem;
}

.data-header {
  display: flex;
  justify-content: space-between;
  align-items: center;
  margin-bottom: 1rem;
}

.data-header h4 {
  font-size: 1.125rem;
  color: #1e293b;
  font-weight: 700;
}

.pagination-info {
  font-size: 0.875rem;
  color: #64748b;
}

.table-wrapper {
  overflow-x: auto;
  border: 1px solid #e2e8f0;
  border-radius: 0.5rem;
  max-height: 600px;
  overflow-y: auto;
}

.data-table {
  width: 100%;
  border-collapse: collapse;
  font-size: 0.813rem;
}

.data-table thead {
  background: #f8fafc;
  position: sticky;
  top: 0;
  z-index: 10;
}

.data-table th {
  padding: 0.75rem;
  text-align: left;
  font-weight: 600;
  color: #475569;
  border-bottom: 2px solid #e2e8f0;
  white-space: nowrap;
}

.key-badge {
  display: inline-block;
  padding: 0.125rem 0.375rem;
  background: #dbeafe;
  color: #1e40af;
  border-radius: 0.25rem;
  font-size: 0.625rem;
  font-weight: 700;
  margin-left: 0.25rem;
}

.key-badge.fk {
  background: #fef3c7;
  color: #92400e;
}

.data-table td {
  padding: 0.625rem 0.75rem;
  border-bottom: 1px solid #f1f5f9;
  max-width: 300px;
  overflow: hidden;
  text-overflow: ellipsis;
  white-space: nowrap;
}

.data-table tr:hover {
  background: #f8fafc;
}

.pagination {
  display: flex;
  justify-content: center;
  align-items: center;
  gap: 1rem;
  margin-top: 1rem;
}

.pagination-btn {
  padding: 0.5rem 1rem;
  background: white;
  border: 1px solid #e2e8f0;
  border-radius: 0.375rem;
  cursor: pointer;
  transition: all 0.2s;
}

.pagination-btn:hover:not(:disabled) {
  background: #f8fafc;
  border-color: #2563eb;
}

.pagination-btn:disabled {
  opacity: 0.5;
  cursor: not-allowed;
}

.page-info {
  font-size: 0.875rem;
  color: #64748b;
}

.empty-state {
  text-align: center;
  padding: 3rem;
  color: #64748b;
  font-style: italic;
}
</style>

