#!/usr/bin/env bash
# install_wazuh_server.sh
# Installation Wazuh All-in-One sur Ubuntu 22.04 (serveur)

set -e

echo "[*] Mise à jour du système..."
sudo apt update && sudo apt -y upgrade

echo "[*] Téléchargement du script d'installation Wazuh..."
curl -sO https://packages.wazuh.com/4.7/wazuh-install.sh

echo "[*] Lancement de l'installation All-in-One..."
sudo bash wazuh-install.sh -a

echo
echo "=============================================="
echo "[✓] Installation Wazuh terminée."
echo " - Dashboard : https://IP_WAZUH_SERVER"
echo " - Utilisateur par défaut : admin"
echo " - Mot de passe : Sera indiqué à la fin du script Wazuh"
echo "=============================================="
