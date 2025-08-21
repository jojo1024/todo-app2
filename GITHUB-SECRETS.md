# 🔑 Configuration des Secrets GitHub

Pour que le déploiement automatique fonctionne, vous devez configurer ces secrets dans votre repository GitHub.

## 📍 Comment ajouter des secrets GitHub

1. Allez sur votre repository GitHub
2. Cliquez sur **Settings** (Paramètres)
3. Dans le menu de gauche, cliquez sur **Secrets and variables** > **Actions**
4. Cliquez sur **New repository secret**

## 🔐 Secrets à configurer

### **VPS_HOST**
- **Description** : L'adresse IP de votre VPS
- **Valeur** : `123.456.789.012` (remplacez par votre IP)

### **VPS_USER**
- **Description** : Nom d'utilisateur pour se connecter au VPS
- **Valeur** : `root` ou `ubuntu` (selon votre distribution)

### **VPS_SSH_KEY**
- **Description** : Clé SSH privée pour se connecter au VPS
- **Comment générer** :
  ```bash
  # Sur votre machine locale
  ssh-keygen -t rsa -b 4096 -C "github-actions"
  
  # Afficher la clé privée (à copier dans GitHub)
  cat ~/.ssh/id_rsa
  
  # Afficher la clé publique (à ajouter sur le VPS)
  cat ~/.ssh/id_rsa.pub
  ```
- **⚠️ IMPORTANT** : Copiez tout le contenu de la clé privée, y compris les lignes `-----BEGIN` et `-----END`

### **DOCKER_USERNAME**
- **Description** : Votre nom d'utilisateur Docker Hub
- **Valeur** : `votre_username_dockerhub`

### **DOCKER_PASSWORD**
- **Description** : Votre mot de passe Docker Hub ou token
- **Valeur** : `votre_mot_de_passe_dockerhub`
- **💡 Conseil** : Utilisez un token d'accès plutôt qu'un mot de passe

## 🛠️ Configuration sur le VPS

### **1. Ajouter la clé SSH publique**
```bash
# Connectez-vous à votre VPS
ssh root@votre-ip-vps

# Créer le dossier .ssh s'il n'existe pas
mkdir -p ~/.ssh

# Ajouter votre clé publique
echo "votre_cle_publique_ssh" >> ~/.ssh/authorized_keys

# Sécuriser les permissions
chmod 600 ~/.ssh/authorized_keys
chmod 700 ~/.ssh
```

### **2. Installer Docker sur le VPS**
```bash
# Exécuter le script de configuration
curl -sSL https://raw.githubusercontent.com/votre-username/votre-repo/main/scripts/setup-vps.sh | bash
```

### **3. Créer le fichier .env sur le VPS**
```bash
# Créer le dossier de l'application
sudo mkdir -p /opt/todo-app
cd /opt/todo-app

# Créer le fichier .env
sudo nano .env
```

Contenu du fichier `.env` :
```env
# Configuration Docker Hub
DOCKER_USERNAME=votre_username_dockerhub

# Configuration de la base de données
DB_HOST=mysql
DB_USER=todo_user
DB_PASSWORD=mot_de_passe_securise_todo
DB_NAME=todo_db
DB_ROOT_PASSWORD=mot_de_passe_root_securise

# Configuration de l'application
NODE_ENV=production
PORT=3000

# Configuration de sécurité
JWT_SECRET=votre_jwt_secret_super_securise_de_32_caracteres_minimum
SESSION_SECRET=votre_session_secret_super_securise_de_32_caracteres_minimum

# Configuration CORS
CORS_ORIGIN=http://votre-ip-vps,https://votre-domaine.com
```

## 🔄 Workflow de déploiement

Une fois configuré, le déploiement se fait automatiquement :

1. **Push sur main/master** → Déclenche GitHub Actions
2. **Build des images** → Pousse sur Docker Hub
3. **Déploiement sur VPS** → Pull des nouvelles images et redémarrage

## 🧪 Test du déploiement

```bash
# Pousser du code pour déclencher le déploiement
git add .
git commit -m "🚀 Deploy to production"
git push origin main
```

## 📊 Vérification

Après le déploiement, vérifiez :
- **GitHub Actions** : Vérifiez que le workflow s'est exécuté sans erreur
- **VPS** : `docker-compose ps` pour voir les conteneurs
- **Application** : `http://votre-ip-vps` pour tester

## 🆘 Dépannage

### Erreur de connexion SSH
```bash
# Vérifier la connexion SSH
ssh -i ~/.ssh/id_rsa votre-user@votre-ip-vps

# Debug verbose
ssh -v votre-user@votre-ip-vps
```

### Erreur Docker Hub
```bash
# Tester la connexion à Docker Hub
docker login -u votre_username -p votre_password
```

### Logs GitHub Actions
- Allez dans l'onglet **Actions** de votre repository
- Cliquez sur le workflow qui a échoué
- Vérifiez les logs détaillés
