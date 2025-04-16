#!/bin/bash

# Função para executar um arquivo SQL
execute_sql_file() {
    local file=$1
    echo "Executando migração: $file"
    if mysql -h "$DB_HOST" \
          -P "$DB_PORT" \
          -u "$DB_USER" \
          -p"$DB_PASSWORD" \
          "$DB_NAME" \
          < "$file"; then
        echo "✅ Migração executada com sucesso: $file"
        return 0
    else
        echo "❌ ERRO ao executar migração: $file"
        return 1
    fi
}

# Função para verificar se uma tabela existe
table_exists() {
    local table_name=$1
    local result=$(mysql -h "$DB_HOST" \
          -P "$DB_PORT" \
          -u "$DB_USER" \
          -p"$DB_PASSWORD" \
          "$DB_NAME" \
          -e "SHOW TABLES LIKE '$table_name'" | grep -c "$table_name")
    
    if [ "$result" -gt 0 ]; then
        return 0  # Tabela existe
    else
        return 1  # Tabela não existe
    fi
}

# Função para remover chaves estrangeiras de uma tabela
remove_foreign_keys() {
    local table_name=$1
    echo "Removendo chaves estrangeiras da tabela: $table_name"
    
    if ! table_exists "$table_name"; then
        echo "Tabela $table_name não existe, ignorando remoção de chaves estrangeiras"
        return 0
    fi
    
    local fk_queries=$(mysql -h "$DB_HOST" \
          -P "$DB_PORT" \
          -u "$DB_USER" \
          -p"$DB_PASSWORD" \
          "$DB_NAME" \
          -e "SELECT CONCAT('ALTER TABLE ', TABLE_NAME, ' DROP FOREIGN KEY ', CONSTRAINT_NAME, ';')
              FROM information_schema.KEY_COLUMN_USAGE
              WHERE REFERENCED_TABLE_NAME = '$table_name'
              AND REFERENCED_TABLE_SCHEMA = '$DB_NAME';" | grep -v "CONCAT")
    
    if [ -z "$fk_queries" ]; then
        echo "Nenhuma chave estrangeira encontrada para a tabela $table_name"
        return 0
    fi
    
    echo "$fk_queries" | while read -r sql; do
        if [ ! -z "$sql" ]; then
            echo "Executando: $sql"
            mysql -h "$DB_HOST" \
                  -P "$DB_PORT" \
                  -u "$DB_USER" \
                  -p"$DB_PASSWORD" \
                  "$DB_NAME" \
                  -e "$sql"
        fi
    done
}

# Função para remover todas as chaves estrangeiras do banco de dados
remove_all_foreign_keys() {
    echo "Removendo todas as chaves estrangeiras do banco de dados..."
    
    local tables_with_fk=$(mysql -h "$DB_HOST" \
          -P "$DB_PORT" \
          -u "$DB_USER" \
          -p"$DB_PASSWORD" \
          "$DB_NAME" \
          -e "SELECT DISTINCT TABLE_NAME
              FROM information_schema.KEY_COLUMN_USAGE
              WHERE REFERENCED_TABLE_SCHEMA = '$DB_NAME'
              AND REFERENCED_TABLE_NAME IS NOT NULL;")
    
    echo "$tables_with_fk" | while read -r table; do
        if [ ! -z "$table" ] && [ "$table" != "TABLE_NAME" ]; then
            remove_foreign_keys "$table"
        fi
    done
}

# Função para remover todas as tabelas do banco de dados
drop_all_tables() {
    echo "Removendo todas as tabelas do banco de dados..."
    
    remove_all_foreign_keys
    
    local tables=$(mysql -h "$DB_HOST" \
          -P "$DB_PORT" \
          -u "$DB_USER" \
          -p"$DB_PASSWORD" \
          "$DB_NAME" \
          -e "SHOW TABLES;" | grep -v "Tables_in")
    
    for table in $tables; do
        echo "Removendo tabela: $table"
        mysql -h "$DB_HOST" \
              -P "$DB_PORT" \
              -u "$DB_USER" \
              -p"$DB_PASSWORD" \
              "$DB_NAME" \
              -e "DROP TABLE IF EXISTS $table;"
    done
}

# Função para executar migrações de um diretório específico
execute_migrations_from_dir() {
    local dir=$1
    echo "📁 Processando diretório: $dir"
    
    # Encontrar todos os arquivos SQL no diretório e ordená-los
    local sql_files=$(find "$dir" -name "*.sql" | sort)
    
    for sql_file in $sql_files; do
        if [ -f "$sql_file" ]; then
            if ! execute_sql_file "$sql_file"; then
                echo "❌ Falha ao executar migração: $sql_file"
                exit 1
            fi
        fi
    done
}

# Função principal para executar todas as migrações
execute_all_migrations() {
    local base_dir="/workspace/whodo-api-dev/migrations"
    
    # Remover todas as tabelas existentes
    drop_all_tables
    
    # Encontrar todos os diretórios de migração e ordená-los
    local migration_dirs=$(find "$base_dir" -type d -name "[0-9]*_*" | sort)
    
    # Executar migrações de cada diretório em ordem
    for dir in $migration_dirs; do
        execute_migrations_from_dir "$dir"
    done
    
    echo "✅ Todas as migrações foram executadas com sucesso!"
}

# Executar todas as migrações
execute_all_migrations 