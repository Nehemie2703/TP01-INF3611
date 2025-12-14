Connexion au seveur
nehemie-hapsibisie@nehemie-hapsibisie-HP-ProBook-640-G2:~$ ssh user10@37.60.250.220   
The authenticity of host '37.60.250.220 (37.60.250.220)' can't be established.
ED25519 key fingerprint is SHA256:rYXmxlieHUQ9ULHnHTs51LcyCtx9FARetpJszQWMN2I.
This key is not known by any other names.
Are you sure you want to continue connecting (yes/no/[fingerprint])? yes
Warning: Permanently added '37.60.250.220' (ED25519) to the list of known hosts.
user10@37.60.250.220's password: 
Welcome to Ubuntu 22.04.5 LTS (GNU/Linux 5.15.0-160-generic x86_64)

 * Documentation:  https://help.ubuntu.com
 * Management:     https://landscape.canonical.com
 * Support:        https://ubuntu.com/pro

 System information as of Tue Dec  2 19:50:47 CET 2025

  System load:           0.0
  Usage of /:            2.2% of 145.19GB
  Memory usage:          7%
  Swap usage:            0%
  Processes:             228
  Users logged in:       9
  IPv4 address for eth0: 37.60.250.220
  IPv6 address for eth0: 2a02:c207:2292:4532::1

 * Strictly confined Kubernetes makes edge and IoT secure. Learn how MicroK8s
   just raised the bar for easy, resilient and secure K8s cluster deployment.

   https://ubuntu.com/engage/secure-kubernetes-at-the-edge

Expanded Security Maintenance for Applications is not enabled.

0 updates can be applied immediately.

Enable ESM Apps to receive additional future security updates.
See https://ubuntu.com/esm or run: sudo pro status


*** System restart required ***

The programs included with the Ubuntu system are free software;
the exact distribution terms for each program are described in the
individual files in /usr/share/doc/*/copyright.

Ubuntu comes with ABSOLUTELY NO WARRANTY, to the extent permitted by
applicable law.

  _____
 / ___/___  _  _ _____ _   ___  ___
| |   / _ \| \| |_   _/ \ | _ )/ _ \
| |__| (_) | .` | | |/ _ \| _ \ (_) |
 \____\___/|_|\_| |_/_/ \_|___/\___/

Welcome!

This server is hosted by Contabo. If you have any questions or need help,
please don't hesitate to contact us at support@contabo.com.

user10@vmi2924532:~$ 



README – Partie 0 : Modification sécurisée du serveur SSH
Les opérations sont réalisées sur le serveur :

Adresse : 37.60.250.220
Utilisateur actuel : user10
OS : Ubuntu 22.04.5 LTS

1. Procédure correcte pour modifier la configuration du service SSH

Modifier SSH nécessite de suivre strictement les étapes ci-dessous pour éviter de perdre l’accès au serveur.

    Étape 1 — Ouvrir la configuration SSH
        sudo nano /etc/ssh/sshd_config

    Étape 2 — Modifier les paramètres 
        sudo nano /etc/ssh/sshd_config

    Étape 3 — Vérifier la validité du fichier
    Avant de redémarrer SSH :

        sudo sshd -t
S’il n’y a aucune erreur affichée, la configuration est correcte.

    Étape 4 — Redémarrer proprement le service SSH
            sudo systemctl restart sshd

    Étape 5 — Tester la connexion dans un autre terminal

            Toujours garder une session ouverte avant de tester !

    Exemple de test :

            ssh nehemie_hapsibisie@37.60.250.220

2. Risque principal si la procédure n’est pas respectée

    Si l’on modifie ssh_config sans tester, sans vérification syntaxique alors que le configuration est incorrecte, SSH peut refuser toutes les connexion
Conséquences :
    • Obligation d’utiliser la console d’urgence du fournisseur clous
    • Possibilité de devoir réinstalle le VPS si aucune console n’existe
    
    Le principal risque est un lockout SSH, c’est-à-dire une perte totale d’accès au serveur.

    Si une erreur est introduite dans sshd_config (mauvais port, configuration invalide, blocage des utilisateurs, désactivation du mot de passe trop tôt…), le serveur refusera toute nouvelle connexion.


3. Paramètres SSH à modifier pour renforcer la sécurité

Les cinq paramètres obligatoires pour securiseravec justification

    1️⃣ Changer le port SSH

        Dans /etc/ssh/sshd_config :

        Port 2222


        Justification :
            Réduire les attaques automatiques des bots qui scannent le port standard 22.

    2️⃣ Désactiver la connexion root
        PermitRootLogin no


        Justification :
            Empêche les attaques directes sur le compte root, très ciblé par les bots malveillants.

    3️⃣ Limiter les tentatives de connexion
            MaxAuthTries 3


        Justification :
            Réduit drastiquement les attaques par force brute.


    4️⃣ Restreindre les utilisateurs autorisés à utiliser SSH
            AllowUsers user10


        Justification :
            Seuls les comptes explicitement listés peuvent se connecter.
            Plus tard, quand nous créerons « kouayep_hapsibisienehemie », on l’ajoutera.

    5️⃣ Désactiver l’authentification par mot de passe (à faire plus tard !)

        Pour l’instant, on garde :

        PasswordAuthentication yes


Mais dans le README, nous justifions :

L’authentification par clé SSH est bien plus sécurisée que le mot de passe.
Ce paramètre sera mis à no une fois les comptes correctement configurés.


# Vérifier la syntaxe
    sudo sshd -t

# Redémarrer SSH
    sudo systemctl restart sshd

# Tester la connexion
    ssh user10@37.60.250.220

