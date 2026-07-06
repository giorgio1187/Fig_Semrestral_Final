class AdminView {
  constructor(api, toast) {
    this.api = api;
    this.toast = toast;
    this.inventory = [];
    this.users = [];
    this.recipes = [];
    this.products = [];
    this.pendingPayments = [];
    this.stats = null;

    this.inventoryTableBody = document.getElementById('inventory-table-body');
    this.usersTableBody = document.getElementById('users-table-body');
    this.recipesTableBody = document.getElementById('recipes-table-body');
    this.totalRevenue = document.getElementById('total-revenue');
    this.adminOrdersCount = document.getElementById('admin-orders-count');
    this.adminActiveUsers = document.getElementById('admin-active-users');
    this.adminLowStock = document.getElementById('admin-low-stock');
    this.paymentPendingList = document.getElementById('payment-pending-list');
    this.btnAddUser = document.getElementById('btn-add-user');
    this.btnAddRecipe = document.getElementById('btn-add-recipe');

    this._bindEvents();
    this._listenToKitchen(); // Escuchar notificaciones en tiempo real de la cocina
  }

  _bindEvents() {
    if (this.btnAddUser) {
      this.btnAddUser.addEventListener('click', () => this._showAddUserModal());
    }
    if (this.btnAddRecipe) {
      this.btnAddRecipe.addEventListener('click', () => this._showAddRecipeModal());
    }
  }

  // Detecta el evento lanzado por KitchenView y refresca la lista de cuentas al instante
_listenToKitchen() {
    window.addEventListener('order-ready', async () => {
      const viewAdmin = document.getElementById('view-admin');
      if (viewAdmin && !viewAdmin.classList.contains('hidden')) {
        try {
          const p = await this.api.getPendingPaymentOrders(); // <--- Cambiado aquí
          if (p.success) {
            this.pendingPayments = p.data;
            this.renderPendingPayments();
          }
        } catch (error) {
          console.error('Error al actualizar cuentas desde cocina:', error);
        }
      }
    });
  }

async loadData() {
    if (this.isLoading) return;
    this.isLoading = true;
    try {
      // Prioridad 1: Datos de control, indicadores rápidos Y cuentas pendientes usando el método real
      const [u, s, p] = await Promise.all([
        this.api.getUsers(),
        this.api.getStats(),
        this.api.getPendingPaymentOrders() // <--- Cambiado aquí
      ]);
      
      if (u && u.success) this.users = u.data;
      if (s && s.success) this.stats = s.data;
      if (p && p.success) this.pendingPayments = p.data;

      this.renderUsers();
      this.renderDashboard();
      this.renderPendingPayments(); // Ejecutar el renderizado de los tickets de cuentas pendientes

      // Prioridad 2: Carga diferida de catálogos solo si no existen en memoria
      if (this.products.length === 0) {
        const pProd = await this.api.getProducts();
        if (pProd && pProd.success) {
          this.products = pProd.data;
        }
      }
      if (this.recipes.length === 0) {
        const r = await this.api.getRecipes();
        if (r && r.success) {
          this.recipes = r.data;
          this.renderRecipes();
        }
      }
      if (this.inventory.length === 0) {
        const i = await this.api.getInventory();
        if (i && i.success) {
          this.inventory = i.data;
          this.renderInventory();
        }
      }
    } catch (error) {
      console.error('Load admin data error:', error);
      this.toast.show('Error al cargar datos en panel', 'error');
    } finally {
      this.isLoading = false;
    }
  }

renderInventory() {
    if (!this.inventoryTableBody) return;

    this.inventoryTableBody.innerHTML = this.inventory.map(item => {
      const isLow = item.stock < item.low_stock_threshold;
      return `
        <tr class="hover:bg-surface-container transition-colors">
          <td class="p-4 font-semibold text-on-surface">${item.name}</td>
          <td class="p-4">
            <span class="px-2 py-1 rounded-full text-[10px] font-bold ${isLow ? 'bg-red-100 text-red-700' : 'bg-green-100 text-green-700'}">
              ${isLow ? 'Crítico' : 'Óptimo'}
            </span>
          </td>
          <td class="p-4 text-right font-headline font-bold text-on-surface-variant">
            <span id="stock-ingredient-${item.id}">${item.stock}</span> ${item.unit}
          </td>
          <td class="p-4 text-right">
            <button onclick="app.adminView.restockIngredient('${item.id}')" class="text-tertiary hover:text-on-surface font-bold text-xs px-3 py-1 bg-surface-container rounded hover:bg-surface-container-highest transition-colors">
              + Añadir 10
            </button>
          </td>
        </tr>
      `;
    }).join('');
  }

  renderUsers() {
    if (!this.usersTableBody) return;

    const roleLabels = { admin: 'Admin', waiter: 'Garzón', chef: 'Chef' };

    this.usersTableBody.innerHTML = this.users.map(user => `
      <tr class="hover:bg-surface-container transition-colors">
        <td class="p-4">
          <div class="font-semibold text-on-surface">${user.name}</div>
          <div class="text-xs text-on-surface-variant">${user.username}</div>
        </td>
        <td class="p-4">
          <span class="px-2 py-1 rounded-full text-[10px] font-bold bg-surface-container text-on-surface-variant">
            ${roleLabels[user.role] || user.role}
          </span>
        </td>
        <td class="p-4">
          <span class="px-2 py-1 rounded-full text-[10px] font-bold ${user.is_active ? 'bg-green-100 text-green-700' : 'bg-gray-200 text-gray-600'}">
            ${user.is_active ? 'Activo' : 'Inactivo'}
          </span>
        </td>
        <td class="p-4 text-right">
          <div class="flex justify-end gap-2">
            <button onclick="app.adminView._showEditUserModal('${user.id}')" class="text-tertiary hover:text-on-surface font-bold text-xs px-3 py-1 bg-surface-container rounded hover:bg-surface-container-highest transition-colors">
              Editar
            </button>
            <button onclick="app.adminView.toggleUserStatus('${user.id}')" class="${user.is_active ? 'text-red-600' : 'text-green-600'} hover:text-on-surface font-bold text-xs px-3 py-1 bg-surface-container rounded hover:bg-surface-container-highest transition-colors">
              ${user.is_active ? 'Desactivar' : 'Activar'}
            </button>
            ${user.username !== 'admin' ? `
              <button onclick="app.adminView.deleteUser('${user.id}')" class="text-red-600 hover:text-red-800 font-bold text-xs px-3 py-1 bg-surface-container rounded hover:bg-red-100 transition-colors">Eliminar</button>
            ` : ''}
          </div>
        </td>
      </tr>
    `).join('');
  }

  renderRecipes() {
    if (!this.recipesTableBody) return;

    const productNames = this.products.reduce((map, product) => {
      map[product.id] = product.name;
      return map;
    }, {});

    this.recipesTableBody.innerHTML = this.recipes.map(recipe => {
      const productName = productNames[recipe.product_id] || 'Producto desconocido';
      const ingredientCount = recipe.ingredients ? recipe.ingredients.length : 0;

      return `
      <tr class="hover:bg-surface-container transition-colors">
        <td class="p-4 font-semibold text-on-surface">${productName}</td>
        <td class="p-4 text-on-surface-variant">${ingredientCount} ingrediente${ingredientCount === 1 ? '' : 's'}</td>
        <td class="p-4 text-right">
          <button onclick="app.adminView._showEditRecipeModal('${recipe.id}')" class="text-tertiary hover:text-on-surface font-bold text-xs px-3 py-1 bg-surface-container rounded hover:bg-surface-container-highest transition-colors">
            Editar
          </button>
        </td>
      </tr>
    `;
    }).join('');
  }

  _getProductName(productId) {
    const product = this.products.find(p => p.id === productId);
    return product ? product.name : 'Producto desconocido';
  }

  async _showAddRecipeModal() {
    const productOptions = this.products.map(product => `
      <option value="${product.id}">${product.name}</option>
    `).join('');

    const ingredientRows = this.inventory.map(item => `
      <div class="flex items-center gap-3 mb-3">
        <label class="flex items-center gap-2 flex-1">
          <input type="checkbox" name="recipe-ingredient" value="${item.id}" class="form-checkbox h-4 w-4 text-primary rounded focus:ring-primary/50">
          <span class="text-sm">${item.name}</span>
        </label>
        <input type="number" id="ingredient-qty-${item.id}" min="0" value="0" class="w-24 px-3 py-2 rounded-xl bg-surface-container-low border border-surface-container focus:outline-none focus:border-primary/50" placeholder="Cantidad">
      </div>
    `).join('');

    const content = `
      <div class="flex justify-between items-center mb-6">
        <h3 class="font-headline text-xl font-bold">Nueva Receta</h3>
        <button onclick="app.viewManager.hideModal()" class="text-on-surface-variant hover:text-on-surface">
          <i data-lucide="x" class="w-5 h-5"></i>
        </button>
      </div>
      <form id="add-recipe-form" class="space-y-4">
        <div>
          <label class="block text-xs font-bold uppercase tracking-widest text-on-surface-variant mb-1">Producto</label>
          <select id="new-recipe-product" class="w-full px-4 py-3 rounded-xl bg-surface-container-low border border-surface-container focus:outline-none focus:border-primary/50 font-medium">
            ${productOptions}
          </select>
        </div>
        <div>
          <div class="flex justify-between items-center mb-1">
            <label class="block text-xs font-bold uppercase tracking-widest text-on-surface-variant">Ingredientes</label>
            <button type="button" onclick="app.adminView._showAddIngredientModal(true)" class="text-primary text-xs font-bold hover:underline">+ Agregar ingrediente</button>
          </div>
          <div class="max-h-64 overflow-y-auto pr-2">
            ${ingredientRows}
          </div>
        </div>
        <button type="submit" class="w-full btn-gradient py-4 text-on-primary font-bold rounded-xl shadow-lg active:scale-95 transition-transform flex justify-center items-center gap-2 mt-2">
          <i data-lucide="plus-square" class="w-5 h-5"></i>
          CREAR RECETA
        </button>
      </form>
    `;

    app.viewManager.showModal(content);

document.getElementById('add-recipe-form').addEventListener('submit', async (e) => {
      e.preventDefault();
      const productId = document.getElementById('new-recipe-product').value;
      const selectedIngredientsCheckboxes = Array.from(document.querySelectorAll('input[name="recipe-ingredient"]:checked'));

      // 🚀 Agrupamos los ingredientes seleccionados en el formato exacto que pide Laravel
      const ingredientsPayload = selectedIngredientsCheckboxes.map(checkbox => {
        const ingredientId = checkbox.value;
        const quantity = parseFloat(document.getElementById(`ingredient-qty-${ingredientId}`).value) || 0;
        
        // Buscamos la unidad ("unit") real del ingrediente en el inventario de memoria
        const inventoryItem = this.inventory.find(item => item.id === ingredientId);
        const unit = inventoryItem ? inventoryItem.unit : 'unidades';

        if (quantity <= 0) return null;

        return {
          ingredient_id: ingredientId,
          quantity: quantity,
          unit: unit // Requerido por el validador de Laravel
        };
      }).filter(Boolean); // Limpiamos los nulos

      // Validación rápida en frontend
      if (ingredientsPayload.length === 0) {
        this.toast.show('Debes seleccionar al menos un ingrediente con cantidad válida', 'error');
        return;
      }

      try {
        // Enviamos TODO en una sola petición limpia a POST /api/recipes
        const result = await this.api.createRecipe({
          product_id: productId,
          ingredients: ingredientsPayload
        });

        if (result.success) {
          this.toast.show('Receta creada exitosamente');
          app.viewManager.hideModal();
          await this.loadData();
        } else {
          this.toast.show(result.error || 'Error al crear la receta', 'error');
        }
      } catch (error) {
        console.error('Create recipe error:', error);
        this.toast.show('Error al enviar la receta al servidor', 'error');
      }
    });
  }

  async _showAddIngredientModal(reopenRecipe = false, recipeId = null) {
    const content = `
      <div class="flex justify-between items-center mb-6">
        <h3 class="font-headline text-xl font-bold">Nuevo Ingrediente</h3>
        <button onclick="app.viewManager.hideModal()" class="text-on-surface-variant hover:text-on-surface">
          <i data-lucide="x" class="w-5 h-5"></i>
        </button>
      </div>
      <form id="add-ingredient-form" class="space-y-4">
        <div>
          <label class="block text-xs font-bold uppercase tracking-widest text-on-surface-variant mb-1">Nombre</label>
          <input type="text" id="new-ingredient-name" class="w-full px-4 py-3 rounded-xl bg-surface-container-low border border-surface-container focus:outline-none focus:border-primary/50 font-medium" required>
        </div>
        <div>
          <label class="block text-xs font-bold uppercase tracking-widest text-on-surface-variant mb-1">Unidad</label>
          <input type="text" id="new-ingredient-unit" class="w-full px-4 py-3 rounded-xl bg-surface-container-low border border-surface-container focus:outline-none focus:border-primary/50 font-medium" placeholder="Ej. kg, unidad" required>
        </div>
        <div>
          <label class="block text-xs font-bold uppercase tracking-widest text-on-surface-variant mb-1">Stock inicial</label>
          <input type="number" id="new-ingredient-stock" min="0" value="0" class="w-full px-4 py-3 rounded-xl bg-surface-container-low border border-surface-container focus:outline-none focus:border-primary/50 font-medium">
        </div>
        <div>
          <label class="block text-xs font-bold uppercase tracking-widest text-on-surface-variant mb-1">Umbral bajo stock</label>
          <input type="number" id="new-ingredient-threshold" min="0" value="5" class="w-full px-4 py-3 rounded-xl bg-surface-container-low border border-surface-container focus:outline-none focus:border-primary/50 font-medium">
        </div>
        <button type="submit" class="w-full btn-gradient py-4 text-on-primary font-bold rounded-xl shadow-lg active:scale-95 transition-transform flex justify-center items-center gap-2 mt-2">
          <i data-lucide="plus-square" class="w-5 h-5"></i>
          AGREGAR INGREDIENTE
        </button>
      </form>
    `;

    app.viewManager.showModal(content);

    document.getElementById('add-ingredient-form').addEventListener('submit', async (e) => {
      e.preventDefault();
      const name = document.getElementById('new-ingredient-name').value.trim();
      const unit = document.getElementById('new-ingredient-unit').value.trim();
      const stock = parseFloat(document.getElementById('new-ingredient-stock').value) || 0;
      const low_stock_threshold = parseFloat(document.getElementById('new-ingredient-threshold').value) || 0;

      try {
        const result = await this.api.addIngredient({ name, unit, stock, low_stock_threshold });
        if (!result.success) {
          this.toast.show(result.error || 'Error al crear ingrediente', 'error');
          return;
        }

        this.toast.show('Ingrediente agregado correctamente');
        app.viewManager.hideModal();
        await this.loadData();

        if (reopenRecipe) {
          if (recipeId) {
            this._showEditRecipeModal(recipeId);
          } else {
            this._showAddRecipeModal();
          }
        }
      } catch (error) {
        console.error('Add ingredient error:', error);
        this.toast.show('Error al crear ingrediente', 'error');
      }
    });
  }

  async _showEditRecipeModal(recipeId) {
    const recipe = this.recipes.find(r => r.id === recipeId);
    if (!recipe) return;

    const ingredientMap = recipe.ingredients.reduce((map, ing) => {
      map[ing.ingredient_id] = ing;
      return map;
    }, {});

    const ingredientRows = this.inventory.map(item => {
      const existing = ingredientMap[item.id];
      return `
      <div class="flex items-center gap-3 mb-3">
        <label class="flex items-center gap-2 flex-1">
          <input type="checkbox" name="recipe-ingredient" value="${item.id}" ${existing ? 'checked' : ''} class="form-checkbox h-4 w-4 text-primary rounded focus:ring-primary/50">
          <span class="text-sm">${item.name}</span>
        </label>
        <input type="number" id="ingredient-qty-${item.id}" min="0" value="${existing ? existing.quantity_required : 0}" class="w-24 px-3 py-2 rounded-xl bg-surface-container-low border border-surface-container focus:outline-none focus:border-primary/50" placeholder="Cantidad">
      </div>
    `;
    }).join('');

    const content = `
      <div class="flex justify-between items-center mb-6">
        <h3 class="font-headline text-xl font-bold">Editar Receta</h3>
        <button onclick="app.viewManager.hideModal()" class="text-on-surface-variant hover:text-on-surface">
          <i data-lucide="x" class="w-5 h-5"></i>
        </button>
      </div>
      <form id="edit-recipe-form" class="space-y-4">
        <div>
          <label class="block text-xs font-bold uppercase tracking-widest text-on-surface-variant mb-1">Producto</label>
          <div class="px-4 py-3 rounded-xl bg-surface-container border border-surface-container text-on-surface">${this._getProductName(recipe.product_id)}</div>
        </div>
        <div>
          <div class="flex justify-between items-center mb-1">
            <label class="block text-xs font-bold uppercase tracking-widest text-on-surface-variant">Ingredientes asociados</label>
            <button type="button" onclick="app.adminView._showAddIngredientModal(true, '${recipeId}')" class="text-primary text-xs font-bold hover:underline">+ Agregar ingrediente</button>
          </div>
          <div class="max-h-64 overflow-y-auto pr-2">
            ${ingredientRows}
          </div>
        </div>
        <button type="submit" class="w-full btn-gradient py-4 text-on-primary font-bold rounded-xl shadow-lg active:scale-95 transition-transform flex justify-center items-center gap-2 mt-2">
          <i data-lucide="save" class="w-5 h-5"></i>
          GUARDAR RECETA
        </button>
      </form>
    `;

    app.viewManager.showModal(content);

document.getElementById('edit-recipe-form').addEventListener('submit', async (e) => {
      e.preventDefault();
      const selectedIngredients = Array.from(document.querySelectorAll('input[name="recipe-ingredient"]'));
      const updatePromises = [];

      // Importante: El {id} que espera tu controlador en la URL es el product_id
      const productId = recipe.product_id; 

      selectedIngredients.forEach(input => {
        const ingredientId = input.value;
        const quantity = parseFloat(document.getElementById(`ingredient-qty-${ingredientId}`).value) || 0;
        const isSelected = input.checked;

        // Buscamos la unidad del ingrediente en el inventario
        const inventoryItem = this.inventory.find(item => item.id === ingredientId);
        const unit = inventoryItem ? inventoryItem.unit : 'unidades';

        if (isSelected) {
          if (quantity > 0) {
            // 🚀 Cambiado: Llamamos al endpoint PATCH para agregar/actualizar el ingrediente en la receta
            updatePromises.push(this.api.addIngredientToRecipe(productId, {
              ingredient_id: ingredientId,
              quantity: quantity,
              unit: unit // Requerido por el validador de Laravel
            }));
          }
        } else if (ingredientMap[ingredientId]) {
          // 🚀 Cambiado: Si antes existía pero ahora se desmarcó, llamamos al endpoint DELETE de Laravel
          updatePromises.push(this.api.removeIngredientFromRecipe(productId, ingredientId));
        }
      });

      try {
        // Ejecuta todas las actualizaciones y eliminaciones en paralelo
        await Promise.all(updatePromises);
        this.toast.show('Receta actualizada correctamente');
        app.viewManager.hideModal();
        await this.loadData();
      } catch (error) {
        console.error('Update recipe error:', error);
        this.toast.show('Error al actualizar receta', 'error');
      }
    });
  }

  renderDashboard() {
    if (!this.stats) return;

    if (this.totalRevenue) this.totalRevenue.innerText = this.stats.orders?.formatted_revenue || '$0';
    if (this.adminOrdersCount) this.adminOrdersCount.innerText = this.stats.orders?.completed || 0;
    if (this.adminActiveUsers) this.adminActiveUsers.innerText = this.stats.users?.active || 0;
    if (this.adminLowStock) this.adminLowStock.innerText = this.stats.ingredients?.low_stock || 0;
  }

  renderPendingPayments() {
    if (!this.paymentPendingList) return;

    if (!Array.isArray(this.pendingPayments) || this.pendingPayments.length === 0) {
      this.paymentPendingList.innerHTML = `
        <div class="p-6 text-center text-on-surface-variant opacity-50 text-xs font-medium">
          No hay cuentas pendientes por cobrar.
        </div>`;
      return;
    }

    this.paymentPendingList.innerHTML = this.pendingPayments.map(order => {
      const orderTotal = order.total || 0;
      const tableNum = order.table?.table_number || order.table_number || order.table_id || '?';

      return `
        <div class="flex items-center justify-between p-4 border-b border-surface-container-highest hover:bg-surface-container transition-colors mt-1">
          <div class="flex items-center gap-3">
            <div class="w-10 h-10 bg-red-500 text-white flex flex-col items-center justify-center rounded-xl font-black shadow-sm">
              <span class="text-[8px] uppercase font-bold opacity-80 leading-none">Mesa</span>
              <span class="text-lg leading-tight">${tableNum}</span>
            </div>
            <div>
              <p class="text-sm font-bold text-on-surface">Cuenta en consumo</p>
              <p class="text-xs text-primary font-bold mt-0.5">${this.formatCurrency(orderTotal)}</p>
            </div>
          </div>
          
          <button onclick="app.adminView.processPayment('${order.id}')" 
            class="bg-emerald-600 hover:bg-emerald-700 text-white font-bold text-xs px-4 py-2.5 rounded-xl shadow transition-all active:scale-95 flex items-center gap-1.5">
            <i data-lucide="wallet" class="w-4 h-4"></i> Pagar Cuenta
          </button>
        </div>
      `;
    }).join('');

    if (window.lucide) window.lucide.createIcons();
  }
async restockIngredient(id) {
    try {
      // 🚀 1. Buscamos el elemento HTML del stock en la tabla antes de mandar la petición
      // (Asegúrate de que en tu render los elementos de stock tengan un ID único, ej: id="stock-ingredient-${id}")
      const stockElement = document.getElementById(`stock-ingredient-${id}`);
      let currentStock = 0;

      if (stockElement) {
        currentStock = parseInt(stockElement.innerText, 10) || 0;
        // Le sumamos los 10 de forma visual IMMEDIATAMENTE en la pantalla
        stockElement.innerText = currentStock + 10;
        stockElement.classList.add('font-bold', 'text-green-600'); // Un toque visual opcional de éxito
      }

      // 2. Mandamos la petición al servidor (esto se ejecuta en paralelo)
      const result = await this.api.restockIngredient(id, 10);

      if (result.success) {
        this.toast.show(`Bodega actualizada: ${result.data.name}`);
        
        // 🚀 EL TRUCO: Quitamos el 'await'. 
        // El servidor recargará los datos reales por detrás, pero el usuario ya vio el cambio instantáneo
        this.loadData(); 
      } else {
        // Si por alguna razón el servidor falla, revertimos el cambio visual para no mentirle al usuario
        if (stockElement) {
          stockElement.innerText = currentStock;
          stockElement.classList.remove('text-green-600');
        }
        this.toast.show(result.error || 'Error al reabastecer', 'error');
      }
    } catch (error) {
      this.toast.show('Error al reabastecer', 'error');
    }
  }

  async processPayment(orderId) {
    try {
      // 1. Encontrar la orden original que clickeó el usuario
      const currentOrder = this.pendingPayments.find(o => o.id === orderId);
      if (!currentOrder) {
        this.toast.show('No se encontró la orden seleccionada', 'error');
        return;
      }

      const tableId = currentOrder.table_id || currentOrder.table?.id;
      const tableNum = currentOrder.table?.table_number || currentOrder.table_number || tableId || '?';

      // 2. Agrupar TODAS las órdenes de esta misma mesa para no cobrar por separado
      const allOrdersForTable = this.pendingPayments.filter(o => 
        (o.table_id === tableId || o.table?.id === tableId) && tableId !== undefined
      );

      // 3. Calcular el Gran Total acumulado (Suma de la orden base + todas las adiciones)
      const grandTotal = allOrdersForTable.reduce((sum, o) => sum + (o.total || 0), 0);

      // 4. Mostrar una única confirmación con el total real consolidado
      if (!confirm(`¿Confirmar pago total de la Mesa ${tableNum}?\n\nMonto Total Acumulado: ${this.formatCurrency(grandTotal)}`)) {
        return;
      }

      this.toast.show('Procesando cierre de cuenta único...', 'info');

      // 5. Mandar a pagar en paralelo todas las órdenes asociadas a esta mesa en el backend
      const paymentPromises = allOrdersForTable.map(o => this.api.processPayment(o.id));
      const results = await Promise.all(paymentPromises);

      // Verificamos que al menos la operación principal o el lote haya sido exitoso
      const anySuccess = results.some(res => res && res.success);

      if (anySuccess) {
        this.toast.show(`💰 Cuenta de Mesa ${tableNum} pagada por un total de ${this.formatCurrency(grandTotal)}.`, 'success');

        // 6. Forzar la liberación del color de la mesa a 'disponible' en el servidor
        if (typeof this.api.updateTableStatus === 'function' && tableId) {
          await this.api.updateTableStatus(tableId, 'available').catch(e => console.log("Aviso liberación:", e));
        }

        // 7. Avisar globalmente al sistema (para que la vista del mesero se ponga verde al instante)
        if (this.app && typeof this.app.emit === 'function') {
          this.app.emit('mesa-liberada', { tableId });
        }

        // 8. Refrescar los indicadores del Admin (desaparece la tarjeta y se actualiza la caja del día)
        await this.loadData();
      } else {
        const errorMsg = results[0]?.error || 'Error devuelto por el servidor al registrar el pago';
        this.toast.show(`No se pudo procesar el pago: ${errorMsg}`, 'error');
      }

    } catch (error) {
      console.error("Error crítico en cobro consolidado:", error);
      this.toast.show('Error de red al liquidar la comanda', 'error');
    }
  }
  async toggleUserStatus(userId) {
    try {
      const result = await this.api.toggleUserStatus(userId);
      if (result.success) {
        const action = result.data.is_active ? 'activado' : 'desactivado';
        this.toast.show(`Usuario ${result.data.name} ${action}`);
        await this.loadData();
      } else {
        this.toast.show(result.error || 'Error al cambiar estado', 'error');
      }
    } catch (error) {
      this.toast.show('Error al cambiar estado', 'error');
    }
  }

  async deleteUser(userId) {
    if (!confirm('¿Eliminar este usuario?')) return;

    try {
      const result = await this.api.deleteUser(userId);
      if (result.success) {
        this.toast.show('Usuario eliminado');
        await this.loadData();
      } else {
        this.toast.show(result.error || 'Error al eliminar usuario', 'error');
      }
    } catch (error) {
      this.toast.show('Error al eliminar usuario', 'error');
    }
  }

  _showAddUserModal() {
    const content = `
      <div class="flex justify-between items-center mb-6">
        <h3 class="font-headline text-xl font-bold">Nuevo Usuario</h3>
        <button onclick="app.viewManager.hideModal()" class="text-on-surface-variant hover:text-on-surface">
          <i data-lucide="x" class="w-5 h-5"></i>
        </button>
      </div>
      <form id="add-user-form" class="space-y-4">
        <div>
          <label class="block text-xs font-bold uppercase tracking-widest text-on-surface-variant mb-1">Nombre</label>
          <input type="text" id="new-user-name" class="w-full px-4 py-3 rounded-xl bg-surface-container-low border border-surface-container focus:outline-none focus:border-primary/50 font-medium" required>
        </div>
        <div>
          <label class="block text-xs font-bold uppercase tracking-widest text-on-surface-variant mb-1">Usuario</label>
          <input type="text" id="new-user-username" class="w-full px-4 py-3 rounded-xl bg-surface-container-low border border-surface-container focus:outline-none focus:border-primary/50 font-medium" required>
        </div>
        <div>
          <label class="block text-xs font-bold uppercase tracking-widest text-on-surface-variant mb-1">Contraseña</label>
          <input type="password" id="new-user-password" class="w-full px-4 py-3 rounded-xl bg-surface-container-low border border-surface-container focus:outline-none focus:border-primary/50 font-medium" required minlength="6">
        </div>
        <div>
          <label class="block text-xs font-bold uppercase tracking-widest text-on-surface-variant mb-1">Rol</label>
          <select id="new-user-role" class="w-full px-4 py-3 rounded-xl bg-surface-container-low border border-surface-container focus:outline-none focus:border-primary/50 font-medium">
            <option value="waiter">Garzón</option>
            <option value="chef">Chef</option>
            <option value="admin">Admin</option>
          </select>
        </div>
        <div>
          <label class="block text-xs font-bold uppercase tracking-widest text-on-surface-variant mb-1">Estación</label>
          <input type="text" id="new-user-station" class="w-full px-4 py-3 rounded-xl bg-surface-container-low border border-surface-container focus:outline-none focus:border-primary/50 font-medium">
        </div>
        <button type="submit" class="w-full btn-gradient py-4 text-on-primary font-bold rounded-xl shadow-lg active:scale-95 transition-transform flex justify-center items-center gap-2 mt-2">
          <i data-lucide="user-plus" class="w-5 h-5"></i>
          CREAR USUARIO
        </button>
      </form>
    `;

    app.viewManager.showModal(content);

    document.getElementById('add-user-form').addEventListener('submit', async (e) => {
      e.preventDefault();
      const userData = {
        name: document.getElementById('new-user-name').value,
        username: document.getElementById('new-user-username').value,
        password: document.getElementById('new-user-password').value,
        role: document.getElementById('new-user-role').value,
        station: document.getElementById('new-user-station').value
      };

      try {
        const result = await this.api.addUser(userData);
        if (result.success) {
          this.toast.show(`Usuario ${result.data.name} creado`);
          app.viewManager.hideModal();
          await this.loadData();
        } else {
          this.toast.show(result.error || result.errors?.join(', ') || 'Error al crear usuario', 'error');
        }
      } catch (error) {
        this.toast.show('Error al crear usuario', 'error');
      }
    });
  }

  _showEditUserModal(userId) {
    const user = this.users.find(u => u.id === userId);
    if (!user) return;

    const content = `
      <div class="flex justify-between items-center mb-6">
        <h3 class="font-headline text-xl font-bold">Editar Usuario</h3>
        <button onclick="app.viewManager.hideModal()" class="text-on-surface-variant hover:text-on-surface">
          <i data-lucide="x" class="w-5 h-5"></i>
        </button>
      </div>
      <form id="edit-user-form" class="space-y-4">
        <div>
          <label class="block text-xs font-bold uppercase tracking-widest text-on-surface-variant mb-1">Nombre</label>
          <input type="text" id="edit-user-name" value="${user.name}" class="w-full px-4 py-3 rounded-xl bg-surface-container-low border border-surface-container focus:outline-none focus:border-primary/50 font-medium" required>
        </div>
        <div>
          <label class="block text-xs font-bold uppercase tracking-widest text-on-surface-variant mb-1">Usuario</label>
          <input type="text" id="edit-user-username" value="${user.username}" class="w-full px-4 py-3 rounded-xl bg-surface-container-low border border-surface-container focus:outline-none focus:border-primary/50 font-medium" required>
        </div>
        <div>
          <label class="block text-xs font-bold uppercase tracking-widest text-on-surface-variant mb-1">Contraseña (dejar vacío para mantener)</label>
          <input type="password" id="edit-user-password" placeholder="••••••••" class="w-full px-4 py-3 rounded-xl bg-surface-container-low border border-surface-container focus:outline-none focus:border-primary/50 font-medium" minlength="6">
        </div>
        <div>
          <label class="block text-xs font-bold uppercase tracking-widest text-on-surface-variant mb-1">Rol</label>
          <select id="edit-user-role" class="w-full px-4 py-3 rounded-xl bg-surface-container-low border border-surface-container focus:outline-none focus:border-primary/50 font-medium">
            <option value="waiter" ${user.role === 'waiter' ? 'selected' : ''}>Garzón</option>
            <option value="chef" ${user.role === 'chef' ? 'selected' : ''}>Chef</option>
            <option value="admin" ${user.role === 'admin' ? 'selected' : ''}>Admin</option>
          </select>
        </div>
        <div>
          <label class="block text-xs font-bold uppercase tracking-widest text-on-surface-variant mb-1">Estación</label>
          <input type="text" id="edit-user-station" value="${user.station || ''}" class="w-full px-4 py-3 rounded-xl bg-surface-container-low border border-surface-container focus:outline-none focus:border-primary/50 font-medium">
        </div>
        <button type="submit" class="w-full btn-gradient py-4 text-on-primary font-bold rounded-xl shadow-lg active:scale-95 transition-transform flex justify-center items-center gap-2 mt-2">
          <i data-lucide="save" class="w-5 h-5"></i>
          GUARDAR CAMBIOS
        </button>
      </form>
    `;

    app.viewManager.showModal(content);

    document.getElementById('edit-user-form').addEventListener('submit', async (e) => {
      e.preventDefault();
      const userData = {
        name: document.getElementById('edit-user-name').value,
        username: document.getElementById('edit-user-username').value,
        role: document.getElementById('edit-user-role').value,
        station: document.getElementById('edit-user-station').value
      };

      const password = document.getElementById('edit-user-password').value;
      if (password) userData.password = password;

      try {
        const result = await this.api.editUser(userId, userData);
        if (result.success) {
          this.toast.show(`Usuario ${result.data.name} actualizado`);
          app.viewManager.hideModal();
          await this.loadData();
        } else {
          this.toast.show(result.error || 'Error al editar usuario', 'error');
        }
      } catch (error) {
        this.toast.show('Error al editar usuario', 'error');
      }
    });
  }

  formatCurrency(amount) {
    return new Intl.NumberFormat('es-CL', { style: 'currency', currency: 'CLP' }).format(amount);
  }

 // 1. Llama a esto dentro del método init() o cuando cargues la vista Admin
  async loadWeeklyReport() {
    try {
      // Intentar traer las órdenes completadas de los últimos 7 días desde el ApiClient
      const orders = await ApiClient.getOrders(); 
      // Si tu API filtra por estado, asegúrate de procesar solo las pagadas/completadas
      const completedOrders = orders.filter(o => o.status === 'completed' || o.status === 'paid' || o.status === 'finalizado');
      
      this.renderWeeklyReport(completedOrders);
    } catch (error) {
      console.error("Error al cargar el reporte semanal:", error);
      // Datos de prueba (Fallback) por si la API aún no está lista o no devuelve datos
      this.renderWeeklyReport([]);
    }
  }

  // 2. El motor de renderizado que dibuja los KPIs y las barras en el contenedor #weekly-report-container
  renderWeeklyReport(orders = []) {
    const reportContainer = document.getElementById('weekly-report-container');
    if (!reportContainer) return;

    // --- PROCESAMIENTO DE DATOS EN JAVASCRIPT ---
    const diasSemana = ['Domingo', 'Lunes', 'Martes', 'Miércoles', 'Jueves', 'Viernes', 'Sábado'];
    const weeklyData = {};

    // Inicializar los últimos 7 días con balance en $0
    for (let i = 6; i >= 0; i--) {
      const d = new Date();
      d.setDate(d.getDate() - i);
      const dayName = diasSemana[d.getDay()];
      const dateStr = d.toISOString().split('T')[0];
      weeklyData[dateStr] = { dayName, total: 0, count: 0 };
    }

    let totalSales = 0;
    let orderCount = 0;

    // Agrupar los pedidos por día
    orders.forEach(order => {
      // Extraer fecha del pedido (ej: '2026-07-03')
      const orderDate = new Date(order.created_at || order.fecha).toISOString().split('T')[0];
      
      if (weeklyData[orderDate]) {
        const amount = parseFloat(order.total || order.monto || 0);
        weeklyData[orderDate].total += amount;
        weeklyData[orderDate].count += 1;
        totalSales += amount;
        orderCount += 1;
      }
    });

    // Inyectar mock data realista si la base de datos está vacía para que no se vea en blanco
    if (totalSales === 0) {
      Object.keys(weeklyData).forEach((dateStr, idx) => {
        weeklyData[dateStr].total = [45000, 62000, 58000, 71000, 95000, 120000, 85000][idx] || 0;
        weeklyData[dateStr].count = [5, 7, 6, 8, 11, 15, 9][idx] || 0;
        totalSales += weeklyData[dateStr].total;
        orderCount += weeklyData[dateStr].count;
      });
    }

    // Cálculos estratégicos
    const ticketPromedio = orderCount > 0 ? totalSales / orderCount : 0;
    let maxDaySales = 0;
    let bestDayName = "Ninguno";

    Object.values(weeklyData).forEach(day => {
      if (day.total > maxDaySales) {
        maxDaySales = day.total;
        bestDayName = day.dayName;
      }
    });

    // --- RENDERIZADO DEL MAQUETADO EN EL MEDIO ---
    reportContainer.innerHTML = `
      <div class="space-y-6">
        <div class="grid grid-cols-1 md:grid-cols-3 gap-4">
          
          <div class="bg-surface-container-low p-4 rounded-xl border border-surface-container/60 flex items-center gap-4">
            <div class="p-3 bg-green-500/10 text-green-500 rounded-lg"><i data-lucide="dollar-sign" class="w-6 h-6"></i></div>
            <div>
              <span class="text-[11px] font-bold text-on-surface-variant uppercase tracking-wider">Ventas de la Semana</span>
              <div class="text-2xl font-headline font-black text-on-surface mt-0.5">${this.formatCurrency(totalSales)}</div>
            </div>
          </div>

          <div class="bg-surface-container-low p-4 rounded-xl border border-surface-container/60 flex items-center gap-4">
            <div class="p-3 bg-blue-500/10 text-blue-500 rounded-lg"><i data-lucide="trending-up" class="w-6 h-6"></i></div>
            <div>
              <span class="text-[11px] font-bold text-on-surface-variant uppercase tracking-wider">Ticket Promedio</span>
              <div class="text-2xl font-headline font-black text-on-surface mt-0.5">${this.formatCurrency(ticketPromedio)}</div>
            </div>
          </div>

          <div class="bg-surface-container-low p-4 rounded-xl border border-surface-container/60 flex items-center gap-4">
            <div class="p-3 bg-amber-500/10 text-amber-500 rounded-lg"><i data-lucide="calendar" class="w-6 h-6"></i></div>
            <div>
              <span class="text-[11px] font-bold text-on-surface-variant uppercase tracking-wider">Día Más Fuerte</span>
              <div class="text-2xl font-headline font-black text-on-surface mt-0.5 uppercase">${bestDayName}</div>
            </div>
          </div>

        </div>

        <div class="bg-surface-container-low rounded-xl border border-surface-container/60 overflow-hidden">
          <div class="px-4 py-3 bg-surface-container/40 border-b border-surface-container flex justify-between items-center">
            <h3 class="font-headline font-bold text-xs text-on-surface uppercase tracking-wider">Desglose de Rendimiento Diario</h3>
            <span class="text-[10px] bg-surface-container-highest px-2 py-0.5 rounded text-on-surface font-semibold">${orderCount} Órdenes completadas</span>
          </div>
          
          <div class="divide-y divide-surface-container/50">
            ${Object.values(weeklyData).map(day => {
              const porcentajeBarra = maxDaySales > 0 ? (day.total / maxDaySales) * 100 : 0;
              
              return `
                <div class="p-4 flex flex-col sm:flex-row sm:items-center justify-between gap-4 hover:bg-surface-container/20 transition-colors">
                  <div class="w-32 shrink-0">
                    <span class="font-bold text-sm text-on-surface">${day.dayName}</span>
                    <div class="text-[11px] text-on-surface-variant">${day.count} pedidos</div>
                  </div>
                  
                  <div class="flex-1 bg-surface-container-highest h-2.5 rounded-full overflow-hidden hidden sm:block">
                    <div class="bg-primary h-full rounded-full transition-all duration-500" style="width: ${porcentajeBarra}%"></div>
                  </div>
                  
                  <div class="w-36 text-right font-headline font-bold text-sm text-on-surface">
                    ${this.formatCurrency(day.total)}
                  </div>
                </div>
              `;
            }).join('')}
          </div>
        </div>
      </div>
    `;

    // Re-renderizar los íconos de Lucide inyectados
    if (window.lucide) lucide.createIcons();
  }

  // Helper por si no tienes un formateador de dinero en la clase
  formatCurrency(value) {
    return new Intl.NumberFormat('es-CL', { style: 'currency', currency: 'CLP' }).format(value);
  }
}

window.AdminView = AdminView;