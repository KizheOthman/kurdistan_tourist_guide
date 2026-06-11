import 'package:flutter/foundation.dart';
import '../database/database_helper.dart';

class FavoritesProvider extends ChangeNotifier {
  final Set<int> _favoriteIds = {};

  Set<int> get favoriteIds => Set.unmodifiable(_favoriteIds);

  Future<void> loadFavorites() async {
    final ids = await DatabaseHelper.instance.getFavoriteIds();
    _favoriteIds
      ..clear()
      ..addAll(ids);
    notifyListeners();
  }

  bool isFavorite(int placeId) => _favoriteIds.contains(placeId);

  Future<void> toggleFavorite(int placeId) async {
    if (_favoriteIds.contains(placeId)) {
      await DatabaseHelper.instance.removeFavorite(placeId);
      _favoriteIds.remove(placeId);
    } else {
      await DatabaseHelper.instance.addFavorite(placeId);
      _favoriteIds.add(placeId);
    }
    notifyListeners(); // ← This auto-refreshes FavoritesScreen instantly
  }
}