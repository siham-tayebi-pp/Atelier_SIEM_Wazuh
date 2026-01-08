
# 🛡️ Atelier SIEM / EDR avec Wazuh sur AWS

Plateforme de **supervision et de protection des endpoints** basée sur **Wazuh**, combinant **SIEM (Security Information and Event Management)** et **EDR (Endpoint Detection and Response)**, déployée sur **AWS Learner Lab**.  
Atelier **multi-OS** : Linux (Ubuntu) & Windows Server.

---

## 📌 1. Description du projet

Ce dépôt contient le lab complet d’un mini-**SOC** basé sur Wazuh, avec :

- Un **serveur Wazuh** central (Ubuntu 22.04) sur AWS.
- Un **client Linux** supervisé par un agent Wazuh.
- Un **client Windows Server 2025** supervisé (avec option **Sysmon** pour l’EDR enrichi).
- Une **architecture Cloud sécurisée** (VPC + Security Groups).

🎯 **Objectif pédagogique** :  
Observer, collecter et analyser des événements de sécurité en temps réel, et comprendre la complémentarité **SIEM + EDR** dans un environnement Cloud réel.

---

## 🧱 2. Prérequis

- Compte **AWS Learner Lab** ou accès AWS EC2.
- Connaissances de base en :
  - Linux (SSH, logs),
  - Windows Server (RDP, événements sécurité),
  - Notions AWS (VPC, Security Groups, EC2).

### 2.1. Instances EC2 utilisées

| Rôle           | OS                  | Type minimum | Stockage |
|----------------|---------------------|-------------|----------|
| Wazuh-Server   | Ubuntu 22.04 LTS    | t3.large    | 30 Go    |
| Linux-Client   | Ubuntu 22.04        | t2.micro    | 8 Go     |
| Windows-Client | Windows Server 2025 | t2.medium   | 30 Go    |


---

## 🌐 3. Architecture du Lab
> ![Architecture AWS](images/01-architecture-aws.png)
<p align="center"><b><span style="color:blue;">  Figure 1 – Schéma d’architecture AWS : VPC, 3 instances EC2 et flux réseau.</span></b></p>


### 3.1 Composants

- **Wazuh Server (Ubuntu)** : collecte, corrèle, analyse et visualise les événements (modules Manager, Indexer, Dashboard).  
- **Linux Client (Ubuntu)** : génère des événements (SSH, élévation de privilèges, modifications de fichiers critiques).  
- **Windows Client (Windows Server 2025)** : génère des événements (RDP, création d’utilisateurs, logs sécurité + Sysmon).  
- **VPC AWS** : réseau isolé avec **Security Groups** dédiés pour chaque instance.

### 3.2 Flux réseau principaux

- **Agents → Wazuh Server** : `1514/TCP` (logs)  
- **Enrôlement des agents** : `1515/TCP`  
- **Accès Dashboard** : `443/TCP` (HTTPS)  
- **Administration** :
  - SSH : `22/TCP` (Wazuh-Server & Linux-Client)
  - RDP : `3389/TCP` (Windows-Client)

  
> ![SG Linux Client](images/02-vpc-security-groups-Linux_client.png)  

<p align="center"><b><span style="color:blue;"> Figure 2 – Règles entrantes du SG du Linux-Client. </span></b></p>

> ![SG Wazuh Server](images/02-vpc-security-groups-Wazuhserver.png)  
> ![SG Wazuh Server 2](images/02-vpc-security-groups-Wazuhserver2.png)
   
<p align="center"><b><span style="color:blue;">  Figure 3 – Règles entrantes du SG du Wazuh-Server.</span></b></p>

> ![SG Windows Client](images/02-vpc-security-groups-Window-Client.png)

<p align="center"><b><span style="color:blue;"> Figure 4 – Règles entrantes du SG du Windows-Client. </span></b></p>

---

## 🚀 4. Déploiement sur AWS

### 4.1 Création des instances EC2

