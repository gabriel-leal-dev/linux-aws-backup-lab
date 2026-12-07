#!/bin/bash

echo "Iniciando backup..."

# Definicao das variaveis
ORIGEM=/opt/lab-app/dados
DESTINO=/opt/lab-app/backup
DATA=$(date +"%Y-%m-%d-%H-%M-%S")
LOG=/opt/lab-app/logs/backup.log

# Exibicao das informacoes
echo "Origem: $ORIGEM"
echo "Destino: $DESTINO"
echo "Data do Backup: $DATA"

# Criacao do backup compactado
tar -czf "$DESTINO/backup-$DATA.tar.gz" "$ORIGEM"

# Verificacao do resultado
if [ $? -eq 0 ]
then
    echo "Backup realizado com sucesso."
    echo "$DATA - SUCESSO: Backup realizado." >> "$LOG"

    # Retencao de backups por 7 dias
    if find "$DESTINO" -maxdepth 1 -type f -name "backup-*.tar.gz" -mmin +10080 -delete
    then
        echo "$DATA - SUCESSO: Limpeza realizada." >> "$LOG"
    else
        echo "$DATA - ERRO: Falha na limpeza." >> "$LOG"
        exit 1
    fi

else
    echo "Erro ao realizar backup."
    echo "$DATA - ERRO: Falha no backup." >> "$LOG"

    # Remocao do backup incompleto
    rm -f "$DESTINO/backup-$DATA.tar.gz"
    exit 1
fi

exit 0
