# 🚀 Guide de Déploiement Docker sur VPS

Ce guide vous explique comment déployer votre application React + Node.js sur un VPS avec Docker.

## 📋 Prérequis

- Un VPS avec Ubuntu 20.04+ ou CentOS 8+
- Accès SSH root ou sudo
- Un nom de domaine (optionnel mais recommandé)

## 🔧 Installation de Docker sur le VPS

### Ubuntu/Debian
```bash
# Mettre à jour le système
sudo apt update && sudo apt upgrade -y

# Installer les dépendances
sudo apt install -y apt-transport-https ca-certificates curl software-properties-common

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
```

### CentOS/RHEL
```bash
# Installer les dépendances
sudo yum install -y yum-utils

# Ajouter le repository Docker
sudo yum-config-manager --add-repo https://download.docker.com/linux/centos/docker-ce.repo

# Installer Docker
sudo yum install -y docker-ce docker-ce-cli containerd.io

# Installer Docker Compose
sudo curl -L "https://github.com/docker/compose/releases/download/v2.20.0/docker-compose-$(uname -s)-$(uname -m)" -o /usr/local/bin/docker-compose
sudo chmod +x /usr/local/bin/docker-compose

# Démarrer Docker
sudo systemctl start docker
sudo systemctl enable docker

# Ajouter l'utilisateur au groupe docker
sudo usermod -aG docker $USER
```

## 📁 Structure du Projet

```
docker/
├── backend/
│   ├── Dockerfile
│   ├── .dockerignore
│   └── src/
├── frontend/
│   ├── Dockerfile
│   ├── .dockerignore
│   └── nginx.conf
├── nginx/
│   └── nginx.conf
├── docker-compose.yml
├── deploy.sh
└── README-DEPLOY.md
```

## 🚀 Déploiement

### 1. Cloner le projet sur le VPS
```bash
git clone <votre-repo> /opt/app
cd /opt/app
```

### 2. Configurer les variables d'environnement
```bash
# Créer le fichier .env
cp .env.production .env

# Éditer les variables selon votre configuration
nano .env
```

### 3. Lancer le déploiement
```bash
# Rendre le script exécutable
chmod +x deploy.sh

# Lancer le déploiement
./deploy.sh
```

### 4. Vérifier le statut
```bash
# Voir les conteneurs en cours
docker-compose ps

# Voir les logs
docker-compose logs -f

# Tester l'application
curl http://localhost
```

## 🔒 Configuration SSL (HTTPS)

### 1. Installer Certbot
```bash
sudo apt install -y certbot python3-certbot-nginx
```

### 2. Obtenir un certificat Let's Encrypt
```bash
sudo certbot --nginx -d votre-domaine.com
```

### 3. Configurer le renouvellement automatique
```bash
sudo crontab -e

# Ajouter cette ligne
0 12 * * * /usr/bin/certbot renew --quiet
```

## 📊 Monitoring et Maintenance

### Voir les ressources utilisées
```bash
docker stats
```

### Sauvegarder la base de données
```bash
docker exec app_mysql mysqldump -u root -prootpassword appdb > backup.sql
```

### Mettre à jour l'application
```bash
git pull
docker-compose down
docker-compose up -d --build
```

### Nettoyer Docker
```bash
# Supprimer les conteneurs arrêtés
docker container prune

# Supprimer les images non utilisées
docker image prune

# Supprimer les volumes non utilisés
docker volume prune

# Nettoyer tout
docker system prune -a
```

## 🚨 Dépannage

### Vérifier les logs
```bash
# Logs d'un service spécifique
docker-compose logs backend
docker-compose logs frontend
docker-compose logs mysql

# Logs en temps réel
docker-compose logs -f
```

### Redémarrer un service
```bash
docker-compose restart backend
```

### Reconstruire un service
```bash
docker-compose up -d --build backend
```

### Accéder à un conteneur
```bash
docker exec -it app_backend sh
docker exec -it app_mysql mysql -u root -p
```

## 🔧 Configuration Firewall

### UFW (Ubuntu)
```bash
sudo ufw allow 22/tcp    # SSH
sudo ufw allow 80/tcp    # HTTP
sudo ufw allow 443/tcp   # HTTPS
sudo ufw enable
```

### Firewalld (CentOS)
```bash
sudo firewall-cmd --permanent --add-service=ssh
sudo firewall-cmd --permanent --add-service=http
sudo firewall-cmd --permanent --add-service=https
sudo firewall-cmd --reload
```

## 📈 Optimisations

### 1. Limiter la mémoire des conteneurs
Ajouter dans `docker-compose.yml`:
```yaml
services:
  backend:
    deploy:
      resources:
        limits:
          memory: 512M
        reservations:
          memory: 256M
```

### 2. Activer le mode production
```bash
export NODE_ENV=production
docker-compose up -d
```

### 3. Configurer les logs
```bash
# Rotation des logs
docker run --log-driver json-file --log-opt max-size=10m --log-opt max-file=3
```

## 🎯 Prochaines étapes

1. **Monitoring**: Installer Prometheus + Grafana
2. **CI/CD**: Configurer GitHub Actions ou GitLab CI
3. **Load Balancer**: Ajouter Traefik ou HAProxy
4. **Backup**: Automatiser les sauvegardes
5. **Monitoring**: Configurer des alertes

## 📞 Support

En cas de problème, vérifiez :
- Les logs Docker : `docker-compose logs`
- Le statut des services : `docker-compose ps`
- Les ressources système : `docker stats`
- La connectivité réseau : `docker network ls`

---

**Bon déploiement ! 🚀**
