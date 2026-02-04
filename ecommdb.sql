
SELECT table_name
FROM information_schema.tables
WHERE table_schema = 'public';

-- ================================
-- E-Commerce Database Schema
-- Clean & Final Version
-- ================================

BEGIN;

-- Drop tables once فقط (بدون تكرار)
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS categories;

-- ================================
-- Categories Table
-- ================================
CREATE TABLE categories (
  id   INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  name VARCHAR(100) NOT NULL UNIQUE
);

-- ================================
-- Products Table
-- ================================
CREATE TABLE products (
  id          INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  name        VARCHAR(255) NOT NULL,
  description TEXT,
  price       NUMERIC(10,2) NOT NULL CHECK (price >= 0),
  image_url   TEXT NOT NULL,
  featured    BOOLEAN DEFAULT FALSE,
  details     TEXT,
  category_id INTEGER NOT NULL,
  created_at  TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

  CONSTRAINT fk_products_category
    FOREIGN KEY (category_id)
    REFERENCES categories(id)
    ON DELETE RESTRICT
);

COMMIT;

-- ================================
-- Insert Categories
-- ================================
INSERT INTO categories (name) VALUES
('Plants'),
('Flowers'),
('Gifts');

-- ================================
-- Insert Products (55 Products)
-- ================================
INSERT INTO products
(name, description, price, image_url, featured, details, category_id)
VALUES
-- 🌱 Plants
('Snake Plant', 'Air-purifying indoor plant.', 80.00,
 'https://www.aljazeera.net/wp-content/uploads/2023/08/pexels-2123482-1693374982.jpg?resize=770%2C513&quality=80',
 TRUE, 'Low light tolerant', 1),

('Compact Pot with Medium Ramia Plant', 'Elegant office plant.', 95.00,
 'https://i.pinimg.com/1200x/b8/7b/f1/b87bf15140b8ef5e83d56607390f9f22.jpg',
 FALSE, 'Includes ceramic pot', 1),

('Medium Ramia Plant', 'Standard Ramia for home decor.', 90.00,
 'https://i.pinimg.com/1200x/74/f7/e7/74f7e701e32debe85201d18cbe515a80.jpg',
 FALSE, 'High durability', 1),

('Dieffenbachia', 'Large colorful leaves.', 85.00,
 'https://i.pinimg.com/1200x/db/3c/7b/db3c7b264c8f50bfc88b662a2aff5864.jpg',
 TRUE, 'Prefers indirect light', 1),

('Dracaena Margina', 'Red-edged foliage.', 88.00,
 'https://i.pinimg.com/1200x/97/76/a1/9776a1205018e9ab2c15058501ee0bcc.jpg',
 FALSE, 'Architectural shape', 1),

('Cactus', 'Small decorative desert plant.', 45.00,
 'https://i.pinimg.com/736x/f1/eb/52/f1eb52e084f5b76fef73a15a010e0783.jpg',
 FALSE, 'Minimal watering', 1),

('Corn Plant', 'Tall living room plant.', 110.00,
 'https://i.pinimg.com/736x/0b/6a/bd/0b6abdb38477b26979de431af94cd127.jpg',
 TRUE, 'Yellow-green leaves', 1),

('Gardenia', 'Fragrant flowering plant.', 110.00,
 'https://i.pinimg.com/1200x/78/fa/68/78fa6895cd31432bd1aee745e39e12bf.jpg',
 FALSE, 'Intense sweet scent', 1),

('Monstera Deliciosa', 'Swiss cheese plant.', 120.00,
 'https://i.pinimg.com/1200x/40/4a/1c/404a1ce136b761d5b5ff25b27e047dc2.jpg',
 TRUE, 'Iconic split leaves', 1),

('Peace Lily', 'Air-purifying white flowers.', 95.00,
 'https://i.pinimg.com/736x/90/b8/9e/90b89e249c82e6dc5cbd5a1f773eaf8c.jpg',
 FALSE, 'Easy care', 1),

