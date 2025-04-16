# Sistema de Migrações do Whodo

## Estrutura de Migrações

```
migrations/
├── 001_auth/
│   ├── 001_create_users.sql
│   ├── 002_create_roles.sql
│   └── 003_create_user_roles.sql
├── 002_categories/
│   └── 001_create_categories.sql
└── migration_versions.sql
```

## Convenções de Nomenclatura

- As pastas são numeradas sequencialmente para garantir a ordem de execução
- Os arquivos SQL dentro de cada pasta também são numerados sequencialmente
- O nome do arquivo deve ser descritivo da operação

## Ordem de Execução

1. As migrações são executadas em ordem alfabética das pastas
2. Dentro de cada pasta, os arquivos são executados em ordem numérica
3. O arquivo `migration_versions.sql` mantém o registro das migrações executadas

## Como Executar

```bash
# Executar todas as migrações pendentes
go run cmd/migrate/main.go up

# Reverter a última migração
go run cmd/migrate/main.go down

# Verificar status das migrações
go run cmd/migrate/main.go status
``` 