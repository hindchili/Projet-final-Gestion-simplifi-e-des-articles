import 'package:flutter/material.dart';
import '../models/article.dart';
import '../services/article_service.dart';
import '../utils/article_style.dart';
import 'page_details_article.dart';

class PageRecherche extends StatefulWidget {
  const PageRecherche({super.key});

  @override
  State<PageRecherche> createState() =>
      _PageRechercheState();
}

class _PageRechercheState extends State<PageRecherche> {

  final rechercheController = TextEditingController();
  final prixMinController = TextEditingController();
  final prixMaxController = TextEditingController();

  String recherche = '';
  String categorie = 'Toutes';
  String disponibilite = 'Tous';
  String tri = 'Par défaut';

  // Convertir les prix saisis
  double? convertirPrix(String texte) {
    return double.tryParse(
      texte.trim().replaceAll(',', '.'),
    );
  }

  // Vérifier les filtres de prix
  String? get erreurPrix {
    final min = convertirPrix(prixMinController.text);
    final max = convertirPrix(prixMaxController.text);

    if (prixMinController.text.trim().isNotEmpty &&
        (min == null || !min.isFinite || min < 0)) {
      return 'Prix minimum invalide';
    }

    if (prixMaxController.text.trim().isNotEmpty &&
        (max == null || !max.isFinite || max < 0)) {
      return 'Prix maximum invalide';
    }

    if (min != null && max != null && min > max) {
      return 'Le prix minimum dépasse le prix maximum';
    }

    return null;
  }

  // Fonction de recherche et de filtrage
  List<Article> get articlesFiltres {

    final prixMin = convertirPrix(prixMinController.text);
    final prixMax = convertirPrix(prixMaxController.text);

    final texte = recherche.trim().toLowerCase();

    final resultats = ArticleService.articles.where(
      (article) {

        final correspondNom =
            article.nom.toLowerCase().contains(texte);

        final correspondCategorie =
            article.categorie.toLowerCase().contains(texte);

        if (!correspondNom && !correspondCategorie) {
          return false;
        }

        if (categorie != 'Toutes' &&
            article.categorie != categorie) {
          return false;
        }

        if (prixMin != null && article.prix < prixMin) {
          return false;
        }

        if (prixMax != null && article.prix > prixMax) {
          return false;
        }

        if (disponibilite == 'Disponible' &&
            article.stock <= 5) {
          return false;
        }

        if (disponibilite == 'Stock faible' &&
            (article.stock == 0 || article.stock > 5)) {
          return false;
        }

        if (disponibilite == 'Rupture de stock' &&
            article.stock != 0) {
          return false;
        }

        return true;
      },
    ).toList();

    // Trier les résultats
    if (tri == 'Prix croissant') {
      resultats.sort(
        (a, b) => a.prix.compareTo(b.prix),
      );
    }

    if (tri == 'Prix décroissant') {
      resultats.sort(
        (a, b) => b.prix.compareTo(a.prix),
      );
    }

    if (tri == 'Nom A-Z') {
      resultats.sort(
        (a, b) => a.nom.toLowerCase().compareTo(
          b.nom.toLowerCase(),
        ),
      );
    }

    if (tri == 'Stock croissant') {
      resultats.sort(
        (a, b) => a.stock.compareTo(b.stock),
      );
    }

    return resultats;
  }

  // Réinitialiser les filtres
  void reinitialiser() {
    rechercheController.clear();
    prixMinController.clear();
    prixMaxController.clear();

    setState(() {
      recherche = '';
      categorie = 'Toutes';
      disponibilite = 'Tous';
      tri = 'Par défaut';
    });
  }

  // Libérer les ressources
  @override
  void dispose() {
    rechercheController.dispose();
    prixMinController.dispose();
    prixMaxController.dispose();
    super.dispose();
  }

