import 'package:flutter/material.dart';
import '../models/article.dart';

class PageAjouterArticle extends StatefulWidget {
  const PageAjouterArticle({super.key});

  @override
  State<PageAjouterArticle> createState() =>
      _PageAjouterArticleState();
}

class _PageAjouterArticleState
    extends State<PageAjouterArticle> {

  final _formKey = GlobalKey<FormState>();

  final nomController = TextEditingController();
  final prixController = TextEditingController();
  final stockController = TextEditingController();
  final descriptionController = TextEditingController();

  String? categorie;

  // Liste des catégories
  final List<String> categories = [
    'Informatique',
    'Électronique',
    'Accessoires',
    'Téléphonie',
    'Gaming',
    'Autre',
  ];

  // Enregistrer un nouvel article
  void enregistrerArticle() {
    if (_formKey.currentState!.validate()) {

      Article nouvelArticle = Article(
        nom: nomController.text.trim(),
        categorie: categorie!,
        prix: double.parse(
          prixController.text.trim().replaceAll(',', '.'),
        ),
        stock: int.parse(stockController.text.trim()),
        description: descriptionController.text.trim(),
      );

      Navigator.pop(context, nouvelArticle);
    }
  }

  // Style des champs du formulaire
  InputDecoration decorationChamp(
    String texte,
    IconData icone,
    Color couleur,
  ) {
    return InputDecoration(
      hintText: texte,

      prefixIcon: Icon(
        icone,
        color: couleur,
      ),

      filled: true,
      fillColor: Colors.white,

      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(15),
        borderSide: BorderSide.none,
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

      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(15),
        borderSide: const BorderSide(
          color: Colors.red,
        ),
      ),
    );
  }

  // Libérer les ressources
  @override
  void dispose() {
    nomController.dispose();
    prixController.dispose();
    stockController.dispose();
    descriptionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F6FA),

      appBar: AppBar(
        backgroundColor: const Color(0xFFF4F6FA),
        centerTitle: true,

        title: const Text(
          'Ajouter un article',
          style: TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(
            maxWidth: 650,
          ),

          child: SingleChildScrollView(
            padding: const EdgeInsets.all(20),

            child: Form(
              key: _formKey,

              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,

                children: [

                  // Bannière colorée
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(25),

                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [
                          Color(0xFF2563EB),
                          Color(0xFF7C3AED),
                        ],
                      ),

                      borderRadius: BorderRadius.circular(20),
                    ),

                    child: const Column(
                      children: [

                        Icon(
                          Icons.add_business_rounded,
                          color: Colors.white,
                          size: 55,
                        ),

                        SizedBox(height: 12),

                        Text(
                          'Nouvel article',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        SizedBox(height: 8),

                        Text(
                          'Complétez les informations du produit',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 14,
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 25),

                  // Nom de l'article
                  const Text(
                    "Nom de l'article",
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),

                  const SizedBox(height: 8),

                  TextFormField(
                    controller: nomController,

                    decoration: decorationChamp(
                      'Exemple : iPhone 16 Pro',
                      Icons.inventory_2_outlined,
                      Colors.blue,
                    ),

                    validator: (value) {
                      if (value == null ||
                          value.trim().isEmpty) {
                        return 'Le nom est obligatoire';
                      }
                      return null;
                    },
                  ),

                  const SizedBox(height: 20),

                  // Catégorie
                  const Text(
                    'Catégorie',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),

                  const SizedBox(height: 8),

                  DropdownButtonFormField<String>(
                    decoration: decorationChamp(
                      'Sélectionner une catégorie',
                      Icons.category_outlined,
                      Colors.purple,
                    ),

                    items: categories.map((element) {
                      return DropdownMenuItem<String>(
                        value: element,
                        child: Text(element),
                      );
                    }).toList(),

                    onChanged: (value) {
                      setState(() {
                        categorie = value;
                      });
                    },

                    validator: (value) {
                      if (value == null) {
                        return 'Choisissez une catégorie';
                      }

                      return null;
                    },
                  ),

                  const SizedBox(height: 20),

                  // Prix
                  const Text(
                    'Prix (\$)',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),

                  const SizedBox(height: 8),

                  TextFormField(
                    controller: prixController,

                    keyboardType:
                        const TextInputType.numberWithOptions(
                      decimal: true,
                    ),

                    decoration: decorationChamp(
                      'Exemple : 499.99',
                      Icons.attach_money,
                      Colors.green,
                    ),

                    validator: (value) {
                      if (value == null ||
                          value.trim().isEmpty) {
                        return 'Le prix est obligatoire';
                      }

                      double? prix = double.tryParse(
                        value.trim().replaceAll(',', '.'),
                      );

                      if (prix == null ||
                          !prix.isFinite ||
                          prix < 0) {
                        return 'Entrez un prix valide';
                      }

                      return null;
                    },
                  ),

                  const SizedBox(height: 20),

                  // Quantité en stock
                  const Text(
                    'Quantité en stock',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),

                  const SizedBox(height: 8),

                  TextFormField(
                    controller: stockController,

                    keyboardType: TextInputType.number,

                    decoration: decorationChamp(
                      'Exemple : 10',
                      Icons.warehouse_outlined,
                      Colors.orange,
                    ),

                    validator: (value) {
                      if (value == null ||
                          value.trim().isEmpty) {
                        return 'La quantité est obligatoire';
                      }

                      int? stock = int.tryParse(value.trim());

                      if (stock == null || stock < 0) {
                        return 'Entrez une quantité valide';
                      }

                      return null;
                    },
                  ),

                  const SizedBox(height: 20),

                  // Description
                  const Text(
                    'Description',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),

                  const SizedBox(height: 8),

                  TextFormField(
                    controller: descriptionController,

                    maxLines: 4,

                    decoration: decorationChamp(
                      'Description du produit...',
                      Icons.description_outlined,
                      Colors.pink,
                    ),
                  ),

                  const SizedBox(height: 30),

                  // Bouton Enregistrer
                  SizedBox(
                    width: double.infinity,
                    height: 55,

                    child: ElevatedButton.icon(
                      onPressed: enregistrerArticle,

                      icon: const Icon(Icons.save_outlined),

                      label: const Text(
                        'Enregistrer',
                        style: TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      style: ElevatedButton.styleFrom(
                        backgroundColor:
                            const Color(0xFF2563EB),

                        foregroundColor: Colors.white,

                        shape: RoundedRectangleBorder(
                          borderRadius:
                              BorderRadius.circular(15),
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 12),

                  // Bouton Annuler
                  SizedBox(
                    width: double.infinity,
                    height: 50,

                    child: OutlinedButton.icon(
                      onPressed: () {
                        Navigator.pop(context);
                      },

                      icon: const Icon(Icons.close),

                      label: const Text(
                        'Annuler',
                        style: TextStyle(
                          fontSize: 16,
                        ),
                      ),

                      style: OutlinedButton.styleFrom(
                        foregroundColor: Colors.red,

                        side: const BorderSide(
                          color: Colors.red,
                        ),

                        shape: RoundedRectangleBorder(
                          borderRadius:
                              BorderRadius.circular(15),
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 20),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}