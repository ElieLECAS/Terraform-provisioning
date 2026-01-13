# Projet Terraform - Provisioning d'Infrastructure Azure

## 📋 Contexte

Ce projet a pour objectif de déployer une infrastructure cloud sur Azure à l'aide de Terraform. L'infrastructure comprend une machine virtuelle, un compte de stockage et une application web, le tout orchestré via des modules Terraform réutilisables et déployé dans un environnement Docker isolé.

## 🏗️ Architecture

### Infrastructure déployée

Le projet déploie les ressources suivantes sur Azure :

- **Machine Virtuelle (VM)** : Linux Ubuntu 22.04 LTS, taille Standard_B1s (1 vCPU, 1 Go RAM)
- **Réseau Virtuel (VNet)** : Réseau privé avec sous-réseau pour la VM
- **Compte de Stockage** : Storage Account avec container pour le stockage de données
- **Web App** : Application web Linux (App Service) avec stack Python 3.11

### Structure modulaire

Le projet est organisé en modules Terraform indépendants et réutilisables :

```
mission-datacorp/
├── main.tf              # Configuration principale
├── variables.tf         # Variables globales
├── providers.tf         # Configuration des providers
└── modules/
    ├── vm/              # Module Machine Virtuelle
    ├── storage/          # Module Stockage
    └── webapp/           # Module Web App
```

## 🐳 Environnement Docker

Le projet utilise Docker et Docker Compose pour isoler l'environnement de travail et garantir la reproductibilité.

### Container Docker

Le container contient :
- **Terraform** (dernière version)
- **Azure CLI** (pour l'authentification)

Cette approche permet de :
- Éviter les conflits de versions entre environnements
- Garantir la reproductibilité
- Simplifier l'authentification Azure via Azure CLI

## 📦 Prérequis

Avant de commencer, assurez-vous d'avoir installé :

- [Docker](https://www.docker.com/get-started) et Docker Compose
- Un compte Azure avec des crédits disponibles
- Un groupe de ressources Azure existant (par défaut : `elecasRG`)

## 🚀 Guide d'utilisation

### 1. Configuration initiale

Clonez le projet et placez-vous dans le répertoire :

```bash
cd Terraform-provisioning
```

### 2. Construction de l'image Docker

Construisez l'image Docker contenant Terraform et Azure CLI :

```bash
docker-compose build
```

Cette étape peut prendre quelques minutes lors de la première exécution.

### 3. Démarrage du container

Démarrez le container Docker :

```bash
docker-compose up -d
```

### 4. Connexion au container

Connectez-vous au container :

```bash
docker-compose exec terraform sh
```

Vous êtes maintenant dans le container, dans le répertoire `/workspace/mission-datacorp`.

### 5. Authentification Azure

Authentifiez-vous avec votre compte Azure :

```bash
az login
```

Cette commande ouvrira votre navigateur pour vous connecter. Une fois authentifié, vous pouvez vérifier votre abonnement :

```bash
az account show
```

### 6. Initialisation de Terraform

Initialisez Terraform (télécharge les providers et modules) :

```bash
terraform init
```

Cette commande peut être exécutée plusieurs fois sans problème. Elle détectera automatiquement les nouveaux modules ajoutés.

### 7. Vérification du plan

Générez et visualisez le plan d'exécution :

```bash
terraform plan
```

Cette commande affiche toutes les ressources qui seront créées, modifiées ou supprimées **sans les créer réellement**. C'est l'étape de validation avant le déploiement.

### 8. Déploiement de l'infrastructure

Appliquez les changements pour créer les ressources sur Azure :

```bash
terraform apply
```

Terraform vous demandera de confirmer en tapant `yes`. Le déploiement peut prendre 5 à 10 minutes.

### 9. Destruction de l'infrastructure (optionnel)

Pour supprimer toutes les ressources créées et arrêter les coûts :

```bash
terraform destroy
```

Confirmez avec `yes`. Cette commande supprime toutes les ressources gérées par Terraform.

## 📁 Structure du projet

```
Terraform-provisioning/
├── docker-compose.yml          # Configuration Docker Compose
├── Dockerfile                  # Image Docker avec Terraform + Azure CLI
├── .gitignore                  # Fichiers à ignorer par Git
├── README.md                   # Ce fichier
└── mission-datacorp/
    ├── main.tf                 # Configuration principale
    ├── variables.tf            # Variables globales
    ├── providers.tf            # Configuration providers Azure
    └── modules/
        ├── vm/
        │   ├── main.tf         # VM + Réseau
        │   └── variables.tf    # Variables du module VM
        ├── storage/
        │   ├── main.tf         # Storage Account + Container
        │   └── variables.tf    # Variables du module Storage
        └── webapp/
            ├── main.tf         # App Service Plan + Web App
            └── variables.tf    # Variables du module WebApp
```

## 💰 Coûts estimés

| Ressource | Spécifications | Coût mensuel estimé |
|-----------|----------------|---------------------|
| VM Standard_B1s | 1 vCPU, 1 Go RAM | ~4-5€ |
| Storage Account (LRS) | Standard tier | ~0.02€/Go |
| Web App (Basic B1) | 1 vCPU, 1.75 Go RAM | ~10-12€ |
| **Total** | | **~15-18€/mois** |

> ⚠️ **Important** : Les coûts réels peuvent varier selon la région Azure et l'utilisation. Pensez à supprimer les ressources avec `terraform destroy` après vos tests.

## 🔧 Personnalisation

### Modifier les variables

Les variables principales sont définies dans `mission-datacorp/variables.tf` :

- `rg_name` : Nom du groupe de ressources Azure
- `location` : Région Azure (défaut : "West Europe")
- `suffixe` : Suffixe pour rendre les noms uniques

### Modifier la taille de la VM

Dans `mission-datacorp/modules/vm/variables.tf`, vous pouvez modifier la variable `vm_size` (par défaut : `Standard_B1s`).

## 📝 Notes importantes

- Le nom du Storage Account doit être **unique globalement** sur Azure
- Le nom de la Web App doit être **unique globalement** sur Azure
- Les ressources réseau (VNet, Subnet) sont gratuites
- L'authentification Azure est gérée via Azure CLI dans le container
- Les tokens Azure CLI sont persistés dans un volume Docker

## 🎓 Objectifs pédagogiques

Ce projet permet de :

- Comprendre l'Infrastructure as Code (IaC) avec Terraform
- Maîtriser la modularité et la réutilisabilité du code Terraform
- Apprendre à déployer des ressources cloud de manière automatisée
- Utiliser Docker pour isoler les environnements de développement
- Gérer l'authentification cloud via Azure CLI

---

**Auteur** : [Elie LECAS]  
**Date** : 2026  
**Contexte** : Brief - Provisioning d'infrastructure cloud avec Terraform