  // Style des champs
  InputDecoration decorationChamp(
    String titre,
    IconData icone,
    Color couleur,
  ) {
    return InputDecoration(
      labelText: titre,

      prefixIcon: Icon(
        icone,
        color: couleur,
      ),

      filled: true,
      fillColor: Colors.white,

      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(15),
      ),

      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(15),
        borderSide: const BorderSide(
          color: Color(0xFFE2E8F0),
        ),
      ),

      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(15),
        borderSide: BorderSide(
          color: couleur,
          width: 2,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {

    final erreur = erreurPrix;

    final resultats = erreur == null
        ? articlesFiltres
        : <Article>[];

    // Récupérer les catégories automatiquement
    final categories = <String>{
      'Toutes',
      ...ArticleService.articles.map(
        (article) => article.categorie,
      ),
    }.toList();

    return Scaffold(
      backgroundColor: const Color(0xFFF4F6FA),

      appBar: AppBar(
        backgroundColor: const Color(0xFFF4F6FA),

        centerTitle: true,

        title: const Text(
          'Recherche avancée',

          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 20,
          ),
        ),

        actions: [
          IconButton(
            onPressed: reinitialiser,

            tooltip: 'Réinitialiser les filtres',

            icon: const Icon(
              Icons.refresh,
              color: Color(0xFF2563EB),
            ),
          ),
        ],
      ),

      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(
            maxWidth: 800,
          ),

          child: ListView(
            padding: const EdgeInsets.all(20),

            children: [

              // Bannière principale
              Container(
                padding: const EdgeInsets.all(22),

                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [
                      Color(0xFF7C3AED),
                      Color(0xFFDB2777),
                    ],

                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),

                  borderRadius: BorderRadius.circular(22),
                ),

                child: const Column(
                  children: [

                    Icon(
                      Icons.manage_search_rounded,
                      color: Colors.white,
                      size: 60,
                    ),

                    SizedBox(height: 10),

                    Text(
                      'Rechercher un article',

                      textAlign: TextAlign.center,

                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 23,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    SizedBox(height: 8),

                    Text(
                      'Trouvez rapidement vos produits',

                      textAlign: TextAlign.center,

                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 15,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 22),

              // Barre de recherche
              TextField(
                controller: rechercheController,

                onChanged: (value) {
                  setState(() {
                    recherche = value;
                  });
                },

                decoration: InputDecoration(
                  hintText: 'Nom ou catégorie...',

                  prefixIcon: const Icon(
                    Icons.search,
                    color: Color(0xFF7C3AED),
                  ),

                  suffixIcon: recherche.isNotEmpty
                      ? IconButton(
                          icon: const Icon(Icons.close),

                          onPressed: () {
                            rechercheController.clear();

                            setState(() {
                              recherche = '';
                            });
                          },
                        )
                      : null,

                  filled: true,
                  fillColor: Colors.white,

                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(18),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),

              const SizedBox(height: 25),

              // Sélection des catégories
              const Text(
                'Catégories',

                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 12),

              Wrap(
                spacing: 8,
                runSpacing: 10,

                children: categories.map((element) {

                  final couleur = element == 'Toutes'
                      ? const Color(0xFF2563EB)
                      : ArticleStyle.couleurCategorie(
                          element,
                        );

                  final selection = categorie == element;

                  return ChoiceChip(
                    label: Text(element),

                    selected: selection,

                    selectedColor: couleur,

                    backgroundColor:
                        couleur.withValues(alpha: 0.10),

                    checkmarkColor: Colors.white,

                    labelStyle: TextStyle(
                      color: selection
                          ? Colors.white
                          : Colors.black87,

                      fontWeight: FontWeight.w600,
                    ),

                    side: BorderSide(
                      color: couleur.withValues(alpha: 0.35),
                    ),

                    onSelected: (value) {
                      setState(() {
                        categorie = value
                            ? element
                            : 'Toutes';
                      });
                    },
                  );
                }).toList(),
              ),

              const SizedBox(height: 25),

              // Filtres avancés
              Card(
                color: Colors.white,

                elevation: 2,

                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(18),
                ),

                child: ExpansionTile(
                  leading: const Icon(
                    Icons.tune,
                    color: Color(0xFF7C3AED),
                  ),

                  title: const Text(
                    'Filtres avancés',

                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  childrenPadding: const EdgeInsets.all(15),

                  children: [

                    // Prix minimum
                    TextField(
                      controller: prixMinController,

                      keyboardType:
                          const TextInputType.numberWithOptions(
                        decimal: true,
                      ),

                      decoration: decorationChamp(
                        'Prix minimum (\$)',
                        Icons.attach_money,
                        Colors.green,
                      ),

                      onChanged: (value) {
                        setState(() {});
                      },
                    ),

                    const SizedBox(height: 15),

                    // Prix maximum
                    TextField(
                      controller: prixMaxController,

                      keyboardType:
                          const TextInputType.numberWithOptions(
                        decimal: true,
                      ),

                      decoration: decorationChamp(
                        'Prix maximum (\$)',
                        Icons.attach_money,
                        Colors.orange,
                      ),

                      onChanged: (value) {
                        setState(() {});
                      },
                    ),

                    const SizedBox(height: 15),

                    // Disponibilité
                    DropdownButtonFormField<String>(
                      key: ValueKey('stock-$disponibilite'),

                      initialValue: disponibilite,

                      isExpanded: true,

                      decoration: decorationChamp(
                        'Disponibilité',
                        Icons.inventory_2_outlined,
                        Colors.blue,
                      ),

                      items: [
                        'Tous',
                        'Disponible',
                        'Stock faible',
                        'Rupture de stock',
                      ].map((element) {
                        return DropdownMenuItem<String>(
                          value: element,
                          child: Text(element),
                        );
                      }).toList(),

                      onChanged: (value) {
                        if (value != null) {
                          setState(() {
                            disponibilite = value;
                          });
                        }
                      },
                    ),

                    const SizedBox(height: 15),

                    // Trier les produits
                    DropdownButtonFormField<String>(
                      key: ValueKey('tri-$tri'),

                      initialValue: tri,

                      isExpanded: true,

                      decoration: decorationChamp(
                        'Trier par',
                        Icons.sort,
                        Colors.purple,
                      ),

                      items: [
                        'Par défaut',
                        'Prix croissant',
                        'Prix décroissant',
                        'Nom A-Z',
                        'Stock croissant',
                      ].map((element) {
                        return DropdownMenuItem<String>(
                          value: element,
                          child: Text(element),
                        );
                      }).toList(),

                      onChanged: (value) {
                        if (value != null) {
                          setState(() {
                            tri = value;
                          });
                        }
                      },
                    ),

                    const SizedBox(height: 18),

                    // Bouton réinitialiser
                    SizedBox(
                      width: double.infinity,
                      height: 48,

                      child: OutlinedButton.icon(
                        onPressed: reinitialiser,

                        icon: const Icon(Icons.refresh),

                        label: const Text(
                          'Réinitialiser les filtres',
                        ),

                        style: OutlinedButton.styleFrom(
                          foregroundColor: Colors.red,

                          side: const BorderSide(
                            color: Colors.red,
                          ),

                          shape: RoundedRectangleBorder(
                            borderRadius:
                                BorderRadius.circular(12),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 25),

              // Nombre de résultats
              Row(
                mainAxisAlignment:
                    MainAxisAlignment.spaceBetween,

                children: [

                  const Text(
                    'Résultats',

                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 15,
                      vertical: 7,
                    ),

                    decoration: BoxDecoration(
                      color: const Color(0xFFEDE9FE),

                      borderRadius:
                          BorderRadius.circular(20),
                    ),

                    child: Text(
                      '${resultats.length} article(s)',

                      style: const TextStyle(
                        color: Color(0xFF7C3AED),
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 15),

              // Message d'erreur des prix
              if (erreur != null)
                Text(
                  erreur,

                  style: const TextStyle(
                    color: Colors.red,
                    fontWeight: FontWeight.bold,
                  ),
                ),

              // Aucun résultat
              if (resultats.isEmpty && erreur == null)
                const Column(
                  children: [

                    SizedBox(height: 35),

                    Icon(
                      Icons.search_off_rounded,
                      size: 80,
                      color: Colors.blueGrey,
                    ),

                    SizedBox(height: 15),

                    Text(
                      'Aucun article trouvé',

                      style: TextStyle(
                        fontSize: 19,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    SizedBox(height: 8),

                    Text(
                      'Essayez de modifier vos filtres.',

                      style: TextStyle(
                        color: Colors.blueGrey,
                      ),
                    ),
                  ],
                ),

              // Affichage des résultats
              ...resultats.map((article) {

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

                  margin: const EdgeInsets.only(
                    bottom: 12,
                  ),

                  shape: RoundedRectangleBorder(
                    borderRadius:
                        BorderRadius.circular(18),
                  ),

                  child: ListTile(
                    contentPadding:
                        const EdgeInsets.all(12),

                    leading: CircleAvatar(
                      radius: 26,

                      backgroundColor:
                          couleur.withValues(alpha: 0.12),

                      child: Icon(
                        ArticleStyle.iconeCategorie(
                          article.categorie,
                        ),

                        color: couleur,
                        size: 27,
                      ),
                    ),

                    title: Text(
                      article.nom,

                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    subtitle: Column(
                      crossAxisAlignment:
                          CrossAxisAlignment.start,

                      children: [

                        const SizedBox(height: 5),

                        Text(
                          article.categorie,

                          style: const TextStyle(
                            color: Colors.blueGrey,
                          ),
                        ),

                        const SizedBox(height: 5),

                        Text(
                          '${article.prix.toStringAsFixed(2)} \$',

                          style: const TextStyle(
                            color: Color(0xFF2563EB),
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                        ),

                        const SizedBox(height: 5),

                        Text(
                          '${ArticleStyle.statutStock(article.stock)}'
                          ' • ${article.stock}',

                          style: TextStyle(
                            color: couleurStock,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),

                    trailing: const Icon(
                      Icons.arrow_forward_ios,
                      size: 17,
                      color: Colors.blue,
                    ),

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

                      if (!mounted) return;

                      setState(() {
                        final existe =
                            ArticleService.articles.any(
                          (a) => a.categorie == categorie,
                        );

                        if (!existe) {
                          categorie = 'Toutes';
                        }
                      });
                    },
                  ),
                );
              }),

              const SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }
}