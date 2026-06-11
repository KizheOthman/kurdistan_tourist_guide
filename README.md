# 🏔️ Kurdistan Tourist Guide

A beautifully designed mobile app built with **Flutter** and **SQLite** that guides tourists through the breathtaking destinations of the Kurdistan Region of Iraq. Features an orange-themed UI, interactive maps, offline favorites storage, and real-time auto-refresh.




---

## ✨ Features

- 🗺️ **Interactive Map** — OpenStreetMap integration via `flutter_map` with tappable pins for all 12 destinations
- ❤️ **Favorites with Auto-Refresh** — Add/remove favorites using SQLite; the Favorites tab rebuilds instantly using `Provider`
- 🔍 **Search & Filter** — Search by name, location, or Kurdish name; filter by category (Nature, Historical, Cities)
- 📍 **Place Detail Screen** — Full description, Kurdish name, tags, rating, embedded mini-map, and a full-map button
- 🌟 **Featured Destinations** — Horizontal scroll of top-rated places on the home screen
- 🏷️ **Category Badges** — Color-coded tags for Nature 🌿, Historical 🏛️, and Cities 🏙️
- 📸 **Graceful Fallback** — If an image is missing, a beautiful orange gradient placeholder is shown automatically
- 💾 **Offline Storage** — Favorites are saved to a local SQLite database and persist across sessions
- 🎨 **Orange Theme** — Consistent warm orange color scheme throughout the entire app

---

## 🗂️ Project Structure

```
kurdistan_tourist_guide/
├── lib/
│   ├── main.dart                        # App entry point, Provider setup
│   ├── theme/
│   │   └── app_theme.dart               # Orange color palette & ThemeData
│   ├── models/
│   │   └── place.dart                   # Place data model
│   ├── data/
│   │   └── places_data.dart             # All 12 destination definitions
│   ├── database/
│   │   └── database_helper.dart         # SQLite CRUD for favorites
│   ├── providers/
│   │   └── favorites_provider.dart      # ChangeNotifier for auto-refresh
│   ├── widgets/
│   │   ├── place_card.dart              # Reusable place grid card
│   │   └── featured_card.dart           # Horizontal featured card
│   └── screens/
│       ├── home_screen.dart             # Home tab + bottom navigation
│       ├── all_places_screen.dart       # Browse & filter all places
│       ├── place_detail_screen.dart     # Full place info + mini-map
│       ├── favorites_screen.dart        # Saved favorites grid
│       └── map_screen.dart              # Full interactive map
├── assets/
│   └── images/                          # 📸 Place photos go here
├── android/
│   └── app/src/main/AndroidManifest.xml # Internet permission required
└── pubspec.yaml
```

---

## 🛠️ Tech Stack

| Technology | Purpose |
|------------|---------|
| **Flutter 3.x** | Cross-platform UI framework |
| **Dart 3.x** | Programming language |
| **sqflite** `^2.3.3` | Local SQLite database for favorites |
| **path** `^1.9.0` | Database file path resolution |
| **flutter_map** `^7.0.2` | OpenStreetMap tile rendering |
| **latlong2** `^0.9.1` | Geographic coordinate handling |
| **provider** `^6.1.2` | State management & auto-refresh |

---

## 🚀 Getting Started

### Prerequisites

- Flutter SDK `>=3.0.0`
- Dart SDK `>=3.0.0`
- Android Studio / VS Code with Flutter extension
- An Android or iOS device / emulator

### Installation

