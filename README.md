# Atelier_SIEM_Wazuh
Plateforme complète de supervision et de protection de la sécurité basée sur Wazuh, combinant les approches SIEM (Security Information and Event Management) et EDR (Endpoint Detection and Response), déployée sur AWS Learner Lab.
Atelier Sécurité des Endpoints et Supervision SIEM – Multi-OS (Linux & Windows)
# Description

Ce projet met en œuvre une plateforme complète de supervision et de protection des endpoints dans un environnement multi-OS (Linux et Windows) sur le Cloud AWS.
Il combine les approches SIEM (Security Information and Event Management) et EDR (Endpoint Detection and Response) à l’aide de Wazuh, pour illustrer le fonctionnement d’un SOC (Security Operations Center) moderne.

Grâce à ce projet, les participants peuvent observer en temps réel les événements de sécurité, analyser les incidents et tester les mécanismes de détection et de réponse aux menaces.

# Prérequis

Compte AWS Learner Lab ou accès à EC2.

## Instances EC2 :

## Wazuh-Server : Ubuntu 22.04 LTS (t3.large recommandé)

## Linux-Client : Ubuntu 22.04 (t2.micro/t3.micro OK)

## Windows-Client : Windows Server 2025 (t2.medium minimum)

Accès SSH (Linux) / RDP (Windows)

Navigateur pour accéder au dashboard Wazuh

Connaissances de base Linux, Windows et Cloud AWS

# Architecture du Lab
## Composants principaux

### Wazuh Server (Ubuntu) : collecte, corrèle, analyse et visualise les événements de sécurité.

### Client Linux (Ubuntu) : supervisé par l’agent Wazuh.

### Client Windows Server 2025 : supervisé par l’agent Wazuh (+ option Sysmon pour EDR enrichi).

### VPC AWS : configuration réseau sécurisée avec règles de communication entre les composants.

## Flux réseau

### Agents → Wazuh Server : 1514/TCP (ou UDP selon configuration)

### Enrôlement agent : 1515/TCP

### Accès Dashboard : HTTPS 443 (ou 5601 selon déploiement)

(Ajouter un schéma simple VPC + SG + instances ici pour illustrer l’architecture)

# Installation et Déploiement
## 1. Déploiement des instances EC2

Créer un VPC et un subnet unique pour toutes les instances.

Déployer 3 instances EC2 :

Wazuh-Server : Ubuntu 22.04, 30 GB stockage

Linux-Client : Ubuntu 22.04

Windows-Client : Windows Server 2025

## 2. Configuration des Security Groups

Wazuh-Server :

22/tcp (SSH) depuis ton IP

443/tcp (Dashboard) depuis ton IP

1514 + 1515/tcp depuis SG des clients

Linux-Client :

22/tcp depuis ton IP

Windows-Client :

3389/tcp depuis ton IP

## 3. Installation Wazuh All-in-One (Ubuntu)
sudo apt update && sudo apt -y upgrade
curl -sO https://packages.wazuh.com/4.7/wazuh-install.sh
sudo bash wazuh-install.sh -a


À la fin, le script affiche :

URL Dashboard : https://IP_SERVER_WAZUH

User : admin

Mot de passe généré

## 4. Enrôlement des agents

Linux Client : via Dashboard → Agents Management → Deploy new agent

Windows Client : via Dashboard → Agents Management → Deploy new agent (PowerShell pour l’installation)

## 5. Vérification

Wazuh Server : sudo systemctl status wazuh-manager

Wazuh Indexer : sudo systemctl status wazuh-indexer

Wazuh Dashboard : sudo systemctl status wazuh-dashboard

Clients : vérifier que l’agent est Running

# Exemples et Démo
## Linux Client

### Tentatives SSH échouées : bruteforce simulé → alertes “authentication failed”

### Élévation de privilèges : sudo su → événements sudo

### Modification fichier sensible : echo "test" | sudo tee -a /etc/passwd → FIM alert

## Windows Client

### Échec de login RDP : 4625 → alertes Windows Security

### Création d’utilisateur local :

net user labuser P@ssw0rd! /add
net localgroup administrators labuser /add


Option EDR enrichi : installer Sysmon pour générer des logs de création de processus, connexion réseau, etc.

Visualisation dans Wazuh

Dashboard → Security events / Threat hunting

Filtrer par agent : Linux-Client ou Windows-Client

Filtrer par événements : sshd, authentication_failed, user added, group changed, process creation, network connection

# Objectifs du TP

L’objectif est de mettre en œuvre une plateforme complète de supervision et de protection des endpoints sur AWS, en combinant SIEM et EDR, afin de fournir une vision pratique d’un SOC moderne.

## Objectifs spécifiques :

Déployer et configurer un serveur Wazuh pour surveiller les endpoints et gérer les vulnérabilités.

Enrôler et superviser des agents Linux et Windows pour centraliser les événements.

Configurer les règles de sécurité et la communication réseau entre les composants.

Générer, collecter et analyser des événements de sécurité :

Tentatives SSH

Élévation de privilèges

Création d’utilisateurs

Modifications de fichiers sensibles (FIM)

Comprendre la complémentarité SIEM vs EDR pour la détection, l’analyse et la réponse aux menaces.

# Livrables attendus

Schéma du VPC, SG et instances

Captures écran Wazuh Dashboard : agents actifs, alertes Linux et Windows

Rapport synthétique : SIEM vs EDR, IAM/PAM, threat hunting

Séquence vidéo (5–10 minutes) de démonstration

# Auteur

Étudiant : Siham Tayebi

Encadrant : Prof. Azeddine KHIAT

Année universitaire : 2025/2026

Filière : Big Data & Cloud
