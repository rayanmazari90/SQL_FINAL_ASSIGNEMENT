<template>
  <div class="create-ticket">
    <h3>Create New Ticket (POS)</h3>

    <div v-if="loading" class="loading">Loading form data...</div>
    <div v-else-if="error" class="error-message">{{ error }}</div>
    
    <form v-else @submit.prevent="submitTicket" class="ticket-form">
      <!-- Store Selection -->
      <div class="form-group">
        <label>Store:</label>
        <select v-model="form.storeId" required>
          <option value="">-- Select Store --</option>
          <option v-for="store in stores" :key="store.STORE_ID" :value="store.STORE_ID">
            {{ store.STORE_NAME }}
          </option>
        </select>
      </div>

      <!-- Customer Selection -->
      <div class="form-group">
        <label>Customer (optional):</label>
        <select v-model="form.customerId">
          <option value="">-- Walk-in Customer --</option>
          <option v-for="customer in customers" :key="customer.CUSTOMER_ID" :value="customer.CUSTOMER_ID">
            {{ customer.FIRST_NAME }} {{ customer.LAST_NAME }} ({{ customer.EMAIL }})
          </option>
        </select>
      </div>

      <!-- Order Type Selection (3NF) -->
      <div class="form-group">
        <label>Order Type:</label>
        <select v-model="form.orderTypeId" required>
          <option v-for="type in orderTypes" :key="type.ORDER_TYPE_ID" :value="type.ORDER_TYPE_ID">
            {{ type.ORDER_TYPE_NAME }}
          </option>
        </select>
      </div>

      <!-- Menu Items -->
      <div class="form-section">
        <h4>Order Items</h4>
        <div v-for="(item, index) in form.items" :key="index" class="order-item">
          <div class="item-row">
            <select v-model="item.menuItemId" @change="updateItemPrice(index)" required class="item-select">
              <option value="">-- Select Item --</option>
              <option v-for="menuItem in menuItems" :key="menuItem.MENU_ITEM_ID" :value="menuItem.MENU_ITEM_ID">
                {{ menuItem.MENU_ITEM_NAME }} - ${{ menuItem.SALE_PRICE }}
              </option>
            </select>
            <input 
              type="number" 
              v-model.number="item.quantity" 
              min="1" 
              required 
              class="quantity-input"
              placeholder="Qty"
            >
            <span class="item-total">${{ calculateItemTotal(item) }}</span>
            <button type="button" @click="removeItem(index)" class="btn-remove">×</button>
          </div>
        </div>
        <button type="button" @click="addItem" class="btn-add">+ Add Item</button>
      </div>

      <!-- Payment Method -->
      <div class="form-section">
        <h4>Payment</h4>
        <div class="form-group">
          <label>Payment Method:</label>
          <select v-model="form.paymentTypeId" @change="onPaymentTypeChange" required>
            <option value="">-- Select Payment Method --</option>
            <option v-for="type in paymentTypes" :key="type.PAYMENT_TYPE_ID" :value="type.PAYMENT_TYPE_ID">
              {{ type.PAYMENT_TYPE_NAME }}
            </option>
          </select>
        </div>

        <div class="form-group" v-if="showCardType">
          <label>Card Type:</label>
          <select v-model="form.cardTypeId" required>
            <option value="">-- Select Card Type --</option>
            <option v-for="card in cardTypes" :key="card.CARD_TYPE_ID" :value="card.CARD_TYPE_ID">
              {{ card.CARD_TYPE_NAME }}
            </option>
          </select>
        </div>
      </div>

      <!-- Order Summary -->
      <div class="order-summary">
        <div class="summary-row">
          <span>Subtotal:</span>
          <span>${{ subtotal.toFixed(2) }}</span>
        </div>
        <div class="summary-row">
          <span>Tax (8%):</span>
          <span>${{ tax.toFixed(2) }}</span>
        </div>
        <div class="summary-row total">
          <span>Total:</span>
          <span>${{ total.toFixed(2) }}</span>
        </div>
      </div>

      <!-- Submit -->
      <button type="submit" :disabled="submitting" class="btn-submit primary">
        {{ submitting ? 'Creating Ticket...' : 'Create Ticket' }}
      </button>

      <!-- Success Message -->
      <div v-if="success" class="success-message fade-in">
        ✓ Ticket created successfully! Ticket #{{ success.ticketNumber }}
      </div>
    </form>
  </div>
</template>

<script>
import { ref, computed, onMounted } from 'vue'
import api from '../../api.js'

