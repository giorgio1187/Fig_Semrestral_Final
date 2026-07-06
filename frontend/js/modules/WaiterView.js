class WaiterView {
  constructor(api, toast, app) {
    this.api = api;
    this.toast = toast;
    this.app = app;
    this.tables = [];
    this.products = [];
    this.recipes = [];
    this.inventoryMap = {};
    this.categories = [];
    this.activeTable = null;
    this.activeCategory = 'Todo';
    this.pendingItems = []; // Aquí convivirán ítems guardados {isSent: true} e ítems nuevos {isSent: false}
    this.selectedTablesForMerge = [];
    this.isLoading = false;
    this.activeOrderId = null; // Almacena el ID de la orden activa si la mesa está ocupada

    this.tableGrid = document.getElementById('table-grid');
    this.categoryChips = document.getElementById('category-chips');
    this.menuItems = document.getElementById('menu-items');
    this.orderItemsList = document.getElementById('order-items-list');
    this.orderSubtotal = document.getElementById('order-subtotal');
    this.orderTotal = document.getElementById('order-total');
    this.activeTableBadge = document.getElementById('active-table-badge');
    this.activeOrderTitle = document.getElementById('active-order-title');
    this.btnSendKitchen = document.getElementById('btn-send-kitchen');
    this.btnCancelOrder = document.getElementById('btn-cancel-order');
    this.btnMergeTables = document.getElementById('btn-merge-tables');

    // Inyectar botón "Agregar Mesa" y "Eliminar Mesa"
    if (this.btnMergeTables) {
      const btnAddTable = document.createElement('button');
      btnAddTable.id = 'btn-add-table';
      btnAddTable.className = 'text-primary hover:text-on-surface font-bold text-xs px-3 py-2 bg-surface-container rounded-lg flex items-center gap-2 ml-2';
      btnAddTable.innerHTML = '<i data-lucide="plus-circle" class="w-4 h-4"></i> Agregar Mesa';
      btnAddTable.addEventListener('click', () => this.handleCreateTable());
      this.btnMergeTables.parentNode.appendChild(btnAddTable);

      const btnDeleteTable = document.createElement('button');
      btnDeleteTable.id = 'btn-delete-table-panel';
      btnDeleteTable.className = 'bg-gray-700 hover:bg-gray-800 text-white px-4 py-2 rounded shadow transition-all text-xs font-bold ml-2';
      btnDeleteTable.innerText = 'Eliminar Mesa';
      btnDeleteTable.addEventListener('click', () => this.openDeleteModal());
      this.btnMergeTables.parentNode.appendChild(btnDeleteTable);

      if (window.lucide) window.lucide.createIcons();
    }

    this._bindEvents();
    if (this.app?.on) {
      this.app.on('mesa-liberada', () => this.loadData());
    }
  }

  _bindEvents() {
    this.btnSendKitchen.addEventListener('click', () => this._sendToKitchen());
    this.btnCancelOrder.addEventListener('click', () => this._cancelOrder());
    this.btnMergeTables.addEventListener('click', () => this._showMergeModal());

    if (this.menuItems) {
      this.menuItems.addEventListener('click', (e) => {
        const productCard = e.target.closest('button[data-product-id]');
        if (productCard) {
          const productId = productCard.dataset.productId;
          this.handleSelectProduct(productId);
        }
      });
    }

    window.addEventListener('order-ready', (e) => {
      const orderId = e.detail?.orderId || '';
      this.toast.show(`🍽️ ¡Pedido listo en Cocina!`, 'success');
      this.loadData();
    });
  }

  async loadData() {
    if (this.isLoading) return;
    this.isLoading = true;
    try {
      const tablesRes = await this.api.getTables();

      if (tablesRes && tablesRes.success === true) {
        const incomingTables = (tablesRes.data || []).filter(t => t.status !== 'maintenance');
        const uniqueTables = incomingTables.filter((v, i, a) => a.findIndex(t => t.id === v.id) === i);
        
        this.tables = uniqueTables;

        if (this.products.length === 0) {
          const [productsRes, categoriesRes] = await Promise.all([
            this.api.getProducts().catch(() => ({ success: false, data: [] })),
            this.api.getCategories().catch(() => ({ success: false, data: [] }))
          ]);
          this.products = productsRes.success ? productsRes.data : [];
          this.categories = categoriesRes.success ? ['Todo', ...categoriesRes.data.map(c => typeof c === 'object' ? c.name : c)] : ['All'];
        }

        this.render();
      }
    } catch (error) {
      if (error.message === 'SILENT_ABORT') return;
      console.error("Error cargando datos:", error);
      this.toast.show('Error al sincronizar datos', 'error');
    } finally {
      this.isLoading = false;
    }
  }

  render() {
    this.renderTables();
    this.renderCategoryChips();
    this.renderMenuItems();
  }

  renderTables() {
    this.tableGrid = document.getElementById('table-grid') || document.querySelector('[data-tables-container]');
    if (!this.tableGrid) return;

    if (!Array.isArray(this.tables) || this.tables.length === 0) {
      this.tableGrid.innerHTML = `<div class="p-4 text-center text-red-500 font-bold">No hay mesas disponibles</div>`;
      return;
    }

    const statusStyles = {
      available: { bg: '#22c55e', text: '#fff', label: 'Libre' },
      occupied: { bg: '#ef4444', text: '#fff', label: 'Ocupada' },
      maintenance: { bg: '#6b7280', text: '#fff', label: 'Mant.' },
      reserved: { bg: '#f59e0b', text: '#fff', label: 'Reservada' }
    };

    this.tableGrid.innerHTML = this.tables.map(table => {
      const isActive = this.activeTable === table.id;
      const isSelected = (this.selectedTablesForMerge || []).includes(table.id);
      const s = statusStyles[table.status] || statusStyles.available;
      const border = isSelected ? 'border:4px solid #3b82f6;' : isActive ? 'border:4px solid #ea580c;' : 'border:1px solid rgba(0,0,0,0.1);';

      return `
        <button data-table-id="${table.id}" onclick="app.waiterView.selectTable('${table.id}')"
          style="background:${s.bg};color:${s.text};${border}border-radius:12px;height:85px;display:flex;flex-direction:column;align-items:center;justify-content:center;cursor:pointer;transition:all .2s;min-width:85px;padding:10px;"
          class="${isSelected ? 'selected' : ''} ambient-shadow hover:scale-105">
          <span style="font-size:10px;text-transform:uppercase;font-weight:700;opacity:.8">Mesa</span>
          <span style="font-size:24px;font-weight:900">${table.table_number ?? '?'}</span>
          <span style="font-size:9px;margin-top:2px;opacity:.9;font-weight:600">${s.label}</span>
        </button>
      `;
    }).join('');
  }

  _isMerging() {
    return this.selectedTablesForMerge.length > 0;
  }

async selectTable(id) {
    if (this._isMerging()) {
      this._toggleTableSelection(id);
      return;
    }

    this.activeTable = id;
    this.pendingItems = [];
    this.activeOrderId = null;
    
    const table = this.tables.find(t => t.id === id);
    if (!table) return;

    // --- DETECCIÓN DE FUSIÓN POR RELACIÓN DE MESAS ---
    let displayTableNumber = String(table.table_number);
    let linkedTableNumbers = [table.table_number];

    try {
      const pendingRes = await this.api.getPendingPaymentOrders();
      if (pendingRes && pendingRes.success) {
        // Buscamos la orden activa de esta mesa
        const existingOrder = pendingRes.data.find(o => o.table_id === id || o.table?.id === id);
        
        if (existingOrder) {
          this.activeOrderId = existingOrder.id;

          // Estrategia: Buscamos qué OTRAS mesas en el sistema comparten la misma orden ID o están marcadas como fusionadas
          this.tables.forEach(t => {
            if (t.id !== id) {
              // Si comparten la misma orden actual, o el backend guardó el ID en un arreglo de la orden, o comparten sesión
              const sharesOrder = t.current_order_id === existingOrder.id || t.order_id === existingOrder.id;
              const belongsToOrder = existingOrder.linked_table_ids && existingOrder.linked_table_ids.includes(t.id);
              const linkedToThisTable = t.parent_table_id === id || table.merged_table_ids?.includes(t.id);

              if (sharesOrder || belongsToOrder || linkedToThisTable) {
                if (!linkedTableNumbers.includes(t.table_number)) {
                  linkedTableNumbers.push(t.table_number);
                }
              }
            }
          });

          // Si encontramos más de una mesa asociada
          if (linkedTableNumbers.length > 1) {
            // Las ordenamos numéricamente (ej: [2, 3]) y armamos el texto "2 y 3"
            const sortedNumbers = linkedTableNumbers.sort((a, b) => Number(a) - Number(b));
            displayTableNumber = sortedNumbers.slice(0, -1).join(', ') + ' y ' + sortedNumbers.slice(-1);
          }

          // Cargamos los productos que ya se pidieron antes
          this.pendingItems = (existingOrder.items || []).map(item => ({
            product_id: item.product_id || item.product?.id,
            name: item.name || item.product?.name,
            unit_price: item.unit_price || item.price,
            quantity: item.quantity,
            subtotal: (item.quantity) * (item.unit_price || item.price),
            isSent: true
          }));
        }
      }
    } catch (error) {
      console.error("Error al mapear mesas fusionadas:", error);
    }

    // Guardamos temporalmente el nombre visible en el objeto de la clase para usarlo al enviar a cocina
   // Busca esta sección al final deselectTable(id) antes de los renders:
    this.activeTableDisplayLabel = linkedTableNumbers.length > 1 ? `Mesas ${displayTableNumber}` : `Mesa ${table.table_number}`;

    if (this.activeTableBadge) {
      this.activeTableBadge.innerText = linkedTableNumbers.length > 1 
        ? `FUSIÓN: ${displayTableNumber.toUpperCase()}` 
        : `MESA ${table.table_number}`;
    }
    
    if (this.activeOrderTitle) {
      this.activeOrderTitle.innerText = table.status === 'occupied' 
        ? `Adición a ${this.activeTableDisplayLabel}` 
        : 'Nueva Comanda';
    }
    // -------------------------------------------------

    if (this.btnSendKitchen) this.btnSendKitchen.disabled = false;
    if (this.btnCancelOrder) this.btnCancelOrder.disabled = false;

    this.renderTables();
    this.renderActiveOrder();
    this.renderMenuItems();
  }

  _toggleTableSelection(tableId) {
    const table = this.tables.find(t => t.id === tableId);
    if (table?.status === 'occupied') return;

    const idx = this.selectedTablesForMerge.indexOf(tableId);
    if (idx === -1) {
      this.selectedTablesForMerge.push(tableId);
    } else {
      this.selectedTablesForMerge.splice(idx, 1);
    }

    this.renderTables();
  }

  _showMergeModal() {
    if (this.selectedTablesForMerge.length < 2) {
      if (this.activeTable) {
        const activeT = this.tables.find(t => t.id === this.activeTable);
        if (activeT && activeT.status !== 'occupied' && activeT.status !== 'maintenance') {
          this.selectedTablesForMerge = [this.activeTable];
          this.renderTables();
          this.toast.show(`Modo fusión: seleccione otras mesas libres para juntar con la Mesa ${activeT.table_number}`, 'info');
          return;
        }
      }
      this.toast.show('Seleccione una mesa libre primero para iniciar la fusión', 'warning');
      return;
    }

    const selectedTableNumbers = this.selectedTablesForMerge.map(id => {
      const table = this.tables.find(t => t.id === id);
      return table?.table_number;
    }).join(', ');

    const content = `
      <div class="flex justify-between items-center mb-6">
        <h3 class="font-headline text-xl font-bold">Fusionar Mesas</h3>
        <button onclick="app.viewManager.hideModal()" class="text-on-surface-variant hover:text-on-surface">
          <i data-lucide="x" class="w-5 h-5"></i>
        </button>
      </div>
      <p class="text-on-surface-variant mb-4">¿Fusionar las mesas ${selectedTableNumbers}?</p>
      <div class="flex gap-3">
        <button onclick="app.waiterView.cancelMerge()" class="flex-1 bg-surface-container text-on-surface py-3 font-bold rounded-xl">Cancelar</button>
        <button onclick="app.waiterView.executeMerge()" class="flex-1 btn-gradient py-3 text-on-primary font-bold rounded-xl">Fusionar</button>
      </div>
    `;

    app.viewManager.showModal(content);
  }

  async executeMerge() {
    try {
      if (this.selectedTablesForMerge.length < 2) return;
      const payload = {
        main_table_id: this.selectedTablesForMerge[0],
        tables_to_merge: this.selectedTablesForMerge.slice(1)
      };
      const result = await this.api.mergeTables(payload);
      if (result.success) {
        app.viewManager.hideModal();
        this.toast.show('Mesas fusionadas con éxito', 'success');
        this.selectedTablesForMerge = [];
        await this.loadData();
      }
    } catch (error) {
      this.toast.show('Error al fusionar', 'error');
    }
  }

  async handleCreateTable() {
    try {
      const res = await this.api.createTable();
      if (res.success) {
        this.toast.show(res.message, 'success');
        await this.loadData();
      }
    } catch (e) {
      this.toast.show('Error de red', 'error');
    }
  }

  cancelMerge() {
    this.selectedTablesForMerge = [];
    this.renderTables();
    app.viewManager.hideModal();
  }

  renderCategoryChips() {
    if (!this.categoryChips) return;
    this.categoryChips.innerHTML = this.categories.map(cat => `
      <button onclick="app.waiterView.setActiveCategory('${cat}')" class="px-5 py-2 rounded-lg text-sm font-bold transition-all border ${this.activeCategory === cat ? 'bg-on-surface text-surface-container-lowest border-on-surface' : 'bg-transparent text-on-surface border-surface-container-highest hover:bg-surface-container-high'}">
        ${cat}
      </button>
    `).join('');
  }

  setActiveCategory(cat) {
    this.activeCategory = cat;
    this.renderCategoryChips();
    this.renderMenuItems();
  }

  checkStockAvailability(productId) {
    return true; // Simplificado para asegurar la adición fluida
  }

  renderMenuItems() {
    if (!this.menuItems) return;

    if (!this.activeTable) {
      this.menuItems.innerHTML = `<div class="col-span-full py-12 text-center text-on-surface-variant font-medium">Selecciona una mesa para ver el menú</div>`;
      return;
    }

    const filtered = this.activeCategory === 'Todo' ? this.products : this.products.filter(p => p.category === this.activeCategory);

    this.menuItems.innerHTML = filtered.map(product => {
      return `
        <button data-product-id="${product.id}" class="product-card group bg-surface-container-lowest p-5 rounded-xl border border-surface-container-highest hover:border-primary/50 transition-all text-left flex flex-col justify-between h-32 active:scale-95 hover:shadow-md">
          <div>
            <span class="text-[10px] text-primary font-bold uppercase tracking-widest">${product.category}</span>
            <h4 class="font-headline font-bold text-on-surface leading-tight mt-1">${product.name}</h4>
          </div>
          <div class="flex justify-between items-end w-full">
            <span class="font-body font-bold text-on-surface-variant">${product.formattedPrice || this.formatCurrency(product.price)}</span>
            <i data-lucide="plus-circle" class="w-5 h-5 text-primary opacity-0 group-hover:opacity-100 transition-opacity"></i>
          </div>
        </button>
      `;
    }).join('');
    lucide.createIcons();
  }

  addToOrder(productId) {
    if (!this.activeTable) return;

    const product = this.products.find(p => p.id === productId);
    if (!product) return;

    // Buscamos si ya existe el producto en el carro y que NO haya sido enviado aún
    const existing = this.pendingItems.find(i => i.product_id === productId && !i.isSent);
    if (existing) {
      existing.quantity++;
      existing.subtotal = existing.quantity * existing.unit_price;
    } else {
      this.pendingItems.push({
        product_id: product.id,
        name: product.name,
        unit_price: product.price,
        quantity: 1,
        subtotal: product.price,
        notes: '', // <--- AGREGAR ESTA LÍNEA PARA INICIALIZAR LA NOTA VACÍA
        isSent: false 
      });
    }

    this.renderActiveOrder();
  }

  removeFromOrder(productId) {
    // Solo podemos remover ítems que NO han sido enviados a la cocina todavía
    const itemIndex = this.pendingItems.findIndex(i => i.product_id === productId && !i.isSent);
    if (itemIndex === -1) {
      this.toast.show('No puedes quitar un plato que ya fue enviado a cocina', 'warning');
      return;
    }

    if (this.pendingItems[itemIndex].quantity > 1) {
      this.pendingItems[itemIndex].quantity--;
      this.pendingItems[itemIndex].subtotal = this.pendingItems[itemIndex].quantity * this.pendingItems[itemIndex].unit_price;
    } else {
      this.pendingItems.splice(itemIndex, 1);
    }

    

    this.renderActiveOrder();
  }

  updateItemNotes(index, value) {
    if (this.pendingItems[index]) {
      this.pendingItems[index].notes = value;
    }
  }

 renderActiveOrder() {
    if (!this.orderItemsList || !this.orderSubtotal || !this.orderTotal) return;

    if (!this.activeTable || this.pendingItems.length === 0) {
      this.orderItemsList.innerHTML = `
        <div class="flex flex-col items-center justify-center h-full text-on-surface-variant opacity-50 space-y-2">
          <i data-lucide="shopping-basket" class="w-8 h-8"></i>
          <p class="text-sm font-medium">Comanda vacía</p>
        </div>`;
      this.orderSubtotal.innerText = '$0';
      this.orderTotal.innerText = '$0';
      lucide.createIcons();
      return;
    }

    let totalGeneral = 0;

    this.orderItemsList.innerHTML = this.pendingItems.map((item, index) => {
      totalGeneral += item.subtotal;
      
      const badgeSent = item.isSent 
        ? `<span class="bg-gray-500 text-white text-[9px] font-bold px-1.5 py-0.5 rounded uppercase">En Cocina</span>` 
        : `<span class="bg-blue-600 text-white text-[9px] font-bold px-1.5 py-0.5 rounded uppercase">Nuevo</span>`;

      return `
        <div class="flex flex-col p-3 gap-2 ${item.isSent ? 'bg-gray-800/40 opacity-70' : 'bg-surface-container'} rounded-lg border border-transparent transition-colors">
          <div class="flex justify-between items-center w-full">
            <div class="flex flex-col gap-1">
              <div class="flex items-center gap-2">
                <span class="bg-surface-container-highest text-on-surface w-6 h-6 flex items-center justify-center rounded text-[10px] font-bold">${item.quantity}x</span>
                <span class="text-sm font-semibold text-on-surface">${item.name}</span>
              </div>
              <div>${badgeSent}</div>
            </div>
            <div class="flex items-center gap-3">
              <span class="text-sm font-headline font-bold text-on-surface-variant">${this.formatCurrency(item.subtotal)}</span>
              ${!item.isSent ? `
                <button onclick="app.waiterView.removeFromOrder('${item.product_id}')" class="text-on-surface-variant hover:text-red-600 bg-surface-container-highest hover:bg-red-100 p-1.5 rounded transition-colors">
                  <i data-lucide="minus" class="w-3.5 h-3.5"></i>
                </button>
              ` : `<div class="w-7.5"></div>`}
            </div>
          </div>
          
          <div class="w-full mt-1">
            ${!item.isSent ? `
              <input type="text" 
                     placeholder="Agregar nota (ej. sin cebolla, salsa aparte...)" 
                     value="${item.notes || ''}"
                     oninput="app.waiterView.updateItemNotes(${index}, this.value)"
                     class="w-full bg-surface-container-highest text-on-surface text-xs rounded px-2 py-1.5 border border-transparent focus:border-primary/40 outline-none transition-all placeholder:opacity-50" />
            ` : item.notes ? `
              <div class="text-[11px] text-orange-400 font-medium italic flex items-center gap-1 bg-black/10 px-2 py-1 rounded">
                📝 Nota enviada: ${item.notes}
              </div>
            ` : ''}
          </div>
        </div>
      `;
    }).join('');

    this.orderSubtotal.innerText = this.formatCurrency(totalGeneral);
    this.orderTotal.innerText = this.formatCurrency(totalGeneral);
    lucide.createIcons();
  }

 async _sendToKitchen() {
    if (!this.activeTable || this.pendingItems.length === 0) return;
    
    const newItems = this.pendingItems.filter(item => !item.isSent);
    if (newItems.length === 0) {
      this.toast.show('No hay productos nuevos para añadir', 'warning');
      return;
    }

    if (this.isSendingOrder) return;
    this.isSendingOrder = true;

    if (this.btnSendKitchen) {
      this.btnSendKitchen.disabled = true;
      this.btnSendKitchen.innerHTML = '<span class="loading-spinner"></span> Despachando...';
    }

    try {
      // Recuperamos la etiqueta que armamos en selectTable (ej: "Mesas 2 y 3")
      const labelMesas = this.activeTableDisplayLabel || `Mesa ${this.activeTable}`;

      // Armamos el payload inyectando el texto combinado en todas las variables posibles del backend
// Busca este pedazo exacto en tu función _sendToKitchen():
      const orderPayload = {
        table_id: this.activeTable,
        items: newItems.map(i => ({
          product_id: i.product_id,
          name: i.name,
          unit_price: i.unit_price,
          quantity: i.quantity,
          notes: i.notes // <--- AGREGAR ESTA LÍNEA CRÍTICA AQUÍ
        })),
        user_id: app.currentUser?.id,
        notes: `🚨 ENVIAR A: ${labelMesas.toUpperCase()} (FUSIONADAS)`,
        table_number_label: labelMesas, 
        custom_name: labelMesas
      };

      const orderResult = await this.api.createOrder(orderPayload);

      if (orderResult.success) {
        // Marchamos el pedido definitivo a la cocina
        const sendResult = await this.api.sendToKitchen(orderResult.data.id);

        if (sendResult.success) {
          this.toast.show(`¡Pedido enviado a cocina para ${labelMesas}!`);

          // Limpieza estructural del estado
          this.pendingItems = [];
          this.activeTable = null;
          this.activeOrderId = null;
          this.activeTableDisplayLabel = null;

          if (this.activeTableBadge) this.activeTableBadge.innerText = '--';
          if (this.activeOrderTitle) this.activeOrderTitle.innerText = 'Selecciona Mesa';

          await this.loadData();
          this.renderActiveOrder();
        } else {
          this.toast.show(sendResult.error || 'Error al enviar a cocina', 'error');
        }
      } else {
        this.toast.show(orderResult.error || 'Error al procesar la comanda', 'error');
      }
    } catch (error) {
      console.error(error);
      this.toast.show('Error de red al actualizar comanda', 'warning');
    } finally {
      this.isSendingOrder = false;
      if (this.btnSendKitchen) {
        this.btnSendKitchen.disabled = false;
        this.btnSendKitchen.innerHTML = '<i data-lucide="send" class="w-4 h-4"></i> Enviar Comanda';
        lucide.createIcons();
      }
    }
  }

  clearOrder() {
    this.pendingItems = [];
    this.activeOrderId = null;
    if (this.activeOrderTitle) this.activeOrderTitle.innerText = 'Nueva Comanda';
  }

async _cancelOrder() {
    if (!this.activeTable) return;

    try {
      // 1. Creamos una lista con todas las mesas que debemos liberar
      // Empezamos agregando la mesa principal actual
      let tablesToRelease = [this.activeTable]; 

      // 2. 🚨 CAPTURAR LAS MESAS SELECCIONADAS EN LA FUSIÓN ACTUAL
      // Si estabas juntando mesas en el mapa, sus IDs están en this.selectedTablesForMerge
      if (this.selectedTablesForMerge && this.selectedTablesForMerge.length > 0) {
        this.selectedTablesForMerge.forEach(tableId => {
          if (!tablesToRelease.includes(tableId)) {
            tablesToRelease.push(tableId);
          }
        });
      }

      // 3. CAPTURAR MESAS FUSIONADAS POR ORDEN EXISTENTE (Por si acaso ya tenían pedido)
      const currentTable = this.tables.find(t => t.id === this.activeTable);
      if (currentTable) {
        const activeOrderId = this.activeOrderId || currentTable.current_order_id || currentTable.order_id;
        
        this.tables.forEach(t => {
          const sharesOrder = activeOrderId && (t.current_order_id === activeOrderId || t.order_id === activeOrderId);
          const linkedToThis = t.parent_table_id === this.activeTable || currentTable.merged_table_ids?.includes(t.id);
          
          if (sharesOrder || linkedToThis) {
            if (!tablesToRelease.includes(t.id)) {
              tablesToRelease.push(t.id);
            }
          }
        });
      }

      // 4. 🟢 MANDAR LA ORDEN DE LIBERACIÓN EN LOTE A SUPABASE / API
      // Recorremos la lista completa (principal + todas las fusionadas) y las volvemos disponibles
      if (this.api && this.api.updateTableStatus) {
        for (const tableId of tablesToRelease) {
          await this.api.updateTableStatus(tableId, 'available');
          
          // Opcional: Si tu API requiere limpiar los amarres de ID en la tabla directamente, lo haces aquí
          if (this.api.updateTableParent) {
            await this.api.updateTableParent(tableId, null);
          }
        }
      }

      // Si había un borrador de orden en el servidor, lo borramos
      if (this.activeOrderId && this.api && this.api.deleteOrder) {
        await this.api.deleteOrder(this.activeOrderId);
      }

    } catch (error) {
      console.error("Error al liberar el lote de mesas fusionadas:", error);
    }

    // 5. 🧼 LIMPIEZA ABSOLUTA DE VARIABLES LOCALES
    this.pendingItems = [];
    this.activeTable = null;
    this.activeOrderId = null;
    
    // 🚨 SÚPER IMPORTANTE: Vaciamos el array de la fusión para que no se quede pegado en memoria
    if (this.selectedTablesForMerge) {
      this.selectedTablesForMerge = []; 
    }
    
    // Si manejas un estado o bandera de "modo fusión activo", apágalo aquí (ej: this.isMergingMode = false;)

    // Limpieza de textos en la pantalla
    if (this.activeOrderTitle) this.activeOrderTitle.innerText = 'Nueva Comanda';
    if (this.activeTableBadge) this.activeTableBadge.innerText = '--';

    // 6. RECARGA COMPLETA Y RENDER (Ahora todas volverán a verde)
    await this.loadData(); 
    this.renderActiveOrder();
    this.toast.show('Operación cancelada. Mesas liberadas correctamente.');
  }

  handleSelectProduct(productId) {
    if (typeof this.addToOrder === 'function') {
      this.addToOrder(productId);
    }
  }

  formatCurrency(amount) {
    return new Intl.NumberFormat('es-CL', { style: 'currency', currency: 'CLP' }).format(amount);
  }

  openDeleteModal() {
    const tableNumber = prompt('Ingrese el número de la mesa a eliminar:');
    if (!tableNumber) return;
    const table = this.tables.find(t => String(t.table_number) === String(tableNumber) || t.id === tableNumber);
    if (!table) return;

    const originalTables = [...this.tables];
    this.tables = this.tables.filter(t => t.id !== table.id);
    this.renderTables();

    this.api._request(`/api/tables/${table.id}`, { method: 'DELETE' })
      .then(result => {
        if (!result.success) {
          this.tables = originalTables;
          this.renderTables();
        }
      });
  }
}

window.WaiterView = WaiterView;