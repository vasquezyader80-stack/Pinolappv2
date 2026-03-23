-- Script de configuración inicial para Supabase
-- Ejecutar en el SQL Editor de Supabase

-- Crear tabla de restaurantes
CREATE TABLE IF NOT EXISTS restaurants (
  id SERIAL PRIMARY KEY,
  name VARCHAR NOT NULL,
  description TEXT,
  image VARCHAR,
  rating DECIMAL(2,1),
  delivery_time VARCHAR,
  delivery_fee DECIMAL(4,2),
  min_order DECIMAL(6,2),
  category VARCHAR,
  created_at TIMESTAMP DEFAULT NOW()
);

-- Crear tabla de productos
CREATE TABLE IF NOT EXISTS products (
  id SERIAL PRIMARY KEY,
  restaurant_id INTEGER REFERENCES restaurants(id),
  name VARCHAR NOT NULL,
  description TEXT,
  price DECIMAL(6,2) NOT NULL,
  category VARCHAR,
  created_at TIMESTAMP DEFAULT NOW()
);

-- Crear tabla de órdenes
CREATE TABLE IF NOT EXISTS orders (
  id SERIAL PRIMARY KEY,
  user_id UUID REFERENCES auth.users(id),
  restaurant_id INTEGER REFERENCES restaurants(id),
  driver_id UUID REFERENCES auth.users(id),
  total_price DECIMAL(8,2) NOT NULL,
  delivery_fee DECIMAL(4,2),
  service_fee DECIMAL(4,2),
  subtotal DECIMAL(8,2),
  delivery_address TEXT,
  payment_method VARCHAR,
  status VARCHAR DEFAULT 'pending',
  created_at TIMESTAMP DEFAULT NOW()
);

-- Crear tabla de items de orden
CREATE TABLE IF NOT EXISTS order_items (
  id SERIAL PRIMARY KEY,
  order_id INTEGER REFERENCES orders(id),
  product_id INTEGER REFERENCES products(id),
  quantity INTEGER NOT NULL,
  price DECIMAL(6,2) NOT NULL,
  created_at TIMESTAMP DEFAULT NOW()
);

-- Políticas RLS (Row Level Security)
ALTER TABLE restaurants ENABLE ROW LEVEL SECURITY;
ALTER TABLE products ENABLE ROW LEVEL SECURITY;
ALTER TABLE orders ENABLE ROW LEVEL SECURITY;
ALTER TABLE order_items ENABLE ROW LEVEL SECURITY;

-- Políticas para restaurantes (lectura pública)
DROP POLICY IF EXISTS "Restaurants are viewable by everyone" ON restaurants;
CREATE POLICY "Restaurants are viewable by everyone" ON restaurants FOR SELECT USING (true);

-- Políticas para productos (lectura pública)
DROP POLICY IF EXISTS "Products are viewable by everyone" ON products;
CREATE POLICY "Products are viewable by everyone" ON products FOR SELECT USING (true);

-- Políticas para órdenes
DROP POLICY IF EXISTS "Users can view their own orders" ON orders;
CREATE POLICY "Users can view their own orders" ON orders FOR SELECT USING (auth.uid() = user_id);

DROP POLICY IF EXISTS "Users can create their own orders" ON orders;
CREATE POLICY "Users can create their own orders" ON orders FOR INSERT WITH CHECK (auth.uid() = user_id);

DROP POLICY IF EXISTS "Users can update their own orders" ON orders;
CREATE POLICY "Users can update their own orders" ON orders FOR UPDATE USING (auth.uid() = user_id);

-- Políticas para items de orden
DROP POLICY IF EXISTS "Users can view their own order items" ON order_items;
CREATE POLICY "Users can view their own order items" ON order_items FOR SELECT USING (
  EXISTS (SELECT 1 FROM orders WHERE orders.id = order_items.order_id AND orders.user_id = auth.uid())
);

DROP POLICY IF EXISTS "Users can create their own order items" ON order_items;
CREATE POLICY "Users can create their own order items" ON order_items FOR INSERT WITH CHECK (
  EXISTS (SELECT 1 FROM orders WHERE orders.id = order_items.order_id AND orders.user_id = auth.uid())
);

-- Insertar datos de prueba
INSERT INTO restaurants (name, description, image, rating, delivery_time, delivery_fee, min_order, category) VALUES
('Pizzería El Pino', 'Las mejores pizzas de la ciudad', '🍕', 4.8, '25-35 min', 2.5, 10, 'Pizzas'),
('Burger House', 'Hamburguesas artesanales 100% carne', '🍔', 4.6, '20-30 min', 2.0, 8, 'Burgers'),
('Sushi King', 'Sushi fresco preparado al momento', '🍣', 4.9, '30-40 min', 3.5, 15, 'Sushi'),
('Pollo Feliz', 'Pollo a la brasa con papas doradas', '🍗', 4.7, '20-25 min', 1.5, 7, 'Pollos'),
('Pasta Mama', 'Pastas italianas auténticas', '🍝', 4.5, '35-45 min', 2.8, 12, 'Italianas'),
('Tacos Tijuana', 'Tacos mexicanos tradicionales', '🌮', 4.4, '15-25 min', 1.8, 6, 'Mexicana')
ON CONFLICT DO NOTHING;

-- Insertar productos de ejemplo
INSERT INTO products (restaurant_id, name, price, description, category) VALUES
(1, 'Pizza Margarita', 12.99, 'Queso y tomate', 'Pizzas'),
(1, 'Pizza Pepperoni', 14.99, 'Con pepperoni extra', 'Pizzas'),
(1, 'Pizza Cuatro Quesos', 15.99, 'Mozzarella, cheddar, azul y parmesano', 'Pizzas'),
(1, 'Refresco 2L', 4.99, 'Coca-cola o Sprite', 'Bebidas'),
(2, 'Hamburguesa Clásica', 10.99, 'Carne, queso, tomate, lechuga', 'Burgers'),
(2, 'Hamburguesa Doble', 13.99, 'Doble carne y queso', 'Burgers'),
(2, 'Papas Fritas', 3.99, 'Papas doradas y crujientes', 'Acompañamientos')
ON CONFLICT DO NOTHING;