1. Créer un **VPC** + 1 **subnet** public.  
2. Créer les 3 instances EC2 :
   - `Wazuh-Server` (Ubuntu 22.04, t3.large)
   - `Linux-Client` (Ubuntu 22.04, t2/t3.micro)
   - `Windows-Client` (Windows Server 2025, t2.medium)  
3. Associer des **Security Groups** spécifiques.

> ![Liste EC2](images/03-ec2-list.png)  

<p align="center"><b><span style="color:blue;"> Figure 5 – Liste des instances EC2 (Wazuh-Server, Linux-Client, Windows-Client). </span></b></p> 

> ![Détails Wazuh-Server](images/04-ec2-wazuh-details.png) 

<p align="center"><b><span style="color:blue;">  Figure 6 – Détails de l’instance Wazuh-Server (type, IP, VPC).</span></b></p> 

### 4.2 Configuration des Security Groups

| Instance       | Ports ouverts        | Source                         |
|----------------|----------------------|--------------------------------|
| Wazuh-Server   | 22, 443, 1514, 1515 | IP publique admin / SG clients |
| Linux-Client   | 22                   | IP publique admin              |
| Windows-Client | 3389                 | IP publique admin              |
  
> ![SG Wazuh Server](images/05-sg-wazuh-server.png)   
> ![SG Wazuh Server 2](images/05-sg-wazuh-server2.png) 
  
<p align="center"><b><span style="color:blue;">Figure 7 – Règles Inbound du SG Wazuh-Server.  </span></b></p> 

> ![SG Linux Client](images/06-sg-linux-client.png) 

<p align="center"><b><span style="color:blue;"> Figure 8 – Règles Inbound du SG Linux-Client. </span></b></p>

> ![SG Windows Client](images/07-sg-windows-client.png)

<p align="center"><b><span style="color:blue;"> Figure 9 – Règles Inbound du SG Windows-Client. </span></b></p>

---

## 🧩 5. Installation de Wazuh Server

Sur l’instance **Wazuh-Server (Ubuntu)** :

```bash
sudo apt update && sudo apt -y upgrade
curl -sO https://packages.wazuh.com/4.7/wazuh-install.sh
sudo bash wazuh-install.sh -a

```
 

## 🤝 6. Enrôlement des agents Linux & Windows et Scénarios de démo Wazuh
---

### 6.1 Installation et accès au dashboard Wazuh

À la fin de l’installation du serveur Wazuh, le script affiche :

- **URL du dashboard** : `https://IP_WAZUH_SERVER`  
- **Utilisateur** : `admin`  
- **Mot de passe** : généré automatiquement

> ![Terminal Installation Wazuh](images/08-wazuh-install-cli.png)  

<p align="center"><b><span style="color:blue;"> Figure 10 – Terminal montrant l’installation Wazuh All‑in‑One sur le serveur Ubuntu. </span></b></p>  

> ![Login Dashboard](images/09-wazuh-dashboard-login.png)  

<p align="center"><b><span style="color:blue;"> Figure 11 – Page de connexion HTTPS au dashboard Wazuh. </span></b></p> 

> ![Dashboard Home](images/10-wazuh-dashboard-home.png)

<p align="center"><b><span style="color:blue;">Figure 12 – Page d’accueil du dashboard Wazuh après authentification.  </span></b></p>

---

### 6.2 Agent Linux (Ubuntu)

1. Dans Wazuh : `Agent management` → **Deploy new agent** → OS : *Debian/Ubuntu*.  
2. Renseigner :  
   - IP du manager (Wazuh-Server)  
   - Nom de l’agent (ex : `Linux-Client`)  
3. Copier la commande générée et l’exécuter sur le **Linux-Client** :  
   - Connexion SSH  
   - Coller la commande d’installation  
   - Démarrer l’agent si nécessaire
  
> ![Deploy Linux Agent](images/11-wazuh-deploy-agent-linux1.png)  
> ![Deploy Linux Agent](images/11-wazuh-deploy-agent-linux2.png)
> ![Deploy Linux Agent](images/11-wazuh-deploy-agent-linux3.png)
> ![Deploy Linux Agent](images/11-wazuh-deploy-agent-linux4.png)

