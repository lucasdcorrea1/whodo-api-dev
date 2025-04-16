#!/bin/bash
# wait-for-it.sh

set -e

host="$1"
shift
cmd="$@"

# Usar variáveis de ambiente ou valores padrão
DB_HOST=${DB_HOST:-$host}
DB_PORT=${DB_PORT:-3306}
DB_USER=${DB_USER:-myuser}
DB_PASSWORD=${DB_PASSWORD:-mypassword}

echo "Aguardando MySQL em $DB_HOST:$DB_PORT..."

until mysql -h "$DB_HOST" -P "$DB_PORT" -u "$DB_USER" -p"$DB_PASSWORD" -e "SELECT 1"; do
  >&2 echo "MySQL is unavailable - sleeping"
  sleep 1
done

>&2 echo "MySQL is up - executing command"
exec $cmd 