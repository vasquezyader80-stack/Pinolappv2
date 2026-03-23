# 📱 Pinol App - Food Delivery Platform

Una aplicación moderna de delivery de comida construida con React, Vite y Tailwind CSS.

## ✨ Características

- 🔐 **Autenticación multirol**: Cliente, Restaurante, Conductor, Admin
- 🛒 **Carrito de compras**: Gestión persistente con localStorage
- 📍 **Seguimiento de órdenes**: Estado en tiempo real
- 🍽️ **Catálogo de restaurantes**: Menús dinámicos
- 🚗 **Gestión de entregas**: Control de conductores
- 📊 **Dashboard administrativo**: Estadísticas y control
- 🌐 **Modo offline**: Funciona sin backend (fallback a mock data)
- 🔄 **Reintentos automáticos**: Recuperación de desconexiones
- 🚀 **Hot reload**: Desarrollo rápido con Vite

## 🚀 Inicio rápido

### Opción 1: Setup automático

**Linux/Mac:**
```bash
chmod +x setup.sh
./setup.sh
npm run dev
```

**Windows:**
```bash
setup.bat
npm run dev
```

### Opción 2: Setup manual

```bash
npm install
cp .env.example .env.local
npm run dev
```

La app estará disponible en: **http://localhost:5173** (o puerto alternativo si 5173 está ocupado)

## 🔧 Configuración

### Variables de entorno (.env.local)

```env
# Backend
VITE_API_BASE_URL=http://localhost:3000

# Timeout en ms
VITE_API_TIMEOUT=30000

# Reintentos en caso de error
VITE_MAX_RETRIES=3

# Delay entre reintentos en ms
VITE_RETRY_DELAY=1000
```

## 👥 Usuarios de demostración

### Cliente
- **Email**: client@demo.com
- **Contraseña**: demo123

### Restaurante
- **Email**: restaurant@demo.com
- **Contraseña**: demo123

### Conductor
- **Email**: driver@demo.com
- **Contraseña**: demo123

### Admin
- **Email**: admin@demo.com
- **Contraseña**: demo123

## 📁 Estructura del Proyecto

```
src/
├── components/          # Componentes reutilizables
│   ├── ConnectionMonitor.jsx
│   ├── Button.jsx
│   ├── CardFood.jsx
│   ├── CardOrder.jsx
│   ├── CardRestaurant.jsx
│   ├── MobileContainer.jsx
│   ├── Navbar.jsx
│   └── OrderStatusStepper.jsx
├── context/            # React Context (Auth, Cart)
│   ├── AuthContext.jsx
│   └── CartContext.jsx
├── pages/              # Páginas por rol
│   ├── admin/
│   ├── client/
│   ├── driver/
│   └── restaurant/
├── routes/             # Rutas y protección
│   ├── index.jsx
│   └── ProtectedRoute.jsx
├── services/           # API y servicios
│   └── api.js
├── data/              # Datos mock
│   └── mockData.js
├── App.jsx
├── main.jsx
└── style.css
```

## 🛠️ Scripts disponibles

```bash
# Desarrollo
npm run dev              # Inicia servidor en puerto 5173

# Producción
npm run build           # Compila para producción
npm run preview         # Vista previa de build

# Debugging
VITE_DEPRECATION_TRACE=1 npm run dev  # Ver deprecaciones
```

## 🔌 Conexión y API

### Sistema de reintentos
- Reintentos automáticos con **exponential backoff**
- Fallback automático a **mock data** si backend no conecta
- Monitor de conexión cada **30 segundos**
- Notificación visual en modo offline

### Endpoint de salud (opcional)
Si tu backend implementa este endpoint, el monitor lo usará:
```
GET /health
```

## 🎯 Flujos principales

### Cliente
1. Ver restaurantes disponibles
2. Seleccionar restaurante y explorar menú
3. Agregar items al carrito
4. Realizar pedido
5. Seguimiento en tiempo real

### Restaurante
1. Dashboard de órdenes
2. Cambiar estado de órdenes
3. Asignar a conductores

### Conductor
1. Dashboard de entregas
2. Aceptar/rechazar entregas
3. Actualizar estado

### Admin
1. Gestión global de órdenes
2. Estadísticas
3. Gestión de usuarios

## 🔒 Seguridad

- Rutas protegidas por rol
- Persistencia segura en localStorage
- CORS habilitado para todos los orígenes (configurable)
- Validaciones en cliente y servidor

## 📞 Soporte

Para reportar bugs o sugerencias, abre un issue en GitHub.

## 📄 Licencia

MIT

---

**Último update**: Marzo 2026
**Versión**: 1.0.0
**Estado**: ✅ Funcional y listo para producción
