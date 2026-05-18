-- Lyoha's Bakery TOTAL DUMP (Structure + Data)
-- Generated: 2026-05-14 15:45:57

SET FOREIGN_KEY_CHECKS = 0;

-- Structure for table: users
DROP TABLE IF EXISTS `users`;
CREATE TABLE `users` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `password` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `is_admin` tinyint(1) NOT NULL DEFAULT '0',
  `remember_token` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `users_email_unique` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Data for table: users
INSERT INTO `users` (`id`, `name`, `email`, `password`, `is_admin`, `remember_token`, `created_at`, `updated_at`) VALUES ('1', 'Test User', 'test@example.com', '$2y$12$eWsgi40bSJqGh2jmoXhZPuR/wRTn7YhWBpx8zYCj9yE0Wtn94yVCa', '1', NULL, NULL, NULL);
INSERT INTO `users` (`id`, `name`, `email`, `password`, `is_admin`, `remember_token`, `created_at`, `updated_at`) VALUES ('2', 'Влад', 'vladeslavshtoyko@gmail.com', '$2y$12$wxKJHUs2P0RpdyLAvBiWNO7iLsY6nVN8851.xWoK1ulF04HPC5p5m', '0', NULL, '2026-05-14 11:22:48', '2026-05-14 11:22:48');

-- --------------------------------------------------------