<p align="center"><b><span style="color:blue;"> Figure 13 – Écran “Deploy new agent” pour Linux (sélection Debian/Ubuntu). </span></b></p>

> ![Linux Install CLI](images/12-linux-agent-install-cli.png)  

<p align="center"><b><span style="color:blue;"> Figure 14 – Terminal Linux avec la commande d’installation de l’agent.  </span></b></p>

> ![Linux Agent Running](images/13-linux-agent-running.png)

<p align="center"><b><span style="color:blue;"> Figure 15 – `systemctl status wazuh-agent` montrant l’agent Linux en “active (running)”.  </span></b></p>

### 6.3 Agent Windows (Windows Server 2025)

1. Récupérer le mot de passe de l’instance Windows via AWS (**Decrypt password**).  
2. Se connecter en **RDP**.  
3. Dans Wazuh : `Agent management` → **Deploy new agent** → **Windows** → récupérer la commande PowerShell / MSI.  
4. Installer l’agent sur Windows (MSI + IP manager) ou via PowerShell.  
5. Vérifier que le service **Wazuh Agent** est `Running`.
 
> ![Decrypt Windows Password](images/14-aws-decrypt-windows-password.png)  

<p align="center"><b><span style="color:blue;"> Figure 16 – Fenêtre de déchiffrement du mot de passe de l’instance Windows EC2. </span></b></p>

> ![RDP Desktop](images/15-windows-rdp-desktop.png) 


<p align="center"><b><span style="color:blue;">  Figure 17 – Bureau Windows de l’instance EC2 accessible en RDP.</span></b></p>

> ![Deploy Windows Agent](images/16-wazuh-deploy-agent-windows1.png)  
> ![Deploy Windows Agent](images/16-wazuh-deploy-agent-windows2.png)  
> ![Deploy Windows Agent](images/16-wazuh-deploy-agent-windows3.png)  
> ![Deploy Windows Agent](images/16-wazuh-deploy-agent-windows4.png)  

<p align="center"><b><span style="color:blue;"> Figure 18 – Écran “Deploy new agent” pour Windows dans Wazuh. </span></b></p>

> ![Install Windows Agent](images/17-windows-agent-install.png)  

<p align="center"><b><span style="color:blue;"> Figure 19 – Installation de l’agent Wazuh sur Windows (assistant MSI / commande). </span></b></p>

> ![Windows Agent Running](images/18-windows-agent-service-running.png)

<p align="center"><b><span style="color:blue;"> Figure 20 – Service “Wazuh Agent” en état Running dans les services Windows. </span></b></p>  

### 6.4 Vérification des agents

- Dans le dashboard Wazuh, onglet **Agents**, les agents `Linux-Client` et `Windows-Client` doivent apparaître en **Active**.
 
> ![Agents Active](images/19-wazuh-agents-active.png)
 
<p align="center"><b><span style="color:blue;"> Figure 21 – Tableau des agents Wazuh avec Linux-Client et Windows-Client en état “Active”. </span></b></p>

---

## 🧪 7. Scénarios de démo SIEM / EDR

### 7.1 Côté Linux : SIEM + FIM

**Scénario 1 – Bruteforce SSH simulé**

- 8 tentatives de connexion SSH avec des utilisateurs inexistants.  
- Détection par Wazuh : **Rule ID 5710 – "sshd: Attempt to login using a non-existent user"**.


> ![SSH Bruteforce](images/20-linux-ssh-bruteforce-alerts.png)

<p align="center"><b><span style="color:blue;"> Figure 22 – Alertes Wazuh pour les tentatives SSH échouées (bruteforce simulé) sur Linux-Client. </span></b></p>

**Scénario 2 – Élévation de privilèges**

- Utilisation de `sudo` / ouverture de session root.  
- Détection Wazuh : **Rule ID 5501 – "PAM: Login session opened"**.  
- **MITRE ATT&CK : T1078 – Valid Accounts**.
 
> ![Priv Escalation](images/21-linux-priv-escalation-alerts.png)

