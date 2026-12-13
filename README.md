# 🌿 FARM++ – Application de gestion agricole

## 1. Présentation du projet

FARM++ est une application développée avec Flutter dans le cadre d'un projet académique.

Elle a pour objectif de faciliter la gestion quotidienne d'une ferme à travers une interface simple, moderne et intuitive.

L'application permet de gérer les animaux, les cultures, les tâches agricoles, l'irrigation et les rapports de production.

## 2. Objectifs du projet

- Simplifier la gestion d'une exploitation agricole.
- Centraliser les informations de la ferme.
- Faciliter le suivi des animaux et des cultures.
- Organiser les tâches agricoles.
- Améliorer le suivi de la production.

## 3. Fonctionnalités principales

### 🏠 Tableau de bord
- Affichage des statistiques de la ferme.
- Vue générale de l'activité agricole.
- État général de la ferme.

### 🐄 Gestion des animaux
- Affichage de la liste des animaux.
- Consultation des détails d'un animal.
- Ajout d'un nouvel animal.
- Modification des informations.
- Suppression d'un animal.

### 🌱 Gestion des cultures
- Interface de gestion des cultures.
- Suivi des informations relatives aux cultures.

### 💧 Gestion de l'irrigation
- Interface dédiée au système d'irrigation.

### 📋 Gestion des tâches
- Organisation des tâches agricoles.

### 📊 Rapports et production
- Interface de consultation des rapports.
- Suivi de la production agricole.

## 4. Technologies utilisées

- **Flutter** : Framework de développement.
- **Dart** : Langage de programmation.
- **Visual Studio Code** : Environnement de développement.
- **Git** : Gestion des versions.
- **GitHub** : Hébergement du code source.
- **Figma** : Conception des interfaces.

## 5. Structure du projet

```text
farm_plus/
│
├── lib/
│   ├── main.dart
│   │
│   ├── screen/
│   │   ├── dashboard_screen.dart
│   │   ├── animals_screen.dart
│   │   ├── animal_details_screen.dart
│   │   ├── cultures_screen.dart
│   │   ├── irrigation_screen.dart
│   │   ├── tasks_screen.dart
│   │   └── reports_screen.dart
│   │
│   ├── modles/
│   │   └── animal.dart
│   │
│   └── theme/
│       └── app_theme.dart
│
├── test/
│   └── widget_test.dart
│
├── pubspec.yaml
└── README.md
```

## 6. Installation et exécution

### Prérequis

- Flutter SDK
- Dart SDK
- Visual Studio Code

### Étapes d'installation

1. Cloner le projet :

```bash
git clone https://github.com/salaheddineyoub98-oss/farm_plus.git
```

2. Accéder au dossier :

```bash
cd farm_plus
```

3. Installer les dépendances :

```bash
flutter pub get
```

4. Lancer l'application :

```bash
flutter run
```

Pour exécuter l'application sur Chrome :

```bash
flutter run -d chrome
```

## 7. Tests

Pour analyser le code :

```bash
flutter analyze
```

Pour exécuter les tests :

```bash
flutter test
```

## 8. Gestion des versions

Le projet utilise Git et GitHub pour suivre les différentes étapes du développement.

Chaque étape importante est enregistrée dans un commit afin de conserver l'historique des modifications.

## 9. Dépôt GitHub

Lien du projet :

https://github.com/salaheddineyoub98-oss/farm_plus

---

**Projet académique – FARM++**

Développé avec Flutter et Dart.