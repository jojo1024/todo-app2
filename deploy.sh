#!/bin/bash

echo "🚀 Déploiement de l'application sur le VPS..."

# Arrêter et supprimer les conteneurs existants
echo "📦 Arrêt des conteneurs existants..."
docker-compose down

# Supprimer les images pour forcer un rebuild
echo "🧹 Nettoyage des images..."
docker system prune -f

# Reconstruire et démarrer les services
echo "🔨 Construction et démarrage des services..."
docker-compose up -d --build

# Attendre que MySQL soit prêt
echo "⏳ Attente du démarrage de MySQL..."
sleep 30

# Vérifier le statut des services
echo "📊 Statut des services:"
docker-compose ps

# Afficher les logs
echo "📝 Logs des services:"
docker-compose logs --tail=20

echo "✅ Déploiement terminé !"
echo "🌐 Frontend accessible sur: http://localhost"
echo "🔧 Backend accessible sur: http://localhost:3000"
echo "🗄️  MySQL accessible sur: localhost:3306"
