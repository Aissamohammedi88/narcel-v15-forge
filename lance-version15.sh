cat << 'EOF' > ~/lancer_app_direct.sh
#!/usr/bin/env bash

# 1. Localiser le fichier nercel15.py où qu'il soit
DIR=$(find "$HOME" -maxdepth 3 -name "nercel15.py" 2>/dev/null | head -n 1 | xargs dirname)

if [ -z "$DIR" ]; then
    echo "❌ Erreur : nercel15.py introuvable dans ~/."
    exit 1
fi

echo "📂 Dossier NERCEL détecté : $DIR"
cd "$DIR"

# 2. Vérifier et démarrer le serveur NERCEL sur le port 5067
PORT=5067
if ! nc -z 127.0.0.1 "$PORT" 2>/dev/null; then
    echo "🚀 Démarrage du serveur NERCEL..."
    python3 nercel15.py > /tmp/nercel.log 2>&1 &
    sleep 2
fi

if nc -z 127.0.0.1 "$PORT" 2>/dev/null; then
    echo "✅ Serveur NERCEL actif sur http://127.0.0.1:$PORT"
else
    echo "⚠️ Le serveur met du temps à répondre. Vérification du log :"
    cat /tmp/nercel.log | tail -n 10
fi

# 3. Ouvrir en VRAIE application de bureau (sans barre de navigateur)
URL="http://127.0.0.1:$PORT"

if command -v chromium-browser >/dev/null 2>&1; then
    echo "🖥️  Ouverture en application native (Chromium App Mode)..."
    chromium-browser --app="$URL" --window-size=1280,850 --user-data-dir="/tmp/nercel-profile" >/dev/null 2>&1 &
elif command -v google-chrome >/dev/null 2>&1; then
    echo "🖥️  Ouverture en application native (Chrome App Mode)..."
    google-chrome --app="$URL" --window-size=1280,850 --user-data-dir="/tmp/nercel-profile" >/dev/null 2>&1 &
elif command -v brave-browser >/dev/null 2>&1; then
    echo "🖥️  Ouverture en application native (Brave App Mode)..."
    brave-browser --app="$URL" --window-size=1280,850 --user-data-dir="/tmp/nercel-profile" >/dev/null 2>&1 &
else
    echo "📦 Installation du moteur d'affichage autonome..."
    sudo apt update -y && sudo apt install -y chromium-browser
    chromium-browser --app="$URL" --window-size=1280,850 --user-data-dir="/tmp/nercel-profile" >/dev/null 2>&1 &
fi

echo "🎉 Application NERCEL lancée avec succès !"
EOF

chmod +x ~/lancer_app_direct.sh
~/lancer_app_direct.sh
