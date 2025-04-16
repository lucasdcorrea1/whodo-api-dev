DROP TABLE IF EXISTS company_themes; 

CREATE TABLE IF NOT EXISTS company_themes (
  id BIGINT AUTO_INCREMENT PRIMARY KEY,
  company_id BIGINT NOT NULL,
  theme_name VARCHAR(100) NOT NULL,
  config JSON,  -- Armazena as configurações do tema em formato JSON
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  CONSTRAINT fk_company_theme_company FOREIGN KEY (company_id) REFERENCES companies(id) ON DELETE CASCADE
);
