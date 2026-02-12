#!/bin/bash
# Client vsh

set -euo pipefail

SERVER="localhost"
PORT=8080

# Fonction d'aide 
show_usage() {
    cat << EOF
Usage: vsh [COMMAND]

Commandes de test:
  ping              Tester la connexion
  list              Lister archives
  
Exemples:
  vsh ping
  vsh list

Modes disponibles:
    -list SERVEUR PORT
      Liste les archives disponibles
  
  -create SERVEUR PORT REPERTOIRE
      Crée une archive depuis un répertoire
  
  -extract SERVEUR PORT ARCHIVE
      Extrait une archive
  
  -browse SERVEUR PORT ARCHIVE
      Navigation interactive dans une archive

EOF
    exit 1
}

send_command(){
        local server="$1"
        local port="$2"
        local command="$3"

        if ! command -v nc &> /dev/null; then
                echo "ERREUR : netcat (nc) n'est pas installé"
                exit 1
        fi

        echo "$command" | nc "$server" "$port"
}

main() {
    if [[ $# -eq 0 ]]; then
    show_usage
    fi

    # Si demande d'aide
    if [[ "$1" == "-h" ]] || [[ "$1" == "--help" ]]; then
        show_usage
    fi

local mode="$1"
shift 

case "$mode" in 
	-list)
            echo "Nombre d'arguments : $#"
            echo "Argument 1 : '$1'"
            echo "Argument 2 : '$2'"
            echo "-----------------------------"

	    if [[ $# -lt 2 ]]; then
                echo "ERREUR : Arguments manquants"
                echo "Usage : vsh -list SERVEUR PORT"
                exit 1
            fi
            
            local server="$1"
            local port="$2"
            
            echo "Connexion à $server:$port..."
            echo "Commande : LIST"
            echo ""
            
            # Envoyer la commande et afficher la réponse
            send_command "$server" "$port" "LIST"
		;;
	-create)
	    echo "Mode CREATE activé"
            echo "Arguments restants : $*"
            
	    if [[ $# -lt 3 ]]; then
                echo "ERREUR : Arguments manquants"
                echo "Usage : vsh -create SERVEUR PORT NOM_ARCHIVE"
                exit 1
            fi
            
            local server="$1"
            local port="$2"
            local archive_name="$3"

	    if [[ ! -d "." ]]; then
		echo "ERREUR : Répertoire courant invalide"
        	exit 1
    	    fi

	    echo "📁 Répertoire source : $(pwd)"
            echo "📦 Archive : $archive_name.tar"
            echo ""

	    local temp_archive="/tmp/${archive_name}_$$.tar"
            echo "⏳ Création de l'archive..."

	    if ! tar -czf "$temp_archive" . 2>/dev/null; then
		echo "❌ ERREUR : Échec de la création"
		exit 1
            fi
	    echo "📡 Connexion à $server:$port..."

    # Envoyer tout en une seule fois
    	{
            echo "CREATE $archive_name"
            cat "$temp_archive"
    	} | nc "$server" "$port" 2>/dev/null

    # ✅ FIX 3 : Vérifier que l'envoi a réussi
    	    if [[ $? -eq 0 ]]; then
        
		 echo "✅ Archive envoyée avec succès"
	    else
        	 echo "❌ ERREUR lors de l'envoi"
        	 rm -f "$temp_archive"
        	 exit 1
    	    fi

    # Nettoyer
            rm -f "$temp_archive"
            
            echo "Archive : $archive_name"
            echo "Connexion à $server:$port..."
            echo "Commande : CREATE"
            echo ""
            
            send_command "$server" "$port" "CREATE $archive_name"
	    
	    ;;
        
        -extract)
	    echo "Mode CREATE activé"
            echo "Arguments restants : $*"

	    if [[ $# -lt 3 ]]; then
            	echo "ERREUR : Arguments manquants"
            	echo "Usage : vsh -extract SERVEUR PORT NOM_ARCHIVE"
            	exit 1
            fi

            local server="$1"
            local port="$2"
            local archive_name="$3"

            echo "Archive : $archive_name"
            echo "Connexion à $server:$port..."
            echo "Commande : EXTRACT"
            echo ""

            send_command "$server" "$port" "EXTRACT $archive_name"
            ;;
        
        -browse)
            echo "Mode BROWSE activé"
            echo "Arguments restants : $*"
            
	    if [[ $# -lt 3 ]]; then
                echo "ERREUR : Arguments manquants"
                echo "Usage : vsh -browse SERVEUR PORT NOM_ARCHIVE"
                exit 1
            fi
            
            local server="$1"
            local port="$2"
            local archive_name="$3"
            
            echo "Archive : $archive_name"
            echo "Connexion à $server:$port..."
            echo "Commande : EXTRACT"
            echo ""
            
            # Envoyer la commande BROWSE
            send_command "$server" "$port" "BROWSE $archive_name"
	    
	    ;;
        
        *)
            echo "ERREUR : Mode inconnu '$mode'"
            echo ""
            show_usage
            ;;
esac
}

main "$@"
