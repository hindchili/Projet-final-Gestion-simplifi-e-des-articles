import 'package:flutter/material.dart';
import 'page_liste_articles.dart';
import 'page_statistiques.dart';
import 'page_ajouter_article.dart';
import '../models/article.dart';
import '../services/article_service.dart';

class PageAccueil extends StatefulWidget {
  const PageAccueil({super.key});

  @override
  State<PageAccueil> createState() => _PageAccueilState();
}

class _PageAccueilState extends State<PageAccueil> {

  // Navigation vers une page
  Future<void> ouvrirPage(Widget page) async {
    await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => page,
      ),
    );

    if (mounted) {
      setState(() {});
    }
  }

  // Ajouter directement un article depuis l'accueil
  Future<void> ajouterArticle() async {
    final article = await Navigator.push<Article>(
      context,
      MaterialPageRoute<Article>(
        builder: (context) => const PageAjouterArticle(),
      ),
    );

    if (!mounted || article == null) return;

    setState(() {
      ArticleService.articles.insert(0, article);
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Article ajouté avec succès'),
        backgroundColor: Colors.green,
      ),
    );
  }

  // Carte du menu
  Widget carteMenu({
    required String titre,
    required String description,
    required IconData icone,
    required Color couleur,
    required VoidCallback action,
  }) {
    return Card(
      elevation: 2,
      color: Colors.white,

      margin: const EdgeInsets.only(bottom: 15),

      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),

      child: ListTile(
        contentPadding: const EdgeInsets.all(16),

        leading: CircleAvatar(
          radius: 27,
          backgroundColor: couleur.withValues(alpha: 0.12),

          child: Icon(
            icone,
            color: couleur,
            size: 28,
          ),
        ),

        title: Text(
          titre,
          style: const TextStyle(
            fontSize: 17,
            fontWeight: FontWeight.bold,
            color: Color(0xFF1E293B),
          ),
        ),

        subtitle: Text(
          description,
          style: const TextStyle(
            color: Colors.blueGrey,
            fontSize: 13,
          ),
        ),

        trailing: Icon(
          Icons.arrow_forward_ios_rounded,
          color: couleur,
          size: 18,
        ),

        onTap: action,
      ),
    );
  }

  // Petites cartes statistiques
  Widget petiteCarte(
    String titre,
    String valeur,
    IconData icone,
    Color couleur,
  ) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(12),

        decoration: BoxDecoration(
          color: couleur.withValues(alpha: 0.10),
          borderRadius: BorderRadius.circular(18),
        ),

        child: Column(
          children: [
            Icon(
              icone,
              color: couleur,
              size: 30,
            ),

            const SizedBox(height: 8),

            Text(
              valeur,
              style: TextStyle(
                fontSize: 23,
                fontWeight: FontWeight.bold,
                color: couleur,
              ),
            ),

            const SizedBox(height: 5),

            Text(
              titre,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {

    final articles = ArticleService.articles;

    final totalArticles = articles.length;

    final stockFaible = articles.where(
      (article) => article.stock > 0 && article.stock <= 5,
    ).length;

    final ruptureStock = articles.where(
      (article) => article.stock == 0,
    ).length;

    return Scaffold(
      backgroundColor: const Color(0xFFF4F6FA),

      // Barre supérieure
      appBar: AppBar(
        backgroundColor: const Color(0xFFF4F6FA),
        elevation: 0,
        centerTitle: true,

        title: const Text(
          'Gestion des articles',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),

        actions: [
          IconButton(
            onPressed: () {
              ouvrirPage(const PageStatistiques());
            },

            icon: Badge(
              label: Text(
                '${stockFaible + ruptureStock}',
              ),

              isLabelVisible:
                  stockFaible + ruptureStock > 0,

              child: const Icon(
                Icons.notifications_outlined,
                color: Color(0xFF2563EB),
              ),
            ),
          ),

          const SizedBox(width: 10),
        ],
      ),

      // Menu latéral
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,

          children: [
            const DrawerHeader(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    Color(0xFF2563EB),
                    Color(0xFF7C3AED),
                  ],
                ),
              ),

              child: Column(
                crossAxisAlignment:
                    CrossAxisAlignment.start,

                children: [
                  Icon(
                    Icons.inventory_2_outlined,
                    color: Colors.white,
                    size: 50,
                  ),

                  SizedBox(height: 15),

                  Text(
                    'Gestion des articles',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),

            ListTile(
              leading: const Icon(
                Icons.home,
                color: Colors.blue,
              ),

              title: const Text('Accueil'),

              onTap: () {
                Navigator.pop(context);
              },
            ),

            ListTile(
              leading: const Icon(
                Icons.inventory_2,
                color: Colors.purple,
              ),

              title: const Text('Mes articles'),

              onTap: () {
                Navigator.pop(context);
                ouvrirPage(const PageListeArticles());
              },
            ),

            ListTile(
              leading: const Icon(
                Icons.add_circle,
                color: Colors.green,
              ),

              title: const Text('Ajouter un article'),

              onTap: () {
                Navigator.pop(context);
                ajouterArticle();
              },
            ),

            ListTile(
              leading: const Icon(
                Icons.analytics,
                color: Colors.orange,
              ),

              title: const Text('Statistiques'),

              onTap: () {
                Navigator.pop(context);
                ouvrirPage(const PageStatistiques());
              },
            ),

            const Divider(),

            const ListTile(
              leading: Icon(Icons.info_outline),
              title: Text('Version 1.0'),
            ),
          ],
        ),
      ),

      // Contenu principal
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(
            maxWidth: 750,
          ),

          child: ListView(
            padding: const EdgeInsets.all(20),

            children: [

              // Bannière de bienvenue
              Container(
                padding: const EdgeInsets.all(25),

                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [
                      Color(0xFF2563EB),
                      Color(0xFF7C3AED),
                    ],

                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),

                  borderRadius: BorderRadius.circular(25),
                ),

                child: const Column(
                  crossAxisAlignment:
                      CrossAxisAlignment.start,

                  children: [
                    Icon(
                      Icons.inventory_2_outlined,
                      size: 55,
                      color: Colors.white,
                    ),

                    SizedBox(height: 18),

                    Text(
                      'Bienvenue !',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    SizedBox(height: 8),

                    Text(
                      'Gérez vos articles et votre stock facilement.',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 25),

              const Text(
                "Vue d'ensemble",
                style: TextStyle(
                  fontSize: 21,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 15),

              // Statistiques rapides
              Row(
                crossAxisAlignment:
                    CrossAxisAlignment.start,

                children: [

                  petiteCarte(
                    'Articles',
                    '$totalArticles',
                    Icons.inventory_2_outlined,
                    const Color(0xFF2563EB),
                  ),

                  const SizedBox(width: 10),

                  petiteCarte(
                    'Stock faible',
                    '$stockFaible',
                    Icons.warning_amber_rounded,
                    const Color(0xFFB45309),
                  ),

                  const SizedBox(width: 10),

                  petiteCarte(
                    'En rupture',
                    '$ruptureStock',
                    Icons.cancel_outlined,
                    const Color(0xFFDC2626),
                  ),
                ],
              ),

              const SizedBox(height: 30),

              const Text(
                'Accès rapide',
                style: TextStyle(
                  fontSize: 21,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 15),

              // Liste des articles
              carteMenu(
                titre: 'Mes articles',
                description: 'Consulter tous les produits',
                icone: Icons.inventory_2_outlined,
                couleur: const Color(0xFF2563EB),

                action: () {
                  ouvrirPage(const PageListeArticles());
                },
              ),

              // Ajouter un article
              carteMenu(
                titre: 'Ajouter un article',
                description: 'Enregistrer un nouveau produit',
                icone: Icons.add_circle_outline,
                couleur: const Color(0xFF16A34A),

                action: ajouterArticle,
              ),

              // Recherche
              carteMenu(
                titre: 'Rechercher un article',
                description: 'Rechercher par nom ou catégorie',
                icone: Icons.search,
                couleur: const Color(0xFFDB2777),

                action: () {
                  ouvrirPage(const PageListeArticles());
                },
              ),

              // Tableau de bord
              carteMenu(
                titre: 'Tableau de bord',
                description: 'Consulter les statistiques du stock',
                icone: Icons.analytics_outlined,
                couleur: const Color(0xFF7C3AED),

                action: () {
                  ouvrirPage(const PageStatistiques());
                },
              ),

              const SizedBox(height: 20),

              const Center(
                child: Text(
                  'Gestion des articles • Version 1.0',
                  style: TextStyle(
                    color: Colors.blueGrey,
                    fontSize: 13,
                  ),
                ),
              ),

              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}