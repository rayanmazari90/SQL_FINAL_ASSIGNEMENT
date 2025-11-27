<template>
  <div class="app-container">
    <!-- Header -->
    <header class="app-header">
      <h1>🍔 Fast-Food Restaurant Database System</h1>
      <div class="header-stats">
        <div class="stat" v-if="stats">
          <span class="stat-label">Total Orders:</span>
          <span class="stat-value">{{ stats.totalTickets }}</span>
        </div>
        <div class="stat" v-if="stats">
          <span class="stat-label">Total Revenue:</span>
          <span class="stat-value">${{ stats.totalRevenue }}</span>
        </div>
        <div class="stat" v-if="stats">
          <span class="stat-label">Avg Order:</span>
          <span class="stat-value">${{ stats.avgTicketValue }}</span>
        </div>
      </div>
    </header>

    <!-- Main Split Screen -->
    <div class="main-content">
      <!-- Left Panel: Action Panel -->
      <div class="left-panel">
        <div class="panel-header">
          <h2>Action Panel</h2>
        </div>
        
        <div class="tabs">
          <button 
            :class="['tab', { active: activeTab === 'create' }]"
            @click="activeTab = 'create'"
          >
            Create Ticket
          </button>
          <button 
            :class="['tab', { active: activeTab === 'queries' }]"
            @click="activeTab = 'queries'"
          >
            Run Queries
          </button>
          <button 
            :class="['tab', { active: activeTab === 'browse' }]"
            @click="activeTab = 'browse'"
          >
            Browse Data
          </button>
        </div>

        <div class="panel-content">
          <CreateTicket 
            v-if="activeTab === 'create'" 
            @ticket-created="handleTicketCreated"
          />
          <QueryRunner 
            v-if="activeTab === 'queries'"
            @query-executed="handleQueryExecuted"
          />
          <TableBrowser 
            v-if="activeTab === 'browse'"
          />
        </div>
      </div>

      <!-- Right Panel: Visualization Panel -->
      <div class="right-panel">
        <div class="panel-header">
          <h2>Database Visualization</h2>
        </div>

        <div class="visualization-tabs">
          <button 
            :class="['tab', { active: vizTab === 'erd' }]"
            @click="vizTab = 'erd'"
          >
            ERD View
          </button>
          <button 
            :class="['tab', { active: vizTab === 'sql' }]"
            @click="vizTab = 'sql'"
          >
            SQL Log
          </button>
          <button 
            :class="['tab', { active: vizTab === 'analytics' }]"
            @click="vizTab = 'analytics'"
          >
            Analytics
          </button>
        </div>

        <div class="panel-content">
          <ERDVisualization 
            v-if="vizTab === 'erd'"
            :highlighted-tables="highlightedTables"
          />
          <SQLLog 
            v-if="vizTab === 'sql'"
            :sql-statements="sqlLog"
          />
          <AnalyticsDashboard 
            v-if="vizTab === 'analytics'"
            :chart-data="chartData"
          />
        </div>
      </div>
    </div>
  </div>
</template>

<script>
import { ref, onMounted } from 'vue'
import api from './api.js'
import CreateTicket from './components/ActionPanel/CreateTicket.vue'
import QueryRunner from './components/ActionPanel/QueryRunner.vue'
import TableBrowser from './components/ActionPanel/TableBrowser.vue'
import ERDVisualization from './components/VisualizationPanel/ERDVisualization.vue'
import SQLLog from './components/VisualizationPanel/SQLLog.vue'
import AnalyticsDashboard from './components/VisualizationPanel/AnalyticsDashboard.vue'

export default {
  name: 'App',
  components: {
    CreateTicket,
    QueryRunner,
    TableBrowser,
    ERDVisualization,
    SQLLog,
    AnalyticsDashboard
  },
  setup() {
    const activeTab = ref('create')
    const vizTab = ref('erd')
    const stats = ref(null)
    const sqlLog = ref([])
    const highlightedTables = ref([])
    const chartData = ref(null)

    const loadStats = async () => {
      try {
        const response = await api.getDatabaseStats()
        stats.value = response.data.data
      } catch (error) {
        console.error('Failed to load stats:', error)
      }
    }

    const handleTicketCreated = (result) => {
      console.log('Ticket created:', result)
      
      // Update SQL log
      if (result.sqlLog) {
        sqlLog.value = result.sqlLog
        vizTab.value = 'sql'
      }
      
      // Highlight affected tables
      if (result.tablesAffected) {
        highlightedTables.value = result.tablesAffected
        setTimeout(() => {
          highlightedTables.value = []
        }, 3000)
      }
      
      // Reload stats
      loadStats()
    }

    const handleQueryExecuted = (result) => {
      console.log('Query executed:', result)
      
      // Show SQL
      if (result.query && result.query.sql) {
        sqlLog.value = [result.query.sql]
      }
      
      // Switch to analytics if it's Q4
      if (result.query && result.query.id === 'q4' && result.data) {
        console.log('Q4 data received:', result.data)
        chartData.value = result.data
        
        // Switch to analytics tab after brief delay
        setTimeout(() => {
          vizTab.value = 'analytics'
        }, 100)
      }
    }

    onMounted(() => {
      loadStats()
    })

    return {
      activeTab,
      vizTab,
      stats,
      sqlLog,
      highlightedTables,
      chartData,
      handleTicketCreated,
      handleQueryExecuted
    }
  }
}
</script>

<style scoped>
.app-container {
  display: flex;
  flex-direction: column;
  height: 100vh;
  background: #f8fafc;
}

.app-header {
  background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
  color: white;
  padding: 1rem 2rem;
  display: flex;
  justify-content: space-between;
  align-items: center;
  box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
}

.app-header h1 {
  font-size: 1.5rem;
  font-weight: 700;
}

.header-stats {
  display: flex;
  gap: 2rem;
}

.stat {
  display: flex;
  flex-direction: column;
  align-items: flex-end;
}

.stat-label {
  font-size: 0.75rem;
  opacity: 0.9;
}

.stat-value {
  font-size: 1.25rem;
  font-weight: 700;
}

.main-content {
  display: flex;
  flex: 1;
  overflow: hidden;
}

.left-panel,
.right-panel {
  display: flex;
  flex-direction: column;
  background: white;
  border-right: 1px solid #e2e8f0;
  overflow: hidden;
}

.left-panel {
  width: 40%;
  min-width: 400px;
}

.right-panel {
  flex: 1;
}

.panel-header {
  padding: 1rem 1.5rem;
  border-bottom: 2px solid #e2e8f0;
  background: #f8fafc;
}

.panel-header h2 {
  font-size: 1.125rem;
  font-weight: 600;
  color: #1e293b;
}

.tabs,
.visualization-tabs {
  display: flex;
  border-bottom: 1px solid #e2e8f0;
  background: #f8fafc;
}

.tab {
  flex: 1;
  padding: 0.75rem 1rem;
  border: none;
  background: transparent;
  cursor: pointer;
  font-size: 0.875rem;
  font-weight: 500;
  color: #64748b;
  transition: all 0.2s;
  border-bottom: 2px solid transparent;
}

.tab:hover {
  background: #f1f5f9;
  color: #1e293b;
}

.tab.active {
  color: #2563eb;
  border-bottom-color: #2563eb;
  background: white;
}

.panel-content {
  flex: 1;
  overflow-y: auto;
  padding: 1.5rem;
}
</style>