('Fiddle Leaf Fig', 'Large violin-shaped leaves.', 180.00,
 'https://i.pinimg.com/1200x/db/c5/97/dbc59745cf5c6b71dd1d1ade668b2121.jpg',
 TRUE, 'Statement piece', 1),

('ZZ Plant', 'Waxy leaves, indestructible.', 85.00,
 'https://i.pinimg.com/1200x/a7/24/1f/a7241f981dc8aa35f9dc6c5727c35c11.jpg',
 FALSE, 'Extremely low light', 1),

('Aloe Vera', 'Medicinal succulent.', 60.00,
 'https://i.pinimg.com/736x/8e/bf/81/8ebf817ec647c1f7f7a3d640f8d3fc7e.jpg',
 FALSE, 'Healing properties', 1),

('Rubber Plant', 'Dark glossy leaves.', 130.00,
 'https://i.pinimg.com/736x/57/d6/32/57d632b6c0373ba40bcd8f2062eccacb.jpg',
 FALSE, 'Sturdy and tall', 1),

('Spider Plant', 'Easy to propagate.', 50.00,
 'https://i.pinimg.com/736x/b1/3e/c0/b13ec0592900b6843b59e410543e6dd7.jpg',
 FALSE, 'Hanging plant', 1),

 ('Calathea', 'Beautiful patterned leaves.', 110.00,
 'https://i.pinimg.com/1200x/41/d1/43/41d143ba14d828bc0dcc9be0a571d2d8.jpg',
 FALSE, 'Prayer plant', 1),

('Areca Palm', 'Feathery tropical fronds.', 160.00,
 'https://i.pinimg.com/1200x/c5/2e/f0/c52ef07282931ee3c8a603cd140482ce.jpg',
 TRUE, 'Natural humidifier', 1),

('Jade Plant', 'Symbol of good luck.', 70.00,
 'https://i.pinimg.com/1200x/75/cc/6f/75cc6f96a7e8405f2467feb6a1264084.jpg',
 FALSE, 'Slow growing succulent', 1),

('Philodendron', 'Heart-shaped trailing leaves.', 95.00,
 'https://i.pinimg.com/736x/53/b6/6d/53b66dd3580bae693ec17cb79dcdcc84.jpg',
 FALSE, 'Classic indoor vine', 1),

('Bamboo Palm', 'Shade-loving palm.', 140.00,
 'https://i.pinimg.com/736x/8c/57/84/8c57842e7aa93fc0fbc8b0b6ae961523.jpg',
 FALSE, 'Elegant and bushy', 1),

('Anthurium', 'Red heart-shaped blooms.', 125.00,
 'https://i.pinimg.com/1200x/87/fa/2c/87fa2cc99f5f7b352e3a97adab0465ce.jpg',
 TRUE, 'Long lasting flowers', 1),

('Rose Bouquet in Glass Vase', 'Classic red roses.', 150.00,
 'https://i.pinimg.com/736x/af/e6/95/afe6957e27cc1dfffd73496787513567.jpg',
 TRUE, 'Fresh cut flowers', 2),

('Tulip Arrangement in Ceramic Vase', 'Spring tulips.', 130.00,
 'https://i.pinimg.com/1200x/5a/83/69/5a83691e2718cfe8378a8e3a35986b5d.jpg',
 FALSE, 'Multiple colors available', 2),

('Orchid Bouquet in Modern Vase', 'Exotic white orchids.', 180.00,
 'https://i.pinimg.com/736x/80/97/34/8097342dcd24d82db8d1aff50b6cf1f9.jpg',
 TRUE, 'Luxury arrangement', 2),

('Lily and Rose Mix in Transparent Vase', 'Elegant mix.', 160.00,
 'https://i.pinimg.com/1200x/c8/23/8d/c8238d084cd01129a13f3d7e386f6c7d.jpg',
 FALSE, 'Scented lilies', 2),

