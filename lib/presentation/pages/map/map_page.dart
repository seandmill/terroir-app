import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../config/themes/app_colors.dart';
import '../../../config/themes/app_theme.dart';
import '../../../config/themes/app_typography.dart';
import '../../../config/map/mapbox_style.dart';
import '../../../data/models/wine_region.dart';
import '../../../domain/entities/vineyard_model.dart';
import '../../widgets/common/frosted_glass_container.dart';
import '../../widgets/common/app_header.dart';

class MapPage extends StatefulWidget {
  const MapPage({super.key});

  @override
  State<MapPage> createState() => _MapPageState();
}

class _MapPageState extends State<MapPage> with SingleTickerProviderStateMixin {
  MapController? _mapController;
  bool _isMapInitialized = false;
  bool _isLoading = true;
  String _errorMessage = '';
  late AnimationController _animationController;
  
  // Current selected region
  WineRegion _currentRegion = WineRegion.getByName('Burgundy');
  
  // List of available wine regions
  final List<String> _availableRegions = WineRegion.getAllRegionNames();

  // Custom map style URL for wine regions
  final String _mapStyle = 'mapbox://styles/mapbox/light-v11';

  @override
  void initState() {
    super.initState();
    _mapController = MapController();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 400),
      vsync: this,
    );
    // Initialize map loading state
    _initializeMap();
  }

  void _initializeMap() {
    setState(() {
      _isLoading = true;
      _errorMessage = '';
    });
    
    // Add a small delay to ensure the map is properly initialized
    Future.delayed(const Duration(milliseconds: 500), () {
      if (mounted) {
        setState(() {
          _isMapInitialized = true;
          _isLoading = false;
        });
      }
    });
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final themeMode = Theme.of(context).brightness == Brightness.dark
        ? ThemeMode.dark
        : ThemeMode.light;

    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppHeader(
        title: 'Wine Map',
        actions: [
          IconButton(
            icon: const Icon(Icons.info_outline, color: AppColors.pureWhite),
            onPressed: _showInfoDialog,
          ),
        ],
      ),
      body: Stack(
        children: [
          _buildMap(themeMode),
          if (_isLoading && !_isMapInitialized) _buildLoadingOverlay(),
          if (_errorMessage.isNotEmpty) _buildErrorOverlay(),
          _buildLayersButton(),
          _buildZoomControls(),
          _buildVineyardInfo(),
        ],
      ),
    );
  }

  PreferredSizeWidget _buildAppBar() {
    return AppBar(
      backgroundColor: AppColors.burgundyRed,
      elevation: 4,
      title: Text(
        'Wine Map',
        style: AppTypography.heading3.copyWith(
          color: AppColors.pureWhite,
          fontSize: 20,
          fontWeight: FontWeight.w600,
        ),
      ),
      flexibleSpace: FlexibleSpaceBar(
        background: FrostedGlassContainer(
          blurAmount: 20,
          child: Container(),
        ),
      ),
      actions: [
        IconButton(
          icon: const Icon(Icons.info_outline, color: AppColors.pureWhite),
          onPressed: _showInfoDialog,
        ),
      ],
    );
  }

  Widget _buildRegionDropdown() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.white.withValues(alpha: 0.3)),
        color: Colors.white.withValues(alpha: 0.1),
      ),
      child: DropdownButton<String>(
        value: _currentRegion.name,
        onChanged: _onRegionChanged,
        items: _availableRegions.map<DropdownMenuItem<String>>((String value) {
          return DropdownMenuItem<String>(
            value: value,
            child: Text(
              value,
              style: GoogleFonts.montserrat(
                fontSize: 14,
                fontWeight: FontWeight.w300,
                color: Colors.white,
              ),
            ),
          );
        }).toList(),
        underline: Container(),
        icon: const Icon(Icons.arrow_drop_down, color: Colors.white),
        dropdownColor: AppColors.deepBurgundy.withValues(alpha: 0.9),
        style: GoogleFonts.montserrat(
          color: Colors.white,
          fontSize: 14,
          fontWeight: FontWeight.w300,
        ),
      ),
    );
  }

  Widget _buildMap(ThemeMode themeMode) {
    return FlutterMap(
      mapController: _mapController,
      options: MapOptions(
        initialCenter: _currentRegion.center,
        initialZoom: _currentRegion.defaultZoom,
        minZoom: 8,
        maxZoom: 18,
        cameraConstraint: CameraConstraint.contain(bounds: _currentRegion.bounds),
        keepAlive: true,
        interactionOptions: const InteractionOptions(
          flags: InteractiveFlag.all & ~InteractiveFlag.rotate,
        ),
        onTap: (_, __) => setState(() => _selectedVineyard = null),
        onMapReady: () {
          if (mounted) {
            setState(() {
              _isMapInitialized = true;
              _isLoading = false;
            });
          }
        },
        onPositionChanged: (MapCamera camera, bool hasGesture) {
          if (hasGesture && _mapController != null) {
            final bounds = _currentRegion.bounds;
            final center = camera.center;
            
            // Check if the center is outside the bounds
            if (!bounds.contains(center)) {
              // Find the closest point within bounds
              final constrainedCenter = _constrainToRegion(center, bounds);
              // Move the map back to the constrained position
              _mapController!.move(constrainedCenter, camera.zoom);
            }
          }
        },
      ),
      children: [
        TileLayer(
          urlTemplate: 'https://api.mapbox.com/styles/v1/mapbox/{id}/tiles/{z}/{x}/{y}?access_token={accessToken}',
          additionalOptions: {
            'accessToken': dotenv.env['MAPBOX_ACCESS_TOKEN']!,
            // Using 'navigation-night-v1' for better readability
            'id': themeMode == ThemeMode.dark ? 'navigation-night-v1' : 'navigation-day-v1',
          },
        ),
        PolygonLayer(
          polygons: _buildVineyardPolygons(),
        ),
        MarkerLayer(
          markers: _buildVineyardMarkers(),
          rotate: false,
        ),
      ],
    );
  }

  Widget _buildLoadingOverlay() {
    return Container(
      color: Colors.black.withValues(alpha: 0.3),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 5, sigmaY: 5),
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const CircularProgressIndicator(
                valueColor: AlwaysStoppedAnimation<Color>(AppColors.burgundyRed),
              ),
              const SizedBox(height: 16),
              Text(
                'Loading map...',
                style: GoogleFonts.montserrat(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.w300,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildErrorOverlay() {
    return Container(
      color: Colors.black.withValues(alpha: 0.3),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 5, sigmaY: 5),
        child: Center(
          child: Container(
            margin: const EdgeInsets.all(32),
            padding: const EdgeInsets.all(24),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: BackdropFilter(
                filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.15),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: Colors.white.withValues(alpha: 0.2)),
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(Icons.error_outline, size: 48, color: Colors.white),
                      const SizedBox(height: 16),
                      Text(
                        'Error loading map',
                        style: GoogleFonts.playfairDisplay(
                          color: Colors.white,
                          fontSize: 24,
                          fontWeight: FontWeight.w300,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        _errorMessage,
                        style: GoogleFonts.montserrat(
                          color: Colors.white.withValues(alpha: 0.8),
                          fontSize: 14,
                          fontWeight: FontWeight.w300,
                        ),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 24),
                      ElevatedButton(
                        onPressed: _retryLoading,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.burgundyRed,
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                        child: Text(
                          'Retry',
                          style: GoogleFonts.montserrat(
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildLayersButton() {
    return Positioned(
      top: kToolbarHeight + MediaQuery.of(context).padding.top + 16,
      right: 16,
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8),
          color: Colors.white.withValues(alpha: 0.15),
          border: Border.all(color: Colors.white.withValues(alpha: 0.2)),
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
            child: IconButton(
              icon: const Icon(Icons.layers, color: Colors.white),
              onPressed: _showLayersDialog,
              tooltip: 'Map Layers',
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildZoomControls() {
    return Positioned(
      right: 16,
      bottom: 32,
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          color: Colors.white.withValues(alpha: 0.15),
          border: Border.all(color: Colors.white.withValues(alpha: 0.2)),
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(12),
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
            child: Column(
              children: [
                IconButton(
                  icon: const Icon(Icons.add, color: Colors.white),
                  onPressed: _zoomIn,
                  tooltip: 'Zoom In',
                ),
                Container(
                  height: 1,
                  width: 24,
                  color: Colors.white.withValues(alpha: 0.2),
                ),
                IconButton(
                  icon: const Icon(Icons.remove, color: Colors.white),
                  onPressed: _zoomOut,
                  tooltip: 'Zoom Out',
                ),
                Container(
                  height: 1,
                  width: 24,
                  color: Colors.white.withValues(alpha: 0.2),
                ),
                IconButton(
                  icon: const Icon(Icons.my_location, color: Colors.white),
                  onPressed: _goToMyLocation,
                  tooltip: 'My Location',
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _onMapReady() {
    setState(() {
      _isMapInitialized = true;
      _isLoading = false;
    });
  }

  List<Polygon> _buildVineyardPolygons() {
    // Sample polygons for different classifications
    final List<Map<String, dynamic>> sampleVineyards = [
      {
        'name': 'Romanée-Conti',
        'classification': 'Grand Cru',
        'points': [
          const LatLng(47.0620, 4.8352),
          const LatLng(47.0620, 4.8452),
          const LatLng(47.0520, 4.8452),
          const LatLng(47.0520, 4.8352),
        ],
      },
      {
        'name': 'Les Amoureuses',
        'classification': 'Premier Cru',
        'points': [
          const LatLng(47.0720, 4.8452),
          const LatLng(47.0720, 4.8552),
          const LatLng(47.0620, 4.8552),
          const LatLng(47.0620, 4.8452),
        ],
      },
    ];

    return sampleVineyards.map((vineyard) {
      Color color;
      switch (vineyard['classification']) {
        case 'Grand Cru':
          color = AppTheme.grandCruColor;
          break;
        case 'Premier Cru':
          color = AppTheme.premierCruColor;
          break;
        case 'Village':
          color = AppTheme.villageColor;
          break;
        default:
          color = AppTheme.regionalColor;
      }

      return Polygon(
        points: vineyard['points'],
        color: color.withValues(alpha: 0.3),
        borderColor: color,
        borderStrokeWidth: 2,
      );
    }).toList();
  }

  List<Marker> _buildVineyardMarkers() {
    // Sample markers for different classifications
    final List<Map<String, dynamic>> sampleVineyards = [
      {
        'name': 'Romanée-Conti',
        'classification': 'Grand Cru',
        'point': const LatLng(47.0570, 4.8402),
      },
      {
        'name': 'Les Amoureuses',
        'classification': 'Premier Cru',
        'point': const LatLng(47.0670, 4.8502),
      },
    ];

    return sampleVineyards.map((vineyard) {
      Color color;
      switch (vineyard['classification']) {
        case 'Grand Cru':
          color = AppTheme.grandCruColor;
          break;
        case 'Premier Cru':
          color = AppTheme.premierCruColor;
          break;
        case 'Village':
          color = AppTheme.villageColor;
          break;
        default:
          color = AppTheme.regionalColor;
      }

      return Marker(
        point: vineyard['point'],
        width: 160,
        height: 50,
        child: GestureDetector(
          onTap: () => _onVineyardSelected(vineyard),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 12,
                height: 12,
                decoration: BoxDecoration(
                  color: color,
                  shape: BoxShape.circle,
                  border: Border.all(color: Colors.white, width: 2),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.2),
                      blurRadius: 4,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 4),
              FrostedGlassContainer(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                borderRadius: 4,
                blurAmount: 5,
                child: Text(
                  vineyard['name'],
                  style: GoogleFonts.montserrat(
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                    color: Colors.white,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
        ),
      );
    }).toList();
  }

  // Selected vineyard for info panel
  Map<String, dynamic>? _selectedVineyard;

  void _onVineyardSelected(Map<String, dynamic> vineyard) {
    setState(() {
      _selectedVineyard = vineyard;
    });
  }

  Widget _buildVineyardInfo() {
    if (_selectedVineyard == null) return const SizedBox.shrink();

    return Positioned(
      left: 16,
      right: 16,
      bottom: 32,
      child: FrostedGlassContainer(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              _selectedVineyard!['name'],
              style: GoogleFonts.playfairDisplay(
                fontSize: 24,
                fontWeight: FontWeight.w300,
                color: Colors.white,
                letterSpacing: 1.2,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              _selectedVineyard!['classification'],
              style: GoogleFonts.montserrat(
                fontSize: 14,
                fontWeight: FontWeight.w500,
                color: Colors.white.withValues(alpha: 0.8),
                letterSpacing: 0.5,
              ),
            ),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                TextButton(
                  onPressed: () {
                    // TODO: Navigate to vineyard details
                  },
                  child: Text(
                    'View Details',
                    style: GoogleFonts.montserrat(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                      color: Colors.white,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  void _zoomIn() {
    if (_mapController != null) {
      final currentZoom = _mapController!.camera.zoom;
      _mapController!.move(_mapController!.camera.center, currentZoom + 1);
    }
  }

  void _zoomOut() {
    if (_mapController != null) {
      final currentZoom = _mapController!.camera.zoom;
      _mapController!.move(_mapController!.camera.center, currentZoom - 1);
    }
  }

  void _goToMyLocation() async {
    // In a real app, you would use a location plugin to get the user's location
    // For this example, we'll just center on Beaune
    if (_mapController != null) {
      _mapController!.move(_currentRegion.center, 14);
      
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Location services not implemented in this demo'),
          duration: Duration(seconds: 2),
        ),
      );
    }
  }

  void _showLayersDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Map Layers'),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              _buildLayerSwitch('Vineyards', true),
              _buildLayerSwitch('Villages', true),
              _buildLayerSwitch('Regions', true),
              _buildLayerSwitch('Soil Types', false),
              _buildLayerSwitch('Producers', false),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }

  Widget _buildLayerSwitch(String title, bool initialValue) {
    return SwitchListTile(
      title: Text(title),
      value: initialValue,
      onChanged: (value) {
        // TODO: Implement layer toggling
      },
    );
  }

  void _showInfoDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('About ${_currentRegion.name} Map'),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'This map shows the vineyards of ${_currentRegion.name}, France.',
                style: const TextStyle(fontSize: 16),
              ),
              const SizedBox(height: 16),
              const Text('Color Legend:'),
              const SizedBox(height: 8),
              _LegendItem(color: AppTheme.grandCruColor, label: 'Grand Cru'),
              _LegendItem(color: AppTheme.premierCruColor, label: 'Premier Cru'),
              _LegendItem(color: AppTheme.villageColor, label: 'Village'),
              _LegendItem(color: AppTheme.regionalColor, label: 'Regional'),
              const SizedBox(height: 16),
              Text(
                'The map is restricted to the ${_currentRegion.name} wine region. '
                'Use the dropdown in the app bar to switch between wine regions.',
                style: const TextStyle(fontSize: 14, fontStyle: FontStyle.italic),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }

  void _retryLoading() {
    setState(() {
      _isLoading = true;
      _errorMessage = '';
    });
    
    // Attempt to reload the map
    if (_mapController != null) {
      // Force a rebuild of the map
      setState(() {});
    }
  }

  // Helper method to constrain a point to the region bounds
  LatLng _constrainToRegion(LatLng point, LatLngBounds bounds) {
    final double lat = point.latitude.clamp(
      bounds.south,
      bounds.north,
    );
    final double lng = point.longitude.clamp(
      bounds.west,
      bounds.east,
    );
    return LatLng(lat, lng);
  }

  void _onRegionChanged(String? newValue) {
    if (newValue != null && newValue != _currentRegion.name) {
      final newRegion = WineRegion.getByName(newValue);
      setState(() {
        _currentRegion = newRegion;
        
        // If the region is available, move the map to it
        if (newRegion.isAvailable) {
          _mapController?.move(newRegion.center, newRegion.defaultZoom);
        } else {
          // Show a message that other regions are coming soon
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('$newValue region coming soon!'),
              duration: const Duration(seconds: 2),
            ),
          );
        }
      });
    }
  }
}

class _LegendItem extends StatelessWidget {
  final Color color;
  final String label;

  const _LegendItem({
    required this.color,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Row(
        children: [
          Container(
            width: 20,
            height: 20,
            decoration: BoxDecoration(
              color: color,
              border: Border.all(color: Colors.black),
              borderRadius: BorderRadius.circular(4),
            ),
          ),
          const SizedBox(width: 8),
          Text(label),
        ],
      ),
    );
  }
} 