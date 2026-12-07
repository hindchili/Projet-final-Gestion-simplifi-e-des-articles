import '../models/article.dart';

class ArticleService {
  static List<Article> articles = [
    Article(
      nom: 'Ordinateur portable',
      categorie: 'Informatique',
      prix: 800.0,
      stock: 5,
      description: 'Ordinateur portable performant pour les études.',
    ),
    Article(
      nom: 'Téléphone',
      categorie: 'Électronique',
      prix: 300.0,
      stock: 10,
      description: 'Téléphone intelligent.',
    ),
    Article(
      nom: 'Écouteurs',
      categorie: 'Accessoires',
      prix: 160.0,
      stock: 15,
      description: 'Écouteurs sans fil.',
    ),
  ];
}