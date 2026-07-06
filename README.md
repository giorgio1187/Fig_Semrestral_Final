# Guía del Proyecto F.I.G. (Funcionamiento Íntegro Gastronómico)

Este proyecto consiste en un sistema de gestión gastronómica modular con una arquitectura desacoplada.

## 🛠️ Arquitectura del Sistema
* **Backend (API):** Laravel 11 + PostgreSQL (Supabase) localizado en `backend-laravel/`.
* **Frontend (SPA):** JavaScript Vanilla modular (ES6 Modules) + CSS Vanilla localizado en `frontend/`.

---

## 🚀 Requisitos e Instalación

Sigue estos pasos en orden para levantar el proyecto localmente en tu máquina de desarrollo:

### 1. Configurar el Backend (Laravel)
Navega a la carpeta del backend e instala las dependencias de PHP y configura el entorno:
\`\`\`bash
cd backend-laravel
composer install
cp .env.example .env
php artisan key:generate
\`\`\`
*(Asegúrate de configurar tus credenciales de base de datos de Supabase/PostgreSQL en el archivo `.env` recién creado antes de continuar).*

Ejecuta las migraciones y levanta el servidor local de la API:
\`\`\`bash
php artisan migrate --seed
php artisan serve
\`\`\`
El backend quedará corriendo normalmente en `http://localhost:8000`.

### 2. Configurar el Frontend
Abre una nueva terminal, navega a la carpeta del frontend e inicia el servidor de desarrollo:
\`\`\`bash
cd frontend
npm install
npm run dev
\`\`\`
El frontend estará disponible en el puerto `5173`.

---

## 💻 Módulos y Flujo de Trabajo

El sistema opera bajo tres perfiles clave de usuario:
1. **Mesero (waiter):** Administra la disposición física de las mesas, inicia sesiones de consumo y permite la fusión de mesas en tiempo real.
2. **Chef (chef):** Monitorea la pantalla de cocina (KDS), gestiona el temporizador de pedidos y cambia los estados a preparación y listo.
3. **Administrador (admin):** Controla el inventario de ingredientes, gestiona usuarios y visualiza métricas de ventas.

