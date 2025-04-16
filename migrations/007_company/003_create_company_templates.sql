DROP TABLE IF EXISTS company_templates; 

CREATE TABLE IF NOT EXISTS company_templates (
  id BIGINT AUTO_INCREMENT PRIMARY KEY,
  company_id BIGINT NOT NULL,
  config JSON,  -- Armazena as configurações do template em formato JSON
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  CONSTRAINT fk_company_template_company FOREIGN KEY (company_id) REFERENCES companies(id) ON DELETE CASCADE
);
