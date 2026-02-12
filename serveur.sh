#!/bin/bash
# Serveur LO14 - Version simple

set -euo pipefail

PORT=8080

echo "=========================================="
echo "   Serveur LO14"
echo "=========================================="
echo "Port : $PORT"
echo ""

# Vérifier socat
if ! command -v socat &> /dev/null; then
    echo "ERROR: socat non installe"
    echo "sudo apt install -y socat"
    exit 1
fi

echo "OK: socat detecte"
echo "Lancement du serveur..."
echo ""

# Ctrl+C
cleanup() {
    echo ""
    echo "Arret du serveur..."
    exit 0
}

trap cleanup SIGINT SIGTERM

# Lancer
echo "En ecoute sur port $PORT..."
socat TCP-LISTEN:$PORT,fork,reuseaddr EXEC:"./scripts/handle_client.sh"
