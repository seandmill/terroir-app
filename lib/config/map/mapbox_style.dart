import 'package:flutter/material.dart';
import '../themes/app_colors.dart';

/// Mapbox style configuration for the Terroir app
class MapboxStyle {
  /// The base style URL for our wine region map
  static const String lightStyle = 'mapbox://styles/mapbox/light-v11';
  static const String darkStyle = 'mapbox://styles/mapbox/dark-v11';
  
  /// Custom style parameters to be applied to the map
  static Map<String, String> get customization => {
    'saturation': '-20',  // Slightly desaturated for an elegant look
    'hue': '10',         // Warm tint to match our wine theme
  };
  
  /// Wine region specific colors for map features
  static Map<String, String> get colors => {
    'water': '#E8E1D9',           // Aged paper color for water
    'landuse': '#F8F7F4',         // Off-white for land
    'natural': '#4A6741',         // Vineyard green for natural areas
    'road': '#A67B5B',           // Cork brown for roads
    'building': '#6A1B1B',       // Deep burgundy for buildings
    'text': '#1D1D1D',           // Dark text
    'label': '#6C6C6C',          // Medium text for labels
  };
  
  /// Custom layer styling for wine regions
  static Map<String, dynamic> get layers => {
    'vineyard-boundaries': {
      'type': 'line',
      'paint': {
        'line-color': AppColors.burgundyRed.value.toRadixString(16),
        'line-width': 2,
        'line-opacity': 0.8,
      },
    },
    'vineyard-fills': {
      'type': 'fill',
      'paint': {
        'fill-color': AppColors.burgundyRed.value.toRadixString(16),
        'fill-opacity': 0.1,
      },
    },
    'terrain-elevation': {
      'type': 'fill',
      'paint': {
        'fill-color': AppColors.vineyardGreen.value.toRadixString(16),
        'fill-opacity': 0.2,
      },
    },
  };
  
  /// Helper method to get the appropriate style URL based on theme mode
  static String getStyleUrl(ThemeMode themeMode) {
    switch (themeMode) {
      case ThemeMode.dark:
        return darkStyle;
      case ThemeMode.light:
      case ThemeMode.system:
      default:
        return lightStyle;
    }
  }
} 