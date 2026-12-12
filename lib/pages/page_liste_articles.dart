import 'package:flutter/material.dart';
import '../models/article.dart';
import '../services/article_service.dart';
import '../utils/article_style.dart';
import 'page_details_article.dart';
import 'page_ajouter_article.dart';

class PageListeArticles extends StatefulWidget {
  const PageListeArticles({super.key});

  @override
  State<PageListeArticles> createState() =>
      _PageListeArticlesState();
}

class _PageListeArticlesState
    extends State<PageListeArticles> {

  String recherche = '';

  // Ajouter un article
  Future<void> ajouterArticle() async {
    final nouvelArticle = await Navigator.push<Article>(
      context,
      MaterialPageRoute<Article>(
        builder: (context) => const PageAjouterArticle(),
      ),
    );

    if (!mounted || nouvelArticle == null) {
      return;
    }

    setState(() {
      ArticleService.articles.insert(0, nouvelArticle);
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Article ajouté avec succès'),
        backgroundColor: Colors.green,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {

    // Recherche dynamique
    final articlesFiltres =
        ArticleService.articles.where((article) {
      final texte = recherche.trim().toLowerCase();

      return article.nom.toLowerCase().contains(texte) ||
          article.categorie.toLowerCase().contains(texte);
    }).toList();

    return Scaffold(
      backgroundColor: const Color(0xFFF4F6FA),

      appBar: AppBar(
        title: const Text(
          'Liste des articles',
          style: TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: const Color(0xFFF4F6FA),
        centerTitle: true,
      ),

      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(
            maxWidth: 850,
          ),

          child: Column(
            children: [

              // Bannière bleue
              Container(
                width: double.infinity,
                margin: const EdgeInsets.all(16),
                padding: const EdgeInsets.all(22),

                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [
                      Color(0xFF2563EB),
                      Color(0xFF7C3AED),
                    ],
                  ),
                  borderRadius: BorderRadius.circular(20),
                ),

                child: Row(
                  children: [

                    const Icon(
                      Icons.inventory_2_outlined,
                      color: Colors.white,
                      size: 45,
                    ),

                    const SizedBox(width: 18),

                    Expanded(
                      child: Column(
                        crossAxisAlignment:
                            CrossAxisAlignment.start,

                        children: [
                          const Text(
                            'Mon inventaire',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                            ),
                          ),

                          const SizedBox(height: 5),

                          Text(
                            '${ArticleService.articles.length} articles enregistrés',
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 15,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              // Barre de recherche
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                ),

                child: TextField(
                  onChanged: (value) {
                    setState(() {
                      recherche = value;
                    });
                  },

                  decoration: InputDecoration(
                    hintText: 'Rechercher un article...',
                    prefixIcon: const Icon(
                      Icons.search,
                      color: Color(0xFF2563EB),
                    ),

                    filled: true,
                    fillColor: Colors.white,

                    border: OutlineInputBorder(
                      borderRadius:
                          BorderRadius.circular(15),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 12),

              // Nombre de résultats
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                ),

                child: Align(
                  alignment: Alignment.centerLeft,

                  child: Text(
                    '${articlesFiltres.length} résultat(s)',
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Colors.blueGrey,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 8),

              // Liste des articles
              Expanded(
                child: articlesFiltres.isEmpty
                    ? const Center(
                        child: Text(
                          'Aucun article trouvé',
                          style: TextStyle(
                            fontSize: 18,
                            color: Colors.grey,
                          ),
                        ),
                      )

                    : ListView.builder(
                        itemCount: articlesFiltres.length,

                        itemBuilder: (context, index) {

                          final article =
                              articlesFiltres[index];

                          final couleur =
                              ArticleStyle.couleurCategorie(
                                article.categorie,
                              );

                          final couleurStock =
                              ArticleStyle.couleurStock(
                                article.stock,
                              );

                          return Card(
                            color: Colors.white,
                            elevation: 2,

                            margin: const EdgeInsets.symmetric(
                              horizontal: 16,
                              vertical: 7,
                            ),

                            shape: RoundedRectangleBorder(
                              borderRadius:
                                  BorderRadius.circular(18),
                            ),

                            child: InkWell(
                              borderRadius:
                                  BorderRadius.circular(18),

                              onTap: () async {
                                await Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) =>
                                        PageDetailsArticle(
                                          article: article,
                                        ),
                                  ),
                                );

                                if (mounted) {
                                  setState(() {});
                                }
                              },

                              child: Padding(
                                padding:
                                    const EdgeInsets.all(16),

                                child: Row(
                                  children: [

                                    // Icône colorée
                                    Container(
                                      width: 55,
                                      height: 55,

                                      decoration: BoxDecoration(
                                        color: couleur.withValues(
                                          alpha: 0.12,
                                        ),

                                        borderRadius:
                                            BorderRadius.circular(
                                              15,
                                            ),
                                      ),

                                      child: Icon(
                                        ArticleStyle.iconeCategorie(
                                          article.categorie,
                                        ),
                                        color: couleur,
                                        size: 30,
                                      ),
                                    ),

                                    const SizedBox(width: 14),

                                    // Informations de l'article
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,

                                        children: [

                                          Text(
                                            article.nom,
                                            style: const TextStyle(
                                              fontSize: 17,
                                              fontWeight:
                                                  FontWeight.bold,
                                            ),
                                          ),

                                          const SizedBox(height: 4),

                                          Text(
                                            article.categorie,
                                            style: const TextStyle(
                                              color: Colors.blueGrey,
                                            ),
                                          ),

                                          const SizedBox(height: 6),

                                          Text(
                                            '${article.prix.toStringAsFixed(2)} \$',
                                            style: const TextStyle(
                                              color: Color(0xFF2563EB),
                                              fontWeight:
                                                  FontWeight.bold,
                                              fontSize: 17,
                                            ),
                                          ),

                                          const SizedBox(height: 8),

                                          // État du stock
                                          Container(
                                            padding:
                                                const EdgeInsets.symmetric(
                                                  horizontal: 10,
                                                  vertical: 5,
                                                ),

                                            decoration: BoxDecoration(
                                              color: couleurStock
                                                  .withValues(
                                                    alpha: 0.10,
                                                  ),

                                              borderRadius:
                                                  BorderRadius.circular(
                                                    20,
                                                  ),
                                            ),

                                            child: Text(
                                              '${ArticleStyle.statutStock(article.stock)} • ${article.stock}',
                                              style: TextStyle(
                                                color: couleurStock,
                                                fontSize: 12,
                                                fontWeight:
                                                    FontWeight.bold,
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),

                                    const Icon(
                                      Icons.chevron_right,
                                      color: Color(0xFF2563EB),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          );
                        },
                      ),
              ),
            ],
          ),
        ),
      ),

      // Bouton Ajouter un article
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),

          child: Center(
            heightFactor: 1,

            child: ConstrainedBox(
              constraints: const BoxConstraints(
                maxWidth: 820,
              ),

              child: SizedBox(
                width: double.infinity,
                height: 52,

                child: ElevatedButton.icon(
                  onPressed: ajouterArticle,

                  icon: const Icon(Icons.add),

                  label: const Text(
                    'Ajouter un article',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF2563EB),
                    foregroundColor: Colors.white,

                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}