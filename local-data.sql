--
-- PostgreSQL database dump
--

\restrict GLjRcFDaZVD69mi9SeWPcjJL843dVdwScKVsl48aI8F9SDOYNqYAK77sYhWpIxa

-- Dumped from database version 18.3
-- Dumped by pg_dump version 18.0

-- Started on 2026-09-01 14:05:06 BST

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

--
-- TOC entry 3766 (class 0 OID 18105)
-- Dependencies: 220
-- Data for Name: categories; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.categories VALUES (1, 'Meals', 'meals', 'fa-bowl-food', 1, '2026-05-21 03:03:03.081542');
INSERT INTO public.categories VALUES (2, 'Soups', 'soups', 'fa-fire-flame-curved', 2, '2026-05-21 03:03:03.081542');
INSERT INTO public.categories VALUES (3, 'Drinks', 'drinks', 'fa-wine-glass', 3, '2026-05-21 03:03:03.081542');


--
-- TOC entry 3776 (class 0 OID 18196)
-- Dependencies: 230
-- Data for Name: feedback; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.feedback VALUES (1, 'Amara Okafor', 'test1@example.com', 5, 'Absolutely incredible — the jollof rice took me straight back to Lagos. Will be back every month!', true, '2026-05-21 03:03:03.081542');
INSERT INTO public.feedback VALUES (2, 'Daniel Hughes', 'test2@example.com', 4, 'The suya skewers were perfectly spiced and the service was warm and welcoming. Loved every bite.', true, '2026-05-21 03:03:03.081542');
INSERT INTO public.feedback VALUES (3, 'Fatima Bello', 'test3@example.com', 5, 'Chi & Oma feels like home. The pepper soup was the best I have had outside of Nigeria.', true, '2026-05-21 03:03:03.081542');
INSERT INTO public.feedback VALUES (4, 'James Adeyemi', 'test4@example.com', 4, 'Great atmosphere and authentic flavours. The Chapman was so refreshing. Only wish the portions were a bit bigger!', true, '2026-05-21 03:03:03.081542');
INSERT INTO public.feedback VALUES (5, 'Sophie Clarke', 'test5@example.com', 5, 'Took my friends here for a birthday dinner and we were all blown away. The puff puff is a must-order.', true, '2026-05-21 03:03:03.081542');
INSERT INTO public.feedback VALUES (6, 'Emeka Nwosu', 'test6@example.com', 5, 'The Egusi soup was rich and perfectly seasoned. Staff were incredibly attentive. Already planning my next visit.', true, '2026-05-21 03:03:03.081542');
INSERT INTO public.feedback VALUES (7, 'Grace Osei', 'test7@example.com', 3, 'Food was tasty but we waited quite a while for our table. The banga soup made up for it though!', true, '2026-05-21 03:03:03.081542');
INSERT INTO public.feedback VALUES (8, 'Test Customer Ten', 'test10@example.com', 5, 'Thank you for the Nigerian experience in Portsmouth!! I love it.', true, '2026-05-21 03:08:58.698121');


