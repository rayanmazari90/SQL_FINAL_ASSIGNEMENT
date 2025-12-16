<template>
  <div class="erd-visualization">
    <div class="erd-header">
      <h3>Database Schema Diagram</h3>
      <div class="controls">
        <button @click="zoomIn" class="control-btn">+ Zoom In</button>
        <button @click="zoomOut" class="control-btn">- Zoom Out</button>
        <button @click="resetZoom" class="control-btn">Reset</button>
      </div>
    </div>

    <div v-if="loading" class="loading">
      <div class="spinner"></div>
      Loading schema...
    </div>
    
    <div class="erd-container">
      <div ref="mermaidContainer" class="mermaid-diagram"></div>
    </div>

    <div class="legend-panel">
      <div class="legend-row">
        <span class="legend-label">🔑 Primary Key</span>
        <span class="legend-label">🔗 Foreign Key</span>
        <span class="legend-label">Drag to pan • Scroll to zoom</span>
      </div>
    </div>
  </div>
</template>

<script>
import { ref, onMounted, watch, nextTick } from 'vue'
import mermaid from 'mermaid'
import panzoom from 'panzoom'
import api from '../../api.js'

export default {
  name: 'ERDVisualization',
  props: {
    highlightedTables: {
      type: Array,
      default: () => []
    }
  },
  setup(props) {
    const mermaidContainer = ref(null)
    const loading = ref(true)
    let erdData = null
    let tableSchemas = {}
    let panzoomInstance = null

    // Initialize Mermaid
    mermaid.initialize({
      startOnLoad: false,
      theme: 'base',
      themeVariables: {
        primaryColor: '#FFF9C4',
        primaryTextColor: '#1a1a1a',
        primaryBorderColor: '#F57F17',
        secondaryColor: '#B3E5FC',
        tertiaryColor: '#FFCCBC',
        fontSize: '11px'
      }
    })

    const loadAllTableSchemas = async () => {
      // 3NF compliant - 15 tables
      const tableNames = [
        'CURRENCY', 'PAYMENT_TYPE', 'CARD_TYPE', 'CATEGORY', 
        'ORDER_TYPE', 'ORDER_STATUS', 'PAYMENT_STATUS',  // 3NF lookup tables
        'ZIPCODE', 'STORE', 'CUSTOMER', 'MENU_ITEM', 'PRICE', 
        'TICKET', 'TICKET_ITEM', 'PAYMENT'
      ]
      
      const promises = tableNames.map(async (table) => {
        try {
          const response = await api.getTableSchema(table)
          tableSchemas[table] = response.data.columns
        } catch (err) {
          console.error(`Failed to load schema for ${table}:`, err)
          tableSchemas[table] = []
        }
      })
      
      await Promise.all(promises)
    }

    const createMermaidERD = async () => {
      if (!erdData || !mermaidContainer.value) return

      let mermaidCode = 'erDiagram\n'

      // Add all tables with their columns
      erdData.nodes.forEach(node => {
        const schema = tableSchemas[node.id] || []
        
        mermaidCode += `  ${node.id} {\n`
        
        // Show first 7 columns
        schema.slice(0, 7).forEach(col => {
          const isPK = col.Key === 'PRI'
          const isFK = col.Key === 'MUL'
          
          // Simplify type
          let type = col.Type
            .replace(/\(.*?\)/g, '')
            .replace('unsigned', '')
            .toUpperCase()
            .trim()
          
          if (type.includes('INT')) type = 'int'
          else if (type.includes('VARCHAR') || type.includes('CHAR')) type = 'string'
          else if (type.includes('DECIMAL')) type = 'decimal'
          else if (type.includes('TIMESTAMP')) type = 'timestamp'
          else if (type.includes('DATE')) type = 'date'
          else if (type.includes('BOOL')) type = 'boolean'
          else type = 'string'
          
          const field = col.Field.replace(/[^a-zA-Z0-9_]/g, '_')
          
          let key = ''
          if (isPK && isFK) key = ' "PK,FK"'
          else if (isPK) key = ' PK'
          else if (isFK) key = ' FK'
          
          mermaidCode += `    ${type} ${field}${key}\n`
        })
        
        if (schema.length > 7) {
          mermaidCode += `    string more_cols "...${schema.length - 7} more"\n`
        }
        
        mermaidCode += `  }\n`
      })

      // Add relationships
      erdData.edges.forEach(edge => {
        mermaidCode += `  ${edge.from} ||--o{ ${edge.to} : has\n`
      })

      console.log('Generated Mermaid Code')

      // Render
      mermaidContainer.value.innerHTML = `<pre class="mermaid">${mermaidCode}</pre>`
      
      await mermaid.run({
        nodes: [mermaidContainer.value.querySelector('.mermaid')]
      })
      
      // Setup panzoom after rendering
      await nextTick()
      setTimeout(() => {
        const svg = mermaidContainer.value.querySelector('svg')
        if (svg) {
          if (panzoomInstance) panzoomInstance.dispose()
          
          panzoomInstance = panzoom(svg, {
            maxZoom: 2.5,
            minZoom: 0.3,
            smoothScroll: false
          })
          
          // Start zoomed out to see everything
          panzoomInstance.zoomAbs(0, 0, 0.6)
          console.log('✅ Panzoom ready!')
        }
      }, 300)
    }

    const loadERD = async () => {
      try {
        loading.value = true
        await loadAllTableSchemas()
        
        const erdResponse = await api.getERDStructure()
        erdData = erdResponse.data.data
        
        await nextTick()
        await createMermaidERD()
      } catch (err) {
        console.error('Failed to load ERD:', err)
      } finally {
        loading.value = false
      }
    }

    const zoomIn = () => {
      if (panzoomInstance) {
        const transform = panzoomInstance.getTransform()
        panzoomInstance.zoomTo(0, 0, transform.scale * 1.2)
      }
    }

    const zoomOut = () => {
      if (panzoomInstance) {
        const transform = panzoomInstance.getTransform()
        panzoomInstance.zoomTo(0, 0, transform.scale * 0.8)
      }
    }

    const resetZoom = () => {
      if (panzoomInstance) {
        panzoomInstance.moveTo(0, 0)
        panzoomInstance.zoomAbs(0, 0, 0.6)
      }
    }

    watch(() => props.highlightedTables, (newVal) => {
      if (!newVal || newVal.length === 0) return
      
      setTimeout(() => {
        newVal.forEach(tableName => {
          const elements = document.querySelectorAll(`[id*="${tableName}"]`)
          elements.forEach(el => {
            el.style.stroke = '#DC2626'
            el.style.strokeWidth = '3'
            el.style.filter = 'drop-shadow(0 0 10px rgba(220, 38, 38, 0.5))'
            
            setTimeout(() => {
              el.style.stroke = ''
              el.style.strokeWidth = ''
              el.style.filter = ''
            }, 3000)
          })
        })
      }, 100)
    })

    onMounted(() => {
      loadERD()
    })

    return {
      mermaidContainer,
      loading,
      zoomIn,
      zoomOut,
      resetZoom
    }
  }
}
</script>

