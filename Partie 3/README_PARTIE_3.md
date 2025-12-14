# PARTIE 3 — Exécution du script avec Terraform

## 🎯 Objectif
Automatiser l’exécution du script `create_users.sh` sur le VPS via Terraform.

---

## 📁 Fichiers
- `main.tf` : logique principale, transfert et exécution du script
- `variables.tf` : variables SSH et nom du groupe
- `outputs.tf` : sorties utiles pour vérifier l’exécution

---

## 📌 Instructions

1. Définir vos variables (exemple) :
```bash
export TF_VAR_server_ip="37.60.250.220"
export TF_VAR_ssh_user="root"
export TF_VAR_ssh_private_key="~/.ssh/id_rsa"
