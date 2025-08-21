#!/bin/bash

echo "🚀 Configuration du VPS pour Docker..."

# Mettre à jour le système
sudo apt update && sudo apt upgrade -y

# Installer les dépendances
sudo apt install -y apt-transport-https ca-certificates curl software-properties-common git

# Ajouter la clé GPG Docker
curl -fsSL https://download.docker.com/linux/ubuntu/gpg | sudo apt-key add -

# Ajouter le repository Docker
sudo add-apt-repository "deb [arch=amd64] https://download.docker.com/linux/ubuntu $(lsb_release -cs) stable"

# Installer Docker
sudo apt update
sudo apt install -y docker-ce docker-ce-cli containerd.io

# Installer Docker Compose
sudo curl -L "https://github.com/docker/compose/releases/download/v2.20.0/docker-compose-$(uname -s)-$(uname -m)" -o /usr/local/bin/docker-compose
sudo chmod +x /usr/local/bin/docker-compose

# Démarrer Docker
sudo systemctl start docker
sudo systemctl enable docker

# Ajouter l'utilisateur au groupe docker
sudo usermod -aG docker $USER

# Créer le dossier de l'application
sudo mkdir -p /opt/todo-app
sudo chown $USER:$USER /opt/todo-app

# Configurer le firewall
sudo ufw allow 22/tcp    # SSH
sudo ufw allow 80/tcp    # HTTP
sudo ufw allow 443/tcp   # HTTPS
sudo ufw allow 3000/tcp  # API (temporaire pour les tests)
sudo ufw --force enable

echo "✅ Configuration VPS terminée !"
echo "📝 N'oubliez pas de :"
echo "   1. Ajouter votre clé SSH publique"
echo "   2. Configurer les secrets GitHub"
echo "   3. Créer un compte Docker Hub"
echo ""
echo "🔄 Redémarrez votre session SSH pour utiliser Docker sans sudo :"
echo "   newgrp docker"
