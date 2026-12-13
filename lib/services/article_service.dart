import '../models/article.dart';

class ArticleService {


  static final List<String> categories = [
    'Informatique',
    'Électronique',
    'Accessoires',
    'Téléphonie',
    'Gaming',
    'Autre',
  ];



  static List<Article> articles = [

    // Article 1
    Article(
      nom: 'MacBook Air',
      categorie: 'Informatique',
      prix: 1299.99,
      stock: 8,
      description:
          'Ordinateur portable Apple léger et performant.',
    ),

    // Article 2
    Article(
      nom: 'iPhone 16 Pro',
      categorie: 'Téléphonie',
      prix: 1449.99,
      stock: 12,
      description:
          'Téléphone Apple avec caméra haute résolution.',
    ),

    // Article 3
    Article(
      nom: 'Samsung Galaxy S25',
      categorie: 'Téléphonie',
      prix: 1199.99,
      stock: 6,
      description:
          'Téléphone intelligent Samsung.',
    ),

    // Article 4
    Article(
      nom: 'AirPods Pro',
      categorie: 'Accessoires',
      prix: 329.99,
      stock: 15,
      description:
          'Écouteurs sans fil avec réduction de bruit.',
    ),

    // Article 5
    Article(
      nom: 'iPad Air',
      categorie: 'Électronique',
      prix: 799.99,
      stock: 4,
      description:
          'Tablette Apple pour les études et le travail.',
    ),

    // Article 6
    Article(
      nom: 'Apple Watch',
      categorie: 'Électronique',
      prix: 549.99,
      stock: 3,
      description:
          'Montre intelligente connectée.',
    ),

    // Article 7
    Article(
      nom: 'Clavier Logitech',
      categorie: 'Accessoires',
      prix: 89.99,
      stock: 25,
      description:
          'Clavier sans fil ergonomique.',
    ),

    // Article 8
    Article(
      nom: 'Souris Logitech',
      categorie: 'Accessoires',
      prix: 49.99,
      stock: 30,
      description:
          'Souris sans fil confortable.',
    ),

    // Article 9
    Article(
      nom: 'Écran Samsung 27 pouces',
      categorie: 'Informatique',
      prix: 349.99,
      stock: 7,
      description:
          'Écran haute définition de 27 pouces.',
    ),

    // Article 10
    Article(
      nom: 'Imprimante HP',
      categorie: 'Informatique',
      prix: 199.99,
      stock: 0,
      description:
          'Imprimante multifonction sans fil.',
    ),

    // Article 11
    Article(
      nom: 'Casque Sony',
      categorie: 'Accessoires',
      prix: 399.99,
      stock: 10,
      description:
          'Casque audio Bluetooth.',
    ),

    // Article 12
    Article(
      nom: 'Disque dur SSD 1 To',
      categorie: 'Informatique',
      prix: 129.99,
      stock: 18,
      description:
          'Disque de stockage rapide.',
    ),

    // Article 13
    Article(
      nom: 'Chargeur USB-C',
      categorie: 'Accessoires',
      prix: 29.99,
      stock: 40,
      description:
          'Chargeur rapide USB-C.',
    ),

    // Article 14
    Article(
      nom: 'PlayStation 5',
      categorie: 'Gaming',
      prix: 649.99,
      stock: 5,
      description:
          'Console de jeux vidéo Sony.',
    ),

    // Article 15
    Article(
      nom: 'Nintendo Switch',
      categorie: 'Gaming',
      prix: 399.99,
      stock: 2,
      description:
          'Console de jeux portable.',
    ),

    // Article 16
    Article(
      nom: 'Manette Xbox',
      categorie: 'Gaming',
      prix: 79.99,
      stock: 14,
      description:
          'Manette de jeu sans fil.',
    ),

    // Article 17
    Article(
      nom: 'Caméra Canon',
      categorie: 'Électronique',
      prix: 899.99,
      stock: 0,
      description:
          'Appareil photo numérique.',
    ),

    // Article 18
    Article(
      nom: 'Enceinte JBL',
      categorie: 'Électronique',
      prix: 149.99,
      stock: 11,
      description:
          'Enceinte Bluetooth portable.',
    ),

    // Article 19
    Article(
      nom: 'Batterie externe',
      categorie: 'Accessoires',
      prix: 59.99,
      stock: 22,
      description:
          'Batterie externe rechargeable.',
    ),

    // Article 20
    Article(
      nom: 'Ordinateur Dell',
      categorie: 'Informatique',
      prix: 999.99,
      stock: 9,
      description:
          'Ordinateur portable pour le travail.',
    ),
  ];

  
  static void ajouterArticle(Article article) {
    articles.insert(0, article);
  }

  
  static void modifierArticle(
    int index,
    Article article,
  ) {
    if (index >= 0 && index < articles.length) {
      articles[index] = article;
    }
  }