-- Structure for table: categories
DROP TABLE IF EXISTS `categories`;
CREATE TABLE `categories` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=54 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Data for table: categories
INSERT INTO `categories` (`id`, `name`, `created_at`, `updated_at`) VALUES ('1', 'Bread', '2026-05-14 10:51:12', '2026-05-14 10:51:12');
INSERT INTO `categories` (`id`, `name`, `created_at`, `updated_at`) VALUES ('2', 'White Bread', '2026-05-14 10:51:12', '2026-05-14 10:51:12');
INSERT INTO `categories` (`id`, `name`, `created_at`, `updated_at`) VALUES ('3', 'Whole Grain Bread', '2026-05-14 10:51:12', '2026-05-14 10:51:12');
INSERT INTO `categories` (`id`, `name`, `created_at`, `updated_at`) VALUES ('4', 'Baguettes', '2026-05-14 10:51:12', '2026-05-14 10:51:12');
INSERT INTO `categories` (`id`, `name`, `created_at`, `updated_at`) VALUES ('5', 'Croissants', '2026-05-14 10:51:12', '2026-05-14 10:51:12');
INSERT INTO `categories` (`id`, `name`, `created_at`, `updated_at`) VALUES ('6', 'Buns', '2026-05-14 10:51:12', '2026-05-14 10:51:12');
INSERT INTO `categories` (`id`, `name`, `created_at`, `updated_at`) VALUES ('7', 'Sweet Buns', '2026-05-14 10:51:12', '2026-05-14 10:51:12');
INSERT INTO `categories` (`id`, `name`, `created_at`, `updated_at`) VALUES ('8', 'Donuts', '2026-05-14 10:51:12', '2026-05-14 10:51:12');
INSERT INTO `categories` (`id`, `name`, `created_at`, `updated_at`) VALUES ('9', 'Bagels', '2026-05-14 10:51:12', '2026-05-14 10:51:12');
INSERT INTO `categories` (`id`, `name`, `created_at`, `updated_at`) VALUES ('10', 'Toast Bread', '2026-05-14 10:51:12', '2026-05-14 10:51:12');
INSERT INTO `categories` (`id`, `name`, `created_at`, `updated_at`) VALUES ('11', 'Ciabatta', '2026-05-14 10:51:12', '2026-05-14 10:51:12');
INSERT INTO `categories` (`id`, `name`, `created_at`, `updated_at`) VALUES ('12', 'Sourdough Bread', '2026-05-14 10:51:12', '2026-05-14 10:51:12');
INSERT INTO `categories` (`id`, `name`, `created_at`, `updated_at`) VALUES ('13', 'Cakes', '2026-05-14 10:51:12', '2026-05-14 10:51:12');
INSERT INTO `categories` (`id`, `name`, `created_at`, `updated_at`) VALUES ('14', 'Birthday Cakes', '2026-05-14 10:51:12', '2026-05-14 10:51:12');
INSERT INTO `categories` (`id`, `name`, `created_at`, `updated_at`) VALUES ('15', 'Wedding Cakes', '2026-05-14 10:51:12', '2026-05-14 10:51:12');
INSERT INTO `categories` (`id`, `name`, `created_at`, `updated_at`) VALUES ('16', 'Chocolate Cakes', '2026-05-14 10:51:12', '2026-05-14 10:51:12');
INSERT INTO `categories` (`id`, `name`, `created_at`, `updated_at`) VALUES ('17', 'Cheesecakes', '2026-05-14 10:51:12', '2026-05-14 10:51:12');
INSERT INTO `categories` (`id`, `name`, `created_at`, `updated_at`) VALUES ('18', 'Cupcakes', '2026-05-14 10:51:12', '2026-05-14 10:51:12');
INSERT INTO `categories` (`id`, `name`, `created_at`, `updated_at`) VALUES ('19', 'Muffins', '2026-05-14 10:51:12', '2026-05-14 10:51:12');
INSERT INTO `categories` (`id`, `name`, `created_at`, `updated_at`) VALUES ('20', 'Brownies', '2026-05-14 10:51:12', '2026-05-14 10:51:12');
INSERT INTO `categories` (`id`, `name`, `created_at`, `updated_at`) VALUES ('21', 'Cookies', '2026-05-14 10:51:12', '2026-05-14 10:51:12');
INSERT INTO `categories` (`id`, `name`, `created_at`, `updated_at`) VALUES ('22', 'Macarons', '2026-05-14 10:51:12', '2026-05-14 10:51:12');
INSERT INTO `categories` (`id`, `name`, `created_at`, `updated_at`) VALUES ('23', 'Tarts', '2026-05-14 10:51:12', '2026-05-14 10:51:12');
INSERT INTO `categories` (`id`, `name`, `created_at`, `updated_at`) VALUES ('24', 'Pies', '2026-05-14 10:51:12', '2026-05-14 10:51:12');
INSERT INTO `categories` (`id`, `name`, `created_at`, `updated_at`) VALUES ('25', 'Pastries', '2026-05-14 10:51:12', '2026-05-14 10:51:12');
INSERT INTO `categories` (`id`, `name`, `created_at`, `updated_at`) VALUES ('26', 'Danish Pastries', '2026-05-14 10:51:12', '2026-05-14 10:51:12');
INSERT INTO `categories` (`id`, `name`, `created_at`, `updated_at`) VALUES ('27', 'Eclairs', '2026-05-14 10:51:12', '2026-05-14 10:51:12');
INSERT INTO `categories` (`id`, `name`, `created_at`, `updated_at`) VALUES ('28', 'Strudels', '2026-05-14 10:51:12', '2026-05-14 10:51:12');
INSERT INTO `categories` (`id`, `name`, `created_at`, `updated_at`) VALUES ('29', 'Cannoli', '2026-05-14 10:51:12', '2026-05-14 10:51:12');
INSERT INTO `categories` (`id`, `name`, `created_at`, `updated_at`) VALUES ('30', 'Desserts', '2026-05-14 10:51:12', '2026-05-14 10:51:12');
INSERT INTO `categories` (`id`, `name`, `created_at`, `updated_at`) VALUES ('31', 'Puddings', '2026-05-14 10:51:12', '2026-05-14 10:51:12');
INSERT INTO `categories` (`id`, `name`, `created_at`, `updated_at`) VALUES ('32', 'Ice Cream Cakes', '2026-05-14 10:51:12', '2026-05-14 10:51:12');
INSERT INTO `categories` (`id`, `name`, `created_at`, `updated_at`) VALUES ('33', 'Fruit Desserts', '2026-05-14 10:51:12', '2026-05-14 10:51:12');
INSERT INTO `categories` (`id`, `name`, `created_at`, `updated_at`) VALUES ('34', 'Breakfast', '2026-05-14 10:51:12', '2026-05-14 10:51:12');
INSERT INTO `categories` (`id`, `name`, `created_at`, `updated_at`) VALUES ('35', 'Sandwiches', '2026-05-14 10:51:12', '2026-05-14 10:51:12');
INSERT INTO `categories` (`id`, `name`, `created_at`, `updated_at`) VALUES ('36', 'Toast Sets', '2026-05-14 10:51:12', '2026-05-14 10:51:12');
INSERT INTO `categories` (`id`, `name`, `created_at`, `updated_at`) VALUES ('37', 'Drinks', '2026-05-14 10:51:12', '2026-05-14 10:51:12');
INSERT INTO `categories` (`id`, `name`, `created_at`, `updated_at`) VALUES ('38', 'Coffee', '2026-05-14 10:51:12', '2026-05-14 10:51:12');
INSERT INTO `categories` (`id`, `name`, `created_at`, `updated_at`) VALUES ('39', 'Tea', '2026-05-14 10:51:12', '2026-05-14 10:51:12');
INSERT INTO `categories` (`id`, `name`, `created_at`, `updated_at`) VALUES ('40', 'Hot Chocolate', '2026-05-14 10:51:12', '2026-05-14 10:51:12');
INSERT INTO `categories` (`id`, `name`, `created_at`, `updated_at`) VALUES ('41', 'Fresh Juice', '2026-05-14 10:51:12', '2026-05-14 10:51:12');
INSERT INTO `categories` (`id`, `name`, `created_at`, `updated_at`) VALUES ('42', 'Seasonal Specials', '2026-05-14 10:51:12', '2026-05-14 10:51:12');
INSERT INTO `categories` (`id`, `name`, `created_at`, `updated_at`) VALUES ('43', 'Christmas Bakery', '2026-05-14 10:51:12', '2026-05-14 10:51:12');
INSERT INTO `categories` (`id`, `name`, `created_at`, `updated_at`) VALUES ('44', 'Easter Bakery', '2026-05-14 10:51:12', '2026-05-14 10:51:12');
INSERT INTO `categories` (`id`, `name`, `created_at`, `updated_at`) VALUES ('45', 'Valentine Specials', '2026-05-14 10:51:12', '2026-05-14 10:51:12');
INSERT INTO `categories` (`id`, `name`, `created_at`, `updated_at`) VALUES ('46', 'Vegan Products', '2026-05-14 10:51:12', '2026-05-14 10:51:12');
INSERT INTO `categories` (`id`, `name`, `created_at`, `updated_at`) VALUES ('47', 'Gluten Free', '2026-05-14 10:51:12', '2026-05-14 10:51:12');
INSERT INTO `categories` (`id`, `name`, `created_at`, `updated_at`) VALUES ('48', 'Sugar Free', '2026-05-14 10:51:12', '2026-05-14 10:51:12');
INSERT INTO `categories` (`id`, `name`, `created_at`, `updated_at`) VALUES ('49', 'Snacks', '2026-05-14 10:51:12', '2026-05-14 10:51:12');
INSERT INTO `categories` (`id`, `name`, `created_at`, `updated_at`) VALUES ('50', 'Pretzels', '2026-05-14 10:51:12', '2026-05-14 10:51:12');
INSERT INTO `categories` (`id`, `name`, `created_at`, `updated_at`) VALUES ('51', 'Crackers', '2026-05-14 10:51:12', '2026-05-14 10:51:12');
INSERT INTO `categories` (`id`, `name`, `created_at`, `updated_at`) VALUES ('52', 'Gift Boxes', '2026-05-14 10:51:12', '2026-05-14 10:51:12');
INSERT INTO `categories` (`id`, `name`, `created_at`, `updated_at`) VALUES ('53', 'Party Sets', '2026-05-14 10:51:12', '2026-05-14 10:51:12');

-- --------------------------------------------------------

-- Structure for table: products
DROP TABLE IF EXISTS `products`;
CREATE TABLE `products` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text COLLATE utf8mb4_unicode_ci,
  `price` decimal(10,2) NOT NULL DEFAULT '0.00',
  `weight` double(8,2) NOT NULL DEFAULT '0.00',
  `height` double(8,2) NOT NULL DEFAULT '0.00',
  `category_id` bigint unsigned NOT NULL,
  `image_path` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `stock` int NOT NULL DEFAULT '0',
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `products_category_id_foreign` (`category_id`),
  CONSTRAINT `products_category_id_foreign` FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=91 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Data for table: products
