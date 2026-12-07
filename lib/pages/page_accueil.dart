import 'package:flutter/material.dart';
import 'page_liste_articles.dart';
class PageAccueil extends StatelessWidget {
  const PageAccueil({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F6FA),
      appBar: AppBar(
        backgroundColor: const Color(0xFFF4F6FA),
        leading: const Icon(Icons.menu, color: Colors.blue),
        title: const Text(
          'Gestion des articles',
          style: TextStyle(fontSize: 18),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 30),
            const Text(
              'Bienvenue dans\nGestion des articles',
              style: TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 20),
            const Text(
              'Gérez facilement vos produits et votre stock.',
              style: TextStyle(color: Colors.grey),
            ),
            const SizedBox(height: 30),
            Card(
              color: Colors.white,
              child: ListTile(
                leading: const Icon(Icons.list, color: Colors.blue),
                title: const Text(
                  'Voir les articles',
                  style: TextStyle(color: Colors.blue),
                ),
                onTap: () {  Navigator.push(
    context,
    MaterialPageRoute(
      builder: (context) => const PageListeArticles(),
    ),
  );},
              ),
            ),
            const SizedBox(height: 15),
            Card(
              color: const Color(0xFFEAF3FF),
              child: ListTile(
                leading: const Icon(Icons.search, color: Colors.blue),
                title: const Text(
                  'Rechercher un article',
                  style: TextStyle(color: Colors.blue),
                ),
                onTap: () {},
              ),
            ),
          ],
        ),
      ),
    );
  }
}