1. **Clone the repository**
   ```bash
   git clone https://github.com/KizheOthman/kurdistan_tourist_guide.git
   cd kurdistan-tourist-guide
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Add internet permission** (Android)

   Open `android/app/src/main/AndroidManifest.xml` and add before `<application`:
   ```xml
   <uses-permission android:name="android.permission.INTERNET" />
   ```

4. **Add your photos** *(optional — app works without them)*

   Place images in `assets/images/` with these exact filenames:

   | Filename | Destination |
   |----------|------------|
   | `erbil_citadel.jpg` | Erbil Citadel |
   | `gali_ali_beg.jpg` | Gali Ali Beg Canyon |
   | `dukan_lake.jpg` | Dukan Lake |
   | `lalish.jpg` | Lalish Temple |
   | `bekhal.jpg` | Bekhal Waterfall |
   | `amadiya.jpg` | Amadiya |
   | `hamilton_road.jpg` | Hamilton Road |
   | `shanidar_cave.jpg` | Shanidar Cave |
   | `akre.jpg` | Akre Old Town |
   | `halabja.jpg` | Halabja Memorial |
   | `sulaymaniyah_bazaar.jpg` | Sulaymaniyah Bazaar |
   | `hawraman.jpg` | Hawraman Valley |

   > 💡 Free photos available at [Unsplash](https://unsplash.com) or [Wikimedia Commons](https://commons.wikimedia.org). Missing images display an orange gradient placeholder — nothing will crash.

5. **Run the app**
   ```bash
   flutter run
   ```

---

## 🗺️ Destinations Included

| # | Place | Category | Location | Rating |
|---|-------|----------|----------|--------|
| 1 | Erbil Citadel | Historical | Erbil | ⭐ 4.8 |
| 2 | Gali Ali Beg Canyon | Nature | Rawanduz | ⭐ 4.9 |
| 3 | Dukan Lake | Nature | Sulaymaniyah | ⭐ 4.7 |
| 4 | Lalish Temple | Historical | Shekhan, Duhok | ⭐ 4.6 |
| 5 | Bekhal Waterfall | Nature | Rawanduz | ⭐ 4.8 |
| 6 | Amadiya | Cities | Duhok | ⭐ 4.7 |
| 7 | Hamilton Road | Nature | Rawanduz | ⭐ 4.8 |
| 8 | Shanidar Cave | Historical | Bradost, Erbil | ⭐ 4.5 |
| 9 | Akre Old Town | Cities | Duhok | ⭐ 4.6 |
| 10 | Halabja Memorial | Historical | Sulaymaniyah | ⭐ 4.5 |
| 11 | Sulaymaniyah Bazaar | Cities | Sulaymaniyah | ⭐ 4.4 |
| 12 | Hawraman Valley | Nature | Sulaymaniyah | ⭐ 4.9 |

---

## 🔄 How Auto-Refresh Works

```
User taps ❤️ on any card or detail screen
          ↓
FavoritesProvider.toggleFavorite()
  → Writes to SQLite database
  → Updates in-memory Set<int>
  → Calls notifyListeners()
          ↓
Consumer<FavoritesProvider> in FavoritesScreen
  → Rebuilds widget tree instantly ✅
```

The `IndexedStack` in `HomeScreen` keeps all four tabs alive in memory simultaneously. This means the Favorites tab is always listening and updates the moment a favorite is toggled anywhere in the app — no navigation or manual refresh needed.

---

## 🎨 Color Palette

| Name | Hex | Usage |
|------|-----|-------|
| Primary Orange | `#E65100` | AppBar, buttons, icons, accents |
| Light Orange | `#FF9800` | Map markers, secondary elements |
| Accent Orange | `#FFB74D` | Tag chips, highlights |
| Background Cream | `#FFF8F0` | Scaffold background |
| Text Dark | `#212121` | Headings, place names |
| Text Grey | `#757575` | Subtitles, descriptions |

---

## ➕ Adding More Places

Open `lib/data/places_data.dart` and add a new `Place` object to the `allPlaces` list:

```dart
Place(
  id: 13,                                    // unique integer
  name: 'Your Place Name',
  nameKurdish: 'ناوی کوردی',
  category: 'Nature',                        // Nature | Historical | Cities
  description: 'A detailed description...',
  location: 'City, Governorate',
  latitude: 36.1234,
  longitude: 44.5678,
  imagePath: 'assets/images/your_place.jpg', // add photo to assets/images/
  rating: 4.5,
  tags: ['Tag1', 'Tag2'],
),
```

Then add your image to `assets/images/` and run `flutter pub get`.

---

## 🔮 Possible Future Enhancements

- [ ] Multi-language support (Kurdish Sorani, Arabic, English)
- [ ] User reviews and ratings
- [ ] GPS navigation to destinations
- [ ] Offline map caching
- [ ] Weather widget per location
- [ ] Photo gallery per destination
- [ ] Travel itinerary planner
- [ ] Dark mode


---

## 🙏 Acknowledgements

- Map data © [OpenStreetMap](https://www.openstreetmap.org/) contributors
- Map rendering by [flutter_map](https://pub.dev/packages/flutter_map)
- Icons by [Material Design](https://material.io/icons/)
- Built with ❤️ for the beautiful Kurdistan Region

---

*Kurdistan — where every mountain tells a story.* 🏔️
