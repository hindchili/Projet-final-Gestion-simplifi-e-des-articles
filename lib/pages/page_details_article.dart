import 'package:flutter/material.dart';
import '../models/article.dart';
import '../services/article_service.dart';
import '../utils/article_style.dart';
import 'page_modifier_article.dart';

class PageDetailsArticle extends StatefulWidget {
  final Article article;

  const PageDetailsArticle({
    super.key,
    required this.article,
  });

  @override
  State<PageDetailsArticle> createState() =>
      _PageDetailsArticleState();
}

class _PageDetailsArticleState
    extends State<PageDetailsArticle> {

  // Modifier un article
  Future<void> modifierArticle() async {

    final resultat = await Navigator.push<bool>(
      context,
      MaterialPageRoute<bool>(
        builder: (context) => PageModifierArticle(
          article: widget.article,
        ),
      ),
    );

    if (!mounted) return;

    if (resultat == true) {
      setState(() {});

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Article modifié avec succès'),
          backgroundColor: Colors.green,
        ),
      );
    }
  }

  // Supprimer un article avec confirmation
  Future<void> supprimerArticle() async {

    final confirmation = await showDialog<bool>(
      context: context,

      builder: (context) {
        return AlertDialog(

          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),

          icon: const Icon(
            Icons.warning_amber_rounded,
            color: Colors.red,
            size: 55,
          ),

          title: const Text(
            'Confirmer la suppression',
            textAlign: TextAlign.center,
          ),

          content: Text(
            'Voulez-vous vraiment supprimer '
            '${widget.article.nom} ?',
            textAlign: TextAlign.center,
          ),

          actions: [

            TextButton(
              onPressed: () {
                Navigator.pop(context, false);
              },

              child: const Text(
                'Annuler',
                style: TextStyle(
                  color: Colors.blue,
                ),
              ),
            ),

            ElevatedButton(
              onPressed: () {
                Navigator.pop(context, true);
              },

              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
                foregroundColor: Colors.white,
              ),

              child: const Text('Supprimer'),
            ),
          ],
        );
      },
    );

    if (!mounted) return;

    if (confirmation == true) {

      ArticleService.articles.remove(widget.article);

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Article supprimé avec succès'),
          backgroundColor: Colors.red,
        ),
      );

      Navigator.pop(context);
    }
  }

  // Créer une carte d'information
  Widget carteInformation(
    IconData icone,
    String titre,
    String valeur,
    Color couleur,
  ) {
    return Card(
      color: Colors.white,
      elevation: 2,

      margin: const EdgeInsets.only(bottom: 12),

      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),

      child: Padding(
        padding: const EdgeInsets.all(8),

        child: ListTile(

          leading: CircleAvatar(
            backgroundColor: couleur.withValues(
              alpha: 0.12,
            ),

            child: Icon(
              icone,
              color: couleur,
              size: 25,
            ),
          ),

          title: Text(
            titre,
            style: const TextStyle(
              color: Colors.blueGrey,
              fontSize: 14,
            ),
          ),

          subtitle: Text(
            valeur,
            style: const TextStyle(
              fontSize: 17,
              color: Colors.black87,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {

    final article = widget.article;

    final couleur = ArticleStyle.couleurCategorie(
      article.categorie,
    );

    final couleurStock = ArticleStyle.couleurStock(
      article.stock,
    );

    final valeurTotale = article.prix * article.stock;

    return Scaffold(

      backgroundColor: const Color(0xFFF4F6FA),

      // Barre supérieure
      appBar: AppBar(
        backgroundColor: const Color(0xFFF4F6FA),
        centerTitle: true,
        elevation: 0,

        title: const Text(
          "Détails de l'article",

          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 21,
          ),
        ),
      ),

      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(
            maxWidth: 650,
          ),

          child: ListView(
            padding: const EdgeInsets.all(20),

            children: [

              // Présentation de l'article
              Container(
                padding: const EdgeInsets.all(25),

                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      couleur.withValues(alpha: 0.18),
                      couleur.withValues(alpha: 0.05),
                    ],

                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),

                  borderRadius: BorderRadius.circular(25),
                ),

                child: Column(
                  children: [

                    // Icône du produit
                    CircleAvatar(
                      radius: 50,
                      backgroundColor: Colors.white,

                      child: Icon(
                        ArticleStyle.iconeCategorie(
                          article.categorie,
                        ),

                        color: couleur,
                        size: 55,
                      ),
                    ),

                    const SizedBox(height: 20),

                    // Nom du produit
                    Text(
                      article.nom,
                      textAlign: TextAlign.center,

                      style: const TextStyle(
                        fontSize: 26,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF1E293B),
                      ),
                    ),

                    const SizedBox(height: 10),

                    // Prix du produit
                    Text(
                      '${article.prix.toStringAsFixed(2)} \$',

                      style: const TextStyle(
                        fontSize: 28,
                        color: Color(0xFF2563EB),
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 15),

                    // Indicateur du stock
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 18,
                        vertical: 10,
                      ),

                      decoration: BoxDecoration(
                        color: couleurStock.withValues(
                          alpha: 0.12,
                        ),

                        borderRadius:
                            BorderRadius.circular(25),
                      ),

                      child: Row(
                        mainAxisSize: MainAxisSize.min,

                        children: [

                          Icon(
                            article.stock == 0
                                ? Icons.cancel
                                : article.stock <= 5
                                    ? Icons.warning_rounded
                                    : Icons.check_circle,

                            color: couleurStock,
                            size: 20,
                          ),

                          const SizedBox(width: 8),

                          Text(
                            ArticleStyle.statutStock(
                              article.stock,
                            ),

                            style: TextStyle(
                              color: couleurStock,
                              fontWeight: FontWeight.bold,
                              fontSize: 15,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 25),

              // Titre des informations
              const Text(
                'Informations du produit',

                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF1E293B),
                ),
              ),

              const SizedBox(height: 15),

              // Catégorie
              carteInformation(
                Icons.category_outlined,
                'Catégorie',
                article.categorie,
                const Color(0xFF7C3AED),
              ),

              // Stock
              carteInformation(
                Icons.inventory_2_outlined,
                'Quantité en stock',
                '${article.stock} unités',
                const Color(0xFFF97316),
              ),

              // Prix unitaire
              carteInformation(
                Icons.attach_money,
                'Prix unitaire',
                '${article.prix.toStringAsFixed(2)} \$',
                const Color(0xFF2563EB),
              ),

              // Valeur totale du stock
              carteInformation(
                Icons.account_balance_wallet_outlined,
                'Valeur totale du stock',
                '${valeurTotale.toStringAsFixed(2)} \$',
                const Color(0xFF16A34A),
              ),

              // Description
              carteInformation(
                Icons.description_outlined,
                'Description',

                article.description.trim().isEmpty
                    ? 'Aucune description'
                    : article.description,

                const Color(0xFFDB2777),
              ),

              const SizedBox(height: 20),

              // Bouton Modifier
              SizedBox(
                width: double.infinity,
                height: 55,

                child: ElevatedButton.icon(
                  onPressed: modifierArticle,

                  icon: const Icon(
                    Icons.edit_outlined,
                  ),

                  label: const Text(
                    "Modifier l'article",

                    style: TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  style: ElevatedButton.styleFrom(
                    backgroundColor:
                        const Color(0xFF2563EB),

                    foregroundColor: Colors.white,

                    elevation: 2,

                    shape: RoundedRectangleBorder(
                      borderRadius:
                          BorderRadius.circular(15),
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 15),

              // Bouton Supprimer
              SizedBox(
                width: double.infinity,
                height: 55,

                child: OutlinedButton.icon(
                  onPressed: supprimerArticle,

                  icon: const Icon(
                    Icons.delete_outline,
                  ),

                  label: const Text(
                    "Supprimer l'article",

                    style: TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  style: OutlinedButton.styleFrom(
                    backgroundColor:
                        const Color(0xFFFEE2E2),

                    foregroundColor:
                        const Color(0xFFDC2626),

                    side: const BorderSide(
                      color: Color(0xFFFCA5A5),
                    ),

                    shape: RoundedRectangleBorder(
                      borderRadius:
                          BorderRadius.circular(15),
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }
}