# NetLab Configs – Gestion des configurations réseau avec Git

## Présentation du projet

**NetLab Configs** est un projet pratique de gestion et de versionnement des configurations réseau à l'aide de Git et GitHub.

Il regroupe plusieurs configurations destinées aux équipements réseau, notamment les routeurs MikroTik, et permet de mettre en pratique les principales fonctionnalités de Git dans un environnement collaboratif.

## Objectifs du projet

- Organiser et versionner les configurations réseau.
- Maîtriser la création et la gestion des branches Git.
- Comprendre les différents types de fusion.
- Gérer et résoudre les conflits.
- Utiliser Git Stash pour sauvegarder temporairement les modifications.
- Appliquer des commits spécifiques avec Cherry-pick.
- Créer et gérer des versions avec les tags Git.
- Synchroniser un dépôt local avec GitHub.

## Technologies et outils utilisés

- **Git** : gestion de versions.
- **GitHub** : hébergement du dépôt distant.
- **MikroTik RouterOS** : configurations réseau.
- **Linux Ubuntu** : environnement de travail.
- **Terminal Linux** : exécution des commandes Git.

## Structure du projet

```text
netlab-configs-tp2/
│
├── configs/
│   ├── dns-backup.conf
│   ├── firewall.conf
│   ├── ntp.conf
│   ├── ospf.conf
│   ├── router.conf
│   ├── vlan-guest.rsc
│   └── vlan-management.conf
│
├── backup.rsc
├── historique-commandes.txt
└── README.md
```

## Configurations réseau réalisées

| Fichier | Description |
|---|---|
| dns-backup.conf | Configuration DNS secondaire |
| router.conf | Configuration générale du routeur et DNS |
| firewall.conf | Règles de filtrage Firewall |
| ntp.conf | Configuration de synchronisation horaire |
| ospf.conf | Configuration du routage dynamique OSPF |
| vlan-guest.rsc | Configuration du VLAN Guest |
| vlan-management.conf | Configuration du VLAN Administration |
| backup.rsc | Notes et commandes de sauvegarde du routeur |

## Gestion des branches Git

Les branches utilisées dans le projet :

- `main` : branche principale.
- `feature/vlan-guest` : configuration du VLAN Guest.
- `feature/dns-backup` : configuration DNS secondaire.
- `feature/dns-primary` : configuration DNS principale.
- `feature/firewall` : règles Firewall.
- `feature/ospf` : configuration OSPF.
- `feature/backup` : notes de sauvegarde du routeur.

## Opérations Git réalisées

### 1. Création et gestion des branches

```bash
git branch
git switch -c feature/nom
git switch main
```

### 2. Fusion des branches

```bash
git merge feature/firewall
```

Mise en pratique des stratégies Fast-forward et Three-way merge.

### 3. Résolution des conflits

Un conflit DNS a été provoqué entre deux modifications concurrentes utilisant Cloudflare et Quad9, puis résolu manuellement avant la création du commit de fusion.

### 4. Rebase

Réorganisation de l'historique des commits pour intégrer les modifications de manière linéaire.

### 5. Git Stash

```bash
git stash
git stash list
git stash pop
```

Sauvegarde temporaire et restauration des modifications locales.

### 6. Cherry-pick

```bash
git cherry-pick <commit-hash>
```

Application d'un commit spécifique de la branche `feature/backup` vers `main`.

### 7. Gestion des versions avec les tags

```bash
git tag -a v1.0.0 -m "Première version stable des configurations réseau"
git show v1.0.0
```

Version créée : **v1.0.0**

### 8. Synchronisation avec GitHub

```bash
git fetch origin --prune --tags
git push origin --all
git push origin main
git push origin v1.0.0
```

## Installation et utilisation

Cloner le dépôt :

```bash
git clone https://github.com/sihembarghouda/netlab-config.git
```

Accéder au projet :

```bash
cd netlab-config
```

Afficher les branches :

```bash
git branch -a
```

Afficher l'historique :

```bash
git log --oneline --graph --decorate --all
```

## Version du projet

**Version actuelle : v1.0.0**

Cette version regroupe les configurations réseau réalisées ainsi que les exercices de gestion de versions Git.

## Auteur

**Sihem Barghouda**

- GitHub : https://github.com/sihembarghouda
- Projet : https://github.com/sihembarghouda/netlab-config

---

*Projet réalisé dans le cadre de travaux pratiques sur Git, GitHub et la gestion des configurations réseau.*
