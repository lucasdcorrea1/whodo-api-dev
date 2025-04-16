DROP TABLE IF EXISTS product_seos; 

CREATE TABLE IF NOT EXISTS product_seos (
  id INT AUTO_INCREMENT PRIMARY KEY,
  product_id INT NOT NULL,
  meta_title VARCHAR(255),
  meta_description TEXT,
  slug VARCHAR(255),
  created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,

  -- Garante relação 1:1 (product_id único):
  CONSTRAINT ux_product_seos_product_id UNIQUE (product_id),

  -- Chave estrangeira:
  CONSTRAINT fk_product_seos_product_id
    FOREIGN KEY (product_id)
    REFERENCES products(id)
    ON DELETE CASCADE
    ON UPDATE CASCADE
);
