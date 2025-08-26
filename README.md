# 🗃️ Implémentation Data Vault - Projet d'Entrepôt de Données

![PostgreSQL](https://img.shields.io/badge/PostgreSQL-15-blue)
![Docker](https://img.shields.io/badge/Docker-Compose-orange)
![Data Vault](https://img.shields.io/badge/Modeling-Data%20Vault%202.0-green)

Ce projet implémente un modèle Data Vault complet pour un entrepôt de données, containerisé avec Docker et PostgreSQL.

##  Table des matières

- [Architecture](#-architecture)
- [Installation](#-installation)
- [Utilisation](#-utilisation)
- [Structure du projet](#-structure-du-projet)
- [Modèle de données](#-modèle-de-données)
- [Développement](#-développement)
- [Auteurs](#-auteurs)

##  Architecture

Le projet suit l'architecture Data Vault avec les composants suivants:

- **Hubs** : Entités métier principales (Clients, Employés, Factures, etc.)
- **Links** : Relations entre les hubs
- **Satellites** : Attributs descriptifs avec historisation

### Diagramme du modèle de données

![Diagramme Data Vault](diagrams/data_vault_diagram.png)

*Diagramme créé avec [Draw.io](https://draw.io)*

##  Installation

### Prérequis

- [Docker](https://www.docker.com/products/docker-desktop) 
- [Docker Compose](https://docs.docker.com/compose/install/)

### Étapes d'installation

1. Clonez le repository:
```bash
git clone https://github.com/votre-username/Conception_DWh.git
cd Conception_DWh
```

2. Lancez les conteneurs Docker:
```bash
docker-compose up -d
```

##  Utilisation

### Accéder à la base de données

Se connecter à PostgreSQL avec psql :
```bash
docker exec -it dwh-postgres psql -U admin -d dwh
```

### Commandes utiles

```bash
# Vérifier l'état des conteneurs
docker-compose ps

# Voir les logs en temps réel
docker-compose logs -f

# Arrêter l'environnement
docker-compose down

# Redémarrer l'environnement
docker-compose restart
```

##  Structure du projet

```
Conception_DWh/
├── diagrams/                        
│   ├── data_vault_diagram.drawio    
│   └── data_vault_diagram.png       
├── scripts/                         
│   ├── init-db.sh                   
│   └── schema.sql                   
├── docker-compose.yml               
├── .gitignore                      
└── README.md                        
```

##  Modèle de données

### Hubs principaux

| Table | Description |
|-------|-------------|
| hub_customer | Clients |
| hub_employee | Employés |
| hub_invoice | Factures |
| hub_invoiceline | Lignes de facture |
| hub_track | Pistes/musiques |

### Hubs de localisation

| Table | Description |
|-------|-------------|
| hub_customerlocation | Localisations clients |
| hub_employeelocation | Localisations employés |
| hub_invoicelocation | Localisations factures |

### Hubs descriptifs

| Table | Description |
|-------|-------------|
| hub_customercompany | Entreprises clients |
| hub_employeetitle | Titres employés |

### Links (Relations)

| Table | Description |
|-------|-------------|
| link_customer_customercompany | Relation Client-Entreprise |
| link_customer_customerlocation | Relation Client-Localisation |
| link_employee_employeetitle | Relation Employé-Titre |
| link_employee_employeelocation | Relation Employé-Localisation |
| link_invoice_invoicelocation | Relation Facture-Localisation |
| link_customer_invoice | Relation Client-Facture |
| link_employee_invoice | Relation Employé-Facture |
| link_invoice_invoiceline | Relation Facture-LigneFacture |
| link_invoiceline_track | Relation LigneFacture-Piste |
| link_employee_customer | Relation Employé-Client |

### Satellites (Attributs historisés)

| Table | Description |
|-------|-------------|
| sat_customer | Attributs des clients |
| sat_employee | Attributs des employés |
| sat_invoice | Attributs des factures |
| sat_invoiceline | Attributs des lignes de facture |
| sat_track | Attributs des pistes |
| sat_customerlocation | Attributs des localisations clients |
| sat_employeelocation | Attributs des localisations employés |
| sat_invoicelocation | Attributs des localisations factures |
| sat_customercompany | Attributs des entreprises clients |
| sat_employeetitle | Attributs des titres employés |

##  Développement

### Réinitialiser la base de données

```bash
docker-compose down -v
docker-compose up -d
```

### Modifier le schéma de base de données

1. Modifiez le fichier `scripts/schema.sql`

2. Redémarrez les conteneurs:
```bash
docker-compose down
docker-compose up -d
```

### Voir les logs des conteneurs

```bash
docker-compose logs
```

## Auteur:

**COULIBALY FOUNGNIGUE ADELE** - [GitHub Profile](https://github.com/AdeleF557)


