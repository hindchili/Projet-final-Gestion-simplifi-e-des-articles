import 'package:flutter/material.dart';
import '../services/article_service.dart';
import '../utils/article_style.dart';

class PageStatistiques extends StatelessWidget {
  const PageStatistiques({super.key});

  // Carte de statistique
  Widget carteStatistique(
    String titre,
    String valeur,
    IconData icone,
    Color couleur,
  ) {
    return Container(
      padding: const EdgeInsets.all(16),

      decoration: BoxDecoration(
        color: couleur.withValues(alpha: 0.10),

        borderRadius: BorderRadius.circular(20),

        border: Border.all(
          color: couleur.withValues(alpha: 0.25),
        ),
      ),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,

        children: [

          CircleAvatar(
            backgroundColor: couleur,

            child: Icon(
              icone,
              color: Colors.white,
            ),
          ),

          const SizedBox(height: 15),

          FittedBox(
            fit: BoxFit.scaleDown,

            child: Text(
              valeur,
              style: TextStyle(
                fontSize: 23,
                fontWeight: FontWeight.bold,
                color: couleur,
              ),
            ),
          ),

          const SizedBox(height: 6),

          Text(
            titre,
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w500,
              color: Colors.black87,
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {

    final articles = ArticleService.articles;

    // Nombre de produits différents
    final totalArticles = articles.length;

    // Quantité totale en stock
    final totalStock = articles.fold<int>(
      0,
      (total, article) => total + article.stock,
    );

    // Valeur totale de l'inventaire
    final valeurTotale = articles.fold<double>(
      0,
      (total, article) =>
          total + (article.prix * article.stock),
    );

    // Articles en rupture de stock
    final ruptureStock = articles.where(
      (article) => article.stock == 0,
    ).length;

    // Articles avec un stock faible
    final stockFaible = articles.where(
      (article) =>
          article.stock > 0 && article.stock <= 5,
    ).length;

    // Articles disponibles en quantité suffisante
    final disponibles = articles.where(
      (article) => article.stock > 5,
    ).length;

    // Regrouper les articles par catégorie
    final Map<String, int> categories = {};

    for (final article in articles) {
      categories[article.categorie] =
          (categories[article.categorie] ?? 0) + 1;
    }

    // Articles nécessitant une attention
    final alertes = articles.where(
      (article) => article.stock <= 5,
    ).toList();

    alertes.sort(
      (a, b) => a.stock.compareTo(b.stock),
    );

    return Scaffold(
      backgroundColor: const Color(0xFFF4F6FA),

      appBar: AppBar(
        backgroundColor: const Color(0xFFF4F6FA),
        centerTitle: true,

        title: const Text(
          'Tableau de bord',
          style: TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(
            maxWidth: 900,
          ),

          child: ListView(
            padding: const EdgeInsets.all(20),

            children: [

              // Bannière principale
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

                child: Column(
                  children: [

                    const Icon(
                      Icons.analytics_outlined,
                      color: Colors.white,
                      size: 55,
                    ),

                    const SizedBox(height: 12),

                    const Text(
                      'Valeur totale du stock',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                      ),
                    ),

                    const SizedBox(height: 10),

                    FittedBox(
                      fit: BoxFit.scaleDown,

                      child: Text(
                        '${valeurTotale.toStringAsFixed(2)} \$',

                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 34,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),

                    const SizedBox(height: 10),

                    Text(
                      '$totalStock unités en inventaire',

                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 15,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 25),

              // Titre
              const Text(
                "Vue d'ensemble",

                style: TextStyle(
                  fontSize: 21,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 15),

              // Cartes statistiques
              LayoutBuilder(
                builder: (context, constraints) {

                  int colonnes;

                  if (constraints.maxWidth >= 650) {
                    colonnes = 3;
                  } else if (constraints.maxWidth >= 300) {
                    colonnes = 2;
                  } else {
                    colonnes = 1;
                  }

                  return GridView.count(
                    crossAxisCount: colonnes,

                    shrinkWrap: true,

                    physics:
                        const NeverScrollableScrollPhysics(),

                    crossAxisSpacing: 12,
                    mainAxisSpacing: 12,

                    mainAxisExtent: 190,

                    children: [

                      carteStatistique(
                        'Articles',
                        '$totalArticles',
                        Icons.inventory_2_outlined,
                        const Color(0xFF2563EB),
                      ),

                      carteStatistique(
                        'Catégories',
                        '${categories.length}',
                        Icons.category_outlined,
                        const Color(0xFF7C3AED),
                      ),

                      carteStatistique(
                        'Unités en stock',
                        '$totalStock',
                        Icons.warehouse_outlined,
                        const Color(0xFF0891B2),
                      ),

                      carteStatistique(
                        'Stock suffisant',
                        '$disponibles',
                        Icons.check_circle_outline,
                        const Color(0xFF16A34A),
                      ),

                      carteStatistique(
                        'Stock faible',
                        '$stockFaible',
                        Icons.warning_amber_rounded,
                        const Color(0xFFB45309),
                      ),

                      carteStatistique(
                        'Rupture de stock',
                        '$ruptureStock',
                        Icons.cancel_outlined,
                        const Color(0xFFDC2626),
                      ),
                    ],
                  );
                },
              ),

              const SizedBox(height: 30),

              // Graphique par catégorie
              Container(
                padding: const EdgeInsets.all(20),

                decoration: BoxDecoration(
                  color: Colors.white,

                  borderRadius: BorderRadius.circular(20),

                  boxShadow: const [
                    BoxShadow(
                      color: Color(0x10000000),
                      blurRadius: 10,
                      offset: Offset(0, 4),
                    ),
                  ],
                ),

                child: Column(
                  crossAxisAlignment:
                      CrossAxisAlignment.start,

                  children: [

                    const Row(
                      children: [

                        Icon(
                          Icons.bar_chart,
                          color: Color(0xFF2563EB),
                          size: 30,
                        ),

                        SizedBox(width: 10),

                        Expanded(
                          child: Text(
                            'Répartition par catégorie',

                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 20),

                    if (categories.isEmpty)
                      const Text('Aucun article disponible'),

                    ...categories.entries.map((entree) {

                      final pourcentage =
                          entree.value / totalArticles;

                      final couleur =
                          ArticleStyle.couleurCategorie(
                            entree.key,
                          );

                      return Padding(
                        padding: const EdgeInsets.only(
                          bottom: 20,
                        ),

                        child: Column(
                          children: [

                            Row(
                              children: [

                                Icon(
                                  ArticleStyle.iconeCategorie(
                                    entree.key,
                                  ),

                                  color: couleur,
                                ),

                                const SizedBox(width: 10),

                                Expanded(
                                  child: Text(
                                    entree.key,

                                    style: const TextStyle(
                                      fontWeight:
                                          FontWeight.w600,
                                    ),
                                  ),
                                ),

                                Text(
                                  '${entree.value} '
                                  '(${(pourcentage * 100).toStringAsFixed(0)} %)',

                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),

                            const SizedBox(height: 10),

                            ClipRRect(
                              borderRadius:
                                  BorderRadius.circular(10),

                              child: LinearProgressIndicator(
                                value: pourcentage,

                                minHeight: 13,

                                backgroundColor:
                                    const Color(0xFFE2E8F0),

                                color: couleur,
                              ),
                            ),
                          ],
                        ),
                      );
                    }),
                  ],
                ),
              ),

              const SizedBox(height: 30),

              // Alertes de stock
              const Row(
                children: [

                  Icon(
                    Icons.notifications_active_outlined,
                    color: Colors.orange,
                    size: 28,
                  ),

                  SizedBox(width: 10),

                  Text(
                    'Alertes de stock',

                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 15),

              if (alertes.isEmpty)
                const Card(
                  child: ListTile(
                    leading: Icon(
                      Icons.check_circle,
                      color: Colors.green,
                    ),

                    title: Text('Aucune alerte de stock'),
                  ),
                ),

              ...alertes.map((article) {

                final couleur =
                    ArticleStyle.couleurStock(
                      article.stock,
                    );

                return Card(
                  color: Colors.white,

                  margin: const EdgeInsets.only(
                    bottom: 12,
                  ),

                  shape: RoundedRectangleBorder(
                    borderRadius:
                        BorderRadius.circular(15),
                  ),

                  child: ListTile(

                    leading: CircleAvatar(
                      backgroundColor:
                          couleur.withValues(alpha: 0.12),

                      child: Icon(
                        article.stock == 0
                            ? Icons.cancel
                            : Icons.warning_rounded,

                        color: couleur,
                      ),
                    ),

                    title: Text(
                      article.nom,

                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    subtitle: Text(
                      ArticleStyle.statutStock(
                        article.stock,
                      ),

                      style: TextStyle(
                        color: couleur,
                      ),
                    ),

                    trailing: Text(
                      '${article.stock}',

                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: couleur,
                      ),
                    ),
                  ),
                );
              }),

              const SizedBox(height: 25),
            ],
          ),
        ),
      ),
    );
  }
}