  // Supprimer un article
  static bool supprimerArticle(Article article) {
    return articles.remove(article);
  }

  // Rechercher un article par nom ou catégorie
  static List<Article> rechercherArticles(String texte) {

    final recherche = texte.trim().toLowerCase();

    return articles.where((article) {

      return article.nom.toLowerCase().contains(recherche) ||
          article.categorie.toLowerCase().contains(recherche);

    }).toList();
  }

  
  static int nombreArticles(String categorie) {

    return articles.where(
      (article) => article.categorie == categorie,
    ).length;
  }

  
  static bool categorieExiste(String nom) {

    return categories.any(
      (categorie) =>
          categorie.toLowerCase() ==
          nom.trim().toLowerCase(),
    );
  }

  
  static void ajouterCategorie(String nom) {

    final nouveauNom = nom.trim();

    if (nouveauNom.isNotEmpty &&
        !categorieExiste(nouveauNom) &&
        nouveauNom.toLowerCase() != 'toutes') {

      categories.add(nouveauNom);
    }
  }

  
  static void modifierCategorie(
    String ancienNom,
    String nouveauNom,
  ) {

    final index = categories.indexOf(ancienNom);

    final nom = nouveauNom.trim();

    if (index == -1 ||
        nom.isEmpty ||
        nom.toLowerCase() == 'toutes') {
      return;
    }

    
    final existe = categories.any(
      (categorie) =>
          categorie.toLowerCase() == nom.toLowerCase() &&
          categorie != ancienNom,
    );

    if (existe) {
      return;
    }

    
    categories[index] = nom;

  
    for (final article in articles) {

      if (article.categorie == ancienNom) {
        article.categorie = nom;
      }
    }
  }

  
  static bool supprimerCategorie(String nom) {

    
    if (nombreArticles(nom) > 0) {
      return false;
    }

    return categories.remove(nom);
  }

  


  static int get totalArticles {
    return articles.length;
  }

  
  static int get totalCategories {
    return categories.length;
  }

  
  static int get totalStock {

    return articles.fold<int>(
      0,
      (total, article) => total + article.stock,
    );
  }

  static double get valeurTotale {

    return articles.fold<double>(
      0,
      (total, article) =>
          total + (article.prix * article.stock),
    );
  }


  static int get ruptureStock {

    return articles.where(
      (article) => article.stock == 0,
    ).length;
  }

  static int get stockFaible {

    return articles.where(
      (article) =>
          article.stock > 0 && article.stock <= 5,
    ).length;
  }


  static int get articlesDisponibles {

    return articles.where(
      (article) => article.stock > 5,
    ).length;
  }



  static List<Article> get alertesStock {

    final alertes = articles.where(
      (article) => article.stock <= 5,
    ).toList();

    alertes.sort(
      (a, b) => a.stock.compareTo(b.stock),
    );

    return alertes;
  }


  static Map<String, int> get repartitionCategories {

    final Map<String, int> resultat = {};

    for (final categorie in categories) {

      resultat[categorie] = nombreArticles(categorie);
    }

    return resultat;
  }
}