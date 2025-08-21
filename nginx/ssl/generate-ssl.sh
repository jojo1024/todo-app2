#!/bin/bash

# Générer une clé privée
openssl genrsa -out key.pem 2048

# Générer un certificat auto-signé
openssl req -new -x509 -key key.pem -out cert.pem -days 365 -subj "/C=FR/ST=IDF/L=Paris/O=Dev/CN=localhost"

echo "Certificats SSL générés :"
echo "- key.pem (clé privée)"
echo "- cert.pem (certificat)"
echo ""
echo "⚠️  ATTENTION : Ces certificats sont auto-signés et ne sont que pour le développement local !"
echo "   Pour la production, utilisez Let's Encrypt ou un certificat valide."