<p align="center"><b><span style="color:blue;"> Figure 23 – Alertes Wazuh liées à l’élévation de privilèges (PAM / sudo) sur Linux. </span></b></p>

**Scénario 3 – Modification fichier sensible (FIM)**

- Modification / test sur `/etc/passwd`.  
- Détection par le module **FIM (File Integrity Monitoring)**.
  
> ![FIM /etc/passwd](images/22-linux-fim-etc-passwd.png)

<p align="center"><b><span style="color:blue;"> Figure 24 – Détection FIM d’une modification contrôlée du fichier `/etc/passwd`. </span></b></p>

---

### 7.2 Côté Windows : SIEM + EDR (Sysmon)

**Scénario 1 – Échecs de login RDP (Event ID 4625)**

- Plusieurs tentatives RDP incorrectes.  
- Wazuh collecte les événements Windows **4625** (*Failed logon*) et **60137** (*User Logoff*).
 
> ![Failed Logon](images/23-windows-failed-logon-60122.png)  

<p align="center"><b><span style="color:blue;">Figure 25 – Événements 4625 (Failed logon) visibles pour les échecs RDP.  </span></b></p>

> ![User Logoff](images/24-windows-user-logoff-60137.png)

<p align="center"><b><span style="color:blue;"> Figure 26 – Règle Wazuh 60137 – Windows User Logoff après échecs d’authentification. </span></b></p>

**Scénario 2 – Création d’un utilisateur local**

- Commandes : `net user` + `net localgroup administrators`.  
- Détection via événements Windows (4720, 4722, 4732).
 
> ![User Created](images/25-windows-local-user-created.png)  

<p align="center"><b><span style="color:blue;">  Figure 27 – Création d’un utilisateur local sur Windows-Client (interface / commandes).</span></b></p>

> ![Account Events](images/26-windows-account-events1.png)
> ![Account Events](images/26-windows-account-events2.png)

<p align="center"><b><span style="color:blue;"> Figure 28 – Événements 4720 / 4732 liés à la gestion des comptes utilisateurs dans Wazuh. </span></b></p>

## EDR – Installation Sysmon

- Installation de Sysmon pour enrichir les logs (process, réseau, registre).  
- Wazuh collecte et corrèle les événements Sysmon.

---

### 🛠️ Étape 1 – Télécharger Sysmon

Sur la machine Windows agent :  

