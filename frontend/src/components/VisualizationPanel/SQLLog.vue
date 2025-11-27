<template>
  <div class="sql-log">
    <h3>SQL Statement Log</h3>
    <p class="description">Real-time view of SQL statements executed</p>

    <div v-if="sqlStatements.length === 0" class="empty-state">
      No SQL statements logged yet. Create a ticket or run a query to see SQL here.
    </div>

    <div v-else class="log-container fade-in">
      <div class="log-header">
        <span class="log-count">{{ sqlStatements.length }} statement(s)</span>
        <button @click="clearLog" class="btn-clear">Clear Log</button>
      </div>

      <div class="statements">
        <div 
          v-for="(statement, index) in sqlStatements" 
          :key="index" 
          class="statement-block"
        >
          <div class="statement-header">
            <span class="statement-number">#{{ index + 1 }}</span>
            <span class="statement-type">{{ getStatementType(statement) }}</span>
          </div>
          <pre class="statement-code">{{ formatSQL(statement) }}</pre>
        </div>
      </div>
    </div>
  </div>
</template>

<script>
import { ref, watch } from 'vue'

export default {
  name: 'SQLLog',
  props: {
    sqlStatements: {
      type: Array,
      default: () => []
    }
  },
  setup(props) {
    const getStatementType = (sql) => {
      const statement = sql.trim().toUpperCase()
      if (statement.startsWith('BEGIN')) return 'TRANSACTION'
      if (statement.startsWith('COMMIT')) return 'COMMIT'
      if (statement.startsWith('ROLLBACK')) return 'ROLLBACK'
      if (statement.startsWith('SELECT')) return 'SELECT'
      if (statement.startsWith('INSERT')) return 'INSERT'
      if (statement.startsWith('UPDATE')) return 'UPDATE'
      if (statement.startsWith('DELETE')) return 'DELETE'
      return 'OTHER'
    }

    const formatSQL = (sql) => {
      // Basic SQL formatting
      return sql
        .replace(/\n\s+/g, '\n')
        .trim()
    }

    const clearLog = () => {
      // This would need to emit an event to parent
      console.log('Clear log clicked')
    }

    return {
      getStatementType,
      formatSQL,
      clearLog
    }
  }
}
</script>

<style scoped>
.sql-log {
  height: 100%;
  display: flex;
  flex-direction: column;
}

h3 {
  margin-bottom: 0.5rem;
  color: #1e293b;
}

.description {
  color: #64748b;
  margin-bottom: 1rem;
  font-size: 0.875rem;
}

.empty-state {
  display: flex;
  align-items: center;
  justify-content: center;
  padding: 3rem;
  text-align: center;
  color: #64748b;
  font-style: italic;
  border: 2px dashed #e2e8f0;
  border-radius: 0.5rem;
}

.log-container {
  flex: 1;
  display: flex;
  flex-direction: column;
  overflow: hidden;
}

.log-header {
  display: flex;
  justify-content: space-between;
  align-items: center;
  padding: 0.75rem 1rem;
  background: #f8fafc;
  border: 1px solid #e2e8f0;
  border-radius: 0.375rem 0.375rem 0 0;
}

.log-count {
  font-size: 0.875rem;
  color: #64748b;
  font-weight: 500;
}

.btn-clear {
  padding: 0.375rem 0.75rem;
  font-size: 0.813rem;
  background: white;
  border: 1px solid #e2e8f0;
  border-radius: 0.25rem;
  cursor: pointer;
  transition: all 0.2s;
}

.btn-clear:hover {
  background: #f1f5f9;
  border-color: #cbd5e1;
}

.statements {
  flex: 1;
  overflow-y: auto;
  padding: 1rem;
  background: #0f172a;
  border: 1px solid #e2e8f0;
  border-top: none;
  border-radius: 0 0 0.375rem 0.375rem;
}

.statement-block {
  margin-bottom: 1rem;
  background: #1e293b;
  border-radius: 0.375rem;
  overflow: hidden;
}

.statement-header {
  display: flex;
  align-items: center;
  gap: 0.75rem;
  padding: 0.5rem 0.75rem;
  background: #334155;
  border-bottom: 1px solid #475569;
}

.statement-number {
  font-size: 0.813rem;
  color: #94a3b8;
  font-family: monospace;
}

.statement-type {
  padding: 0.125rem 0.5rem;
  background: #0ea5e9;
  color: white;
  border-radius: 0.25rem;
  font-size: 0.75rem;
  font-weight: 600;
}

.statement-type:is([statement-type="INSERT"]) {
  background: #10b981;
}

.statement-type:is([statement-type="SELECT"]) {
  background: #3b82f6;
}

.statement-type:is([statement-type="TRANSACTION"]) {
  background: #f59e0b;
}

.statement-type:is([statement-type="COMMIT"]) {
  background: #22c55e;
}

.statement-type:is([statement-type="ROLLBACK"]) {
  background: #ef4444;
}

.statement-code {
  margin: 0;
  padding: 1rem;
  color: #e2e8f0;
  font-family: 'Monaco', 'Menlo', 'Ubuntu Mono', 'Consolas', monospace;
  font-size: 0.813rem;
  line-height: 1.5;
  overflow-x: auto;
  white-space: pre-wrap;
  word-wrap: break-word;
}

/* Scrollbar styling for dark background */
.statements::-webkit-scrollbar {
  width: 8px;
}

.statements::-webkit-scrollbar-track {
  background: #1e293b;
}

.statements::-webkit-scrollbar-thumb {
  background: #475569;
  border-radius: 4px;
}

.statements::-webkit-scrollbar-thumb:hover {
  background: #64748b;
}
</style>

