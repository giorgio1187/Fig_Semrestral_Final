class ApiClient {
  constructor(baseUrl = null) {
    if (!baseUrl && typeof window !== 'undefined') {
      const hostname = window.location.hostname; // Detecta "192.168.x.x" o "localhost"
      this.baseUrl = `http://${hostname}:8000`;   // Te conecta al backend en el puerto 8000
    } else {
      this.baseUrl = baseUrl || 'http://localhost:8000';
    }
    
    this.authToken = null;
    this.activeRequests = {};
    this.requestCache = {};
  }

  setAuthToken(token) {
    this.authToken = token;
  }

  clearAuthToken() {
    this.authToken = null;
  }

  async post(endpoint, data) {
    return this._request(endpoint, {
      method: 'POST',
      body: JSON.stringify(data)
    });
  }

async _request(endpoint, options = {}) {
    this.activeRequests = this.activeRequests || {};
    this.requestCache = this.requestCache || {};

    const method = options.method || 'GET';
    const requestKey = `${method}:${endpoint}`;
    const now = Date.now();

    // 🚀 CONTROLADO: Si ya hay una petición idéntica en curso, retornamos un estado controlado en vez de lanzar un Error crudo
    if (this.activeRequests[requestKey]) {
      return { success: false, error: 'REQUEST_ABORTED_DUPLICATE' };
    }

    if (method === 'GET' && this.requestCache[requestKey] && (now - this.requestCache[requestKey].time < 3000)) {
      return this.requestCache[requestKey].data;
    }

    this.activeRequests[requestKey] = true;

    const url = `${this.baseUrl}${endpoint}`;
    const headers = {
      'Content-Type': 'application/json',
      ...options.headers
    };

    const token = this.authToken || (typeof localStorage !== 'undefined' && localStorage.getItem('auth_token'));
    if (token) headers['Authorization'] = `Bearer ${token}`;

    try {
      const controller = new AbortController();
      const timeout = setTimeout(() => controller.abort(), 15000); // 15s timeout
      
      const response = await fetch(url, {
        ...options,
        headers,
        credentials: 'include', 
        signal: controller.signal
      });
      
      clearTimeout(timeout);
      if (!response.ok) {
        const errorJson = await response.json().catch(() => ({}));
        console.error("🚨 DETALLE INTERNO COMPLETO DEL SERVER (500):", errorJson);
        throw new Error(errorJson.error || errorJson.message || 'Error en el servidor');
      }
      const data = await response.json();
      if (method === 'GET') {
        this.requestCache[requestKey] = { data, time: Date.now() };
      }
      return data;
    } catch (error) {
      if (error.name === 'AbortError') {
        return { success: false, error: 'Request timeout' };
      }
      return { success: false, error: error.message || 'Network error' };
    } finally {
      delete this.activeRequests[requestKey];
    }
  }

  async login(username, password) {
    return this._request('/api/auth/login', {
      method: 'POST',
      body: JSON.stringify({ username, password })
    });
  }

  async register(userData) {
    return this._request('/api/auth/register', {
      method: 'POST',
      body: JSON.stringify(userData)
    });
  }

  async getSession(userId) {
    return this._request(`/api/auth/session/${userId}`);
  }

  async getUsers() {
    return this._request('/api/admin/users');
  }

  async addUser(userData) {
    return this._request('/api/admin/users', {
      method: 'POST',
      body: JSON.stringify(userData)
    });
  }

  async editUser(userId, userData) {
    return this._request(`/api/admin/users/${userId}`, {
      method: 'PUT',
      body: JSON.stringify(userData)
    });
  }

  async deleteUser(userId) {
    return this._request(`/api/admin/users/${userId}`, {
      method: 'DELETE'
    });
  }

  async toggleUserStatus(userId) {
    return this._request(`/api/admin/users/${userId}/toggle-status`, {
      method: 'PATCH'
    });
  }

  async getStats() {
    return this._request('/api/admin/stats');
  }

  async getInventory() {
    return this._request('/api/inventory');
  }

  async getIngredient(id) {
    return this._request(`/api/inventory/${id}`);
  }

  async addIngredient(data) {
    return this._request('/api/inventory', {
      method: 'POST',
      body: JSON.stringify(data)
    });
  }

  async updateIngredient(id, data) {
    return this._request(`/api/inventory/${id}`, {
      method: 'PUT',
      body: JSON.stringify(data)
    });
  }

  async updateStock(id, stock) {
    return this._request(`/api/inventory/${id}/stock`, {
      method: 'PATCH',
      body: JSON.stringify({ stock })
    });
  }

  async restockIngredient(id, quantity) {
    return this._request(`/api/inventory/${id}/restock`, {
      method: 'PATCH',
      body: JSON.stringify({ quantity })
    });
  }

  async deleteIngredient(id) {
    return this._request(`/api/inventory/${id}`, {
      method: 'DELETE'
    });
  }

  async getLowStockAlerts() {
    return this._request('/api/inventory/alerts/low-stock');
  }

  async checkProductAvailability(productId) {
    return this._request(`/api/inventory/check/${productId}`);
  }

  async getProducts(activeOnly = true) {
    return this._request(`/api/products?active=${activeOnly}`);
  }

  async getProductsByCategory(category) {
    return this._request(`/api/products?category=${category}`);
  }

  async getCategories() {
    return this._request('/api/products/categories');
  }

  async getRecipeByProduct(productId) {
    return this._request(`/api/recipes/product/${productId}`);
  }

  async getRecipes() {
    return this._request('/api/recipes');
  }

  async createRecipe(payload) {
    // 🚀 Corregido: Ahora envía el JSON con el product_id y el array de ingredientes completo
    return this._request('/api/recipes', {
      method: 'POST',
      body: JSON.stringify(payload)
    });
  }

  // 🚀 Nuevo: PATCH /api/recipes/{productId}/ingredients (Añade/Actualiza un ingrediente en la receta)
  async addIngredientToRecipe(productId, payload) {
    return this._request(`/api/recipes/${productId}/ingredients`, {
      method: 'PATCH',
      body: JSON.stringify(payload)
    });
  }

  // 🚀 Nuevo: DELETE /api/recipes/{productId}/ingredients/{ingredientId} (Elimina un ingrediente de la receta)
  async removeIngredientFromRecipe(productId, ingredientId) {
    return this._request(`/api/recipes/${productId}/ingredients/${ingredientId}`, {
      method: 'DELETE'
    });
  }

  // 🔄 Adaptado por compatibilidad: redirige la lógica vieja al nuevo endpoint PATCH mapeando el ID correcto
  async updateRecipeIngredient(productId, ingredientId, quantity) {
    return this.addIngredientToRecipe(productId, {
      ingredient_id: ingredientId,
      quantity: quantity,
      unit: 'unidades'
    });
  }

  async getTables() {
    return this._request('/api/tables');
  }

  async getAvailableTables() {
    return this._request('/api/tables/available');
  }

  async updateTable(id, data) {
    return this._request(`/api/tables/${id}`, {
      method: 'PUT',
      body: JSON.stringify(data)
    });
  }

  async editTable(id, data) {
    return this._request(`/api/tables/${id}/edit`, {
      method: 'PATCH',
      body: JSON.stringify(data)
    });
  }

  async updateTableStatus(id, status) {
    return this._request(`/api/tables/${id}/status`, {
      method: 'PATCH',
      body: JSON.stringify({ status })
    });
  }

  async mergeTables(payload) {
    return this.post('/api/tables/merge', payload);
  }

  async createTable() {
    return this.post('/api/tables');
  }

  async unmergeTable(tableId, sessionId) {
    return this._request('/api/tables/unmerge', {
      method: 'POST',
      body: JSON.stringify({ tableId, sessionId })
    });
  }

  async getKDSOrders() {
    return this._request('/api/orders/kds');
  }

  async getPendingPaymentOrders() {
    return this._request('/api/orders/pending-payment');
  }

  async createOrder(orderData) {
    return this._request('/api/orders', {
      method: 'POST',
      body: JSON.stringify(orderData)
    });
  }

  async sendToKitchen(orderId) {
    return this._request(`/api/orders/${orderId}/send-kitchen`, {
      method: 'PATCH'
    });
  }

  async markAsReady(orderId) {
    return this._request(`/api/orders/${orderId}/ready`, {
      method: 'PUT'
    });
  }

  async deliverOrder(orderId) {
    return this._request(`/api/orders/${orderId}/deliver`, {
      method: 'PATCH'
    });
  }

  async processPayment(orderId) {
    return this._request(`/api/orders/${orderId}/pay`, {
      method: 'PATCH'
    });
  }

  async cancelOrder(orderId) {
    return this._request(`/api/orders/${orderId}/cancel`, {
      method: 'PATCH'
    });
  }

  async getDailyRevenue(date = null) {
    const url = date ? `/api/orders/revenue/daily?date=${date}` : '/api/orders/revenue/daily';
    return this._request(url);
  }
}

window.ApiClient = ApiClient;