<style scoped>
.erd-visualization {
  height: 100%;
  display: flex;
  flex-direction: column;
  background: #f0f0f0;
}

.erd-header {
  display: flex;
  justify-content: space-between;
  align-items: center;
  padding: 0.75rem 1.5rem;
  background: linear-gradient(135deg, #DC2626 0%, #B91C1C 100%);
  color: white;
  box-shadow: 0 2px 4px rgba(0,0,0,0.1);
}

.erd-header h3 {
  margin: 0;
  font-size: 1.125rem;
  font-weight: 600;
  color: white;
}

.controls {
  display: flex;
  gap: 0.5rem;
}

.control-btn {
  padding: 0.375rem 0.75rem;
  background: rgba(255, 255, 255, 0.2);
  border: 1px solid rgba(255, 255, 255, 0.3);
  border-radius: 0.25rem;
  color: white;
  font-size: 0.75rem;
  font-weight: 500;
  cursor: pointer;
  transition: all 0.2s;
}

.control-btn:hover {
  background: rgba(255, 255, 255, 0.3);
}

.loading {
  display: flex;
  flex-direction: column;
  align-items: center;
  justify-content: center;
  padding: 3rem;
  gap: 1rem;
  color: #64748b;
}

.spinner {
  width: 32px;
  height: 32px;
  border: 3px solid #e2e8f0;
  border-top-color: #DC2626;
  border-radius: 50%;
  animation: spin 0.8s linear infinite;
}

@keyframes spin {
  to { transform: rotate(360deg); }
}

.erd-container {
  flex: 1;
  overflow: hidden;
  background: #ffffff;
  position: relative;
}

.mermaid-diagram {
  width: 100%;
  height: 100%;
  display: flex;
  align-items: center;
  justify-content: center;
}

.legend-panel {
  padding: 0.5rem 1.5rem;
  background: #f9f9f9;
  border-top: 1px solid #d0d0d0;
}

.legend-row {
  display: flex;
  gap: 2rem;
  align-items: center;
  justify-content: center;
}

.legend-label {
  font-size: 0.75rem;
  color: #1a1a1a;
  display: flex;
  align-items: center;
  gap: 0.375rem;
}
</style>
