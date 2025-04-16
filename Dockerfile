FROM docker:20.10-dind

# Instalação de dependências necessárias
RUN apk add --no-cache \
    bash \
    git \
    make \
    curl \
    python3 \
    py3-pip \
    nodejs \
    npm \
    docker-compose

# Diretório de trabalho
WORKDIR /workspace

# Copia os scripts de build
COPY scripts/ /scripts/
RUN chmod +x /scripts/*

# Entrypoint
COPY entrypoint.sh /entrypoint.sh
RUN chmod +x /entrypoint.sh
ENTRYPOINT ["/entrypoint.sh"] 