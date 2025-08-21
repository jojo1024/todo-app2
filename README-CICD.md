# 🚀 Déploiement Automatique avec GitHub Actions

Ce guide vous explique comment configurer un déploiement automatique de votre application React + Node.js sur votre VPS avec GitHub Actions et Docker.

## 🎯 Comment ça fonctionne

```mermaid
graph LR
    A[📝 Push Code] --> B[🔄 GitHub Actions]
    B --> C[🏗️ Build Images]
    C --> D[📦 Docker Hub]
    D --> E[🚀 Deploy VPS]
    E --> F[✅ App Live]
```

## 📋 Étapes de configuration

### **1. 🐳 Créer un compte Docker Hub**
1. Allez sur [hub.docker.com](https://hub.docker.com)
2. Créez un compte gratuit
3. Créez un **Access Token** :
   - Settings → Security → New Access Token
   - Notez le token (vous ne pourrez plus le voir)

### **2. ⚙️ Configurer votre VPS**
```bash
# Copier et exécuter le script de configuration
curl -sSL https://raw.githubusercontent.com/votre-username/votre-repo/main/scripts/setup-vps.sh | bash

# Redémarrer la session pour utiliser Docker
newgrp docker
```

### **3. 🔑 Configurer les clés SSH**
```bash
# Générer une paire de clés SSH
ssh-keygen -t rsa -b 4096 -C "github-actions" -f ~/.ssh/github_actions

# Copier la clé publique sur le VPS
ssh-copy-id -i ~/.ssh/github_actions.pub votre-user@votre-ip-vps

# Afficher la clé privée pour GitHub
cat ~/.ssh/github_actions
```

### **4. 🔐 Configurer les secrets GitHub**
Allez dans **Settings → Secrets and variables → Actions** et ajoutez :

| Secret | Valeur | Description |
|--------|--------|-------------|
| `VPS_HOST` | `123.456.789.012` | IP de votre VPS |
| `VPS_USER` | `root` ou `ubuntu` | Utilisateur SSH |
| `VPS_SSH_KEY` | Contenu de `~/.ssh/github_actions` | Clé SSH privée |
| `DOCKER_USERNAME` | Votre username Docker Hub | Login Docker Hub |
| `DOCKER_PASSWORD` | Votre token Docker Hub | Token d'accès |

### **5. 📁 Préparer le VPS**
```bash
# Connectez-vous à votre VPS
ssh votre-user@votre-ip-vps

# Créer les dossiers nécessaires
sudo mkdir -p /opt/todo-app
sudo chown $USER:$USER /opt/todo-app
cd /opt/todo-app

# Créer le fichier .env
nano .env
```

Contenu du fichier `.env` :
```env
DOCKER_USERNAME=votre_username_dockerhub
DB_HOST=mysql
DB_USER=todo_user
DB_PASSWORD=mot_de_passe_securise_todo
DB_NAME=todo_db
DB_ROOT_PASSWORD=mot_de_passe_root_securise
NODE_ENV=production
PORT=3000
JWT_SECRET=votre_jwt_secret_super_securise_de_32_caracteres_minimum
SESSION_SECRET=votre_session_secret_super_securise_de_32_caracteres_minimum
CORS_ORIGIN=http://votre-ip-vps,https://votre-domaine.com
```

## 🔄 Workflow de déploiement

### **Déclenchement automatique**
Le déploiement se déclenche automatiquement lors d'un push sur la branche `main` ou `master`.

### **Étapes du workflow**
1. **🧪 Tests & Build** : Construction des images Docker
2. **📦 Push to Docker Hub** : Publication des images
3. **🚀 Deploy to VPS** : Déploiement sur le serveur
4. **📢 Notification** : Confirmation du déploiement

### **Commandes manuelles**
```bash
# Déployer les changements
git add .
git commit -m "🚀 Deploy new features"
git push origin main

# Le déploiement commence automatiquement !
```

## 📊 Surveillance et maintenance

### **Vérifier le statut**
```bash
# Sur le VPS
cd /opt/todo-app
docker-compose ps
docker-compose logs -f
```

### **Mise à jour manuelle (si nécessaire)**
```bash
# Sur le VPS
cd /opt/todo-app
docker-compose pull
docker-compose up -d
docker image prune -f
```

### **Sauvegardes automatiques**
```bash
# Ajouter dans crontab
0 2 * * * docker exec todo_mysql_prod mysqldump -u root -p$DB_ROOT_PASSWORD $DB_NAME > /opt/backups/todo_$(date +\%Y\%m\%d).sql
```

## 🔧 Configuration avancée

### **SSL avec Let's Encrypt**
```bash
# Sur le VPS
sudo apt install certbot python3-certbot-nginx
sudo certbot --nginx -d votre-domaine.com
```

### **Monitoring avec Uptime Robot**
1. Créez un compte sur [uptimerobot.com](https://uptimerobot.com)
2. Ajoutez un monitor HTTP pour `http://votre-ip-vps`
3. Configurez les alertes par email

### **Logs centralisés**
```yaml
# Ajouter dans docker-compose.yml
logging:
  driver: "json-file"
  options:
    max-size: "10m"
    max-file: "3"
```

## 🆘 Dépannage

### **Erreurs courantes**

#### ❌ Échec de connexion SSH
```bash
# Vérifier la connexion
ssh -v votre-user@votre-ip-vps

# Vérifier les permissions
chmod 600 ~/.ssh/github_actions
chmod 700 ~/.ssh
```

#### ❌ Erreur Docker Hub
```bash
# Tester la connexion
docker login -u votre_username -p votre_token
```

#### ❌ Port déjà utilisé
```bash
# Vérifier les ports
sudo netstat -tlnp | grep :80
sudo netstat -tlnp | grep :3000

# Arrêter les services conflictuels
sudo systemctl stop apache2
sudo systemctl stop nginx
```

### **Vérifications rapides**
```bash
# Services Docker
docker-compose ps

# Logs récents
docker-compose logs --tail=50

# Espace disque
df -h

# Mémoire
free -h

# Processus
htop
```

## 📈 Optimisations

### **Cache Docker**
Le workflow utilise GitHub Actions cache pour accélérer les builds.

### **Images multi-stage**
Les Dockerfiles utilisent des builds multi-stage pour réduire la taille des images.

### **Health checks**
Les services incluent des health checks pour s'assurer qu'ils sont prêts avant les dépendances.

## 🎉 Félicitations !

Une fois configuré, votre application se déploiera automatiquement à chaque push ! 

**Votre workflow CI/CD est prêt !** 🚀

---

**Liens utiles :**
- [Documentation GitHub Actions](https://docs.github.com/en/actions)
- [Documentation Docker](https://docs.docker.com/)
- [Docker Hub](https://hub.docker.com/)
- [Let's Encrypt](https://letsencrypt.org/)
