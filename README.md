# 🍕 PinolApp - Aplicación de Delivery Completa

Una aplicación completa de delivery al estilo Uber Eats construida con React, Vite, Tailwind CSS y Supabase. Arquitectura modular multi-rol con sincronización en tiempo real.

## 🚀 Inicio Rápido

```bash
# Instalar dependencias
npm install

# Configurar variables de entorno
cp .env.example .env
# Editar .env con tus credenciales de Supabase

# Iniciar servidor de desarrollo
npm run dev
```

**Acceder en el navegador:**
```
http://localhost:5173/
```

## 🔧 Configuración de Supabase

### 1. Crear proyecto en Supabase
1. Ve a [supabase.com](https://supabase.com) y crea una cuenta
2. Crea un nuevo proyecto
3. Ve a Settings > API para obtener las credenciales

### 2. Variables de entorno
Crea un archivo `.env` en la raíz del proyecto:

```env
VITE_SUPABASE_URL=https://tu-proyecto.supabase.co
VITE_SUPABASE_ANON_KEY=tu-anon-key
```

### ⚠️ Importante: Fallback automático
Si no configuras las variables de Supabase, la aplicación **NO fallará**. En su lugar:
- Mostrará un mensaje de "Configuración requerida"
- Funcionará en modo demo con datos mock
- Permitirá explorar la interfaz sin funcionalidades de backend

Esto asegura que la app siempre muestre contenido, incluso en despliegues sin configuración completa.

### 3. Configurar base de datos
Ejecuta el archivo `supabase-setup.sql` en el SQL Editor de Supabase, o copia y pega el contenido.

El script incluye:
- Creación de tablas (restaurants, products, orders, order_items)
- Configuración de Row Level Security (RLS)
- Políticas de acceso
- Datos de prueba

## � Despliegue en Vercel

### 1. Preparar el proyecto
```bash
# Build de producción
npm run build

# Preview local
npm run preview
```

### 2. Configurar en Vercel
1. Ve a [vercel.com](https://vercel.com) y conecta tu repositorio
2. En Settings > Environment Variables, agrega:
   - `VITE_SUPABASE_URL`: Tu URL de Supabase
   - `VITE_SUPABASE_ANON_KEY`: Tu clave anónima de Supabase

### 3. Desplegar
Vercel detectará automáticamente la configuración de Vite y desplegará la aplicación.

## �🔐 Autenticación

La aplicación usa Supabase Auth para:
- Registro de usuarios
- Inicio de sesión
- Gestión de sesiones
- Recuperación de contraseña

## ✨ Características Principales

### 👥 **Cliente**
- 🏠 Login/Registro con Supabase Auth
- 🍽️ Exploración de restaurantes con filtros por categoría
- 📱 Detalle de restaurantes con menús interactivos
- 🛒 Carrito inteligente con persistencia
- 📦 Checkout completo con dirección y método de pago
- 📍 Seguimiento de pedidos en tiempo real

### 🍽️ **Restaurante**
- 📊 Dashboard moderno con estadísticas en tiempo real
- 📋 Gestión visual de órdenes por estado
- ✅ Flujo de estados: Pendiente → Confirmado → Preparando → Listo
- 🎨 UI intuitiva con botones de acción y colores por estado
- 📈 Métricas: órdenes totales, pendientes, preparando, listas

### 🚗 **Repartidor**
- 📊 Dashboard con estadísticas de entregas
- 📦 Visualización de pedidos disponibles para aceptar
- 🚀 Aceptación de pedidos con un clic
- 📍 Seguimiento: Recogido → En camino → Entregado
- 📞 Información de contacto del cliente
- 💰 Detalles de pago y propinas

### 🔄 **Sistema Global**
- ⚡ Sincronización en tiempo real entre módulos
- 🎯 Context API para estado global de pedidos
- 📊 Datos mock realistas con múltiples órdenes
- 🔄 Actualizaciones automáticas en todos los dashboards

## 📊 Estados de Pedidos

| Estado | Descripción | Icono | Color |
|--------|-------------|-------|-------|
| `pending` | Pedido recibido | ⏳ | Amarillo |
| `confirmed` | Confirmado por restaurante | ✅ | Azul |
| `preparing` | En preparación | 👨‍🍳 | Naranja |
| `ready` | Listo para recoger | 📦 | Verde |
| `picked_up` | Recogido por repartidor | 🚗 | Azul |
| `on_the_way` | En camino | 🛣️ | Naranja |
| `delivered` | Entregado | ✅ | Verde |

## 🛠️ Tecnologías

- **Frontend**: React 18 + Vite
- **Styling**: Tailwind CSS
- **Icons**: Lucide React
- **State Management**: Context API
- **Routing**: React Router v6
- **Build Tool**: Vite
- **Data**: Mock data (preparado para Supabase)

## 🏗️ Arquitectura

```
src/
├── components/          # Componentes reutilizables
│   ├── Navbar.jsx       # Navegación adaptativa
│   ├── MobileContainer.jsx # Contenedor móvil
│   ├── Button.jsx       # Botones estilizados
│   └── Card*.jsx        # Cards especializadas
├── context/            # Context API
│   ├── AuthContext.jsx # Autenticación
│   ├── CartContext.jsx # Carrito de compras
│   └── OrderContext.jsx # 🆕 Estado global de pedidos
├── data/              # Datos mock
│   └── mockData.js    # Restaurantes, menús, pedidos
├── pages/             # Páginas por rol
│   ├── client/        # 👥 Cliente
│   ├── restaurant/    # 🍽️ Restaurante
│   ├── driver/        # 🚗 Repartidor
│   └── admin/         # ⚙️ Administrador
├── routes/            # Configuración de rutas
└── services/          # API services
```

## 🔄 Flujo Completo de Pedidos

```
👥 Cliente
   ↓ Explora restaurantes
   ↓ Agrega al carrito
   ↓ Hace checkout
   ↓ Rastrea pedido

🍽️ Restaurante
   ↓ Recibe notificación
   ↓ Confirma pedido
   ↓ Prepara comida
   ↓ Marca como listo

🚗 Repartidor
   ↓ Ve pedido disponible
   ↓ Acepta entrega
   ↓ Recoge en restaurante
   ↓ Entrega al cliente

📱 Todos sincronizados en tiempo real
```

## 🎨 Diseño y UX

- **📱 Mobile-first**: Optimizado para dispositivos móviles
- **🎨 Uber Eats style**: Inspirado en la mejor app de delivery
- **📐 Responsive**: Funciona en desktop, tablet y móvil
- **✨ Modern UI**: Gradientes, sombras, animaciones suaves
- **🎯 UX Intuitiva**: Navegación clara, estados visuales

## 📈 Próximas Mejoras

- [ ] 🔗 Integración con Supabase/PostgreSQL
- [ ] 📲 Notificaciones push (cliente/restaurante/driver)
- [ ] ⭐ Sistema de ratings y reseñas
- [ ] 💳 Pagos integrados (Stripe/MercadoPago)
- [ ] 🗺️ Mapas GPS para tracking en tiempo real
- [ ] 💬 Chat cliente-repartidor
- [ ] 📊 Analytics avanzados para restaurantes
- [ ] 🎁 Sistema de promociones y cupones
- [ ] 📱 App móvil nativa (React Native)

## 🐛 Solución de Problemas

### Puerto ocupado
```bash
# Matar procesos en puertos 5173-5175
lsof -ti:5173 | xargs kill -9
lsof -ti:5174 | xargs kill -9
lsof -ti:5175 | xargs kill -9
```

### Limpiar cache
```bash
rm -rf node_modules/.vite
npm run dev
```

### Reset completo
```bash
rm -rf node_modules package-lock.json
npm install
npm run dev
```

## 📄 Licencia

Este proyecto es para fines educativos y de demostración.

---

**¡Disfruta tu experiencia de delivery completa!** 🚀🍕
- 💰 Ingresos y estadísticas
- 📊 Listado general de órdenes
- 🏢 Gestión de restaurantes

---

## 🛠️ Tech Stack

| Tecnología | Propósito |
|-----------|----------|
| **React 18** | UI Component Framework |
| **Vite** | Build Tool & Dev Server |
| **React Router DOM** | Client-side Routing |
| **Tailwind CSS** | Styling & Design System |
| **Lucide React** | Icons System |
| **Context API** | State Management |

---

## 📁 Estructura del Proyecto

```
src/
├── components/          # 7 componentes reutilizables
│   ├── Navbar.jsx
│   ├── Button.jsx
│   ├── CardRestaurant.jsx
│   ├── CardFood.jsx
│   ├── CardOrder.jsx
│   ├── OrderStatusStepper.jsx
│   └── MobileContainer.jsx
│
├── pages/              # Páginas por rol
│   ├── client/
│   │   ├── Landing.jsx         # Selector de rol
│   │   ├── Home.jsx            # Exploración de restaurantes
│   │   ├── DetailRestaurant.jsx # Detalle y menú
│   │   ├── Cart.jsx            # Carrito de compras
│   │   └── TrackingOrder.jsx   # Seguimiento de pedido
│   ├── restaurant/
│   │   └── Dashboard.jsx       # Panel del restaurante
│   ├── driver/
│   │   └── Dashboard.jsx       # Panel del repartidor
│   └── admin/
│       └── Dashboard.jsx       # Panel de administración
│
├── context/            # Estado Global
│   ├── AuthContext.jsx
│   └── CartContext.jsx
│
├── services/           # API Mock
│   └── api.js
│
├── data/              # Datos de demostración
│   └── mockData.js
│
├── routes/            # Sistema de rutas
│   ├── index.jsx
│   └── ProtectedRoute.jsx
│
├── App.jsx            # Componente raíz
├── main.jsx           # Entry Point
└── style.css          # Estilos globales
```

---

## 🚀 Inicio Rápido

### 1. Instalación
```bash
npm install --legacy-peer-deps
```

### 2. Ejecutar en Desarrollo
```bash
npm run dev
```

La app estará disponible en: **http://localhost:5174/**

### 3. Construir para Producción
```bash
npm run build
```

---

## 🔐 Usuarios de Demo

En la página de login, selecciona un rol para acceder:

| Rol | Usuario | Email | Ruta |
|-----|---------|-------|------|
| 👤 **Cliente** | Juan Cliente | cliente@example.com | `/home` |
| 🍽️ **Restaurante** | Pizzería El Pino | pizzeria@example.com | `/restaurant/dashboard` |
| 🚗 **Driver** | Carlos Driver | driver@example.com | `/driver/dashboard` |
| ⚙️ **Admin** | Admin Panel | admin@example.com | `/admin/dashboard` |

---

## 🎨 Colores & Diseño

- **Color Primario**: Verde `#2D5A27`
- **Color Secundario**: Dorado `#F1C40F`
- **Fondo**: Blanco/Gris claro
- **Estilo**: Moderno, tarjetas redondeadas, sombras suaves

---

## 📋 Rutas Disponibles

### Cliente
- `/` - Landing
- `/home` - Visor de restaurantes
- `/restaurante/:id` - Detalle y menú
- `/cart` - Carrito de compras
- `/pedido/:id` - Seguimiento de orden

### Restaurante
- `/restaurant/dashboard` - Dashboard

### Driver
- `/driver/dashboard` - Dashboard

### Admin
- `/admin/dashboard` - Dashboard con pestañas

---

## 💾 Mock Data

El proyecto incluye datos de prueba completamente integrados:

```javascript
// 6 Restaurantes
// - Pizzería El Pino (⭐ 4.8)
// - Burger House (⭐ 4.6)
// - Sushi King (⭐ 4.9)
// - Pollo Feliz (⭐ 4.7)
// - Pasta Mama (⭐ 4.5)
// - Tacos Tijuana (⭐ 4.4)

// Menús completos con precios
// Órdenes de ejemplo
// Usuarios por rol
```

---

## 🔧 Estado Global

### AuthContext
- Gestión de usuario actual
- Login/Logout
- Almacenamiento en localStorage

### CartContext
- Productos en carrito
- Agregar/Remover items
- Actualizar cantidades
- Persistencia en localStorage

---

## 🌐 API Mock (Listo para Supabase)

Todas las funciones de API están marcadas con:
```javascript
// TODO: Supabase integration
```

### Funciones Disponibles
- `getRestaurants()` - Obtener restaurantes
- `getRestaurantMenu(id)` - Menú de restaurante
- `getOrders(userId, restaurantId, driverId)` - Consultar órdenes
- `createOrder(data)` - Crear nueva orden
- `updateOrderStatus(orderId, newStatus)` - Cambiar estado
- `assignDriverToOrder(orderId, driverId)` - Asignar repartidor

---

## 📦 Componentes Reutilizables

### Button
```jsx
<Button variant="primary" size="lg">Click me</Button>
```
**Variantes**: primary, secondary, outline, danger  
**Tamaños**: sm, md, lg

### CardRestaurant
Muestra info del restaurante con rating y envío

### CardFood
Item de menú con opción de agregar al carrito

### OrderStatusStepper
Visualización del progreso de la orden

---

## ✅ Lo que Funciona

- ✅ Autenticación por rol completamente funcional
- ✅ Carrito con persistencia
- ✅ Crear órdenes
- ✅ Seguimiento de pedidos
- ✅ Gestión de estado (Cliente, Restaurante, Driver, Admin)
- ✅ Diseño responsive
- ✅ Hot Module Reload (HMR)
- ✅ Rutas protegidas
- ✅ Datos mock realistas

---

## 🚀 Próximos Pasos

1. **Integración Supabase**
   - Reemplazar funciones en `src/services/api.js`
   - Conectar autenticación real
   - Implementar base de datos

2. **Mejoras UI/UX**
   - Animaciones adicionales
   - Mapas para tracking
   - Notificaciones en tiempo real

3. **Funcionalidades Extra**
   - Sistema de calificaciones
   - Historial de órdenes
   - Favoritos de restaurantes
   - Cupones de descuento

---

## 📱 Responsive

- ✅ Móvil (320px+)
- ✅ Tablet (768px+)
- ✅ Desktop (1024px+)

---

## 🙋 Soporte

Para preguntas o issues, contacta con el equipo de desarrollo.

---

## 📄 Licencia

Este proyecto está bajo licencia MIT.

```
🍕 PinolApp v1.0.0
Delivery Platform - Multi-Role Architecture
```

---

**Última actualización**: Marzo 21, 2026  
**Estado**: ✅ Producción Lista (Mock Data)  
**Versión**: 1.0.0