--
-- TOC entry 3770 (class 0 OID 18146)
-- Dependencies: 224
-- Data for Name: gallery; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.gallery VALUES (1, 'images/restaurant-dining-room.jpg', 'Restaurant dining room', 1, '2026-05-21 03:03:03.081542');
INSERT INTO public.gallery VALUES (2, 'images/chef-at-the-kitchen.jpg', 'Chef at the kitchen', 2, '2026-05-21 03:03:03.081542');
INSERT INTO public.gallery VALUES (3, 'images/jollof-rice.jpg', 'Jollof rice', 3, '2026-05-21 03:03:03.081542');
INSERT INTO public.gallery VALUES (4, 'images/pepper-soup.jpg', 'Pepper soup', 4, '2026-05-21 03:03:03.081542');
INSERT INTO public.gallery VALUES (5, 'images/Suya.jpg', 'Suya skewers', 5, '2026-05-21 03:03:03.081542');
INSERT INTO public.gallery VALUES (6, 'images/puff-puff.jpg', 'Puff puff', 6, '2026-05-21 03:03:03.081542');
INSERT INTO public.gallery VALUES (7, 'images/afang-soup-and-eba.jpg', 'Afang soup and eba', 7, '2026-05-21 03:03:03.081542');
INSERT INTO public.gallery VALUES (8, 'gallery/friedrice.jpg', 'Fried rice', 8, '2026-05-21 03:03:03.081542');
INSERT INTO public.gallery VALUES (9, 'gallery/nkwobi.jpeg', 'Nkwobi', 9, '2026-05-21 03:03:03.081542');
INSERT INTO public.gallery VALUES (10, 'gallery/nigerian-food-spread.jpg', 'Nigerian food spread', 10, '2026-05-21 03:03:03.081542');
INSERT INTO public.gallery VALUES (11, 'gallery/afia-efere-soup.jpg', 'Afia efere soup', 11, '2026-05-21 03:03:03.081542');
INSERT INTO public.gallery VALUES (12, 'gallery/nigerian-food-afang.webp', 'Afang soup', 12, '2026-05-21 03:03:03.081542');
INSERT INTO public.gallery VALUES (13, 'gallery/nigerian-food-dodo.webp', 'Fried plantain', 13, '2026-05-21 03:03:03.081542');
INSERT INTO public.gallery VALUES (14, 'gallery/nigerian-foods.webp', 'Nigerian food selection', 14, '2026-05-21 03:03:03.081542');
INSERT INTO public.gallery VALUES (15, 'gallery/nigerian-cuisine.webp', 'Nigerian cuisine', 15, '2026-05-21 03:03:03.081542');


