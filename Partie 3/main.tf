provider "null" {
  # Provider pour exécuter des commandes locales sur un serveur distant
}

resource "null_resource" "create_users" {

  # Connexion SSH
  connection {
    type        = "ssh"
    host        = var.server_ip
    user        = var.ssh_user
    private_key = file(var.ssh_private_key)
  }

  # Copier le script create_users.sh sur le serveur
  provisioner "file" {
    source      = "../partie1/create_users.sh"
    destination = "/tmp/create_users.sh"
  }

  # Copier le fichier users.txt
  provisioner "file" {
    source      = "../partie1/users.txt"
    destination = "/tmp/users.txt"
  }

  # Exécuter le script
  provisioner "remote-exec" {
    inline = [
      "chmod +x /tmp/create_users.sh",
      "sudo /tmp/create_users.sh ${var.group_name}"
    ]
  }
}
