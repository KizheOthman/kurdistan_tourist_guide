class Place {
  final int id;
  final String name;
  final String nameKurdish;
  final String category;
  final String description;
  final String location;
  final double latitude;
  final double longitude;
  final String imagePath;
  final double rating;
  final List<String> tags;

  const Place({
    required this.id,
    required this.name,
    required this.nameKurdish,
    required this.category,
    required this.description,
    required this.location,
    required this.latitude,
    required this.longitude,
    required this.imagePath,
    required this.rating,
    this.tags = const [],
  });
}