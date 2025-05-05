CREATE TABLE IF NOT EXISTS purchase_orders (
    id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    estimated_delivery DATETIME NOT NULL,
    quantity_ordered INT NOT NULL DEFAULT 1,

    supplier_id INT NOT NULL,
    stock_group_id INT UNSIGNED NOT NULL,

    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    updated_at DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    deleted_at DATETIME NULL,

    FOREIGN KEY (supplier_id) REFERENCES suppliers(id) ON DELETE RESTRICT,
    FOREIGN KEY (stock_group_id) REFERENCES stock_groups(id) ON DELETE RESTRICT,

    INDEX idx_supplier_id (supplier_id),
    INDEX idx_stock_group_id (stock_group_id),
    INDEX idx_estimated_delivery (estimated_delivery)
);
