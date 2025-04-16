DROP TABLE IF EXISTS inventories; 

CREATE TABLE IF NOT EXISTS inventories (
  id INT AUTO_INCREMENT PRIMARY KEY,
  product_id INT NOT NULL,
  quantity INT DEFAULT 0,
  inventory_policy VARCHAR(50),   -- Ex: "continue" ou "deny"
  management VARCHAR(50),        -- Ex: "manual", "shopify"
  allow_out_of_stock BOOLEAN NOT NULL DEFAULT FALSE,
  created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,

  -- Chave estrangeira:
  CONSTRAINT fk_inventories_product_id
    FOREIGN KEY (product_id)
    REFERENCES products(id)
    ON DELETE CASCADE
    ON UPDATE CASCADE
);
