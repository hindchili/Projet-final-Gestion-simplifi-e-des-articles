import 'package:flutter/material.dart';
import '../models/article.dart';

class PageModifierArticle extends StatefulWidget {
  final Article article;

  const PageModifierArticle({
    super.key,
    required this.article,
  });

  @override
  State<PageModifierArticle> createState() =>
      _PageModifierArticleState();
}

class _PageModifierArticleState
    extends State<PageModifierArticle> {

  final formKey = GlobalKey<FormState>();

  late TextEditingController nomController;
  late TextEditingController prixController;
  late TextEditingController stockController;
  late TextEditingController descriptionController;

  late String categorie;

  final List<String> categories = [
    'Informatique',
    'Électronique',
    'Accessoires',
    'Téléphonie',
    'Gaming',
    'Autre',
  ];

  @override
  void initState() {
    super.initState();

    nomController = TextEditingController(
      text: widget.article.nom,
    );

    prixController = TextEditingController(
      text: widget.article.prix.toString(),
    );

    stockController = TextEditingController(
      text: widget.article.stock.toString(),
    );

    descriptionController = TextEditingController(
      text: widget.article.description,
    );

    categorie = widget.article.categorie;

    if (!categories.contains(categorie)) {
      categories.add(categorie);
    }
  }

  void enregistrer() {
    if (formKey.currentState!.validate()) {

      widget.article.nom = nomController.text.trim();

      widget.article.categorie = categorie;

      widget.article.prix = double.parse(
        prixController.text.trim().replaceAll(',', '.'),
      );

      widget.article.stock = int.parse(
        stockController.text.trim(),
      );

      widget.article.description =
          descriptionController.text.trim();

      Navigator.pop(context, true);
    }
  }

  @override
  void dispose() {
    nomController.dispose();
    prixController.dispose();
    stockController.dispose();
    descriptionController.dispose();
    super.dispose();
  }

  InputDecoration decoration(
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
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F6FA),

      appBar: AppBar(
        centerTitle: true,
        backgroundColor: const Color(0xFFF4F6FA),
        title: const Text('Modifier un article'),
      ),

      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(
            maxWidth: 650,
          ),

          child: SingleChildScrollView(
            padding: const EdgeInsets.all(20),

            child: Form(
              key: formKey,

              child: Column(
                children: [

                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(25),

                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [
                          Color(0xFF7C3AED),
                          Color(0xFF2563EB),
                        ],
                      ),

                      borderRadius:
                          BorderRadius.circular(20),
                    ),

                    child: const Column(
                      children: [

                        Icon(
                          Icons.edit_note,
                          color: Colors.white,
                          size: 60,
                        ),

                        Text(
                          'Modifier un article',
                          style: TextStyle(
                            fontSize: 23,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 30),

                  TextFormField(
                    controller: nomController,

                    decoration: decoration(
                      "Nom de l'article",
                      Icons.inventory,
                      Colors.blue,
                    ),

                    validator: (value) {
                      if (value == null ||
                          value.trim().isEmpty) {
                        return 'Nom obligatoire';
                      }
                      return null;
                    },
                  ),

                  const SizedBox(height: 20),

                  DropdownButtonFormField<String>(
                    initialValue: categorie,

                    decoration: decoration(
                      'Catégorie',
                      Icons.category,
                      Colors.purple,
                    ),

                    items: categories.map((element) {
                      return DropdownMenuItem<String>(
                        value: element,
                        child: Text(element),
                      );
                    }).toList(),

                    onChanged: (value) {
                      if (value != null) {
                        setState(() {
                          categorie = value;
                        });
                      }
                    },
                  ),

                  const SizedBox(height: 20),

                  TextFormField(
                    controller: prixController,

                    keyboardType:
                        const TextInputType.numberWithOptions(
                      decimal: true,
                    ),

                    decoration: decoration(
                      'Prix',
                      Icons.attach_money,
                      Colors.green,
                    ),

                    validator: (value) {
                      final prix = double.tryParse(
                        (value ?? '').trim().replaceAll(',', '.'),
                      );

                      if (prix == null ||
                          !prix.isFinite ||
                          prix < 0) {
                        return 'Prix invalide';
                      }

                      return null;
                    },
                  ),

                  const SizedBox(height: 20),

                  TextFormField(
                    controller: stockController,

                    keyboardType: TextInputType.number,

                    decoration: decoration(
                      'Quantité en stock',
                      Icons.warehouse,
                      Colors.orange,
                    ),

                    validator: (value) {
                      final stock = int.tryParse(
                        (value ?? '').trim(),
                      );

                      if (stock == null || stock < 0) {
                        return 'Stock invalide';
                      }

                      return null;
                    },
                  ),

                  const SizedBox(height: 20),

                  TextFormField(
                    controller: descriptionController,
                    maxLines: 4,

                    decoration: decoration(
                      'Description',
                      Icons.description,
                      Colors.pink,
                    ),
                  ),

                  const SizedBox(height: 30),

                  SizedBox(
                    width: double.infinity,
                    height: 55,

                    child: ElevatedButton.icon(
                      onPressed: enregistrer,

                      icon: const Icon(Icons.save),

                      label: const Text(
                        'Enregistrer les modifications',
                      ),

                      style: ElevatedButton.styleFrom(
                        backgroundColor:
                            const Color(0xFF2563EB),

                        foregroundColor: Colors.white,
                      ),
                    ),
                  ),

                  const SizedBox(height: 15),

                  SizedBox(
                    width: double.infinity,
                    height: 50,

                    child: OutlinedButton.icon(
                      onPressed: () {
                        Navigator.pop(context, false);
                      },

                      icon: const Icon(Icons.close),

                      label: const Text('Annuler'),

                      style: OutlinedButton.styleFrom(
                        foregroundColor: Colors.red,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}