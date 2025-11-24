import 'package:latlong2/latlong.dart';
import 'package:flutter_map/flutter_map.dart';

/// Model class for wine regions with their geographic boundaries
class WineRegion {
  final String name;
  final String description;
  final LatLng center;
  final double defaultZoom;
  final LatLng northEast;
  final LatLng southWest;
  final bool isAvailable;

  const WineRegion({
    required this.name,
    required this.description,
    required this.center,
    required this.defaultZoom,
    required this.northEast,
    required this.southWest,
    this.isAvailable = false,
  });

  /// Get the bounds for this region
  LatLngBounds get bounds => LatLngBounds(southWest, northEast);

  /// List of predefined wine regions
  static const List<WineRegion> regions = [
    WineRegion(
      name: 'Burgundy',
      description: 'The Burgundy wine region is known for its Pinot Noir and Chardonnay wines.',
      center: LatLng(47.0520, 4.8352), // Beaune
      defaultZoom: 10.0,
      northEast: LatLng(47.8, 5.2),
      southWest: LatLng(46.2, 4.2),
      isAvailable: true,
    ),
    WineRegion(
      name: 'Bordeaux',
      description: 'The Bordeaux wine region is famous for its red blends.',
      center: LatLng(44.8378, -0.5792), // Bordeaux city
      defaultZoom: 9.0,
      northEast: LatLng(45.5, 0.3),
      southWest: LatLng(44.1, -1.2),
    ),
    WineRegion(
      name: 'Champagne',
      description: 'The Champagne region is the home of the world-famous sparkling wine.',
      center: LatLng(49.2577, 4.0352), // Reims
      defaultZoom: 9.0,
      northEast: LatLng(49.7, 4.5),
      southWest: LatLng(48.3, 3.3),
    ),
  ];

  /// Get a region by name
  static WineRegion getByName(String name) {
    return regions.firstWhere(
      (region) => region.name == name,
      orElse: () => regions.first,
    );
  }

  /// Get all available regions
  static List<WineRegion> getAvailableRegions() {
    return regions.where((region) => region.isAvailable).toList();
  }

  /// Get all region names
  static List<String> getAllRegionNames() {
    return regions.map((region) => region.name).toList();
  }
} 