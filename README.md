# 📘 Cloud Project – Phase 2

## Übersicht

Dieses Projekt stellt eine statische Website mit **Azure Storage Accounts** bereit.  
Die globale Erreichbarkeit wird mit **Azure Traffic Manager** umgesetzt.

Alles wird über **Terraform** automatisiert, inklusive Deployment der Website-Dateien.

---

## Voraussetzungen

- **Azure Student Subscription** (oder Pay-as-you-go)
- Installierte Tools:
  - [Terraform](https://developer.hashicorp.com/terraform/downloads) ≥ v1.3
  - [Azure CLI](https://learn.microsoft.com/de-de/cli/azure/install-azure-cli)
  - PowerShell (Windows) oder Bash (Linux/Mac)

---

## Projektstruktur

azure-site/
│
├── envs/
│ └── dev/
│ ├── main.tf # Entry-Point für dev-Umgebung
│ ├── upload.ps1 # Upload-Script für Website-Dateien
│ ├── index.html # Beispielseite
│ ├── 404.html # Fehlerseite
│ └── terraform.tfstate
│
├── modules/
│ ├── resource-group/ # Modul für RG
│ ├── storage-static-site/ # Modul für Storage + Static Website
│ └── traffic-manager/ # Modul für Traffic Manager
│
└── .gitignore
└── README.md

---

## Deployment Schritt für Schritt

### 1. Login in Azure

```powershell
az login

Falls mehrere Subscriptions vorhanden sind:

az account set --subscription "<Subscription-ID>"


2. Terraform initialisieren
Wechsle ins dev-Verzeichnis:
cd envs/dev
terraform init

3. Plan prüfen
terraform plan

4. Infrastruktur bereitstellen
terraform apply
Mit yes bestätigen.

5. Website hochladen
Das Hochladen passiert automatisch über upload.ps1 (ausgeführt durch Terraform).
Falls manuell nötig:

pwsh ./upload.ps1
```

Outputs

Nach erfolgreichem Apply werden angezeigt:

resource_group_name → Name der Resource Group

static_site_url → URL der statischen Website (Storage Endpoint)

traffic_manager_url → Globale URL via Traffic Manager

Beispiel:

resource_group_name = "cloudproject-rg"
static_site_url = "https://stcloudproject001.z36.web.core.windows.net/"
traffic_manager_url = "https://cloudproject-tm001.trafficmanager.net/"
