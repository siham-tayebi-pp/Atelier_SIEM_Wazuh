#!/usr/bin/env bash
# linux_bruteforce_ssh.sh
# Simule plusieurs tentatives SSH échouées pour générer des alertes Wazuh (Rule 5710)

TARGET_HOST="@IP publique du Linux-Client"   # ou IP publique du Linux-Client 
PORT=22
ATTEMPTS=8

USERS=(
  "fakeuser"
  "sihamtayebi"
  "imanetayebi"
  "alitayebi"
  "fouziaelouai"
  "hamidtayebi"
  "fakeuser7"
  "adminfalse"
)

echo "[*] Simulation de bruteforce SSH vers ${TARGET_HOST}:${PORT}"
echo "[*] Nombre de tentatives : ${ATTEMPTS}"
echo

for u in "${USERS[@]}"; do
  echo "[*] Tentative avec l'utilisateur : ${u}"
  ssh -o ConnectTimeout=3 -o StrictHostKeyChecking=no "${u}@${TARGET_HOST}" "exit" || true
done

echo
echo "=============================================="
echo "[✓] Bruteforce SSH simulé."
echo "Vérifie les alertes dans Wazuh : Rule ID 5710 (user inexistant)."
echo "=============================================="
