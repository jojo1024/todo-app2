#!/bin/bash

echo "🧪 Test local de l'application..."

# Vérifier que Docker est installé
if ! command -v docker &> /dev/null; then
    echo "❌ Docker n'est pas installé. Veuillez l'installer d'abord."
    exit 1
fi

if ! command -v docker-compose &> /dev/null; then
    echo "❌ Docker Compose n'est pas installé. Veuillez l'installer d'abord."
    exit 1
fi

echo "✅ Docker et Docker Compose sont installés"

# Construire et démarrer les services
echo "🔨 Construction des services..."
docker-compose up -d --build

# Attendre que les services soient prêts
echo "⏳ Attente du démarrage des services..."
sleep 45

# Vérifier le statut des services
echo "📊 Statut des services:"
docker-compose ps

# Tester le backend
echo "🔧 Test du backend..."
if curl -s http://localhost:3000 > /dev/null; then
    echo "✅ Backend accessible sur http://localhost:3000"
else
    echo "❌ Backend non accessible"
fi

# Tester le frontend
echo "🌐 Test du frontend..."
if curl -s http://localhost > /dev/null; then
    echo "✅ Frontend accessible sur http://localhost"
else
    echo "❌ Frontend non accessible"
fi

# Tester MySQL
echo "🗄️  Test de MySQL..."
if docker exec app_mysql mysql -u root -prootpassword -e "SELECT 1;" > /dev/null 2>&1; then
    echo "✅ MySQL accessible"
else
    echo "❌ MySQL non accessible"
fi

echo ""
echo "🎯 Tests terminés !"
echo "Pour voir les logs: docker-compose logs -f"
echo "Pour arrêter: docker-compose down"
