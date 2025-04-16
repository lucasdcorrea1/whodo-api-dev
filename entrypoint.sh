#!/bin/bash

# Login no registry Docker
echo "$DOCKER_PASSWORD" | docker login -u $DOCKER_USERNAME --password-stdin

# Array com todos os serviços
SERVICES=(
    "whodo-api-auth"
    "whodo-api-customer"
    "whodo-api-kanban"
    "whodo-api-orders"
    "whodo-api-stock_group"
    "whodo-api-supplier"
    "whodo-api-products"
    "whodo-api-categories"
    "whodo-api-cdn"
    "whodo-api-company"
    "whodo-api-sectors"
    "whodo-api-comments"
)

# Função para build e push de um serviço
build_and_push() {
    local service=$1
    echo "Building $service..."
    
    # Build da imagem
    docker build -t $REGISTRY_URL/$service:latest -f /workspace/$service/Dockerfile /workspace/$service
    
    # Push da imagem para o registry
    docker push $REGISTRY_URL/$service:latest
}

# Build inicial de todos os serviços
for service in "${SERVICES[@]}"; do
    build_and_push $service
done

# Inicia o modo de desenvolvimento
echo "Iniciando modo de desenvolvimento..."
exec tail -f /dev/null 