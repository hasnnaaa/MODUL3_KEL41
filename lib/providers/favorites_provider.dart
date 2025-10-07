import 'package:flutter/material.dart';
import '../../screens/home.dart'; // Impor class Country

class FavoritesProvider with ChangeNotifier {
  final List<Country> _favorites = [];

  List<Country> get favorites => _favorites;

  bool isFavorite(Country country) {
    return _favorites.any((fav) => fav.name == country.name);
  }

  void toggleFavorite(Country country) {
    if (isFavorite(country)) {
      _favorites.removeWhere((fav) => fav.name == country.name);
    } else {
      _favorites.add(country);
    }
    // Beri tahu widget yang mendengarkan bahwa ada perubahan.
    notifyListeners();
  }
}