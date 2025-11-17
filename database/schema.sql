-- Database schema for lottery application
CREATE DATABASE IF NOT EXISTS lottery_db;
USE lottery_db;

-- Table to store user lottery winnings
CREATE TABLE IF NOT EXISTS lottery_winners (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(100) NOT NULL,
    montant DECIMAL(10, 2) NOT NULL,
    date_gain TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    INDEX idx_nom (nom)
);

-- Insert some sample data
INSERT INTO lottery_winners (nom, montant) VALUES 
('DUPONT', 5.67),
('MARTIN', 8.23),
('BERNARD', 2.45);
