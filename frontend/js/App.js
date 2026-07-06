class App {
  constructor() {
    this.api = new ApiClient('http://localhost:8000');
    this.toast = new ToastManager();
    this.viewManager = new ViewManager();
    this.currentUser = null;

    this.waiterView = null;
    this.kitchenView = null;
    this.adminView = null;
    this.eventListeners = {};

    this._bindLoginEvents();
    this._bindLogoutEvent();
    this._bindNavEvents();
    this._bindModalEvents();
    this._updateTime();

    this._restoreSession();

    setInterval(() => this._updateTime(), 1000);
  }

  _bindLoginEvents() {
    const loginForm = document.getElementById('login-form');
    if (loginForm) {
      loginForm.addEventListener('submit', async (e) => {
        e.preventDefault();
        await this._handleLogin();
      });
    }
  }

  _bindLogoutEvent() {
    const btnLogout = document.getElementById('btn-logout');
    if (btnLogout) {
      btnLogout.addEventListener('click', () => this._handleLogout());
    }
  }

  _bindNavEvents() {
    const navWaiter = document.getElementById('nav-waiter');
    const navKitchen = document.getElementById('nav-kitchen');
    const navAdmin = document.getElementById('nav-admin');

    if (navWaiter) navWaiter.addEventListener('click', () => this._switchToView('waiter'));
    if (navKitchen) navKitchen.addEventListener('click', () => this._switchToView('kitchen'));
    if (navAdmin) navAdmin.addEventListener('click', () => this._switchToView('admin'));
  }

  _bindModalEvents() {
    const modalContainer = document.getElementById('modal-container');
    if (modalContainer) {
      modalContainer.addEventListener('click', (e) => {
        if (e.target === modalContainer) {
          this.viewManager.hideModal();
        }
      });
    }
  }

  on(event, handler) {
    if (!this.eventListeners[event]) {
      this.eventListeners[event] = [];
    }
    this.eventListeners[event].push(handler);
  }

  emit(event, payload) {
    (this.eventListeners[event] || []).forEach((handler) => {
      try {
        handler(payload);
      } catch (error) {
        console.error(`Event bus error on ${event}:`, error);
      }
    });
  }

  async _handleLogin() {
    const username = document.getElementById('username').value.toLowerCase().trim();
    const password = document.getElementById('password').value;
    const errorEl = document.getElementById('login-error');
    const errorTextEl = document.getElementById('login-error-text');
    const btnLogin = document.getElementById('btn-login');

    btnLogin.disabled = true;
    btnLogin.innerHTML = '<div class="loading-spinner"></div> Iniciando...';

    try {
      const result = await this.api.login(username, password);

      if (result.success) {
        this.currentUser = result.user;
        const token = result.token;
        localStorage.setItem('auth_token', token);
        localStorage.setItem('auth_user_id', result.user.id);
        this.api.setAuthToken(token);

        if (errorEl) errorEl.classList.add('hidden');

        this.viewManager.showApp();
        this.viewManager.applyRolePermissions(this.currentUser.role);
        this.viewManager.updateHeader(this.currentUser.name, this.currentUser.role);
        this.viewManager.updateStation(this.currentUser.station || '');

        this._initializeViews();

        const defaultView = this._getDefaultViewForRole(this.currentUser.role);
        this.viewManager.switchView(defaultView);
        if (defaultView === 'kitchen' && this.kitchenView) {
          this.kitchenView._startAutoRefresh();
        }

        // Cargar datos después de renderizar la vista
        setTimeout(() => this._refreshCurrentView(), 100);

        this.toast.show(`Bienvenido, ${this.currentUser.name}`);
      } else {
        if (errorEl) errorEl.classList.remove('hidden');
        if (errorTextEl) errorTextEl.innerText = result.error || 'Credenciales inválidas';

        const form = document.getElementById('login-form');
        form.classList.add('translate-x-2');
        setTimeout(() => form.classList.remove('translate-x-2'), 100);
      }
    } catch (error) {
      console.error('Login error:', error);
      if (errorEl) errorEl.classList.remove('hidden');
      if (errorTextEl) errorTextEl.innerText = 'Error de conexión';
    } finally {
      btnLogin.disabled = false;
      btnLogin.innerHTML = '<i data-lucide="log-in" class="w-5 h-5"></i> INICIAR SESIÓN';
      lucide.createIcons();
    }
  }

  _getDefaultViewForRole(role) {
    const viewMap = {
      waiter: 'waiter',
      chef: 'kitchen',
      admin: 'waiter'
    };
    return viewMap[role] || 'waiter';
  }

  _handleLogout() {
    if (this.kitchenView) {
      this.kitchenView.stopAutoRefresh();
    }
    this.currentUser = null;
    this.api.clearAuthToken();
    localStorage.removeItem('auth_token');
    localStorage.removeItem('auth_user_id');
    document.getElementById('login-form').reset();
    this.viewManager.hideApp();
    this.toast.show('Sesión cerrada', 'info');
  }

async _restoreSession() {
    const token = localStorage.getItem('auth_token');
    const userId = localStorage.getItem('auth_user_id');

    // Si no hay token guardado, nos quedamos en el login de forma normal
    if (!token || !userId) {
      this.viewManager.switchView('login');
      return;
    }

    try {
      // 1. Inyectamos el token en el cliente de la API para que la petición vaya autorizada
      this.api.setAuthToken(token);

      // 2. Le consultamos al backend por el estado real de este usuario usando el método que ya tienes en ApiClient
      const result = await this.api.getSession(userId);

      if (result.success && result.user) {
        // 3. Si el servidor responde OK, rehidratamos la sesión del usuario
        this.currentUser = result.user;

        this.viewManager.showApp();
        this.viewManager.applyRolePermissions(this.currentUser.role);
        this.viewManager.updateHeader(this.currentUser.name, this.currentUser.role);
        this.viewManager.updateStation(this.currentUser.station || '');

        this._initializeViews();

      
        const savedView = localStorage.getItem('active_view');
        const defaultView = savedView || this._getDefaultViewForRole(this.currentUser.role);
        
        this.viewManager.switchView(defaultView);
        
        if (defaultView === 'kitchen' && this.kitchenView) {
          this.kitchenView._startAutoRefresh();
        }

        // Cargar datos de las mesas/pedidos de forma asíncrona
        setTimeout(() => this._refreshCurrentView(), 100);

        this.toast.show(`Sesión recuperada: ${this.currentUser.name}`, 'success');
      } else {
        // Si el token expiró o la base de datos lo rechazó, limpiamos el rastro corrupto
        this._handleLogout();
      }
    } catch (error) {
      console.error('Error al intentar restaurar la sesión:', error);
      // En caso de un fallo de red crítico, lo dejamos en el login por seguridad
      this.viewManager.switchView('login');
    }
  }

_initializeViews() {
    this.waiterView = new WaiterView(this.api, this.toast, this);
    this.kitchenView = new KitchenView(this.api, this.toast);
    this.adminView = new AdminView(this.api, this.toast);

    window.waiterView = this.waiterView;
    window.kitchenView = this.kitchenView;
    window.adminView = this.adminView;

    // 🚀 NUEVO: Escuchar cuando una orden se actualiza/cancela
    this.on('order-updated', async (payload) => {
      console.log("Orden modificada detectada en App.js:", payload);
      
      // Si la cocina está inicializada, obligamos a que recargue sus datos desde Laravel
      if (this.kitchenView) {
        await this.kitchenView.loadData(); // Trae las comandas activas (donde ya no vendrá la cancelada)
        if (typeof this.kitchenView.renderKDS === 'function') {
          this.kitchenView.renderKDS(); // Redibuja la pantalla de cocina limpia
        }
      }
    });

    if (this.kitchenView) {
      this.kitchenView.stopAutoRefresh();
    }
  }

  async _switchToView(viewName) {
    if (this.kitchenView) {
      this.kitchenView.stopAutoRefresh();
    }
    
    // GUARDAR LA VISTA ACTUAL PARA EL F5
    localStorage.setItem('active_view', viewName); 
    
    this.viewManager.switchView(viewName);
    if (viewName === 'kitchen' && this.kitchenView) {
      this.kitchenView._startAutoRefresh();
    }
    await this._refreshCurrentView();
  }

  async _refreshCurrentView() {
    const views = document.querySelectorAll('.view');
    for (const view of views) {
      if (!view.classList.contains('hidden')) {
        const viewId = view.id.replace('view-', '');

        if (viewId === 'waiter' && this.waiterView) {
          await this.waiterView.loadData();
        } else if (viewId === 'kitchen' && this.kitchenView) {
          await this.kitchenView.loadData();
          this.kitchenView.renderKDS();
        } else if (viewId === 'admin' && this.adminView) {
          await this.adminView.loadData();
        }
        break;
      }
    }
  }

  _updateTime() {
    const timeEl = document.getElementById('current-time');
    if (timeEl) {
      const now = new Date();
      timeEl.innerText = now.toLocaleTimeString([], { hour: '2-digit', minute: '2-digit' });
    }
  }
}

const app = new App();
window.app = app;