#!/bin/bash

# Vérification du paramètre groupe
if [ -z "$1" ]; then
    echo "Usage: $0 <group_name>"
    exit 1
fi

GROUP_NAME="$1"
USER_FILE="users.txt"
LOG_FILE="create_users.log"

# Fonction pour limiter la mémoire (cgroup v1 ou simple contrôle)
limit_memory() {
    local username="$1"
    local mem_limit="$2"  # en pourcentage
    # Pour simplifier, on utilise ulimit pour chaque shell
    echo "ulimit -v $mem_limit" >> /home/$username/.bashrc
}

# Création du groupe si non existant
if ! getent group "$GROUP_NAME" >/dev/null; then
    groupadd "$GROUP_NAME"
    echo "$(date) - Groupe $GROUP_NAME créé" >> "$LOG_FILE"
fi

# Lecture du fichier users.txt
while IFS=';' read -r username password full_name phone email shell_pref; do
    if [ -z "$username" ]; then
        continue
    fi

    # Vérifier si l'utilisateur existe
    if id "$username" &>/dev/null; then
        echo "$(date) - Utilisateur $username existe déjà" >> "$LOG_FILE"
        continue
    fi

    # Vérifier si le shell existe, sinon fallback
    if [ ! -x "$shell_pref" ]; then
        shell_pref="/bin/bash"
        echo "$(date) - Shell non trouvé, fallback pour $username" >> "$LOG_FILE"
    fi

    # Création utilisateur
    useradd -m -c "$full_name, $phone, $email" -s "$shell_pref" -G "$GROUP_NAME,sudo" "$username"
    
    # Configurer le mot de passe (hachage SHA-512)
    echo "$username:$(openssl passwd -6 "$password")" | chpasswd -e
    passwd -e "$username" # forcer changement mot de passe à la première connexion

    # Message de bienvenue
    WELCOME_FILE="/home/$username/WELCOME.txt"
    echo "Bienvenue $full_name !" > "$WELCOME_FILE"
    echo "Merci de respecter les règles de sécurité du serveur." >> "$WELCOME_FILE"
    echo "cat $WELCOME_FILE" >> "/home/$username/.bashrc"
    chown "$username:$GROUP_NAME" "$WELCOME_FILE"
    
    # Limite d'espace disque à 15 Go
    setquota -u "$username" 15728640 15728640 0 0 / 2>/dev/null
    
    # Limite mémoire : environ 20% de la RAM (exemple simplifié)
    # Calcul en KB : RAM totale * 0.2
    MEM_TOTAL_KB=$(grep MemTotal /proc/meminfo | awk '{print $2}')
    MEM_LIMIT_KB=$(awk -v mem="$MEM_TOTAL_KB" 'BEGIN {printf "%d", mem*0.2}')
    limit_memory "$username" "$MEM_LIMIT_KB"

    # Bloquer 'su' pour ce groupe
    chmod 750 /bin/su
    chgrp root /bin/su

    echo "$(date) - Utilisateur $username créé avec succès" >> "$LOG_FILE"

done < "$USER_FILE"

echo "$(date) - Script terminé." >> "$LOG_FILE"
