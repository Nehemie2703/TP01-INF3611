variable "server_ip" {
  description = "Adresse IP du serveur VPS"
  type        = string
}

variable "ssh_user" {
  description = "Utilisateur SSH pour se connecter au serveur"
  type        = string
}

variable "ssh_password" {
  description = "Mot de passe SSH de l'utilisateur"
  type        = string
  sensitive   = true
}

variable "group_name" {
  description = "Nom du groupe d'utilisateurs à créer"
  type        = string
  default     = "students-inf-361"
}
