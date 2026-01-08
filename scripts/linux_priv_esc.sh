#!/usr/bin/env bash
# linux_priv_esc.sh
# Génère des événements d'élévation de privilèges (sudo/su) pour Wazuh (Rule 5501, T1078)

echo "[*] Simulation d'élévation de privilèges..."

echo "[*] Commande sudo qui va être loggée..."
sudo whoami || true

echo
echo "[*] Si possible, ouvrir un shell root (su) pour générer encore plus d'événements."
echo "   (si le mot de passe root est configuré)"
echo

echo "=============================================="
echo "[✓] Événements PAM / sudo générés."
echo "Vérifie les alertes dans Wazuh : Rule 5501, MITRE T1078."
echo "=============================================="
