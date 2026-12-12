import 'package:flutter/material.dart';

class ArticleStyle {

  // Couleurs des catégories
  static Color couleurCategorie(String categorie) {
    switch (categorie) {
      case 'Informatique':
        return const Color(0xFF7C3AED);

      case 'Téléphonie':
        return const Color(0xFFDB2777);

      case 'Accessoires':
        return const Color(0xFFF97316);

      case 'Électronique':
        return const Color(0xFF0891B2);

      case 'Gaming':
        return const Color(0xFF2563EB);

      default:
        return Colors.blueGrey;
    }
  }

  // Icônes des catégories
  static IconData iconeCategorie(String categorie) {
    switch (categorie) {
      case 'Informatique':
        return Icons.laptop_mac;

      case 'Téléphonie':
        return Icons.smartphone;

      case 'Accessoires':
        return Icons.headphones;

      case 'Électronique':
        return Icons.devices;

      case 'Gaming':
        return Icons.sports_esports;

      default:
        return Icons.inventory_2;
    }
  }

  // Couleur selon la quantité disponible
  static Color couleurStock(int stock) {
    if (stock == 0) {
      return const Color(0xFFDC2626);
    } else if (stock <= 5) {
      return const Color(0xFFB45309);
    } else {
      return const Color(0xFF15803D);
    }
  }

  // Message selon le stock
  static String statutStock(int stock) {
    if (stock == 0) {
      return 'Rupture de stock';
    } else if (stock <= 5) {
      return 'Stock faible';
    } else {
      return 'Disponible';
    }
  }
}