-- DEMO DATA ONLY. These passwords are public: never use them on a live site.
-- Admin:    admin@example.com    / demo-admin-123     (/admin/admin-login.html)
-- Customer: customer@example.com / demo-customer-123  (/login.html)

--  1. CATEGORIES
INSERT INTO categories (name, slug, icon, sort_order) VALUES
  ('Meals',  'meals',  'fa-bowl-food',         1),
  ('Soups',  'soups',  'fa-fire-flame-curved', 2),
  ('Drinks', 'drinks', 'fa-wine-glass',         3);


--  2. MENU ITEMS
-- MEALS
INSERT INTO menu_items (category_id, name, description, price, img_src, img_alt, is_top_pick) VALUES
  (1, 'Party Jollof Rice',
      'Smoky, slow-cooked tomato rice with a rich blend of West African spices, served with fried plantain.',
      14.99, 'images/jollof-rice.jpg', 'Jollof Rice', TRUE),

  (1, 'Fried Rice & Chicken',
      'Fragrant fried rice cooked with mixed vegetables and served with crispy grilled chicken.',
      18.00, 'images/fried-rice-.jpg', 'Fried Rice', FALSE),

  (1, 'Jollof Rice & Chicken',
      'Smoky party jollof with grilled chicken and fried plantain on the side.',
      18.00, 'images/jollof rice and chicken.webp', 'Jollof Rice and Chicken', FALSE),

  (1, 'Suya Platter',
      'Spiced skewered beef with sliced onions, tomatoes and yaji spice blend.',
      16.00, 'images/Suya.jpg', 'Suya Platter', FALSE),

  (1, 'Beef Suya Skewers',
      'Flame-grilled beef skewers coated in a spiced groundnut rub, served with sliced onions and tomatoes.',
      13.00, 'images/Suya.jpg', 'Beef Suya Skewers', TRUE),

  (1, 'Puff Puff',
      'Light, golden deep-fried dough balls dusted with sugar — a beloved street-food classic.',
       6.00, 'images/puff-puff.jpg', 'Puff Puff', TRUE);


-- SOUPS
INSERT INTO menu_items (category_id, name, description, price, img_src, img_alt, is_top_pick) VALUES
  (2, 'Goat Pepper Soup',
      'Light, fiery broth with tender goat meat and aromatic pepper soup spices.',
      12.00, 'images/pepper-soup.jpg', 'Goat Pepper Soup', TRUE),

  (2, 'Afang Soup & Eba',
      'Afang leaves and waterleaf cooked with assorted seafood, served with eba.',
      15.00, 'images/afang-soup-and-eba.jpg', 'Afang Soup and Eba', FALSE),

  (2, 'Ofe Onugbu',
      'Bitter leaf soup slow-cooked with oxtail, assorted meat and crayfish.',
      14.00, 'images/nigerian-food-afang-soup.jpg.webp', 'Ofe Onugbu', FALSE),

  (2, 'Afia Efere',
      'A delicate white soup from the Efik people, cooked with fresh fish and cocoyam.',
      15.00, 'images/afia efere soup sisi yemmie.JPG', 'Afia Efere', FALSE),

  (2, 'Egusi Soup',
      'Rich melon seed soup cooked with assorted meat, stockfish and leafy greens.',
      14.00, 'images/Recipe-for-Egusi-Soup.webp', 'Egusi Soup', FALSE),

  (2, 'Banga Soup',
      'Palm nut soup with oxtail and banga spices, served with starch or pounded yam.',
      15.00, 'images/banga-stew-ofe-akwu.webp', 'Banga Soup', FALSE);


-- DRINKS
INSERT INTO menu_items (category_id, name, description, price, img_src, img_alt, is_top_pick) VALUES
  (3, 'Zobo Royale',
      'Chilled hibiscus drink infused with ginger, pineapple and a hint of cloves.',
       6.00, 'images/zobo.jpg', 'Zobo Royale', FALSE),

  (3, 'Chapman',
      'Classic Nigerian cocktail with Fanta, Sprite, Angostura bitters and cucumber.',
       7.00, 'images/chapman.jpg', 'Chapman', FALSE),

  (3, 'Palm Wine',
      'Freshly tapped, lightly fermented and naturally sweet palm wine served chilled.',
       8.00, 'images/palm-wine.jpg', 'Palm Wine', FALSE),

  (3, 'Kunu Aya',
      'A smooth, creamy tiger nut drink blended with dates and coconut.',
       5.00, 'images/tiger-nut-milk.webp', 'Kunu Aya', FALSE),

  (3, 'Fura da Nono',
      'Chilled fermented milk blended with millet balls, ginger and spices.',
       6.00, 'images/fura.jpg', 'Fura da Nono', FALSE),

  (3, 'Bissap Lemonade',
      'Hibiscus and lemon juice over ice with a sprig of fresh mint.',
       6.00, 'images/The-Beauty-of-Bissap-Hero.png', 'Bissap Lemonade', FALSE);


