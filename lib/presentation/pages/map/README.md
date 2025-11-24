# Map View Implementation

## Design Pattern
The map view implementation follows the **Composite Pattern** and **Observer Pattern** to create a sophisticated and interactive map experience for exploring Burgundy's vineyards.

## Architecture Overview

### Components
1. **MapPage**: The main container component that orchestrates the map view experience
2. **MapboxStyle**: Configuration class for custom map styling
3. **FrostedGlassContainer**: Reusable component for premium UI elements
4. **VineyardMarker**: Custom markers for vineyard locations
5. **VineyardInfoPanel**: Interactive panel showing vineyard details

### State Management
- Uses Flutter's built-in `StatefulWidget` with `SingleTickerProviderStateMixin` for animations
- Maintains state for:
  - Selected vineyard
  - Map controller
  - Loading state
  - Error handling
  - Layer visibility

## Design Implementation

### Visual Design
Following the Terroir app's design philosophy:

1. **Sophistication & Exclusivity**
   - Custom Mapbox style with wine-inspired colors
   - Frosted glass effect for UI elements
   - Premium typography using Playfair Display and Montserrat

2. **Immersive Storytelling**
   - Interactive vineyard markers with classification-based styling
   - Detailed information panels with rich typography
   - Smooth transitions and animations

3. **Sensory Experience**
   - Custom color palette reflecting wine regions
   - Subtle elevation shading for terrain
   - Visual hierarchy emphasizing vineyard classifications

### UI Components

#### Map Styling
- Base style: Light/Dark theme with custom wine-inspired colors
- Custom layers for:
  - Vineyard boundaries
  - Classification-based fills
  - Terrain elevation
  - Roads and buildings

#### Markers
- Classification-based styling (Grand Cru, Premier Cru, Village, Regional)
- Frosted glass labels
- Interactive selection
- Smooth animations

#### Information Panel
- Frosted glass effect
- Rich typography hierarchy
- Elegant transitions
- Quick access to vineyard details

### Interaction Design

#### Gestures
- Tap to select vineyard
- Pan and zoom with bounds constraints
- Double-tap to zoom
- Tap away to dismiss info panel

#### Animations
- Smooth marker transitions (400ms, easeOutCubic)
- Elegant info panel reveal
- Subtle hover effects
- Loading indicators

## Usage

### Basic Implementation
```dart
FlutterMap(
  options: MapOptions(
    center: region.center,
    zoom: region.defaultZoom,
    bounds: region.bounds,
  ),
  children: [
    TileLayer(
      urlTemplate: 'https://api.mapbox.com/...',
      additionalOptions: {
        'accessToken': MAPBOX_TOKEN,
        ...MapboxStyle.customization,
      },
    ),
    // Additional layers
  ],
)
```

### Custom Styling
```dart
// In MapboxStyle class
static Map<String, String> get customization => {
  'saturation': '-20',  // Elegant desaturation
  'hue': '10',         // Warm wine tint
};
```

## Performance Considerations

1. **Map Optimization**
   - Bounded zoom levels
   - Limited marker clustering
   - Efficient polygon rendering

2. **UI Performance**
   - Cached frosted glass effects
   - Optimized animations
   - Lazy loading of vineyard details

3. **Memory Management**
   - Proper disposal of controllers
   - Efficient state management
   - Image caching for markers

## Accessibility

- High contrast markers
- Sufficient touch targets (44×44 points)
- Screen reader support
- Keyboard navigation
- Color blind friendly classification indicators

## Future Improvements

1. **Enhanced Interactivity**
   - 3D terrain visualization
   - AR vineyard viewing
   - Custom map controls

2. **Performance Optimization**
   - Advanced marker clustering
   - Vector tile support
   - Offline map caching

3. **Additional Features**
   - Weather overlay
   - Historical vineyard data
   - Soil composition visualization

## Dependencies

- flutter_map: ^5.0.0
- latlong2: ^0.9.0
- google_fonts: ^6.1.0
- flutter_dotenv: ^5.1.0 