👉 [Sysmon Download](https://learn.microsoft.com/sysinternals/downloads/sysmon)

Extraire le fichier :  
- `Sysmon64.exe`

---

### 🛠️ Étape 2 – Télécharger une configuration pro (SwiftOnSecurity)

C’est LA config standard mondiale 👇  

👉 [SwiftOnSecurity Sysmon Config](https://github.com/SwiftOnSecurity/sysmon-config)

Télécharger :  
- `sysmonconfig-export.xml`

---

### 🛠️ Étape 3 – Installer Sysmon

Ouvrir PowerShell en **Administrateur** :

```powershell
.\Sysmon64.exe -accepteula -i sysmonconfig-export.xml
```

> ![Sysmon Installed](images/27-sysmon-installed.png)
<p align="center"><b><span style="color:blue;">Figure 29 – Installation de Sysmon  </span></b></p> 

Vérification de l’installation :
> ![Sysmon Installed](images/27-sysmon-installed2.png)
<p align="center"><b><span style="color:blue;">Figure 30 – Vérification  de l’installation   </span></b></p> 

### 🛠️ Étape 4 – Configurer Wazuh pour lire les logs Sysmon

Éditer le fichier ossec.conf sur la machine Windows et ajouter :
Sur la machine Windows :

```xml 
<localfile>
  <location>Microsoft-Windows-Sysmon/Operational</location>
  <log_format>eventchannel</log_format>
</localfile>
```

> ![Sysmon Installed](images/27-sysmon-installed3.png)
<p align="center"><b><span style="color:blue;"> Figure 31 – Édition du fichier ossec.conf sur le Windows Client  </span></b></p> 

### Redémarrer l’agent Wazuh pour appliquer la configuration :

> ![Sysmon Installed](images/27-sysmon-installed4.png) 
<p align="center"><b><span style="color:blue;">Figure 32 –  Redémarrer l’agent wazuh  </span></b></p> 

## 🛡️ Étape 5 – Activer les règles Sysmon sur Wazuh Server
Sur le serveur Wazuh :
```bash 
cd /var/ossec/etc/rules
wget https://raw.githubusercontent.com/wazuh/wazuh-ruleset/master/rules/0630-sysmon_rules.xml
systemctl restart wazuh-manager
```
> ![Sysmon Installed](images/27-sysmon-installed5.png) 
<p align="center"><b><span style="color:blue;"> Figure 33 – Preuve directe Sysmon  </span></b></p> 

## 📊 Étape 6 – Vérification
Vous avez maintenant :
- Un EDR Windows complet
- Aligné sur MITRE ATT&CK
- Avec alertes de malware, ransomwares, persistance, mouvements latéraux, etc.
> ![Sysmon Installed](images/27-sysmon-installed6.png) 


<p align="center"><b><span style="color:blue;">  Figure 34 – Vue globale des événements de sécurité Windows (dont 4720 / 4732) dans Wazuh.</span></b></p>

> ![Sysmon Events](images/28-sysmon-events-in-wazuh.png)

<p align="center"><b><span style="color:blue;">  Figure 35 – Événements Sysmon (process, réseau, registre) visibles dans Wazuh. </span></b></p>


---

### 7.3 Threat Hunting dans Wazuh

- Dashboard → **Security Events / Threat Hunting**.  
- Filtrer :  
  - **Agent** : `Linux-Client`  
  - **Mots-clés** : `sshd`, `authentication_failed`.
 
> ![Threat Hunting](images/29-threat-hunting-linux-sshd.png)
 
<p align="center"><b><span style="color:blue;">Figure 36 – Vue Threat Hunting filtrée sur Linux-Client avec les événements sshd / authentication_failed.  </span></b></p>

## 🖥️ 7.4 Sysmon – Enrichissement des logs Windows

Pour améliorer la **détection et l’analyse des événements Windows**, nous installons **Sysmon** (System Monitor, outil Microsoft Sysinternals) sur le **Windows-Client**.  

### 📌 Ce que Sysmon apporte :
- **Processus** : création/fin de processus, ligne de commande, hash des exécutables  
- **Réseau** : connexions TCP/UDP avec IP, port et process associé  
- **Fichiers et Registre** : modifications critiques, création/suppression  
- **Services et Drivers** : chargement ou arrêt  

#### Sysmon permet à Wazuh de collecter des logs très détaillés, **similaires à un vrai EDR**, et de détecter des comportements suspects tels que :  
 - Création d’utilisateurs locaux  
 - Exécution de scripts ou malware  
 - Connexions réseau inhabituelles  

💡 **Résumé** : sans Sysmon, les logs Windows sont basiques ; avec Sysmon, Wazuh peut détecter et corréler beaucoup plus d’événements, rendant le lab **SIEM + EDR** réaliste et complet.


---

## 🎯 8. Objectifs pédagogiques

Ce lab permet de :

- Déployer et configurer une plateforme **Wazuh SIEM + EDR** sur AWS.  
- Enrôler des endpoints **Linux & Windows** et centraliser leurs logs.  
- Générer et analyser des **événements de sécurité réels**.  
- Comprendre la complémentarité **SIEM vs EDR**.  
- Découvrir les pratiques de base d’un **SOC moderne** (alertes, corrélation, threat hunting).
## 🧾 9. Scripts de test (`scripts/`)

Le dépôt contient un dossier **`scripts/`** qui automatise l’installation et les scénarios de démonstration décrits dans ce lab.

### 9.1 Scripts Linux

- `install_wazuh_server.sh`  
  - Rôle : installer automatiquement le serveur Wazuh All‑in‑One sur l’instance **Wazuh-Server** (Ubuntu 22.04).  
  - Quand l’utiliser : une seule fois, juste après la création de l’instance serveur.

- `install_wazuh_agent_linux.sh`  
  - Rôle : installer et configurer l’agent Wazuh sur **Linux-Client** (adresse du manager + nom d’agent).  
  - Quand l’utiliser : lors de l’enrôlement du client Linux dans Wazuh.

- `linux_bruteforce_ssh.sh`  
  - Rôle : simuler plusieurs tentatives SSH échouées avec des utilisateurs inexistants, pour générer des alertes de type **Rule ID 5710 – sshd: non-existent user** (scénario 7.1.1).  
  - Quand l’utiliser : pour la démo **bruteforce SSH** côté Linux.

- `linux_priv_esc.sh`  
  - Rôle : exécuter quelques commandes `sudo` afin de générer des événements d’**élévation de privilèges** (règle **5501 – PAM: Login session opened**, MITRE T1078) correspondant au scénario 7.1.2.  
  - Quand l’utiliser : pour la démo **élévation de privilèges**.

- `linux_fim_etc_passwd.sh`  
  - Rôle : ajouter puis supprimer proprement une ligne de test dans `/etc/passwd` pour déclencher le **FIM (File Integrity Monitoring)** sans casser le système (scénario 7.1.3).  
  - Quand l’utiliser : pour la démo **FIM sur fichier sensible**.

### 9.2 Scripts Windows

- `windows_create_user.ps1`  
  - Rôle : créer un utilisateur local et l’ajouter au groupe Administrators, afin de générer les événements **4720 / 4722 / 4732** de gestion de comptes (scénario 7.2.2).  
  - Quand l’utiliser : pour la démo **création d’utilisateur local** sur Windows-Client.

- `windows_failed_rdp_logon.ps1`  
  - Rôle : automatiser plusieurs tentatives RDP avec un mauvais mot de passe pour générer des événements **4625 (Failed logon)** et **60137 (User Logoff)** (scénario 7.2.1).  
  - Quand l’utiliser : pour la démo **échecs de login RDP**.

- `windows_sysmon_install.ps1`  
  - Rôle : installer **Sysmon** avec une configuration recommandée (type SwiftOnSecurity), et activer la collecte des logs Sysmon par Wazuh (événements processus, réseau, registre).  
  - Quand l’utiliser : avant la partie **EDR enrichi / Sysmon** (section “EDR – Installation Sysmon” et 7.4).

---

**🗂️ Structure du dépôt**  
Afin de garantir une organisation claire, reproductible et facilement compréhensible du lab, le dépôt est structuré selon l’arborescence suivante :

```text
Atelier_SIEM_Wazuh/
├── README.md
├── scripts/
│   ├── install_wazuh_server.sh
│   ├── install_wazuh_agent_linux.sh
│   ├── linux_bruteforce_ssh.sh
│   ├── linux_priv_esc.sh
│   ├── linux_fim_etc_passwd.sh
│   ├── windows_create_user.ps1
│   ├── windows_failed_rdp_logon.ps1
│   └── windows_sysmon_install.ps1
```
## 📌 Description des fichiers
| Élément                        | Description                                                        |
| ------------------------------ | ------------------------------------------------------------------ |
| `README.md`                    | Documentation principale du lab                                    |
| `scripts/`                     | Dossier contenant tous les scripts d’installation et de simulation |
| `install_wazuh_server.sh`      | Installation automatisée du serveur Wazuh                          |
| `install_wazuh_agent_linux.sh` | Installation de l’agent Wazuh sur Linux                            |
| `linux_bruteforce_ssh.sh`      | Simulation d’attaque brute‑force SSH                               |
| `linux_priv_esc.sh`            | Simulation d’élévation de privilèges                               |
| `linux_fim_etc_passwd.sh`      | Déclenchement d’événement FIM sur `/etc/passwd`                    |
| `windows_create_user.ps1`      | Création d’utilisateur local (MITRE ATT&CK T1136)                  |
| `windows_failed_rdp_logon.ps1` | Simulation d’échecs de connexion RDP                               |
| `windows_sysmon_install.ps1`   | Installation et configuration automatique de Sysmon                |


