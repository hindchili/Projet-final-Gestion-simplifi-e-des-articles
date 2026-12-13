import 'package:flutter/material.dart';
import '../services/article_service.dart';
import '../utils/article_style.dart';


class PageCategories extends StatefulWidget {
  const PageCategories({super.key});

  @override
  State<PageCategories> createState() =>
      _PageCategoriesState();
}

class _PageCategoriesState extends State<PageCategories> {

  // Afficher un message
  void afficherMessage(String message, Color couleur) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: couleur,
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  // Ajouter ou modifier une catégorie
  Future<void> formulaireCategorie({
    String? ancienNom,
  }) async {

    final formKey = GlobalKey<FormState>();

    String nouveauNom = ancienNom ?? '';

    final modification = ancienNom != null;

    final resultat = await showDialog<String>(
      context: context,

      builder: (context) {
        return AlertDialog(

          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(22),
          ),

          icon: Icon(
            modification
                ? Icons.edit_rounded
                : Icons.create_new_folder_rounded,

            color: const Color(0xFF7C3AED),
            size: 55,
          ),

          title: Text(
            modification
                ? 'Modifier la catégorie'
                : 'Nouvelle catégorie',
          ),

          content: Form(
            key: formKey,

            child: TextFormField(
              initialValue: ancienNom ?? '',

              autofocus: true,
              maxLength: 35,

              decoration: InputDecoration(
                labelText: 'Nom de la catégorie',

                prefixIcon: const Icon(
                  Icons.category,
                  color: Colors.purple,
                ),

                border: OutlineInputBorder(
                  borderRadius:
                      BorderRadius.circular(15),
                ),
              ),

              onChanged: (value) {
                nouveauNom = value;
              },

              validator: (value) {

                final nom = (value ?? '').trim();

                if (nom.isEmpty) {
                  return 'Le nom est obligatoire';
                }

                if (nom.length < 2) {
                  return 'Minimum deux caractères';
                }

                if (nom.toLowerCase() == 'toutes') {
                  return 'Ce nom est réservé';
                }

                final existe =
                    ArticleService.categories.any(
                  (element) =>
                      element.toLowerCase() ==
                          nom.toLowerCase() &&
                      element != ancienNom,
                );

                if (existe) {
                  return 'Cette catégorie existe déjà';
                }

                return null;
              },
            ),
          ),

          actions: [

            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },

              child: const Text(
                'Annuler',
                style: TextStyle(color: Colors.red),
              ),
            ),

            ElevatedButton.icon(
              onPressed: () {

                if (formKey.currentState!.validate()) {
                  Navigator.pop(
                    context,
                    nouveauNom.trim(),
                  );
                }
              },

              icon: const Icon(Icons.save),

              label: const Text('Enregistrer'),

              style: ElevatedButton.styleFrom(
                backgroundColor:
                    const Color(0xFF7C3AED),

                foregroundColor: Colors.white,
              ),
            ),
          ],
        );
      },
    );

    if (!mounted || resultat == null) return;

    if (ancienNom == null) {

      setState(() {
        ArticleService.ajouterCategorie(resultat);
      });

      afficherMessage(
        'Catégorie ajoutée avec succès',
        Colors.green,
      );

    } else {

      setState(() {
        ArticleService.modifierCategorie(
          ancienNom,
          resultat,
        );
      });

      afficherMessage(
        'Catégorie modifiée avec succès',
        Colors.blue,
      );
    }
  }

  // Supprimer une catégorie
  Future<void> supprimerCategorie(String nom) async {

    final nombre = ArticleService.nombreArticles(nom);

    if (nombre > 0) {

      afficherMessage(
        'Impossible de supprimer cette catégorie. '
        '$nombre article(s) sont associés.',
        Colors.orange.shade900,
      );

      return;
    }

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
          ),

          content: Text(
            'Voulez-vous supprimer la catégorie $nom ?',
          ),

          actions: [

            TextButton(
              onPressed: () {
                Navigator.pop(context, false);
              },

              child: const Text('Annuler'),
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

    if (!mounted || confirmation != true) return;

    final supprime =
        ArticleService.supprimerCategorie(nom);

    if (supprime) {

      setState(() {});

      afficherMessage(
        'Catégorie supprimée avec succès',
        Colors.green,
      );
    }
  }

  @override
  Widget build(BuildContext context) {

    final categories = ArticleService.categories;

    return Scaffold(
      backgroundColor: const Color(0xFFF4F6FA),

      appBar: AppBar(
        backgroundColor: const Color(0xFFF4F6FA),

        centerTitle: true,

        title: const Text(
          'Gestion des catégories',

          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 20,
          ),
        ),
      ),

      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(
            maxWidth: 750,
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
                      Color(0xFF7C3AED),
                      Color(0xFFDB2777),
                    ],

                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),

                  borderRadius:
                      BorderRadius.circular(25),
                ),

                child: Column(
                  children: [

                    const Icon(
                      Icons.category_rounded,
                      color: Colors.white,
                      size: 60,
                    ),

                    const SizedBox(height: 15),

                    const Text(
                      'Mes catégories',

                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 25,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 10),

                    Text(
                      '${categories.length} catégories',

                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                      ),
                    ),

                    const SizedBox(height: 5),

                    Text(
                      '${ArticleService.totalArticles} articles enregistrés',

                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 15,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 25),

              const Text(
                'Toutes les catégories',

                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 21,
                ),
              ),

              const SizedBox(height: 15),

              if (categories.isEmpty)
                const Center(
                  child: Text('Aucune catégorie'),
                ),

              // Liste des catégories
              ...categories.map((categorie) {

                final couleur =
                    ArticleStyle.couleurCategorie(
                      categorie,
                    );

                final nombre =
                    ArticleService.nombreArticles(
                      categorie,
                    );

                final total =
                    ArticleService.totalArticles;

                final proportion =
                    total == 0 ? 0.0 : nombre / total;

                return Card(
                  color: Colors.white,
                  elevation: 2,

                  margin: const EdgeInsets.only(
                    bottom: 15,
                  ),

                  shape: RoundedRectangleBorder(
                    borderRadius:
                        BorderRadius.circular(20),
                  ),

                  child: Padding(
                    padding: const EdgeInsets.all(18),

                    child: Column(
                      children: [

                        Row(
                          children: [

                            CircleAvatar(
                              radius: 27,

                              backgroundColor:
                                  couleur.withValues(
                                    alpha: 0.12,
                                  ),

                              child: Icon(
                                ArticleStyle.iconeCategorie(
                                  categorie,
                                ),

                                color: couleur,
                                size: 28,
                              ),
                            ),

                            const SizedBox(width: 15),

                            Expanded(
                              child: Column(
                                crossAxisAlignment:
                                    CrossAxisAlignment.start,

                                children: [

                                  Text(
                                    categorie,

                                    style: const TextStyle(
                                      fontSize: 18,
                                      fontWeight:
                                          FontWeight.bold,
                                    ),
                                  ),

                                  const SizedBox(height: 5),

                                  Text(
                                    '$nombre article(s)',

                                    style: const TextStyle(
                                      color: Colors.blueGrey,
                                    ),
                                  ),
                                ],
                              ),
                            ),

                            Text(
                              '${(proportion * 100).toStringAsFixed(0)} %',

                              style: TextStyle(
                                color: couleur,
                                fontWeight: FontWeight.bold,
                                fontSize: 18,
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(height: 18),

                        // Barre de progression
                        ClipRRect(
                          borderRadius:
                              BorderRadius.circular(10),

                          child: LinearProgressIndicator(
                            value: proportion,
                            minHeight: 10,

                            backgroundColor:
                                const Color(0xFFE2E8F0),

                            color: couleur,
                          ),
                        ),

                        const SizedBox(height: 12),

                        const Divider(),

                        // Boutons
                        Wrap(
                          spacing: 15,

                          children: [

                            TextButton.icon(
                              onPressed: () {
                                formulaireCategorie(
                                  ancienNom: categorie,
                                );
                              },

                              icon: const Icon(
                                Icons.edit_outlined,
                                color: Colors.blue,
                              ),

                              label: const Text(
                                'Modifier',

                                style: TextStyle(
                                  color: Colors.blue,
                                ),
                              ),
                            ),

                            TextButton.icon(
                              onPressed: () {
                                supprimerCategorie(
                                  categorie,
                                );
                              },

                              icon: const Icon(
                                Icons.delete_outline,
                                color: Colors.red,
                              ),

                              label: const Text(
                                'Supprimer',

                                style: TextStyle(
                                  color: Colors.red,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                );
              }),

              const SizedBox(height: 20),
            ],
          ),
        ),
      ),

      // Bouton Ajouter
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),

          child: SizedBox(
            height: 55,

            child: ElevatedButton.icon(
              onPressed: () {
                formulaireCategorie();
              },

              icon: const Icon(Icons.add),

              label: const Text(
                'Ajouter une catégorie',

                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 17,
                ),
              ),

              style: ElevatedButton.styleFrom(
                backgroundColor:
                    const Color(0xFF7C3AED),

                foregroundColor: Colors.white,

                shape: RoundedRectangleBorder(
                  borderRadius:
                      BorderRadius.circular(15),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}