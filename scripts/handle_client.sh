#!/bin/bash
# Gestionnaire de connexion - Version corrigée

set -euo pipefail

log() {
    echo "[$(date '+%H:%M:%S')] $*" >&2
}

log "📡 Nouvelle connexion"

# Lire la commande ET nettoyer les espaces/retours chariot
read -r LINE 2>/dev/null || {
    log "Impossible de lire"
    echo "ERROR: Impossible de lire la commande"
    exit 1
}

# Nettoyer les caractères invisibles (CR, LF, espaces)
LINE=$(echo "$LINE" | tr -d '\r' | xargs)

log "Ligne brute reçue : '$LINE'"

# Séparer commande et arguments
COMMAND=$(echo "$LINE" | awk '{print $1}')
ARGS=$(echo "$LINE" | cut -d' ' -f2- 2>/dev/null || echo "")

log "🔍 COMMAND='$COMMAND' ARGS='$ARGS'"

# Router
case "$COMMAND" in
    PING|ping)
        echo "PONG"
        log "PING OK"
        ;;
    
    LIST|list)
        echo "OK: Commande LIST reconnue (pas encore implementee)"
        log "⚠️  LIST pas encore implementee"
        ;;
    
    CREATE|create)
        echo "OK: Commande CREATE reconnue (pas encore implementee)"
        log "⚠️  CREATE pas encore implementee"
        ;;
    
    EXTRACT|extract)
        echo "OK: Commande EXTRACT reconnue (pas encore implementee)"
        log "⚠️  EXTRACT pas encore implementee"
        ;;
    
    BROWSE|browse)
        echo "OK: Commande BROWSE reconnue (pas encore implementee)"
        log "⚠️  BROWSE pas encore implementee"
        ;;
    
    "")
        echo "ERROR: Commande vide"
        log "Commande vide"
        ;;
    
    *)
        echo "ERROR: Commande '$COMMAND' inconnue"
        log "Commande inconnue : '$COMMAND'"
        ;;
esac

log "Connexion terminee"
