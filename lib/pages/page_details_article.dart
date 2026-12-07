import 'package:flutter/material.dart';
import '../models/article.dart';

class PageDetailsArticle extends StatelessWidget {
  final Article article;

  const PageDetailsArticle({
    super.key,
    required this.article,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F6FA),
      appBar: AppBar(
        title: const Text("Détail de l'article"),
        backgroundColor: const Color(0xFFF4F6FA),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: ListView(
          children: [
            Container(
              height: 180,
              color: const Color(0xFFEAF3FF),
              child: const Icon(
                Icons.inventory_2_outlined,
                size: 70,
                color: Colors.blue,
              ),
            ),
            const SizedBox(height: 20),
            Text(
              article.nom,
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 10),
            Text(
              '${article.prix} \$',
              style: const TextStyle(
                fontSize: 22,
                color: Colors.blue,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 20),
            Text('Catégorie : ${article.categorie}'),
            const SizedBox(height: 10),
            Text('Stock : ${article.stock}'),
            const SizedBox(height: 20),
            const Text(
              'Description',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 18,
              ),
            ),
            const SizedBox(height: 10),
            Text(article.description),
            const SizedBox(height: 30),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF2563EB),
                foregroundColor: Colors.white,
              ),
              onPressed: () {},
              child: const Text('Modifier'),
            ),
            const SizedBox(height: 10),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFFFFE0E0),
                foregroundColor: Colors.red,
              ),
              onPressed: () {},
              child: const Text('Supprimer'),
            ),
          ],
        ),
      ),
    );
  }
}