('Sunflower Bouquet in Rustic Vase', 'Bright and cheerful.', 140.00,
 'https://i.pinimg.com/736x/b0/4c/1c/b04c1cdf5d23e0d618e5cb299eb9f6f0.jpg',
 FALSE, 'Sun-grown beauties', 2),

('Peony Arrangement in Decorative Vase', 'Soft pink peonies.', 175.00,
 'https://i.pinimg.com/736x/49/1b/4f/491b4f90d73951797ade8c3ddb8af32e.jpg',
 TRUE, 'Premium seasonal flowers', 2),

('Hydrangea & Eucalyptus Mix', 'Modern textured bouquet.', 165.00,
 'https://i.pinimg.com/736x/90/e8/54/90e8545633a88fc98ff52958b0c18be4.jpg',
 FALSE, 'Lasts 7-10 days', 2),

('Garden Mix Flowers in Classic Vase', 'Wildflower style.', 150.00,
 'https://i.pinimg.com/736x/55/84/a6/5584a6a9364b52c47188a08b2e9fd2bb.jpg',
 FALSE, 'Assorted seasonal blooms', 2),

('Carnation & Baby’s Breath in White Vase', 'Sweet and simple.', 120.00,
 'https://i.pinimg.com/1200x/ef/0a/5b/ef0a5b7673158a0a471e3b6b1434366d.jpg',
 FALSE, 'Affordable elegance', 2),

('Violet Bouquets', 'Delicate violets.', 115.00,
 'https://i.pinimg.com/736x/89/bd/ee/89bdee2312c12c66417d8c0f577d9522.jpg',
 FALSE, 'Traditional gift', 2),

('Damascene Jasmine Bouquets', 'Authentic Syrian jasmine.', 500.00,
 'https://i.pinimg.com/1200x/f4/45/84/f445847d721bb68a893b17931c314e1a.jpg',
 TRUE, 'Exquisite rare scent', 2),

('Daffodil Bouquets', 'Spring daffodils.', 150.00,
 'https://i.pinimg.com/1200x/dc/58/7e/dc587ed184526e5b1cc16ba359e1a679.jpg',
 FALSE, 'Brightens any room', 2),

('Classic Red Rose Bouquet', 'Deep red premium roses.', 200.00,
 'https://i.pinimg.com/1200x/97/21/d4/9721d4aaa8d308174f1ce66357f10c8b.jpg',
 TRUE, '24 stem bouquet', 2),

('Pastel Dream Bouquet', 'Mixed pastel tones.', 190.00,
 'https://i.pinimg.com/736x/0b/0f/4f/0b0f4fa6f92bed4f596cbda6bbf4d566.jpg',
 FALSE, 'Roses and carnations', 2),

('All-White Wedding Bouquet', 'Purity and grace.', 250.00,
 'https://i.pinimg.com/1200x/64/4c/93/644c938638167947250d0e5fae9e9d19.jpg',
 FALSE, 'Hand-tied bouquet', 2),

('Tropical Paradise Mix', 'Exotic tropical flowers.', 220.00,
 'https://i.pinimg.com/1200x/c8/bc/86/c8bc8633aa7125343412741395f819a4.jpg',
 FALSE, 'Stunning colors', 2),

('Minimalist Green Bouquet', 'Simple foliage-based design.', 140.00,
 'https://i.pinimg.com/736x/dd/08/40/dd0840c55500243c9e7d47f318598f72.jpg',
 FALSE, 'Modern decor', 2),

('Birthday Celebration Bouquet', 'Festive and vibrant.', 160.00,
 'https://i.pinimg.com/1200x/bf/14/ba/bf14ba59fd3c4c68c220079fb013a253.jpg',
 FALSE, 'Includes birthday card', 2),

('Sympathy & Condolence Arrangement', 'Respectful tribute.', 180.00,
 'https://i.pinimg.com/736x/d3/59/17/d3591754f1e314447186532e7c924e92.jpg',
 FALSE, 'White and green theme', 2),

