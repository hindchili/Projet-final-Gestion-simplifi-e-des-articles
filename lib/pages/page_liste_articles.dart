import 'package:flutter/material.dart';
import '../services/article_service.dart';
import 'page_details_article.dart';

class PageListeArticles extends StatefulWidget {
  const PageListeArticles({super.key});

  @override
  State<PageListeArticles> createState() => _PageListeArticlesState();
}

class _PageListeArticlesState extends State<PageListeArticles> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F6FA),
      appBar: AppBar(
        title: const Text('Liste des articles'),
        backgroundColor: const Color(0xFFF4F6FA),
      ),
      body: ListView.builder(
        itemCount: ArticleService.articles.length,
        itemBuilder: (context, index) {
          final article = ArticleService.articles[index];

          return Card(
            color: Colors.white,
            margin: const EdgeInsets.all(10),
            child: ListTile(onTap: () {
  Navigator.push(
    context,
    MaterialPageRoute(
      builder: (context) => PageDetailsArticle(
        article: article,
      ),
    ),
  );
},
              title: Text(
                article.nom,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                ),
              ),
              subtitle: Text(
                'Prix : ${article.prix} \$',
                style: const TextStyle(color: Colors.blue),
              ),
              trailing: const Icon(
                Icons.chevron_right,
                color: Colors.blue,
              ),
            ),
          );
        },
      ),
    );
  }
}