@echo off
echo 🧪 Test local de l'application sur Windows...
echo.

REM Vérifier que Docker est démarré
echo 📦 Vérification de Docker...
docker ps >nul 2>&1
if %errorlevel% neq 0 (
    echo ❌ Docker n'est pas démarré. Veuillez démarrer Docker Desktop.
    echo.
    echo 💡 Ouvrez Docker Desktop depuis le menu Démarrer et attendez que l'icône devienne verte.
    pause
    exit /b 1
)

echo ✅ Docker est démarré et fonctionne !
echo.

REM Copier le fichier d'environnement
if not exist .env (
    echo 📝 Création du fichier .env...
    copy env.example .env >nul
    echo ✅ Fichier .env créé
    echo.
)

REM Construire et démarrer les services
echo 🔨 Construction et démarrage des services...
docker-compose -f docker-compose.dev.yml up -d --build

REM Attendre que les services soient prêts
echo.
echo ⏳ Attente du démarrage des services (45 secondes)...
timeout /t 45 /nobreak >nul

REM Vérifier le statut des services
echo.
echo 📊 Statut des services:
docker-compose -f docker-compose.dev.yml ps

echo.
echo 🎯 Test terminé !
echo.
echo 🌐 Frontend accessible sur: http://localhost
echo 🔧 Backend accessible sur: http://localhost:3000
echo 🗄️  MySQL accessible sur: localhost:3306
echo.
echo 💡 Commandes utiles:
echo    - Voir les logs: docker-compose -f docker-compose.dev.yml logs -f
echo    - Arrêter: docker-compose -f docker-compose.dev.yml down
echo    - Redémarrer: docker-compose -f docker-compose.dev.yml restart
echo.
pause