INSERT INTO `products` (`id`, `name`, `description`, `price`, `weight`, `height`, `category_id`, `image_path`, `stock`, `is_active`, `created_at`, `updated_at`) VALUES ('1', 'French Baguette', 'Classic crispy baguette.', '45.00', '0.3', '35', '4', 'products/default.jpg', '24', '1', '2026-05-14 10:51:12', '2026-05-14 14:33:16');
INSERT INTO `products` (`id`, `name`, `description`, `price`, `weight`, `height`, `category_id`, `image_path`, `stock`, `is_active`, `created_at`, `updated_at`) VALUES ('2', 'Butter Croissant', 'Fresh buttery croissant.', '38.00', '0.12', '8', '5', 'products/default.jpg', '35', '1', '2026-05-14 10:51:12', '2026-05-14 14:33:29');
INSERT INTO `products` (`id`, `name`, `description`, `price`, `weight`, `height`, `category_id`, `image_path`, `stock`, `is_active`, `created_at`, `updated_at`) VALUES ('3', 'Chocolate Croissant', 'Croissant with chocolate filling.', '42.00', '0.14', '8', '5', 'products/default.jpg', '46', '1', '2026-05-14 10:51:12', '2026-05-14 14:33:29');
INSERT INTO `products` (`id`, `name`, `description`, `price`, `weight`, `height`, `category_id`, `image_path`, `stock`, `is_active`, `created_at`, `updated_at`) VALUES ('4', 'Whole Grain Bread', 'Healthy whole grain loaf.', '52.00', '0.6', '14', '3', 'products/default.jpg', '34', '1', '2026-05-14 10:51:12', '2026-05-14 14:33:36');
INSERT INTO `products` (`id`, `name`, `description`, `price`, `weight`, `height`, `category_id`, `image_path`, `stock`, `is_active`, `created_at`, `updated_at`) VALUES ('5', 'White Bread', 'Soft traditional bread.', '39.00', '0.55', '13', '2', 'products/default.jpg', '45', '1', '2026-05-14 10:51:12', '2026-05-14 14:33:52');
INSERT INTO `products` (`id`, `name`, `description`, `price`, `weight`, `height`, `category_id`, `image_path`, `stock`, `is_active`, `created_at`, `updated_at`) VALUES ('6', 'Ciabatta', 'Italian style bread.', '48.00', '0.45', '10', '11', 'products/default.jpg', '40', '1', '2026-05-14 10:51:12', '2026-05-14 10:51:12');
INSERT INTO `products` (`id`, `name`, `description`, `price`, `weight`, `height`, `category_id`, `image_path`, `stock`, `is_active`, `created_at`, `updated_at`) VALUES ('7', 'Sourdough Bread', 'Natural fermented bread.', '58.00', '0.7', '16', '12', 'products/default.jpg', '43', '1', '2026-05-14 10:51:12', '2026-05-14 14:33:52');
INSERT INTO `products` (`id`, `name`, `description`, `price`, `weight`, `height`, `category_id`, `image_path`, `stock`, `is_active`, `created_at`, `updated_at`) VALUES ('8', 'Bagel Classic', 'Soft bagel.', '25.00', '0.11', '6', '9', 'products/default.jpg', '49', '1', '2026-05-14 10:51:12', '2026-05-14 10:51:12');
INSERT INTO `products` (`id`, `name`, `description`, `price`, `weight`, `height`, `category_id`, `image_path`, `stock`, `is_active`, `created_at`, `updated_at`) VALUES ('9', 'Sesame Bagel', 'Bagel with sesame.', '27.00', '0.12', '6', '9', 'products/default.jpg', '36', '1', '2026-05-14 10:51:12', '2026-05-14 10:51:12');
INSERT INTO `products` (`id`, `name`, `description`, `price`, `weight`, `height`, `category_id`, `image_path`, `stock`, `is_active`, `created_at`, `updated_at`) VALUES ('10', 'Cinnamon Roll', 'Sweet cinnamon pastry.', '44.00', '0.16', '7', '7', 'products/default.jpg', '24', '1', '2026-05-14 10:51:12', '2026-05-14 10:51:12');
INSERT INTO `products` (`id`, `name`, `description`, `price`, `weight`, `height`, `category_id`, `image_path`, `stock`, `is_active`, `created_at`, `updated_at`) VALUES ('11', 'Vanilla Muffin', 'Soft vanilla muffin.', '32.00', '0.13', '7', '19', 'products/default.jpg', '25', '1', '2026-05-14 10:51:12', '2026-05-14 10:51:12');
INSERT INTO `products` (`id`, `name`, `description`, `price`, `weight`, `height`, `category_id`, `image_path`, `stock`, `is_active`, `created_at`, `updated_at`) VALUES ('12', 'Blueberry Muffin', 'Muffin with blueberries.', '36.00', '0.14', '7', '19', 'products/default.jpg', '49', '1', '2026-05-14 10:51:12', '2026-05-14 10:51:12');
INSERT INTO `products` (`id`, `name`, `description`, `price`, `weight`, `height`, `category_id`, `image_path`, `stock`, `is_active`, `created_at`, `updated_at`) VALUES ('13', 'Chocolate Muffin', 'Chocolate rich muffin.', '38.00', '0.14', '7', '19', 'products/default.jpg', '28', '1', '2026-05-14 10:51:12', '2026-05-14 10:51:12');
INSERT INTO `products` (`id`, `name`, `description`, `price`, `weight`, `height`, `category_id`, `image_path`, `stock`, `is_active`, `created_at`, `updated_at`) VALUES ('14', 'Donut Sugar', 'Sugar glazed donut.', '30.00', '0.12', '6', '8', 'products/default.jpg', '30', '1', '2026-05-14 10:51:12', '2026-05-14 10:51:12');
INSERT INTO `products` (`id`, `name`, `description`, `price`, `weight`, `height`, `category_id`, `image_path`, `stock`, `is_active`, `created_at`, `updated_at`) VALUES ('15', 'Donut Chocolate', 'Chocolate donut.', '34.00', '0.13', '6', '8', 'products/default.jpg', '43', '1', '2026-05-14 10:51:12', '2026-05-14 10:51:12');
INSERT INTO `products` (`id`, `name`, `description`, `price`, `weight`, `height`, `category_id`, `image_path`, `stock`, `is_active`, `created_at`, `updated_at`) VALUES ('16', 'Pretzel Salted', 'German salted pretzel.', '29.00', '0.15', '8', '50', 'products/default.jpg', '14', '1', '2026-05-14 10:51:12', '2026-05-14 10:51:12');
INSERT INTO `products` (`id`, `name`, `description`, `price`, `weight`, `height`, `category_id`, `image_path`, `stock`, `is_active`, `created_at`, `updated_at`) VALUES ('17', 'Pretzel Cheese', 'Pretzel with cheese.', '35.00', '0.17', '8', '50', 'products/default.jpg', '42', '1', '2026-05-14 10:51:12', '2026-05-14 10:51:12');
INSERT INTO `products` (`id`, `name`, `description`, `price`, `weight`, `height`, `category_id`, `image_path`, `stock`, `is_active`, `created_at`, `updated_at`) VALUES ('18', 'Apple Pie Slice', 'Fresh apple pie slice.', '49.00', '0.18', '5', '24', 'products/default.jpg', '26', '1', '2026-05-14 10:51:12', '2026-05-14 10:51:12');
INSERT INTO `products` (`id`, `name`, `description`, `price`, `weight`, `height`, `category_id`, `image_path`, `stock`, `is_active`, `created_at`, `updated_at`) VALUES ('19', 'Cherry Pie Slice', 'Cherry pie slice.', '52.00', '0.18', '5', '24', 'products/default.jpg', '43', '1', '2026-05-14 10:51:12', '2026-05-14 10:51:12');
INSERT INTO `products` (`id`, `name`, `description`, `price`, `weight`, `height`, `category_id`, `image_path`, `stock`, `is_active`, `created_at`, `updated_at`) VALUES ('20', 'Pumpkin Pie Slice', 'Seasonal pumpkin pie.', '54.00', '0.18', '5', '24', 'products/default.jpg', '14', '1', '2026-05-14 10:51:12', '2026-05-14 10:51:12');
INSERT INTO `products` (`id`, `name`, `description`, `price`, `weight`, `height`, `category_id`, `image_path`, `stock`, `is_active`, `created_at`, `updated_at`) VALUES ('21', 'Cheesecake Classic', 'Creamy cheesecake.', '75.00', '0.2', '6', '17', 'products/default.jpg', '30', '1', '2026-05-14 10:51:12', '2026-05-14 10:51:12');
INSERT INTO `products` (`id`, `name`, `description`, `price`, `weight`, `height`, `category_id`, `image_path`, `stock`, `is_active`, `created_at`, `updated_at`) VALUES ('22', 'Strawberry Cheesecake', 'Cheesecake with strawberries.', '82.00', '0.22', '6', '17', 'products/default.jpg', '32', '1', '2026-05-14 10:51:12', '2026-05-14 10:51:12');
INSERT INTO `products` (`id`, `name`, `description`, `price`, `weight`, `height`, `category_id`, `image_path`, `stock`, `is_active`, `created_at`, `updated_at`) VALUES ('23', 'Chocolate Cake Slice', 'Chocolate layered cake.', '68.00', '0.19', '8', '13', 'products/default.jpg', '46', '1', '2026-05-14 10:51:12', '2026-05-14 10:51:12');
INSERT INTO `products` (`id`, `name`, `description`, `price`, `weight`, `height`, `category_id`, `image_path`, `stock`, `is_active`, `created_at`, `updated_at`) VALUES ('24', 'Red Velvet Slice', 'Red velvet cake slice.', '72.00', '0.2', '8', '13', 'products/default.jpg', '47', '1', '2026-05-14 10:51:12', '2026-05-14 10:51:12');
INSERT INTO `products` (`id`, `name`, `description`, `price`, `weight`, `height`, `category_id`, `image_path`, `stock`, `is_active`, `created_at`, `updated_at`) VALUES ('25', 'Carrot Cake Slice', 'Moist carrot cake.', '64.00', '0.19', '8', '13', 'products/default.jpg', '37', '1', '2026-05-14 10:51:12', '2026-05-14 10:51:12');
INSERT INTO `products` (`id`, `name`, `description`, `price`, `weight`, `height`, `category_id`, `image_path`, `stock`, `is_active`, `created_at`, `updated_at`) VALUES ('26', 'Brownie Classic', 'Chocolate brownie.', '41.00', '0.11', '4', '20', 'products/default.jpg', '24', '1', '2026-05-14 10:51:12', '2026-05-14 10:51:12');
INSERT INTO `products` (`id`, `name`, `description`, `price`, `weight`, `height`, `category_id`, `image_path`, `stock`, `is_active`, `created_at`, `updated_at`) VALUES ('27', 'Walnut Brownie', 'Brownie with walnuts.', '45.00', '0.12', '4', '20', 'products/default.jpg', '13', '1', '2026-05-14 10:51:12', '2026-05-14 10:51:12');
INSERT INTO `products` (`id`, `name`, `description`, `price`, `weight`, `height`, `category_id`, `image_path`, `stock`, `is_active`, `created_at`, `updated_at`) VALUES ('28', 'Macaron Vanilla', 'French macaron.', '26.00', '0.03', '3', '22', 'products/default.jpg', '16', '1', '2026-05-14 10:51:12', '2026-05-14 10:51:12');
INSERT INTO `products` (`id`, `name`, `description`, `price`, `weight`, `height`, `category_id`, `image_path`, `stock`, `is_active`, `created_at`, `updated_at`) VALUES ('29', 'Macaron Pistachio', 'Pistachio macaron.', '28.00', '0.03', '3', '22', 'products/default.jpg', '18', '1', '2026-05-14 10:51:12', '2026-05-14 10:51:12');
INSERT INTO `products` (`id`, `name`, `description`, `price`, `weight`, `height`, `category_id`, `image_path`, `stock`, `is_active`, `created_at`, `updated_at`) VALUES ('30', 'Macaron Raspberry', 'Raspberry macaron.', '28.00', '0.03', '3', '22', 'products/default.jpg', '6', '1', '2026-05-14 10:51:12', '2026-05-14 10:51:12');
INSERT INTO `products` (`id`, `name`, `description`, `price`, `weight`, `height`, `category_id`, `image_path`, `stock`, `is_active`, `created_at`, `updated_at`) VALUES ('31', 'Cookie Chocolate Chip', 'Classic cookie.', '24.00', '0.08', '2', '21', 'products/default.jpg', '37', '1', '2026-05-14 10:51:12', '2026-05-14 10:51:12');
INSERT INTO `products` (`id`, `name`, `description`, `price`, `weight`, `height`, `category_id`, `image_path`, `stock`, `is_active`, `created_at`, `updated_at`) VALUES ('32', 'Cookie Oatmeal', 'Healthy oatmeal cookie.', '22.00', '0.08', '2', '21', 'products/default.jpg', '36', '1', '2026-05-14 10:51:12', '2026-05-14 10:51:12');
INSERT INTO `products` (`id`, `name`, `description`, `price`, `weight`, `height`, `category_id`, `image_path`, `stock`, `is_active`, `created_at`, `updated_at`) VALUES ('33', 'Cookie Peanut', 'Peanut cookie.', '25.00', '0.08', '2', '21', 'products/default.jpg', '43', '1', '2026-05-14 10:51:12', '2026-05-14 10:51:12');
INSERT INTO `products` (`id`, `name`, `description`, `price`, `weight`, `height`, `category_id`, `image_path`, `stock`, `is_active`, `created_at`, `updated_at`) VALUES ('34', 'Eclair Vanilla', 'Vanilla eclair.', '46.00', '0.15', '5', '27', 'products/default.jpg', '25', '1', '2026-05-14 10:51:12', '2026-05-14 10:51:12');
INSERT INTO `products` (`id`, `name`, `description`, `price`, `weight`, `height`, `category_id`, `image_path`, `stock`, `is_active`, `created_at`, `updated_at`) VALUES ('35', 'Eclair Chocolate', 'Chocolate eclair.', '48.00', '0.15', '5', '27', 'products/default.jpg', '49', '1', '2026-05-14 10:51:12', '2026-05-14 10:51:12');
INSERT INTO `products` (`id`, `name`, `description`, `price`, `weight`, `height`, `category_id`, `image_path`, `stock`, `is_active`, `created_at`, `updated_at`) VALUES ('36', 'Strudel Apple', 'Apple strudel.', '57.00', '0.21', '6', '28', 'products/default.jpg', '42', '1', '2026-05-14 10:51:12', '2026-05-14 10:51:12');
INSERT INTO `products` (`id`, `name`, `description`, `price`, `weight`, `height`, `category_id`, `image_path`, `stock`, `is_active`, `created_at`, `updated_at`) VALUES ('37', 'Strudel Cherry', 'Cherry strudel.', '59.00', '0.21', '6', '28', 'products/default.jpg', '44', '1', '2026-05-14 10:51:12', '2026-05-14 10:51:12');
INSERT INTO `products` (`id`, `name`, `description`, `price`, `weight`, `height`, `category_id`, `image_path`, `stock`, `is_active`, `created_at`, `updated_at`) VALUES ('38', 'Cannoli Ricotta', 'Italian cannoli.', '53.00', '0.12', '5', '29', 'products/default.jpg', '34', '1', '2026-05-14 10:51:12', '2026-05-14 10:51:12');
INSERT INTO `products` (`id`, `name`, `description`, `price`, `weight`, `height`, `category_id`, `image_path`, `stock`, `is_active`, `created_at`, `updated_at`) VALUES ('39', 'Cupcake Vanilla', 'Vanilla cupcake.', '33.00', '0.1', '6', '18', 'products/default.jpg', '20', '1', '2026-05-14 10:51:12', '2026-05-14 10:51:12');
INSERT INTO `products` (`id`, `name`, `description`, `price`, `weight`, `height`, `category_id`, `image_path`, `stock`, `is_active`, `created_at`, `updated_at`) VALUES ('40', 'Cupcake Chocolate', 'Chocolate cupcake.', '35.00', '0.1', '6', '18', 'products/default.jpg', '22', '1', '2026-05-14 10:51:12', '2026-05-14 10:51:12');
INSERT INTO `products` (`id`, `name`, `description`, `price`, `weight`, `height`, `category_id`, `image_path`, `stock`, `is_active`, `created_at`, `updated_at`) VALUES ('41', 'Cupcake Strawberry', 'Berry cupcake.', '36.00', '0.1', '6', '18', 'products/default.jpg', '7', '1', '2026-05-14 10:51:12', '2026-05-14 10:51:12');
INSERT INTO `products` (`id`, `name`, `description`, `price`, `weight`, `height`, `category_id`, `image_path`, `stock`, `is_active`, `created_at`, `updated_at`) VALUES ('42', 'Wedding Cake Small', 'Elegant wedding cake.', '850.00', '2.5', '25', '15', 'products/default.jpg', '38', '1', '2026-05-14 10:51:12', '2026-05-14 10:51:12');
INSERT INTO `products` (`id`, `name`, `description`, `price`, `weight`, `height`, `category_id`, `image_path`, `stock`, `is_active`, `created_at`, `updated_at`) VALUES ('43', 'Birthday Cake Chocolate', 'Birthday chocolate cake.', '620.00', '1.8', '18', '14', 'products/default.jpg', '46', '1', '2026-05-14 10:51:12', '2026-05-14 10:51:12');
INSERT INTO `products` (`id`, `name`, `description`, `price`, `weight`, `height`, `category_id`, `image_path`, `stock`, `is_active`, `created_at`, `updated_at`) VALUES ('44', 'Birthday Cake Vanilla', 'Birthday vanilla cake.', '590.00', '1.8', '18', '14', 'products/default.jpg', '34', '1', '2026-05-14 10:51:12', '2026-05-14 10:51:12');
INSERT INTO `products` (`id`, `name`, `description`, `price`, `weight`, `height`, `category_id`, `image_path`, `stock`, `is_active`, `created_at`, `updated_at`) VALUES ('45', 'Fruit Tart', 'Fresh fruit tart.', '78.00', '0.2', '4', '23', 'products/default.jpg', '14', '1', '2026-05-14 10:51:12', '2026-05-14 10:51:12');
INSERT INTO `products` (`id`, `name`, `description`, `price`, `weight`, `height`, `category_id`, `image_path`, `stock`, `is_active`, `created_at`, `updated_at`) VALUES ('46', 'Lemon Tart', 'Tangy lemon tart.', '74.00', '0.2', '4', '23', 'products/default.jpg', '26', '1', '2026-05-14 10:51:12', '2026-05-14 10:51:12');
INSERT INTO `products` (`id`, `name`, `description`, `price`, `weight`, `height`, `category_id`, `image_path`, `stock`, `is_active`, `created_at`, `updated_at`) VALUES ('47', 'Pudding Vanilla', 'Soft vanilla pudding.', '39.00', '0.18', '6', '31', 'products/default.jpg', '42', '1', '2026-05-14 10:51:12', '2026-05-14 10:51:12');
INSERT INTO `products` (`id`, `name`, `description`, `price`, `weight`, `height`, `category_id`, `image_path`, `stock`, `is_active`, `created_at`, `updated_at`) VALUES ('48', 'Chocolate Pudding', 'Chocolate pudding.', '42.00', '0.18', '6', '31', 'products/default.jpg', '22', '1', '2026-05-14 10:51:12', '2026-05-14 10:51:12');
INSERT INTO `products` (`id`, `name`, `description`, `price`, `weight`, `height`, `category_id`, `image_path`, `stock`, `is_active`, `created_at`, `updated_at`) VALUES ('49', 'Granola Bar', 'Healthy snack bar.', '27.00', '0.06', '2', '49', 'products/default.jpg', '11', '1', '2026-05-14 10:51:12', '2026-05-14 10:51:12');
INSERT INTO `products` (`id`, `name`, `description`, `price`, `weight`, `height`, `category_id`, `image_path`, `stock`, `is_active`, `created_at`, `updated_at`) VALUES ('50', 'Cracker Cheese', 'Crunchy cheese crackers.', '31.00', '0.09', '2', '51', 'products/default.jpg', '10', '1', '2026-05-14 10:51:12', '2026-05-14 10:51:12');
INSERT INTO `products` (`id`, `name`, `description`, `price`, `weight`, `height`, `category_id`, `image_path`, `stock`, `is_active`, `created_at`, `updated_at`) VALUES ('51', 'Cracker Salted', 'Salted crackers.', '29.00', '0.09', '2', '51', 'products/default.jpg', '10', '1', '2026-05-14 10:51:12', '2026-05-14 10:51:12');
INSERT INTO `products` (`id`, `name`, `description`, `price`, `weight`, `height`, `category_id`, `image_path`, `stock`, `is_active`, `created_at`, `updated_at`) VALUES ('52', 'Sandwich Ham', 'Ham sandwich.', '64.00', '0.25', '7', '35', 'products/default.jpg', '7', '1', '2026-05-14 10:51:12', '2026-05-14 10:51:12');
INSERT INTO `products` (`id`, `name`, `description`, `price`, `weight`, `height`, `category_id`, `image_path`, `stock`, `is_active`, `created_at`, `updated_at`) VALUES ('53', 'Sandwich Chicken', 'Chicken sandwich.', '68.00', '0.27', '7', '35', 'products/default.jpg', '16', '1', '2026-05-14 10:51:12', '2026-05-14 10:51:12');
INSERT INTO `products` (`id`, `name`, `description`, `price`, `weight`, `height`, `category_id`, `image_path`, `stock`, `is_active`, `created_at`, `updated_at`) VALUES ('54', 'Sandwich Veggie', 'Vegetable sandwich.', '59.00', '0.24', '7', '35', 'products/default.jpg', '18', '1', '2026-05-14 10:51:12', '2026-05-14 10:51:12');
INSERT INTO `products` (`id`, `name`, `description`, `price`, `weight`, `height`, `category_id`, `image_path`, `stock`, `is_active`, `created_at`, `updated_at`) VALUES ('55', 'Toast Set Classic', 'Toast breakfast set.', '82.00', '0.32', '6', '36', 'products/default.jpg', '11', '1', '2026-05-14 10:51:12', '2026-05-14 10:51:12');
INSERT INTO `products` (`id`, `name`, `description`, `price`, `weight`, `height`, `category_id`, `image_path`, `stock`, `is_active`, `created_at`, `updated_at`) VALUES ('56', 'Toast Set Premium', 'Premium breakfast set.', '99.00', '0.35', '6', '36', 'products/default.jpg', '5', '1', '2026-05-14 10:51:12', '2026-05-14 10:51:12');
INSERT INTO `products` (`id`, `name`, `description`, `price`, `weight`, `height`, `category_id`, `image_path`, `stock`, `is_active`, `created_at`, `updated_at`) VALUES ('57', 'Espresso', 'Strong coffee shot.', '28.00', '0.05', '6', '38', 'products/default.jpg', '50', '1', '2026-05-14 10:51:12', '2026-05-14 10:51:12');
INSERT INTO `products` (`id`, `name`, `description`, `price`, `weight`, `height`, `category_id`, `image_path`, `stock`, `is_active`, `created_at`, `updated_at`) VALUES ('58', 'Americano', 'Black coffee.', '34.00', '0.25', '10', '38', 'products/default.jpg', '43', '1', '2026-05-14 10:51:12', '2026-05-14 10:51:12');
INSERT INTO `products` (`id`, `name`, `description`, `price`, `weight`, `height`, `category_id`, `image_path`, `stock`, `is_active`, `created_at`, `updated_at`) VALUES ('59', 'Cappuccino', 'Milk coffee.', '46.00', '0.3', '10', '38', 'products/default.jpg', '39', '1', '2026-05-14 10:51:12', '2026-05-14 10:51:12');
INSERT INTO `products` (`id`, `name`, `description`, `price`, `weight`, `height`, `category_id`, `image_path`, `stock`, `is_active`, `created_at`, `updated_at`) VALUES ('60', 'Latte', 'Smooth latte.', '49.00', '0.35', '12', '38', 'products/default.jpg', '48', '1', '2026-05-14 10:51:12', '2026-05-14 10:51:12');
INSERT INTO `products` (`id`, `name`, `description`, `price`, `weight`, `height`, `category_id`, `image_path`, `stock`, `is_active`, `created_at`, `updated_at`) VALUES ('61', 'Mocha', 'Chocolate coffee.', '52.00', '0.35', '12', '38', 'products/default.jpg', '21', '1', '2026-05-14 10:51:12', '2026-05-14 10:51:12');
INSERT INTO `products` (`id`, `name`, `description`, `price`, `weight`, `height`, `category_id`, `image_path`, `stock`, `is_active`, `created_at`, `updated_at`) VALUES ('62', 'Flat White', 'Flat white coffee.', '47.00', '0.28', '10', '38', 'products/default.jpg', '26', '1', '2026-05-14 10:51:12', '2026-05-14 10:51:12');
INSERT INTO `products` (`id`, `name`, `description`, `price`, `weight`, `height`, `category_id`, `image_path`, `stock`, `is_active`, `created_at`, `updated_at`) VALUES ('63', 'Hot Chocolate', 'Rich hot chocolate.', '44.00', '0.3', '10', '40', 'products/default.jpg', '36', '1', '2026-05-14 10:51:12', '2026-05-14 10:51:12');
INSERT INTO `products` (`id`, `name`, `description`, `price`, `weight`, `height`, `category_id`, `image_path`, `stock`, `is_active`, `created_at`, `updated_at`) VALUES ('64', 'Green Tea', 'Fresh tea.', '26.00', '0.25', '10', '39', 'products/default.jpg', '7', '1', '2026-05-14 10:51:12', '2026-05-14 10:51:12');
INSERT INTO `products` (`id`, `name`, `description`, `price`, `weight`, `height`, `category_id`, `image_path`, `stock`, `is_active`, `created_at`, `updated_at`) VALUES ('65', 'Black Tea', 'Classic black tea.', '24.00', '0.25', '10', '39', 'products/default.jpg', '12', '1', '2026-05-14 10:51:12', '2026-05-14 10:51:12');
INSERT INTO `products` (`id`, `name`, `description`, `price`, `weight`, `height`, `category_id`, `image_path`, `stock`, `is_active`, `created_at`, `updated_at`) VALUES ('66', 'Orange Juice', 'Fresh orange juice.', '39.00', '0.3', '12', '41', 'products/default.jpg', '50', '1', '2026-05-14 10:51:12', '2026-05-14 10:51:12');
INSERT INTO `products` (`id`, `name`, `description`, `price`, `weight`, `height`, `category_id`, `image_path`, `stock`, `is_active`, `created_at`, `updated_at`) VALUES ('67', 'Apple Juice', 'Fresh apple juice.', '37.00', '0.3', '12', '41', 'products/default.jpg', '12', '1', '2026-05-14 10:51:12', '2026-05-14 10:51:12');
INSERT INTO `products` (`id`, `name`, `description`, `price`, `weight`, `height`, `category_id`, `image_path`, `stock`, `is_active`, `created_at`, `updated_at`) VALUES ('68', 'Croissant Almond', 'Croissant with almonds.', '45.00', '0.15', '8', '5', 'products/default.jpg', '32', '1', '2026-05-14 10:51:12', '2026-05-14 14:33:29');
INSERT INTO `products` (`id`, `name`, `description`, `price`, `weight`, `height`, `category_id`, `image_path`, `stock`, `is_active`, `created_at`, `updated_at`) VALUES ('69', 'Croissant Strawberry', 'Berry croissant.', '44.00', '0.15', '8', '5', 'products/default.jpg', '25', '1', '2026-05-14 10:51:12', '2026-05-14 14:33:29');
INSERT INTO `products` (`id`, `name`, `description`, `price`, `weight`, `height`, `category_id`, `image_path`, `stock`, `is_active`, `created_at`, `updated_at`) VALUES ('70', 'Croissant Pistachio', 'Pistachio croissant.', '47.00', '0.15', '8', '5', 'products/default.jpg', '10', '1', '2026-05-14 10:51:12', '2026-05-14 14:33:29');
INSERT INTO `products` (`id`, `name`, `description`, `price`, `weight`, `height`, `category_id`, `image_path`, `stock`, `is_active`, `created_at`, `updated_at`) VALUES ('71', 'Bun Raisin', 'Sweet raisin bun.', '29.00', '0.11', '6', '7', 'products/default.jpg', '5', '1', '2026-05-14 10:51:12', '2026-05-14 10:51:12');
INSERT INTO `products` (`id`, `name`, `description`, `price`, `weight`, `height`, `category_id`, `image_path`, `stock`, `is_active`, `created_at`, `updated_at`) VALUES ('72', 'Bun Vanilla', 'Vanilla sweet bun.', '28.00', '0.11', '6', '7', 'products/default.jpg', '24', '1', '2026-05-14 10:51:12', '2026-05-14 10:51:12');
INSERT INTO `products` (`id`, `name`, `description`, `price`, `weight`, `height`, `category_id`, `image_path`, `stock`, `is_active`, `created_at`, `updated_at`) VALUES ('73', 'Bun Chocolate', 'Chocolate bun.', '31.00', '0.11', '6', '7', 'products/default.jpg', '15', '1', '2026-05-14 10:51:12', '2026-05-14 10:51:12');
INSERT INTO `products` (`id`, `name`, `description`, `price`, `weight`, `height`, `category_id`, `image_path`, `stock`, `is_active`, `created_at`, `updated_at`) VALUES ('74', 'Toast Bread', 'Perfect for toast.', '43.00', '0.5', '13', '1', 'products/default.jpg', '36', '1', '2026-05-14 10:51:12', '2026-05-14 14:33:52');
INSERT INTO `products` (`id`, `name`, `description`, `price`, `weight`, `height`, `category_id`, `image_path`, `stock`, `is_active`, `created_at`, `updated_at`) VALUES ('75', 'Garlic Bread', 'Bread with garlic.', '48.00', '0.45', '12', '1', 'products/default.jpg', '49', '1', '2026-05-14 10:51:12', '2026-05-14 14:33:52');
INSERT INTO `products` (`id`, `name`, `description`, `price`, `weight`, `height`, `category_id`, `image_path`, `stock`, `is_active`, `created_at`, `updated_at`) VALUES ('76', 'Mini Pizza Bread', 'Pizza style bread.', '56.00', '0.28', '5', '1', 'products/default.jpg', '9', '1', '2026-05-14 10:51:12', '2026-05-14 14:33:52');
INSERT INTO `products` (`id`, `name`, `description`, `price`, `weight`, `height`, `category_id`, `image_path`, `stock`, `is_active`, `created_at`, `updated_at`) VALUES ('77', 'Vegan Brownie', 'Plant based brownie.', '46.00', '0.11', '4', '46', 'products/default.jpg', '45', '1', '2026-05-14 10:51:12', '2026-05-14 10:51:12');
INSERT INTO `products` (`id`, `name`, `description`, `price`, `weight`, `height`, `category_id`, `image_path`, `stock`, `is_active`, `created_at`, `updated_at`) VALUES ('78', 'Gluten Free Bread', 'No gluten loaf.', '69.00', '0.52', '13', '47', 'products/default.jpg', '8', '1', '2026-05-14 10:51:12', '2026-05-14 14:33:52');
INSERT INTO `products` (`id`, `name`, `description`, `price`, `weight`, `height`, `category_id`, `image_path`, `stock`, `is_active`, `created_at`, `updated_at`) VALUES ('79', 'Sugar Free Cookie', 'Sugar free cookie.', '28.00', '0.08', '2', '21', 'products/default.jpg', '50', '1', '2026-05-14 10:51:12', '2026-05-14 10:51:12');
INSERT INTO `products` (`id`, `name`, `description`, `price`, `weight`, `height`, `category_id`, `image_path`, `stock`, `is_active`, `created_at`, `updated_at`) VALUES ('80', 'Vegan Muffin', 'Vegan muffin.', '39.00', '0.13', '7', '46', 'products/default.jpg', '5', '1', '2026-05-14 10:51:12', '2026-05-14 10:51:12');
INSERT INTO `products` (`id`, `name`, `description`, `price`, `weight`, `height`, `category_id`, `image_path`, `stock`, `is_active`, `created_at`, `updated_at`) VALUES ('81', 'Holiday Cookie Box', 'Gift cookie box.', '210.00', '0.8', '10', '21', 'products/default.jpg', '14', '1', '2026-05-14 10:51:12', '2026-05-14 10:51:12');
INSERT INTO `products` (`id`, `name`, `description`, `price`, `weight`, `height`, `category_id`, `image_path`, `stock`, `is_active`, `created_at`, `updated_at`) VALUES ('82', 'Macaron Gift Box', 'Gift macarons.', '260.00', '0.6', '8', '22', 'products/default.jpg', '50', '1', '2026-05-14 10:51:12', '2026-05-14 10:51:12');
INSERT INTO `products` (`id`, `name`, `description`, `price`, `weight`, `height`, `category_id`, `image_path`, `stock`, `is_active`, `created_at`, `updated_at`) VALUES ('83', 'Party Dessert Set', 'Party sweets box.', '390.00', '1.5', '15', '53', 'products/default.jpg', '27', '1', '2026-05-14 10:51:12', '2026-05-14 10:51:12');
INSERT INTO `products` (`id`, `name`, `description`, `price`, `weight`, `height`, `category_id`, `image_path`, `stock`, `is_active`, `created_at`, `updated_at`) VALUES ('84', 'Christmas Stollen', 'Traditional Christmas bread.', '145.00', '0.75', '18', '43', 'products/default.jpg', '7', '1', '2026-05-14 10:51:12', '2026-05-14 10:51:12');
INSERT INTO `products` (`id`, `name`, `description`, `price`, `weight`, `height`, `category_id`, `image_path`, `stock`, `is_active`, `created_at`, `updated_at`) VALUES ('85', 'Easter Kulich', 'Sweet Easter bread.', '135.00', '0.7', '20', '44', 'products/default.jpg', '25', '1', '2026-05-14 10:51:12', '2026-05-14 10:51:12');
INSERT INTO `products` (`id`, `name`, `description`, `price`, `weight`, `height`, `category_id`, `image_path`, `stock`, `is_active`, `created_at`, `updated_at`) VALUES ('86', 'Valentine Cake Mini', 'Romantic mini cake.', '180.00', '0.55', '10', '45', 'products/default.jpg', '28', '1', '2026-05-14 10:51:12', '2026-05-14 10:51:12');
INSERT INTO `products` (`id`, `name`, `description`, `price`, `weight`, `height`, `category_id`, `image_path`, `stock`, `is_active`, `created_at`, `updated_at`) VALUES ('87', 'Berry Smoothie', 'Mixed berry smoothie.', '55.00', '0.35', '14', '41', 'products/default.jpg', '19', '1', '2026-05-14 10:51:12', '2026-05-14 10:51:12');
INSERT INTO `products` (`id`, `name`, `description`, `price`, `weight`, `height`, `category_id`, `image_path`, `stock`, `is_active`, `created_at`, `updated_at`) VALUES ('88', 'Banana Smoothie', 'Banana smoothie.', '52.00', '0.35', '14', '41', 'products/default.jpg', '34', '1', '2026-05-14 10:51:12', '2026-05-14 10:51:12');
INSERT INTO `products` (`id`, `name`, `description`, `price`, `weight`, `height`, `category_id`, `image_path`, `stock`, `is_active`, `created_at`, `updated_at`) VALUES ('89', 'Protein Cookie', 'High protein cookie.', '35.00', '0.09', '2', '21', 'products/default.jpg', '43', '1', '2026-05-14 10:51:12', '2026-05-14 10:51:12');
INSERT INTO `products` (`id`, `name`, `description`, `price`, `weight`, `height`, `category_id`, `image_path`, `stock`, `is_active`, `created_at`, `updated_at`) VALUES ('90', 'Energy Muffin', 'Healthy energy muffin.', '42.00', '0.14', '7', '19', 'products/default.jpg', '43', '1', '2026-05-14 10:51:12', '2026-05-14 10:51:12');

