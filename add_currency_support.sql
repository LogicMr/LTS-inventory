-- Add Multi-Currency Support
-- Run this script to add currency functionality to your inventory system

-- Create currencies table
CREATE TABLE IF NOT EXISTS currencies (
    id INT AUTO_INCREMENT PRIMARY KEY,
    code VARCHAR(3) NOT NULL UNIQUE,  -- ISO 4217 currency codes (USD, EUR, TZS, etc.)
    name VARCHAR(100) NOT NULL,
    symbol VARCHAR(10) NOT NULL,       -- Currency symbols ($, €, TSh, etc.)
    exchange_rate DECIMAL(10,6) DEFAULT 1.000000,  -- Exchange rate relative to base currency
    is_active BOOLEAN DEFAULT TRUE,
    is_default BOOLEAN DEFAULT FALSE,  -- Default currency for the system
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

-- Insert common currencies
INSERT INTO currencies (code, name, symbol, exchange_rate, is_default) VALUES
('USD', 'US Dollar', '$', 1.000000, TRUE),
('EUR', 'Euro', '€', 0.850000, FALSE),
('GBP', 'British Pound', '£', 0.730000, FALSE),
('TZS', 'Tanzanian Shilling', 'TSh', 2315.000000, FALSE),
('KES', 'Kenyan Shilling', 'KSh', 130.500000, FALSE),
('UGX', 'Ugandan Shilling', 'UGX', 3725.000000, FALSE),
('RWF', 'Rwandan Franc', 'RWF', 1250.000000, FALSE),
('BIF', 'Burundian Franc', 'BIF', 2850.000000, FALSE),
('ZAR', 'South African Rand', 'R', 18.500000, FALSE),
('INR', 'Indian Rupee', '₹', 83.250000, FALSE),
('CNY', 'Chinese Yuan', '¥', 7.250000, FALSE),
('JPY', 'Japanese Yen', '¥', 149.750000, FALSE)
ON DUPLICATE KEY UPDATE 
    name = VALUES(name), 
    symbol = VALUES(symbol), 
    exchange_rate = VALUES(exchange_rate);

-- Add currency field to products table
ALTER TABLE products 
ADD COLUMN currency_id INT DEFAULT 1 AFTER selling_price,
ADD FOREIGN KEY (currency_id) REFERENCES currencies(id);

-- Update existing products to use default currency (USD)
UPDATE products SET currency_id = (SELECT id FROM currencies WHERE is_default = TRUE LIMIT 1) WHERE currency_id IS NULL;

-- Add currency field to sales table for recording sale currency
ALTER TABLE sales 
ADD COLUMN currency_id INT DEFAULT 1,
ADD COLUMN exchange_rate DECIMAL(10,6) DEFAULT 1.000000,
ADD FOREIGN KEY (currency_id) REFERENCES currencies(id);

-- Add currency field to purchases table
ALTER TABLE purchases 
ADD COLUMN currency_id INT DEFAULT 1,
ADD COLUMN exchange_rate DECIMAL(10,6) DEFAULT 1.000000,
ADD FOREIGN KEY (currency_id) REFERENCES currencies(id);

-- Verify the setup
SELECT 'Currencies Table:' as info;
SELECT * FROM currencies ORDER BY is_default DESC, code;

SELECT 'Products Currency Update:' as info;
SELECT COUNT(*) as products_updated FROM products WHERE currency_id IS NOT NULL;

SELECT 'Database Schema Updated:' as info;
SHOW COLUMNS FROM products LIKE '%currency%';
SHOW COLUMNS FROM sales LIKE '%currency%';
SHOW COLUMNS FROM purchases LIKE '%currency%';
