-- Créer la base de données si elle n'existe pas
CREATE DATABASE IF NOT EXISTS appdb;
USE appdb;
-- Créer la table des todos
CREATE TABLE IF NOT EXISTS todos (
    id INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    completed BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);
-- Insérer quelques todos d'exemple
INSERT INTO todos (title, completed)
VALUES ('Apprendre Docker', false),
    ('Créer une API REST', false),
    ('Déployer sur VPS', false),
    ('Configurer SSL', false);
-- Créer un utilisateur avec tous les privilèges sur la base
GRANT ALL PRIVILEGES ON appdb.* TO 'appuser' @'%';
FLUSH PRIVILEGES;