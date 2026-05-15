#!/bin/bash

# Script per automatizzare commit e push

# Controlla se è stato fornito un messaggio di commit
if [ -z "$1" ]; then
    MESSAGE="Update: $(date +'%Y-%m-%d %H:%M:%S')"
else
    MESSAGE="$1"
fi

echo "🚀 Inizio procedura di push..."

# Aggiunge tutti i file
git add .

# Esegue il commit
git commit -m "$MESSAGE"

# Esegue il push
if git push; then
    echo "✅ Push completato con successo!"
else
    echo "❌ Errore durante il push. Controlla la tua connessione o le credenziali."
    exit 1
fi
