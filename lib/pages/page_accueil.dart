import 'package:flutter/material.dart';
import '../models/article.dart';
import '../services/article_service.dart';
import 'page_liste_articles.dart';
import 'page_ajouter_article.dart';
import 'page_recherche.dart';
import 'page_statistiques.dart';
import 'page_categories.dart';

class PageAccueil extends StatefulWidget {
  const PageAccueil({super.key});

  @override
  State<PageAccueil> createState() => _PageAccueilState();
}

class _PageAccueilState extends State<PageAccueil> {

  // Navigation entre les pages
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

  // Ajouter un nouvel article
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
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  // Création des cartes du menu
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

          backgroundColor: couleur.withValues(
            alpha: 0.12,
          ),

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

  // Création des petites cartes statistiques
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

          border: Border.all(
            color: couleur.withValues(alpha: 0.20),
          ),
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

    // Calcul des statistiques
    final articles = ArticleService.articles;

    final totalArticles = articles.length;

    final stockFaible = articles.where(
      (article) =>
          article.stock > 0 && article.stock <= 5,
    ).length;

    final ruptureStock = articles.where(
      (article) => article.stock == 0,
    ).length;

    final totalAlertes = stockFaible + ruptureStock;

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
            color: Color(0xFF1E293B),
          ),
        ),

        actions: [

          // Notifications du stock
          IconButton(
            tooltip: 'Alertes de stock',

            onPressed: () {
              ouvrirPage(const PageStatistiques());
            },

            icon: Badge(
              label: Text('$totalAlertes'),

              isLabelVisible: totalAlertes > 0,

              child: const Icon(
                Icons.notifications_outlined,
                color: Color(0xFF2563EB),
                size: 28,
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

                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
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

            // Accueil
            ListTile(
              leading: const Icon(
                Icons.home_rounded,
                color: Colors.blue,
              ),

              title: const Text('Accueil'),

              onTap: () {
                Navigator.pop(context);
              },
            ),

            // Liste des articles
            ListTile(
              leading: const Icon(
                Icons.inventory_2_outlined,
                color: Colors.purple,
              ),

              title: const Text('Mes articles'),

              onTap: () {
                Navigator.pop(context);
                ouvrirPage(const PageListeArticles());
              },
            ),

            // Ajouter un article
            ListTile(
              leading: const Icon(
                Icons.add_circle_outline,
                color: Colors.green,
              ),

              title: const Text('Ajouter un article'),

              onTap: () {
                Navigator.pop(context);
                ajouterArticle();
              },
            ),

            // Recherche avancée
            ListTile(
              leading: const Icon(
                Icons.manage_search_rounded,
                color: Colors.pink,
              ),

              title: const Text('Recherche avancée'),

              onTap: () {
                Navigator.pop(context);
                ouvrirPage(const PageRecherche());
              },
            ),

            // Gestion des catégories
            ListTile(
              leading: const Icon(
                Icons.category_outlined,
                color: Colors.orange,
              ),

              title: const Text('Mes catégories'),

              onTap: () {
                Navigator.pop(context);
                ouvrirPage(const PageCategories());
              },
            ),

            // Tableau de bord
            ListTile(
              leading: const Icon(
                Icons.analytics_outlined,
                color: Colors.deepPurple,
              ),

              title: const Text('Tableau de bord'),

              onTap: () {
                Navigator.pop(context);
                ouvrirPage(const PageStatistiques());
              },
            ),

            const Divider(),

            const ListTile(
              leading: Icon(
                Icons.info_outline,
                color: Colors.blueGrey,
              ),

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

                  borderRadius:
                      BorderRadius.circular(25),

                  boxShadow: const [
                    BoxShadow(
                      color: Color(0x252563EB),
                      blurRadius: 15,
                      offset: Offset(0, 6),
                    ),
                  ],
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

              // Vue d'ensemble
              const Text(
                "Vue d'ensemble",

                style: TextStyle(
                  fontSize: 21,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF1E293B),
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
                  color: Color(0xFF1E293B),
                ),
              ),

              const SizedBox(height: 15),

              // Liste des articles
              carteMenu(
                titre: 'Mes articles',

                description:
                    'Consulter et gérer les produits',

                icone: Icons.inventory_2_outlined,

                couleur: const Color(0xFF2563EB),

                action: () {
                  ouvrirPage(const PageListeArticles());
                },
              ),

              // Ajouter un article
              carteMenu(
                titre: 'Ajouter un article',

                description:
                    'Enregistrer un nouveau produit',

                icone: Icons.add_circle_outline,

                couleur: const Color(0xFF16A34A),

                action: ajouterArticle,
              ),

              // Recherche avancée
              carteMenu(
                titre: 'Rechercher un article',

                description:
                    'Recherche avancée et filtres',

                icone: Icons.manage_search_rounded,

                couleur: const Color(0xFFDB2777),

                action: () {
                  ouvrirPage(const PageRecherche());
                },
              ),

              // Gestion des catégories
              carteMenu(
                titre: 'Mes catégories',

                description:
                    'Organiser les catégories des produits',

                icone: Icons.category_rounded,

                couleur: const Color(0xFFF97316),

                action: () {
                  ouvrirPage(const PageCategories());
                },
              ),

              // Tableau de bord
              carteMenu(
                titre: 'Tableau de bord',

                description:
                    'Consulter les statistiques du stock',

                icone: Icons.analytics_outlined,

                couleur: const Color(0xFF7C3AED),

                action: () {
                  ouvrirPage(const PageStatistiques());
                },
              ),

              const SizedBox(height: 20),

              // Pied de page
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