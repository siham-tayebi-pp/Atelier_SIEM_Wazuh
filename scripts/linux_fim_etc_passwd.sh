#!/usr/bin/env bash
# linux_fim_etc_passwd.sh
# Test du module FIM en touchant le fichier /etc/passwd (sans l'endommager)

set -e

FILE="/etc/passwd"

echo "[*] Test FIM sur ${FILE}"

echo "[*] Ajout d'un commentaire temporaire (sans casser la syntaxe)..."
sudo bash -c "echo '# test_fim_wazuh' >> ${FILE}"

sleep 2

echo "[*] Nettoyage : suppression de la ligne ajoutée..."
sudo sed -i '/# test_fim_wazuh/d' "${FILE}"

echo
echo "=============================================="
echo "[✓] Modification contrôlée de ${FILE} effectuée."
echo "Vérifie les événements FIM dans Wazuh (File Integrity Monitoring)."
echo "=============================================="
