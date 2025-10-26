# One Cask - Collection App

A Flutter application for managing a collection of spirits, built with the BLoC pattern and offline-first architecture.

## Features

- ✅ **BLoC Pattern**: Clean separation of business logic and UI
- ✅ **Offline Support**: Data is cached locally and works without internet
- ✅ **Connectivity Detection**: Automatically detects online/offline status
- ✅ **Beautiful UI**: Dark theme with modern card-based design
- ✅ **Animations**: Smooth staggered animations for collection items
- ✅ **Pull to Refresh**: Refresh collection data with pull gesture
- ✅ **Null Safety**: Full null-safety support

## Project Structure

```
lib/
├── bloc/                    # BLoC pattern implementation
│   ├── collection_bloc.dart
│   ├── collection_event.dart
│   └── collection_state.dart
├── models/                  # Data models
│   └── collection_item.dart
├── pages/                   # Screen pages
│   └── collection_page.dart
├── repositories/            # Data layer
│   └── collection_repository.dart
├── widgets/                 # Reusable widgets
│   ├── collection_card.dart
│   └── bottom_navigation.dart
└── main.dart               # App entry point

assets/
├── data/                   # Mock JSON data
│   └── collection.json
└── images/                 # Image assets (add your images here)
```

## Dependencies

### flutter_bloc (^8.1.6)
- **Why**: Industry-standard state management solution
- **Purpose**: Separates business logic from UI, making code testable and maintainable
- **Usage**: Manages collection state, events, and UI updates

### connectivity_plus (^6.1.1)
- **Why**: Reliable connectivity detection across platforms
- **Purpose**: Detects internet connection status
- **Usage**: Determines when to fetch fresh data vs. use cached data

### shared_preferences (^2.3.3)
- **Why**: Simple key-value storage for Flutter
- **Purpose**: Stores collection data locally for offline access
- **Usage**: Caches collection items for offline viewing and filtering

### equatable (^2.0.5)
- **Why**: Simplifies value comparison in BLoC states
- **Purpose**: Enables efficient state comparison and rebuild optimization
- **Usage**: Used in models and states for proper equality checks

## Setup Instructions

1. **Install Dependencies**
   ```bash
   flutter pub get
   ```

2. **Add Images**
   - Place your bottle images in `assets/images/`
   - Update the `imagePath` in `assets/data/collection.json` to match your image names

3. **Run the App**
   ```bash
   flutter run
   ```

## How It Works

### Offline-First Architecture

1. **On App Launch**: 
   - Checks for cached data in local storage
   - If cached data exists, displays it immediately
   - If online, fetches fresh data in the background

2. **When Online**:
   - Data is fetched from mock JSON files
   - Automatically cached to local storage
   - UI updates with fresh data

3. **When Offline**:
   - Shows cached data from local storage
   - Displays an offline indicator
   - All filtering works on cached data

### BLoC Pattern

- **Events**: User actions (LoadCollection, RefreshCollection, FilterCollection)
- **States**: UI states (Loading, Loaded, Error)
- **Bloc**: Business logic that processes events and emits states

### Animations

- **Staggered Entry**: Cards animate in with a 100ms delay between each
- **Scale Animation**: Cards scale from 0.8 to 1.0
- **Fade Animation**: Cards fade in smoothly

## Customization

### Adding More Items

Edit `assets/data/collection.json`:

```json
{
  "id": "9",
  "name": "Your Item Name",
  "year": "1995",
  "number": "#9999",
  "series": "(1/100)",
  "imagePath": "assets/images/your_image.png"
}
```

### Changing Colors

Edit the color scheme in `lib/main.dart`:

```dart
Color(0xFF1A1F2E)  // Background
Color(0xFF2A2F3E)  // Card background
Color(0xFF00D4AA)  // Accent color
```

## Future Enhancements

- [ ] Details page for each collection item
- [ ] Search and filter functionality
- [ ] Scan QR code to add items
- [ ] Shop integration
- [ ] Settings page
- [ ] User authentication
- [ ] Cloud sync

## Notes

- Images are not included. You need to add your own bottle images to `assets/images/`
- The app uses mock JSON data instead of REST APIs as per requirements
- All data is stored locally for offline access
- Filtering works on offline data
