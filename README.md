# Projet final – Gestion simplifiée des articles

## Informations générales

- **Cours :** INF1083 – Développement d’applications
- **Programme :** Techniques des systèmes informatiques
- **Professeur :** Youness Boukouchi
- **Établissement :** Collège Boréal
- **Technologie utilisée :** Flutter et Dart

## 1. Introduction

Dans le cadre du projet final du cours de développement d’applications, j’ai choisi de développer une application de gestion des articles et du stock avec Flutter.

Cette application est basée sur le prototype que j’ai réalisé avec Figma lors de l’atelier 3.

Mon objectif est de créer une application simple, pratique et facile à utiliser pour gérer différents articles.

## 2. Objectif du projet

L’objectif de cette application est de faciliter la gestion des produits et de leur quantité en stock.

L’utilisateur pourra consulter les articles disponibles, ajouter de nouveaux articles, modifier leurs informations, effectuer une recherche et supprimer les articles qui ne sont plus nécessaires.

## 3. Fonctionnalités prévues

- Consulter la liste des articles.
- Afficher les détails d’un article.
- Ajouter un nouvel article.
- Modifier un article existant.
- Supprimer un article.
- Rechercher un article par son nom ou sa catégorie.
- Consulter les statistiques du stock.
- Vérifier les informations saisies dans les formulaires.

## 4. Interfaces de l’application

| Interface | Description |
|---|---|
| Accueil | Présentation de l’application et accès aux fonctionnalités. |
| Liste des articles | Affichage des articles disponibles. |
| Détails d’un article | Consultation du prix, de la catégorie, du stock et de la description. |
| Ajouter un article | Formulaire permettant d’ajouter un produit. |
| Rechercher un article | Recherche par nom ou catégorie. |
| Modifier un article | Modification des informations d’un produit. |
| Statistiques | Consultation des informations générales du stock. |

## 5. Technologies utilisées

- Flutter : développement de l’application.
- Dart : langage de programmation.
- Figma : conception du prototype.
- Visual Studio Code : environnement de développement.
- Git : gestion des versions.
- GitHub : publication du projet.
- Google Chrome : test de l’application Web.

## 6. Organisation du projet

Le projet est organisé en plusieurs dossiers afin de séparer les interfaces, les données et les fonctionnalités.

```text
lib/
├── main.dart
├── models/
│   └── article.dart
├── services/
│   └── article_service.dart
└── pages/
    ├── page_accueil.dart
    ├── page_liste_articles.dart
    ├── page_details_article.dart
    ├── page_ajouter_article.dart
    ├── page_rechercher_article.dart
    ├── page_modifier_article.dart
    └── page_statistiques.dart
```

Cette structure représente l’organisation prévue du projet final.

## 7. Gestion des données

Pour gérer les données, j’utilise une liste dynamique contenant des objets de type Article.

Chaque article possède les informations suivantes :

- Nom
- Catégorie
- Prix
- Quantité en stock
- Description

Les données sont conservées en mémoire pendant l’exécution de l’application.

## 8. Notions du cours utilisées

Pour développer cette application, je prévois d’utiliser les notions étudiées pendant le cours :

- StatelessWidget
- StatefulWidget
- setState()
- Navigator.push()
- Navigator.pop()
- ListView.builder
- Form
- TextFormField
- TextEditingController
- Validation des formulaires
- SnackBar
- AlertDialog

## 9. Exécution du projet

Pour lancer l’application, il faut ouvrir le projet dans Visual Studio Code et exécuter les commandes suivantes :

```bash
flutter pub get
flutter run -d chrome
```

## 10. Gestion des versions

J’utilise Git et GitHub pour conserver les différentes versions de mon projet.

Chaque nouvelle fonctionnalité importante fera l’objet d’un commit avec un message descriptif.

## 11. Avancement du projet

- [x] Conception du prototype Figma initial.
- [x] Création du projet Flutter.
- [x] Organisation des dossiers.
- [ ] Finalisation du modèle Article et du service.
- [ ] Développement de la page d’accueil.
- [ ] Affichage des articles.
- [ ] Ajout des articles.
- [ ] Modification des articles.
- [ ] Suppression des articles.
- [ ] Recherche des articles.
- [ ] Statistiques du stock.
- [ ] Tests et validation finale.

## 12. Conclusion

Ce projet me permettra de mettre en pratique les connaissances acquises pendant le cours de développement d’applications.

Il me permettra également d’améliorer mes compétences en Flutter, en programmation Dart, en gestion des données et en création d’interfaces utilisateur.

Le projet est actuellement en cours de développement.
# gestion_simplifiee_articles

A new Flutter project.