export default {
  name: 'CreateTicket',
  emits: ['ticket-created'],
  setup(props, { emit }) {
    const loading = ref(true)
    const submitting = ref(false)
    const error = ref(null)
    const success = ref(null)

    const stores = ref([])
    const customers = ref([])
    const menuItems = ref([])
    const paymentTypes = ref([])
    const cardTypes = ref([])
    const orderTypes = ref([])  // 3NF

    const form = ref({
      storeId: '',
      customerId: '',
      currencyId: 1,
      paymentTypeId: '',
      cardTypeId: '',
      orderTypeId: 1,  // 3NF: Default to DINE_IN
      items: [
        { menuItemId: '', priceId: '', quantity: 1, unitPrice: 0 }
      ]
    })

    const showCardType = computed(() => {
      const selectedType = paymentTypes.value.find(t => t.PAYMENT_TYPE_ID == form.value.paymentTypeId)
      return selectedType && selectedType.PAYMENT_TYPE_NAME === 'Credit Card'
    })

    const subtotal = computed(() => {
      return form.value.items.reduce((sum, item) => {
        return sum + (item.unitPrice * item.quantity)
      }, 0)
    })

    const tax = computed(() => subtotal.value * 0.08)
    const total = computed(() => subtotal.value + tax.value)

    const loadFormData = async () => {
      try {
        loading.value = true
        error.value = null

        const [lookupData, menuData] = await Promise.all([
          api.getLookupData(),
          api.getMenuItems()
        ])

        stores.value = lookupData.data.data.stores
        customers.value = lookupData.data.data.customers
        paymentTypes.value = lookupData.data.data.paymentTypes
        cardTypes.value = lookupData.data.data.cardTypes
        orderTypes.value = lookupData.data.data.orderTypes || []  // 3NF
        menuItems.value = menuData.data.data

      } catch (err) {
        error.value = 'Failed to load form data. Please check if the backend is running.'
        console.error(err)
      } finally {
        loading.value = false
      }
    }

    const updateItemPrice = (index) => {
      const item = form.value.items[index]
      const menuItem = menuItems.value.find(m => m.MENU_ITEM_ID == item.menuItemId)
      if (menuItem) {
        item.priceId = menuItem.PRICE_ID
        item.unitPrice = menuItem.SALE_PRICE
      }
    }

    const calculateItemTotal = (item) => {
      return (item.unitPrice * item.quantity).toFixed(2)
    }

    const addItem = () => {
      form.value.items.push({
        menuItemId: '',
        priceId: '',
        quantity: 1,
        unitPrice: 0
      })
    }

    const removeItem = (index) => {
      if (form.value.items.length > 1) {
        form.value.items.splice(index, 1)
      }
    }

    const onPaymentTypeChange = () => {
      if (!showCardType.value) {
        form.value.cardTypeId = ''
      }
    }

    const submitTicket = async () => {
      try {
        submitting.value = true
        error.value = null
        success.value = null

        const payload = {
          storeId: parseInt(form.value.storeId),
          customerId: form.value.customerId ? parseInt(form.value.customerId) : null,
          currencyId: 1,
          paymentTypeId: parseInt(form.value.paymentTypeId),
          cardTypeId: form.value.cardTypeId ? parseInt(form.value.cardTypeId) : null,
          orderTypeId: parseInt(form.value.orderTypeId),  // 3NF
          items: form.value.items.map(item => ({
            menuItemId: parseInt(item.menuItemId),
            priceId: parseInt(item.priceId),
            quantity: parseInt(item.quantity),
            unitPrice: parseFloat(item.unitPrice)
          }))
        }

        const response = await api.createTicket(payload)
        
        if (response.data.success) {
          success.value = response.data.data
          emit('ticket-created', response.data)
          
          // Reset form
          setTimeout(() => {
            form.value.items = [{ menuItemId: '', priceId: '', quantity: 1, unitPrice: 0 }]
            form.value.customerId = ''
            success.value = null
          }, 3000)
        }

      } catch (err) {
        error.value = err.response?.data?.error || 'Failed to create ticket'
        console.error(err)
      } finally {
        submitting.value = false
      }
    }

    onMounted(() => {
      loadFormData()
    })

    return {
      loading,
      submitting,
      error,
      success,
      stores,
      customers,
      menuItems,
      paymentTypes,
      cardTypes,
      orderTypes,  // 3NF
      form,
      showCardType,
      subtotal,
      tax,
      total,
      updateItemPrice,
      calculateItemTotal,
      addItem,
      removeItem,
      onPaymentTypeChange,
      submitTicket
    }
  }
}
</script>

<style scoped>
.create-ticket {
  max-width: 800px;
}

h3 {
  margin-bottom: 1.5rem;
  color: #1e293b;
}

h4 {
  font-size: 1rem;
  margin-bottom: 1rem;
  color: #475569;
}

.loading {
  text-align: center;
  padding: 2rem;
  color: #64748b;
}

.error-message {
  padding: 1rem;
  background: #fee2e2;
  border: 1px solid #fecaca;
  border-radius: 0.375rem;
  color: #991b1b;
  margin-bottom: 1rem;
}

.success-message {
  padding: 1rem;
  background: #d1fae5;
  border: 1px solid #a7f3d0;
  border-radius: 0.375rem;
  color: #065f46;
  margin-top: 1rem;
}

.ticket-form {
  display: flex;
  flex-direction: column;
  gap: 1.5rem;
}

.form-group {
  display: flex;
  flex-direction: column;
  gap: 0.5rem;
}

.form-section {
  padding: 1rem;
  background: #f8fafc;
  border-radius: 0.5rem;
  border: 1px solid #e2e8f0;
}

.order-item {
  margin-bottom: 0.75rem;
}

.item-row {
  display: flex;
  gap: 0.5rem;
  align-items: center;
}

.item-select {
  flex: 1;
}

.quantity-input {
  width: 80px;
}

.item-total {
  min-width: 80px;
  text-align: right;
  font-weight: 600;
  color: #2563eb;
}

.btn-remove {
  width: 32px;
  height: 32px;
  padding: 0;
  background: #ef4444;
  color: white;
  border-radius: 0.375rem;
  font-size: 1.25rem;
  line-height: 1;
}

.btn-add {
  width: 100%;
  margin-top: 0.5rem;
  background: #10b981;
  color: white;
}

.order-summary {
  padding: 1rem;
  background: #f1f5f9;
  border-radius: 0.5rem;
}

.summary-row {
  display: flex;
  justify-content: space-between;
  padding: 0.5rem 0;
  font-size: 0.875rem;
}

.summary-row.total {
  border-top: 2px solid #cbd5e1;
  margin-top: 0.5rem;
  padding-top: 0.75rem;
  font-size: 1.125rem;
  font-weight: 700;
  color: #1e293b;
}

.btn-submit {
  padding: 0.75rem 1.5rem;
  font-size: 1rem;
  font-weight: 600;
}
</style>