--
-- TOC entry 3768 (class 0 OID 18122)
-- Dependencies: 222
-- Data for Name: menu_items; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.menu_items VALUES (1, 1, 'Party Jollof Rice', 'Smoky, slow-cooked tomato rice with a rich blend of West African spices, served with fried plantain.', 14.99, 'images/jollof-rice.jpg', 'Jollof Rice', true, true, '2026-05-21 03:03:03.081542');
INSERT INTO public.menu_items VALUES (2, 1, 'Fried Rice & Chicken', 'Fragrant fried rice cooked with mixed vegetables and served with crispy grilled chicken.', 18.00, 'images/fried-rice-.jpg', 'Fried Rice', false, true, '2026-05-21 03:03:03.081542');
INSERT INTO public.menu_items VALUES (3, 1, 'Jollof Rice & Chicken', 'Smoky party jollof with grilled chicken and fried plantain on the side.', 18.00, 'images/jollof rice and chicken.webp', 'Jollof Rice and Chicken', false, true, '2026-05-21 03:03:03.081542');
INSERT INTO public.menu_items VALUES (6, 1, 'Puff Puff', 'Light, golden deep-fried dough balls dusted with sugar — a beloved street-food classic.', 6.00, 'images/puff-puff.jpg', 'Puff Puff', true, true, '2026-05-21 03:03:03.081542');
INSERT INTO public.menu_items VALUES (7, 2, 'Goat Pepper Soup', 'Light, fiery broth with tender goat meat and aromatic pepper soup spices.', 12.00, 'images/pepper-soup.jpg', 'Goat Pepper Soup', true, true, '2026-05-21 03:03:03.081542');
INSERT INTO public.menu_items VALUES (8, 2, 'Afang Soup & Eba', 'Afang leaves and waterleaf cooked with assorted seafood, served with eba.', 15.00, 'images/afang-soup-and-eba.jpg', 'Afang Soup and Eba', false, true, '2026-05-21 03:03:03.081542');
INSERT INTO public.menu_items VALUES (9, 2, 'Ofe Onugbu', 'Bitter leaf soup slow-cooked with oxtail, assorted meat and crayfish.', 14.00, 'images/nigerian-food-afang-soup.jpg.webp', 'Ofe Onugbu', false, true, '2026-05-21 03:03:03.081542');
INSERT INTO public.menu_items VALUES (10, 2, 'Afia Efere', 'A delicate white soup from the Efik people, cooked with fresh fish and cocoyam.', 15.00, 'images/afia efere soup sisi yemmie.JPG', 'Afia Efere', false, true, '2026-05-21 03:03:03.081542');
INSERT INTO public.menu_items VALUES (11, 2, 'Egusi Soup', 'Rich melon seed soup cooked with assorted meat, stockfish and leafy greens.', 14.00, 'images/Recipe-for-Egusi-Soup.webp', 'Egusi Soup', false, true, '2026-05-21 03:03:03.081542');
INSERT INTO public.menu_items VALUES (12, 2, 'Banga Soup', 'Palm nut soup with oxtail and banga spices, served with starch or pounded yam.', 15.00, 'images/banga-stew-ofe-akwu.webp', 'Banga Soup', false, true, '2026-05-21 03:03:03.081542');
INSERT INTO public.menu_items VALUES (13, 3, 'Zobo Royale', 'Chilled hibiscus drink infused with ginger, pineapple and a hint of cloves.', 6.00, 'images/zobo.jpg', 'Zobo Royale', false, true, '2026-05-21 03:03:03.081542');
INSERT INTO public.menu_items VALUES (15, 3, 'Palm Wine', 'Freshly tapped, lightly fermented and naturally sweet palm wine served chilled.', 8.00, 'images/palm-wine.jpg', 'Palm Wine', false, true, '2026-05-21 03:03:03.081542');
INSERT INTO public.menu_items VALUES (16, 3, 'Kunu Aya', 'A smooth, creamy tiger nut drink blended with dates and coconut.', 5.00, 'images/tiger-nut-milk.webp', 'Kunu Aya', false, true, '2026-05-21 03:03:03.081542');
INSERT INTO public.menu_items VALUES (17, 3, 'Fura da Nono', 'Chilled fermented milk blended with millet balls, ginger and spices.', 6.00, 'images/fura.jpg', 'Fura da Nono', false, true, '2026-05-21 03:03:03.081542');
INSERT INTO public.menu_items VALUES (18, 3, 'Bissap Lemonade', 'Hibiscus and lemon juice over ice with a sprig of fresh mint.', 6.00, 'images/The-Beauty-of-Bissap-Hero.png', 'Bissap Lemonade', false, true, '2026-05-21 03:03:03.081542');
INSERT INTO public.menu_items VALUES (5, 1, 'Beef Suya', 'Flame-grilled beef skewers coated in a spiced groundnut rub, served with sliced onions and tomatoes.', 13.00, 'images/Suya.jpg', 'Beef Suya Skewers', true, true, '2026-05-21 03:03:03.081542');


--
-- TOC entry 3774 (class 0 OID 18171)
-- Dependencies: 228
-- Data for Name: reservations; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.reservations VALUES (1, 'Amara', 'Okafor', 'test1@example.com', '+44 7700 900111', '2025-06-14', '7:00 PM', 2, 'Window seat if possible', 'CHI-11234', 'confirmed', '2026-05-21 03:03:03.081542');
INSERT INTO public.reservations VALUES (2, 'Daniel', 'Hughes', 'test2@example.com', '+44 7700 900222', '2025-06-15', '8:00 PM', 4, NULL, 'CHI-22345', 'confirmed', '2026-05-21 03:03:03.081542');
INSERT INTO public.reservations VALUES (3, 'Fatima', 'Bello', 'test3@example.com', '+44 7700 900333', '2025-06-16', '6:30 PM', 3, 'One guest has a nut allergy', 'CHI-33456', 'confirmed', '2026-05-21 03:03:03.081542');
INSERT INTO public.reservations VALUES (4, 'James', 'Adeyemi', 'test4@example.com', '+44 7700 900444', '2025-06-20', '9:00 PM', 6, 'Birthday celebration — surprise!', 'CHI-44567', 'confirmed', '2026-05-21 03:03:03.081542');
INSERT INTO public.reservations VALUES (5, 'Sophie', 'Clarke', 'test5@example.com', '+44 7700 900555', '2025-06-21', '7:30 PM', 2, NULL, 'CHI-55678', 'confirmed', '2026-05-21 03:03:03.081542');
INSERT INTO public.reservations VALUES (6, 'Emeka', 'Nwosu', 'test6@example.com', '+44 7700 900666', '2025-06-22', '8:30 PM', 5, 'Vegan options needed for two guests', 'CHI-66789', 'pending', '2026-05-21 03:03:03.081542');
INSERT INTO public.reservations VALUES (7, 'Grace', 'Osei', 'test7@example.com', '+44 7700 900777', '2025-06-28', '7:00 PM', 2, NULL, 'CHI-77890', 'cancelled', '2026-05-21 03:03:03.081542');
INSERT INTO public.reservations VALUES (8, 'Demo', 'Customer', 'test8@example.com', '07700900000', '2026-05-30', '6:30 PM', 5, NULL, 'CHI-99394', 'cancelled', '2026-05-21 03:07:01.39791');


