import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart' as geo;
import '../data/places_data.dart';
import '../models/place.dart';
import '../theme/app_theme.dart';
import 'place_detail_screen.dart';

class MapScreen extends StatefulWidget {
  final Place? focusedPlace;

  const MapScreen({super.key, this.focusedPlace});

  @override
  State<MapScreen> createState() => _MapScreenState();
}

class _MapScreenState extends State<MapScreen> {
  late final MapController _mapController;
  Place? _selectedPlace;

  // Kurdistan center coordinates
  static const _kurdistanCenter = geo.LatLng(36.5, 44.2);

  @override
  void initState() {
    super.initState();
    _mapController = MapController();
    _selectedPlace = widget.focusedPlace;
  }

  void _onMarkerTap(Place place) {
    setState(() => _selectedPlace = place);
    _mapController.move(geo.LatLng(place.latitude, place.longitude), 12);
  }

  @override
  Widget build(BuildContext context) {
    final initialCenter = widget.focusedPlace != null
        ? geo.LatLng(widget.focusedPlace!.latitude, widget.focusedPlace!.longitude)
        : _kurdistanCenter;
    final initialZoom = widget.focusedPlace != null ? 12.0 : 7.5;

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.focusedPlace?.name ?? 'Kurdistan Map'),
        backgroundColor: AppTheme.primaryOrange,
        foregroundColor: Colors.white,
        elevation: 0,
        actions: [
          if (_selectedPlace != null)
            IconButton(
              icon: const Icon(Icons.close),
              onPressed: () => setState(() => _selectedPlace = null),
            ),
        ],
      ),
      body: Stack(
        children: [
          // ── Map ──
          FlutterMap(
            mapController: _mapController,
            options: MapOptions(
              initialCenter: initialCenter,
              initialZoom: initialZoom,
              onTap: (_, __) => setState(() => _selectedPlace = null),
            ),
            children: [
              TileLayer(
                urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                userAgentPackageName: 'com.example.kurdistan_tourist_guide',
              ),
              MarkerLayer(
                markers: allPlaces.map((place) {
                  final isSelected = _selectedPlace?.id == place.id;
                  return Marker(
                    point: geo.LatLng(place.latitude, place.longitude),
                    width: isSelected ? 54 : 40,
                    height: isSelected ? 54 : 40,
                    child: GestureDetector(
                      onTap: () => _onMarkerTap(place),
                      child: Icon(
                        Icons.location_pin,
                        color: isSelected ? AppTheme.primaryOrange : AppTheme.lightOrange,
                        size: isSelected ? 54 : 40,
                      ),
                    ),
                  );
                }).toList(),
              ),
            ],
          ),

          // ── Info card when a pin is selected ──
          if (_selectedPlace != null)
            Positioned(
              bottom: 24,
              left: 16,
              right: 16,
              child: GestureDetector(
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => PlaceDetailScreen(place: _selectedPlace!),
                  ),
                ),
                child: Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(18),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.18),
                        blurRadius: 14,
                        offset: const Offset(0, 6),
                      ),
                    ],
                  ),
                  child: Row(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(12),
                        child: SizedBox(
                          width: 72,
                          height: 72,
                          child: Image.asset(
                            _selectedPlace!.imagePath,
                            fit: BoxFit.cover,
                            errorBuilder: (_, __, ___) => Container(
                              color: AppTheme.primaryOrange.withOpacity(0.15),
                              child: const Icon(Icons.terrain, color: AppTheme.primaryOrange, size: 32),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              _selectedPlace!.name,
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                                color: AppTheme.textDark,
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              _selectedPlace!.nameKurdish,
                              style: const TextStyle(color: AppTheme.primaryOrange, fontSize: 12),
                            ),
                            const SizedBox(height: 4),
                            Row(
                              children: [
                                const Icon(Icons.location_on, size: 12, color: AppTheme.textGrey),
                                const SizedBox(width: 2),
                                Expanded(
                                  child: Text(
                                    _selectedPlace!.location,
                                    style: const TextStyle(color: AppTheme.textGrey, fontSize: 12),
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                                const SizedBox(width: 8),
                                const Icon(Icons.star, size: 13, color: Colors.amber),
                                const SizedBox(width: 2),
                                Text(
                                  _selectedPlace!.rating.toStringAsFixed(1),
                                  style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 6),
                      const Icon(Icons.chevron_right, color: AppTheme.primaryOrange, size: 28),
                    ],
                  ),
                ),
              ),
            ),

          // ── Hint badge when no pin selected ──
          if (_selectedPlace == null)
            Positioned(
              bottom: 24,
              right: 16,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(14),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.12),
                      blurRadius: 8,
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Text('🗺️ Tap a pin', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12)),
                    const SizedBox(height: 2),
                    Text('${allPlaces.length} destinations', style: const TextStyle(color: AppTheme.textGrey, fontSize: 11)),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }
}