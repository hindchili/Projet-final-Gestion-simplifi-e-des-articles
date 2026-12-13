# Gestion simplifiée des articles

## 1. Informations générales

- Étudiante : Hind Chili
- Cours : INF1083 – Développement d'applications
- Programme : Techniques des systèmes informatiques
- Professeur : Youness Boukouchi
- Établissement : Collège Boréal
- Technologies : Flutter et Dart

## 2. Description du projet

Ce projet consiste à développer une application de gestion des articles
et des stocks avec Flutter et Dart.

L'application est basée sur le prototype réalisé avec Figma dans le
cadre de l'atelier 3. Elle permet de gérer facilement les produits,
les catégories et les quantités disponibles.

## 3. Fonctionnalités

- Ajouter un article.
- Modifier un article.
- Supprimer un article avec confirmation.
- Consulter les détails d'un article.
- Rechercher et filtrer les articles.
- Gérer les catégories.
- Consulter les statistiques du stock.
- Identifier les articles en rupture de stock.
- Valider les informations saisies dans les formulaires.

## 4. Interfaces de l'application

L'application contient huit interfaces principales.

| Nº | Interface |
|---|---|
| 1 | Accueil |
| 2 | Liste des articles |
| 3 | Détails d'un article |
| 4 | Ajouter un article |
| 5 | Modifier un article |
| 6 | Recherche avancée |
| 7 | Tableau de bord |
| 8 | Gestion des catégories |

## 5. Technologies utilisées

- Flutter
- Dart
- Figma
- Visual Studio Code
- Git et GitHub
- Google Chrome

## 6. Organisation du projet

```text
lib/
├── models/
│   └── article.dart
├── pages/
│   ├── page_accueil.dart
│   ├── page_liste_articles.dart
│   ├── page_details_article.dart
│   ├── page_ajouter_article.dart
│   ├── page_modifier_article.dart
│   ├── page_recherche.dart
│   ├── page_statistiques.dart
│   └── page_categories.dart
├── services/
│   └── article_service.dart
├── utils/
│   └── article_style.dart
└── main.dart
```

## 7. Gestion des données

Les données sont gérées dynamiquement à l'aide de listes en mémoire.
L'application contient initialement 20 articles et 6 catégories.

Les modifications sont conservées pendant la session d'utilisation
et réinitialisées au redémarrage de l'application.

## 8. Installation et exécution

Cloner le projet :

```bash
git clone https://github.com/hindchili/Projet-final-Gestion-simplifi-e-des-articles.git
```

Accéder au dossier :

```bash
cd Projet-final-Gestion-simplifi-e-des-articles
```

Installer les dépendances :

```bash
flutter pub get
```

Lancer l'application :

```bash
flutter run -d chrome
```

## 9. Conclusion

Ce projet m'a permis de mettre en pratique mes connaissances en
Flutter et Dart, notamment la création des interfaces, la navigation
entre les pages, la gestion des données et la validation des formulaires.

Il m'a également permis d'améliorer mes compétences en programmation
et en gestion des versions avec Git et GitHub.