import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../data/places_data.dart';
import '../providers/favorites_provider.dart';
import '../theme/app_theme.dart';
import '../widgets/place_card.dart';
import 'place_detail_screen.dart';

class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Favorites'),
        backgroundColor: AppTheme.primaryOrange,
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      // Consumer rebuilds automatically when toggleFavorite() is called anywhere
      body: Consumer<FavoritesProvider>(
        builder: (context, favorites, _) {
          final favoritePlaces =
              allPlaces.where((p) => favorites.isFavorite(p.id)).toList();

          if (favoritePlaces.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.favorite_outline, size: 90, color: Colors.grey.withOpacity(0.4)),
                  const SizedBox(height: 16),
                  const Text(
                    'No favorites yet',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.grey),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Tap ❤️ on any place to save it here',
                    style: TextStyle(color: Colors.grey, fontSize: 14),
                  ),
                  const SizedBox(height: 24),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                    decoration: BoxDecoration(
                      color: AppTheme.primaryOrange.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: const Text(
                      '🏔️ Start exploring Kurdistan!',
                      style: TextStyle(color: AppTheme.primaryOrange, fontWeight: FontWeight.w500),
                    ),
                  ),
                ],
              ),
            );
          }

          return Column(
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 4),
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    '${favoritePlaces.length} saved place${favoritePlaces.length != 1 ? 's' : ''}',
                    style: const TextStyle(color: AppTheme.textGrey, fontSize: 13),
                  ),
                ),
              ),
              Expanded(
                child: GridView.builder(
                  padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    childAspectRatio: 0.75,
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 12,
                  ),
                  itemCount: favoritePlaces.length,
                  itemBuilder: (_, i) {
                    final place = favoritePlaces[i];
                    return PlaceCard(
                      place: place,
                      onTap: () => Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => PlaceDetailScreen(place: place)),
                      ),
                    );
                  },
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}