#!/bin/bash

# Chemins et noms
EXT_DIR="/tmp/vscode-exts"
mkdir -p $EXT_DIR
cd $EXT_DIR

# Téléchargement direct en .vsix (on évite le double renommage gz si possible)
wget --retry-on-http-error=429 "https://marketplace.visualstudio.com/_apis/public/gallery/publishers/GitHub/vsextensions/copilot/1.270.0/vspackage" -O copilot.vsix
wget --retry-on-http-error=429 "https://marketplace.visualstudio.com/_apis/public/gallery/publishers/GitHub/vsextensions/copilot-chat/0.23.0/vspackage" -O copilot-chat.vsix

# Configuration settings.json (plus propre que sed pour éviter les doublons)
# On s'assure que le dossier existe
mkdir -p ~/.local/share/code-server/User/
if [ ! -f ~/.local/share/code-server/User/settings.json ]; then
    echo "{}" > ~/.local/share/code-server/User/settings.json
fi

# Utilisation de jq si disponible, sinon ton sed fonctionne mais attention au format JSON
sed -i 's/}/,\n  "github.copilot.editor.enableAutoCompletions": true,\n  "chat.extensionUnification.enabled": false\n}/' ~/.local/share/code-server/User/settings.json

# Installation (on force pour écraser les résidus corrompus)
code-server --install-extension copilot.vsix --force
code-server --install-extension copilot-chat.vsix --force

# Nettoyage
rm copilot.vsix copilot-chat.vsix