-- --------------------------------------------------------

-- Structure for table: orders
DROP TABLE IF EXISTS `orders`;
CREATE TABLE `orders` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `user_id` bigint unsigned NOT NULL,
  `total_price` double(8,2) NOT NULL DEFAULT '0.00',
  `status` enum('pending','completed','delivered') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'pending',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `orders_user_id_foreign` (`user_id`),
  CONSTRAINT `orders_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Data for table: orders
INSERT INTO `orders` (`id`, `user_id`, `total_price`, `status`, `created_at`, `updated_at`) VALUES ('1', '2', '167', 'pending', '2026-05-14 11:23:13', '2026-05-14 11:23:13');
INSERT INTO `orders` (`id`, `user_id`, `total_price`, `status`, `created_at`, `updated_at`) VALUES ('2', '2', '126', 'pending', '2026-05-14 12:28:40', '2026-05-14 12:28:40');
INSERT INTO `orders` (`id`, `user_id`, `total_price`, `status`, `created_at`, `updated_at`) VALUES ('3', '2', '42', 'pending', '2026-05-14 12:32:10', '2026-05-14 12:32:10');
INSERT INTO `orders` (`id`, `user_id`, `total_price`, `status`, `created_at`, `updated_at`) VALUES ('4', '2', '84', 'pending', '2026-05-14 12:33:47', '2026-05-14 12:33:47');
INSERT INTO `orders` (`id`, `user_id`, `total_price`, `status`, `created_at`, `updated_at`) VALUES ('5', '2', '849', 'pending', '2026-05-14 12:36:19', '2026-05-14 12:36:19');

-- --------------------------------------------------------

-- Structure for table: reviews
DROP TABLE IF EXISTS `reviews`;
CREATE TABLE `reviews` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `product_id` bigint unsigned NOT NULL,
  `user_id` bigint unsigned NOT NULL,
  `text` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `reviews_product_id_user_id_unique` (`product_id`,`user_id`),
  KEY `reviews_user_id_foreign` (`user_id`),
  CONSTRAINT `reviews_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE,
  CONSTRAINT `reviews_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Data for table: reviews

-- --------------------------------------------------------

SET FOREIGN_KEY_CHECKS = 1;
