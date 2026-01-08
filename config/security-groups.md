# Security Groups AWS – Atelier Wazuh

## SG-Wazuh-Server
- Inbound 22/tcp : IP_admin
- Inbound 443/tcp : IP_admin
- Inbound 1514/tcp : SG-Clients
- Inbound 1515/tcp : SG-Clients

## SG-Linux-Client
- Inbound 22/tcp : IP_admin

## SG-Windows-Client
- Inbound 3389/tcp : IP_admin