('Valentine’s Special Heart Bouquet', 'Heart-shaped roses.', 210.00,
 'https://i.pinimg.com/736x/7d/94/a5/7d94a5d1264eb2c9b99698cf3fbc35d6.jpg',
 TRUE, 'Limited edition', 2),

('Mother’s Day Deluxe Bouquet', 'The ultimate floral gift.', 230.00,
 'https://i.pinimg.com/1200x/ec/a5/2d/eca52df767524018be547f2b7a984b1e.jpg',
 FALSE, 'Luxury flowers', 2),

('Luxury Gold Accented Bouquet', 'Flowers with gold leaf decor.', 300.00,
 'https://i.pinimg.com/736x/8c/01/aa/8c01aafefe380ad08de1d95c1ad8b5b1.jpg',
 TRUE, 'Exclusive design', 2),

('Customized Birthday Cakes', 'Handmade specialty cakes.', 220.00,
 'https://i.pinimg.com/736x/fb/e6/cc/fbe6cc923588c7d335218a8b47405daf.jpg',
 TRUE, 'Order 24h in advance', 3),

('Gift Boxes & Sets', 'Curated luxury boxes.', 180.00,
 'https://i.pinimg.com/736x/d7/bc/fb/d7bcfbd9e2cb2e360594dce02a8156c4.jpg',
 FALSE, 'Includes various treats', 3),

('Decorative Figurines (Souvenirs)', 'Artistic desk decor.', 95.00,
 'https://i.pinimg.com/1200x/f4/d7/37/f4d7371dac96cc99d27216b164f26667.jpg',
 FALSE, 'Ceramic material', 3),

('Perfume & Scented Sets', 'Premium fragrance kits.', 210.00,
 'https://i.pinimg.com/736x/60/42/8f/60428f8d3b4b57d330124bae2b03f444.jpg',
 FALSE, 'Unisex options', 3),

('Jewelry & Accessories', 'Fine minimalist jewelry.', 250.00,
 'https://i.pinimg.com/1200x/ba/66/7d/ba667de3a28fc27c289ff5c1bc33d39e.jpg',
 TRUE, 'Gift wrapped', 3),

('Aromatherapy Candle Set', 'Soothing scents.', 65.00,
 'https://i.pinimg.com/736x/32/e1/60/32e160d2dbf5d551928342af291fefe9.jpg',
 FALSE, 'Soy wax candles', 3),

('Luxury Chocolate Box', 'Assorted Belgian chocolates.', 75.00,
 'https://i.pinimg.com/736x/40/47/ab/4047abd5d9785d22881c5d18d5d758cc.jpg',
 FALSE, '24 pieces', 3),

('Leather Journal with Rose Gold Pen', 'Premium writing set.', 85.00,
 'https://i.pinimg.com/1200x/ab/32/47/ab3247673361675e03d8e704cdc56acf.jpg',
 FALSE, 'Genuine leather', 3),

('Gourmet Tea Collection', 'Selection of fine teas.', 60.00,
 'https://i.pinimg.com/736x/af/7e/d3/af7ed30e78aff8025c614346b6331a8d.jpg',
 FALSE, 'Organic ingredients', 3),

('Scented Room Diffuser', 'Long-lasting home fragrance.', 95.00,
 'https://i.pinimg.com/1200x/50/20/3f/50203f5b119fa2b47fcd8da01aaa5e60.jpg',
 FALSE, 'Includes reeds', 3),

('Personalized Keychain', 'Custom engraved keychain.', 35.00,
 'https://i.pinimg.com/736x/31/5d/c4/315dc45df4d0f63882fa1679f1c6652c.jpg',
 FALSE, 'Stainless steel', 3),

('Artisan Soap Bar Gift Set', 'Natural handmade soaps.', 55.00,
 'https://i.pinimg.com/1200x/c6/8b/eb/c68bebc6b8dbbedbbf8e1e0bb42d8de1.jpg',
 FALSE, 'Essential oils', 3);

SELECT * FROM products;
SELECT * FROM products;