--
-- TOC entry 3772 (class 0 OID 18158)
-- Dependencies: 226
-- Data for Name: time_slots; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.time_slots VALUES (1, '6:00 PM', 1, true);
INSERT INTO public.time_slots VALUES (2, '6:30 PM', 2, true);
INSERT INTO public.time_slots VALUES (3, '7:00 PM', 3, true);
INSERT INTO public.time_slots VALUES (4, '7:30 PM', 4, true);
INSERT INTO public.time_slots VALUES (5, '8:00 PM', 5, true);
INSERT INTO public.time_slots VALUES (6, '8:30 PM', 6, true);
INSERT INTO public.time_slots VALUES (7, '9:00 PM', 7, true);
INSERT INTO public.time_slots VALUES (8, '9:30 PM', 8, true);


--
-- TOC entry 3778 (class 0 OID 18213)
-- Dependencies: 232
-- Data for Name: users; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.users VALUES (1, 'Demo', 'Admin', 'admin@example.com', '$2b$10$VC.5jE7v5dvST6.HtMLuPOZ2moo6iO9M8Nu2w5PVZ93Z9rikbPPku', '07700900000', 'admin', true, NULL, '2026-05-21 03:03:03.081542');
INSERT INTO public.users VALUES (2, 'Demo', 'Customer', 'test8@example.com', '$2b$10$p2gwgg7EDDscv.lzwzCeIOhsECPwmbImj1uWj8VXUNz3AB20OjaHi', '07700900000', 'customer', true, NULL, '2026-05-21 03:03:03.081542');
INSERT INTO public.users VALUES (3, 'Test', 'Customer Nine', 'test9@example.com', '$2b$10$p2gwgg7EDDscv.lzwzCeIOhsECPwmbImj1uWj8VXUNz3AB20OjaHi', '07700900000', 'customer', true, NULL, '2026-05-21 03:10:35.185288');


--
-- TOC entry 3784 (class 0 OID 0)
-- Dependencies: 219
-- Name: categories_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.categories_id_seq', 3, true);


--
-- TOC entry 3785 (class 0 OID 0)
-- Dependencies: 229
-- Name: feedback_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.feedback_id_seq', 8, true);


--
-- TOC entry 3786 (class 0 OID 0)
-- Dependencies: 223
-- Name: gallery_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.gallery_id_seq', 15, true);


--
-- TOC entry 3787 (class 0 OID 0)
-- Dependencies: 221
-- Name: menu_items_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.menu_items_id_seq', 18, true);


--
-- TOC entry 3788 (class 0 OID 0)
-- Dependencies: 227
-- Name: reservations_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.reservations_id_seq', 8, true);


--
-- TOC entry 3789 (class 0 OID 0)
-- Dependencies: 225
-- Name: time_slots_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.time_slots_id_seq', 8, true);


--
-- TOC entry 3790 (class 0 OID 0)
-- Dependencies: 231
-- Name: users_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.users_id_seq', 3, true);


-- Completed on 2026-09-01 14:05:06 BST

--
-- PostgreSQL database dump complete
--

\unrestrict GLjRcFDaZVD69mi9SeWPcjJL843dVdwScKVsl48aI8F9SDOYNqYAK77sYhWpIxa

