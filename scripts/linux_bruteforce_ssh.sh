#!/usr/bin/env bash
# install_wazuh_agent_linux.sh
# Installation de l'agent Wazuh sur Linux-Client (Ubuntu)

set -e

WAZUH_MANAGER_IP="X.X.X.X"   # <-- à remplacer par l'IP du serveur Wazuh
AGENT_NAME="Linux-Client"    # nom qui apparaîtra dans le dashboard

echo "[*] Mise à jour du système..."
sudo apt update && sudo apt -y upgrade

echo "[*] Téléchargement du package agent Wazuh..."
curl -sO https://packages.wazuh.com/4.x/apt/wazuh-agent_4.7.0-1_amd64.deb

echo "[*] Installation de l'agent..."
sudo dpkg -i wazuh-agent_4.7.0-1_amd64.deb

echo "[*] Configuration de l'agent..."
sudo sed -i "s/^ *<address>.*<\\/address>/  <address>${WAZUH_MANAGER_IP}<\\/address>/" /var/ossec/etc/ossec.conf
sudo sed -i "s/^ *<node_name>.*<\\/node_name>/  <node_name>${AGENT_NAME}<\\/node_name>/" /var/ossec/etc/ossec.conf

echo "[*] Activation et démarrage du service..."
sudo systemctl daemon-reload
sudo systemctl enable wazuh-agent
sudo systemctl start wazuh-agent

echo
echo "=============================================="
echo "[✓] Agent Linux installé et démarré."
echo " - Manager : ${WAZUH_MANAGER_IP}"
echo " - Nom     : ${AGENT_NAME}"
echo "=============================================="
