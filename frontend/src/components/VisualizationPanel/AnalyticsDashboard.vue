<template>
  <div class="analytics-dashboard">
    <h3>Analytics Dashboard</h3>
    <p class="description">Revenue and profit trends visualization</p>

    <div class="dashboard-content">
      <!-- Chart for Q4 Revenue & Profit -->
      <div class="chart-container">
        <h4>Revenue & Profit - Last 12 Months</h4>
        <div v-if="!hasData" class="empty-chart">
          Run Query Q4 to see revenue and profit trends
        </div>
        <canvas v-else ref="chartCanvas"></canvas>
      </div>

      <!-- Summary Cards -->
      <div class="summary-cards" v-if="hasData">
        <div class="card">
          <div class="card-label">Total Revenue</div>
          <div class="card-value">${{ totalRevenue.toLocaleString() }}</div>
        </div>
        <div class="card">
          <div class="card-label">Total Profit</div>
          <div class="card-value">${{ totalProfit.toLocaleString() }}</div>
        </div>
        <div class="card">
          <div class="card-label">Avg Profit Margin</div>
          <div class="card-value">{{ avgMargin.toFixed(1) }}%</div>
        </div>
        <div class="card">
          <div class="card-label">Total Orders</div>
          <div class="card-value">{{ totalOrders.toLocaleString() }}</div>
        </div>
      </div>
    </div>
  </div>
</template>

<script>
import { ref, computed, watch, onMounted, nextTick } from 'vue'
import { Chart, registerables } from 'chart.js'

Chart.register(...registerables)

export default {
  name: 'AnalyticsDashboard',
  props: {
    chartData: {
      type: Array,
      default: null
    }
  },
  setup(props) {
    const chartCanvas = ref(null)
    let chartInstance = null

    const hasData = computed(() => {
      return props.chartData && props.chartData.length > 0
    })

    const totalRevenue = computed(() => {
      if (!props.chartData) return 0
      return props.chartData.reduce((sum, row) => sum + parseFloat(row.Revenue || 0), 0)
    })

    const totalProfit = computed(() => {
      if (!props.chartData) return 0
      return props.chartData.reduce((sum, row) => sum + parseFloat(row.Profit || 0), 0)
    })

    const avgMargin = computed(() => {
      if (!props.chartData) return 0
      const margins = props.chartData.map(row => parseFloat(row['Margin %'] || 0))
      return margins.reduce((sum, m) => sum + m, 0) / margins.length
    })

    const totalOrders = computed(() => {
      if (!props.chartData) return 0
      return props.chartData.reduce((sum, row) => sum + parseInt(row.Orders || 0), 0)
    })

    const createChart = async () => {
      await nextTick()
      
      if (!chartCanvas.value || !props.chartData) return

      // Destroy existing chart
      if (chartInstance) {
        chartInstance.destroy()
      }

      const labels = props.chartData.map(row => row.Month)
      const revenueData = props.chartData.map(row => parseFloat(row.Revenue))
      const profitData = props.chartData.map(row => parseFloat(row.Profit))

      const ctx = chartCanvas.value.getContext('2d')
      
      chartInstance = new Chart(ctx, {
        type: 'line',
        data: {
          labels: labels,
          datasets: [
            {
              label: 'Revenue',
              data: revenueData,
              borderColor: '#2563eb',
              backgroundColor: 'rgba(37, 99, 235, 0.1)',
              borderWidth: 3,
              fill: true,
              tension: 0.4,
              pointRadius: 5,
              pointHoverRadius: 7,
              pointBackgroundColor: '#2563eb',
              pointBorderColor: '#fff',
              pointBorderWidth: 2
            },
            {
              label: 'Profit',
              data: profitData,
              borderColor: '#10b981',
              backgroundColor: 'rgba(16, 185, 129, 0.1)',
              borderWidth: 3,
              fill: true,
              tension: 0.4,
              pointRadius: 5,
              pointHoverRadius: 7,
              pointBackgroundColor: '#10b981',
              pointBorderColor: '#fff',
              pointBorderWidth: 2
            }
          ]
        },
        options: {
          responsive: true,
          maintainAspectRatio: false,
          plugins: {
            legend: {
              display: true,
              position: 'top',
              labels: {
                usePointStyle: true,
                padding: 15,
                font: {
                  size: 12,
                  weight: '600'
                }
              }
            },
            tooltip: {
              backgroundColor: 'rgba(0, 0, 0, 0.8)',
              padding: 12,
              cornerRadius: 8,
              titleFont: {
                size: 14,
                weight: 'bold'
              },
              bodyFont: {
                size: 13
              },
              callbacks: {
                label: function(context) {
                  let label = context.dataset.label || ''
                  if (label) {
                    label += ': '
                  }
                  label += '$' + context.parsed.y.toLocaleString('en-US', { minimumFractionDigits: 2 })
                  return label
                }
              }
            }
          },
          scales: {
            y: {
              beginAtZero: true,
              ticks: {
                callback: function(value) {
                  return '$' + value.toLocaleString()
                },
                font: {
                  size: 11
                }
              },
              grid: {
                color: 'rgba(0, 0, 0, 0.05)'
              }
            },
            x: {
              ticks: {
                font: {
                  size: 11
                }
              },
              grid: {
                display: false
              }
            }
          },
          interaction: {
            mode: 'index',
            intersect: false
          }
        }
      })
    }

    watch(() => props.chartData, () => {
      if (hasData.value) {
        createChart()
      }
    }, { immediate: true })

    onMounted(() => {
      if (hasData.value) {
        createChart()
      }
    })

    return {
      chartCanvas,
      hasData,
      totalRevenue,
      totalProfit,
      avgMargin,
      totalOrders
    }
  }
}
</script>

<style scoped>
.analytics-dashboard {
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

.dashboard-content {
  flex: 1;
  display: flex;
  flex-direction: column;
  gap: 1.5rem;
}

.chart-container {
  flex: 1;
  min-height: 400px;
  padding: 1.5rem;
  background: white;
  border: 1px solid #e2e8f0;
  border-radius: 0.5rem;
}

.chart-container h4 {
  font-size: 1rem;
  margin-bottom: 1rem;
  color: #475569;
}

.empty-chart {
  display: flex;
  align-items: center;
  justify-content: center;
  height: 300px;
  color: #64748b;
  font-style: italic;
  border: 2px dashed #e2e8f0;
  border-radius: 0.375rem;
}

canvas {
  max-height: 400px;
}

.summary-cards {
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
  gap: 1rem;
}

.card {
  padding: 1.25rem;
  background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
  color: white;
  border-radius: 0.5rem;
  box-shadow: 0 4px 6px rgba(0, 0, 0, 0.1);
}

.card:nth-child(2) {
  background: linear-gradient(135deg, #10b981 0%, #059669 100%);
}

.card:nth-child(3) {
  background: linear-gradient(135deg, #f59e0b 0%, #d97706 100%);
}

.card:nth-child(4) {
  background: linear-gradient(135deg, #3b82f6 0%, #2563eb 100%);
}

.card-label {
  font-size: 0.875rem;
  opacity: 0.9;
  margin-bottom: 0.5rem;
}

.card-value {
  font-size: 1.75rem;
  font-weight: 700;
}
</style>

