CREATE DATABASE IF NOT EXISTS aura_secure_production_db;
USE aura_secure_production_db;

CREATE TABLE IF NOT EXISTS index_products (
    product_id INT AUTO_INCREMENT PRIMARY KEY,
    product_key VARCHAR(50) NOT NULL UNIQUE,
    product_name VARCHAR(100) NOT NULL,
    category VARCHAR(100) NOT NULL,
    price DECIMAL(10, 2) NOT NULL,
    badge_label VARCHAR(30) DEFAULT 'Live Inventory'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

INSERT IGNORE INTO index_products (product_key, product_name, category, price, badge_label) VALUES
('rdr2', 'Red Dead Redemption 2', 'Steam Digital Key', 3500.00, 'Hot Release'),
('gtav', 'Grand Theft Auto V', 'Steam Digital Key', 2500.00, 'Best Seller'),
('forza5', 'Forza Horizon 5', 'Steam Digital Key', 4000.00, 'Top Rated');
