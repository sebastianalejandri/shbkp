#!/bin/bash

# =========================================================
# Script de Backup Automatizado
# Este script faz um backup incremental de uma pasta de origem
# para uma pasta de destino com nome baseado na data.
# =========================================================

# --- 1. Definição de Variáveis ---
# Substitua os caminhos abaixo pelos que você deseja usar.
# Use o caminho completo (absoluto) para evitar erros.
PASTA_ORIGEM="/home/seu_usuario/Documentos"
PASTA_DESTINO_BASE="/mnt/backup_externo/backups"

# --- 2. Criação do Diretório de Backup com Data ---
# Formato da data: Ano-Mês-Dia (ex: 2025-08-11)
DATA=$(date +"%Y-%m-%d")
PASTA_DESTINO_HOJE="$PASTA_DESTINO_BASE/backup_$DATA"

# --- 3. Execução do Backup ---
echo "========================================================="
echo "Iniciando o backup da pasta: $PASTA_ORIGEM"
echo "Destino do backup: $PASTA_DESTINO_HOJE"
echo "========================================================="

# Garante que o diretório de destino existe. O '-p' evita erros
# se o diretório já estiver criado.
mkdir -p "$PASTA_DESTINO_HOJE"

# Checa se a pasta de origem existe
if [ ! -d "$PASTA_ORIGEM" ]; then
    echo "Erro: A pasta de origem '$PASTA_ORIGEM' não existe. Abortando."
    exit 1
fi

# Usa 'rsync' para copiar os arquivos.
# 'rsync' é ideal para backups, pois só copia arquivos alterados.
# Opções usadas:
# -a, --archive: Modo de arquivo, preserva permissões, donos, etc.
# -v, --verbose: Mostra o progresso da cópia.
# --delete: Deleta arquivos no destino que foram deletados na origem.
rsync -av --delete "$PASTA_ORIGEM/" "$PASTA_DESTINO_HOJE"

# --- 4. Verificação e Finalização ---
# '$?' é uma variável especial que armazena o status de saída do último comando.
# Um valor '0' indica sucesso.
if [ $? -eq 0 ]; then
    echo "========================================================="
    echo "Backup concluído com sucesso em: $PASTA_DESTINO_HOJE"
    echo "========================================================="
else
    echo "========================================================="
    echo "Erro durante o backup. Por favor, verifique os logs acima."
    echo "========================================================="
fi