-- 3. GALLERY
INSERT INTO gallery (img_src, img_alt, sort_order) VALUES
  ('images/restaurant-dining-room.jpg',  'Restaurant dining room',   1),
  ('images/chef-at-the-kitchen.jpg',     'Chef at the kitchen',      2),
  ('images/jollof-rice.jpg',             'Jollof rice',              3),
  ('images/pepper-soup.jpg',             'Pepper soup',              4),
  ('images/Suya.jpg',                    'Suya skewers',             5),
  ('images/puff-puff.jpg',               'Puff puff',                6),
  ('images/afang-soup-and-eba.jpg',      'Afang soup and eba',       7),
  ('gallery/friedrice.jpg',              'Fried rice',               8),
  ('gallery/nkwobi.jpeg',                'Nkwobi',                   9),
  ('gallery/nigerian-food-spread.jpg',   'Nigerian food spread',    10),
  ('gallery/afia-efere-soup.jpg',        'Afia efere soup',         11),
  ('gallery/nigerian-food-afang.webp',   'Afang soup',              12),
  ('gallery/nigerian-food-dodo.webp',    'Fried plantain',          13),
  ('gallery/nigerian-foods.webp',        'Nigerian food selection', 14),
  ('gallery/nigerian-cuisine.webp',      'Nigerian cuisine',        15);


--  4. TIME SLOTS
INSERT INTO time_slots (slot_time, sort_order) VALUES
  ('6:00 PM', 1),
  ('6:30 PM', 2),
  ('7:00 PM', 3),
  ('7:30 PM', 4),
  ('8:00 PM', 5),
  ('8:30 PM', 6),
  ('9:00 PM', 7),
  ('9:30 PM', 8);


--  5. RESERVATIONS
INSERT INTO reservations
  (first_name, last_name, email, phone, reservation_date, time_slot, guests, special_requests, booking_ref, status)
VALUES
  ('Amara',  'Okafor',  'test1@example.com', '+44 7700 900111',
   '2025-06-14', '7:00 PM', 2, 'Window seat if possible',             'CHI-11234', 'confirmed'),

  ('Daniel', 'Hughes',  'test2@example.com',      '+44 7700 900222',
   '2025-06-15', '8:00 PM', 4, NULL,                                  'CHI-22345', 'confirmed'),

  ('Fatima', 'Bello',   'test3@example.com',       '+44 7700 900333',
   '2025-06-16', '6:30 PM', 3, 'One guest has a nut allergy',         'CHI-33456', 'confirmed'),

  ('James',  'Adeyemi', 'test4@example.com',        '+44 7700 900444',
   '2025-06-20', '9:00 PM', 6, 'Birthday celebration — surprise!',    'CHI-44567', 'confirmed'),

  ('Sophie', 'Clarke',  'test5@example.com',       '+44 7700 900555',
   '2025-06-21', '7:30 PM', 2, NULL,                                  'CHI-55678', 'confirmed'),

  ('Emeka',  'Nwosu',   'test6@example.com',        '+44 7700 900666',
   '2025-06-22', '8:30 PM', 5, 'Vegan options needed for two guests', 'CHI-66789', 'pending'),

  ('Grace',  'Osei',    'test7@example.com',        '+44 7700 900777',
   '2025-06-28', '7:00 PM', 2, NULL,                                  'CHI-77890', 'cancelled');


--  6. FEEDBACK
INSERT INTO feedback (name, email, rating, message) VALUES
  ('Amara Okafor',  'test1@example.com', 5,
   'Absolutely incredible — the jollof rice took me straight back to Lagos. Will be back every month!'),

  ('Daniel Hughes', 'test2@example.com',      4,
   'The suya skewers were perfectly spiced and the service was warm and welcoming. Loved every bite.'),

  ('Fatima Bello',  'test3@example.com',       5,
   'Chi & Oma feels like home. The pepper soup was the best I have had outside of Nigeria.'),

  ('James Adeyemi', 'test4@example.com',        4,
   'Great atmosphere and authentic flavours. The Chapman was so refreshing. Only wish the portions were a bit bigger!'),

  ('Sophie Clarke', 'test5@example.com',       5,
   'Took my friends here for a birthday dinner and we were all blown away. The puff puff is a must-order.'),

  ('Emeka Nwosu',   'test6@example.com',        5,
   'The Egusi soup was rich and perfectly seasoned. Staff were incredibly attentive. Already planning my next visit.'),

  ('Grace Osei',    'test7@example.com',         3,
   'Food was tasty but we waited quite a while for our table. The banga soup made up for it though!');


--  7. USERS
-- Demo logins are listed at the top of this file.

-- ADMIN USER
INSERT INTO users
(
  first_name,
  last_name,
  email,
  password_hash,
  phone,
  role
)
VALUES

(
  'Demo',
  'Admin',
  'admin@example.com',
  '$2b$10$VC.5jE7v5dvST6.HtMLuPOZ2moo6iO9M8Nu2w5PVZ93Z9rikbPPku',
  '07700900000',
  'admin'
),

(
  'Demo',
  'Customer',
  'customer@example.com',
  '$2b$10$p2gwgg7EDDscv.lzwzCeIOhsECPwmbImj1uWj8VXUNz3AB20OjaHi',
  '07700900000',
  'customer'
);
