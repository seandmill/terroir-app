import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../config/themes/app_colors.dart';
import '../../../config/themes/app_typography.dart';
import '../../../domain/entities/vineyard_model.dart';
import '../../widgets/common/app_header.dart';
import '../../widgets/common/frosted_glass_container.dart';

class VineyardListPage extends StatefulWidget {
  const VineyardListPage({super.key});

  @override
  State<VineyardListPage> createState() => _VineyardListPageState();
}

class _VineyardListPageState extends State<VineyardListPage> {
  final _searchController = TextEditingController();
  bool _isLoading = true;
  String _errorMessage = '';
  
  // Filter options
  String _selectedRegion = 'All Regions';
  String _selectedClassification = 'All Classifications';
  String _selectedSortOption = 'Name (A-Z)';
  
  // Sample data - in a real app, this would come from a repository
  final List<VineyardModel> _vineyards = [
    VineyardModel(
      id: '1',
      name: 'Romanée-Conti',
      region: 'Côte de Nuits',
      village: 'Vosne-Romanée',
      classification: 'Grand Cru',
      size: 1.8,
      grapeVarieties: ['Pinot Noir'],
      description: 'One of the most prestigious vineyards in the world, producing extremely rare and expensive wines.',
      imageUrl: 'https://example.com/romanee-conti.jpg',
    ),
    VineyardModel(
      id: '2',
      name: 'La Tâche',
      region: 'Côte de Nuits',
      village: 'Vosne-Romanée',
      classification: 'Grand Cru',
      size: 6.06,
      grapeVarieties: ['Pinot Noir'],
      description: 'A monopole of Domaine de la Romanée-Conti, producing powerful and long-lived wines.',
      imageUrl: 'https://example.com/la-tache.jpg',
    ),
    VineyardModel(
      id: '3',
      name: 'Montrachet',
      region: 'Côte de Beaune',
      village: 'Puligny-Montrachet/Chassagne-Montrachet',
      classification: 'Grand Cru',
      size: 8.0,
      grapeVarieties: ['Chardonnay'],
      description: 'Often considered the greatest white wine vineyard in the world.',
      imageUrl: 'https://example.com/montrachet.jpg',
    ),
    VineyardModel(
      id: '4',
      name: 'Clos de Vougeot',
      region: 'Côte de Nuits',
      village: 'Vougeot',
      classification: 'Grand Cru',
      size: 50.0,
      grapeVarieties: ['Pinot Noir'],
      description: 'The largest grand cru in Burgundy, surrounded by a stone wall built by Cistercian monks.',
      imageUrl: 'https://example.com/clos-vougeot.jpg',
    ),
    VineyardModel(
      id: '5',
      name: 'Les Amoureuses',
      region: 'Côte de Nuits',
      village: 'Chambolle-Musigny',
      classification: 'Premier Cru',
      size: 5.4,
      grapeVarieties: ['Pinot Noir'],
      description: 'A premier cru vineyard that often performs at grand cru level.',
      imageUrl: 'https://example.com/les-amoureuses.jpg',
    ),
  ];
  
  List<VineyardModel> _filteredVineyards = [];
  
  @override
  void initState() {
    super.initState();
    _filteredVineyards = List.from(_vineyards);
    
    // Simulate loading data
    Future.delayed(const Duration(seconds: 1), () {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    });
  }
  
  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppHeader(
        title: 'Burgundy Vineyards',
        actions: [
          TextButton.icon(
            onPressed: _showFilterDialog,
            icon: Icon(
              Icons.filter_list,
              color: AppColors.pureWhite,
              size: 20,
            ),
            label: Text(
              'Filter',
              style: GoogleFonts.playfairDisplay(
                fontSize: 16,
                fontWeight: FontWeight.w300,
                color: AppColors.pureWhite,
                letterSpacing: 0.5,
              ),
            ),
          ),
        ],
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              AppColors.withValues(color: AppColors.burgundyRed, alpha: 0.05),
              AppColors.withValues(color: AppColors.burgundyRed, alpha: 0.02),
            ],
          ),
        ),
        child: Column(
          children: [
            const SizedBox(height: 120), // Increased spacing from app header
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: FrostedGlassContainer(
                borderRadius: 12,
                child: TextField(
                  controller: _searchController,
                  style: AppTypography.bodyMedium.copyWith(
                    color: AppColors.pureWhite,
                  ),
                  decoration: InputDecoration(
                    hintText: 'Search vineyards...',
                    hintStyle: AppTypography.bodyMedium.copyWith(
                      color: AppColors.pureWhite.withValues(alpha: 0.7),
                    ),
                    prefixIcon: Icon(Icons.search, color: AppColors.pureWhite.withValues(alpha: 0.7)),
                    suffixIcon: _searchController.text.isNotEmpty
                        ? IconButton(
                            icon: Icon(Icons.clear, color: AppColors.pureWhite.withValues(alpha: 0.7)),
                            onPressed: () {
                              _searchController.clear();
                              _filterVineyards('');
                            },
                          )
                        : null,
                    border: InputBorder.none, // Remove the border
                    enabledBorder: InputBorder.none, // Remove the enabled border
                    focusedBorder: InputBorder.none, // Remove the focused border
                    contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                  ),
                  onChanged: _filterVineyards,
                ),
              ),
            ),
            if (_selectedRegion != 'All Regions' || _selectedClassification != 'All Classifications')
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: [
                      Text(
                        'Active Filters:',
                        style: AppTypography.bodyMedium.copyWith(
                          color: AppColors.pureWhite,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      const SizedBox(width: 8),
                      if (_selectedRegion != 'All Regions')
                        _buildFilterChip(_selectedRegion, () {
                          setState(() {
                            _selectedRegion = 'All Regions';
                            _applyFilters();
                          });
                        }),
                      if (_selectedClassification != 'All Classifications')
                        _buildFilterChip(_selectedClassification, () {
                          setState(() {
                            _selectedClassification = 'All Classifications';
                            _applyFilters();
                          });
                        }),
                    ],
                  ),
                ),
              ),
            Expanded(
              child: _buildVineyardList(),
            ),
          ],
        ),
      ),
    );
  }
  
  Widget _buildFilterChip(String label, VoidCallback onRemove) {
    return Padding(
      padding: const EdgeInsets.only(right: 8.0),
      child: FrostedGlassContainer(
        borderRadius: 20,
        child: Chip(
          label: Text(
            label,
            style: AppTypography.bodySmall.copyWith(
              color: AppColors.pureWhite,
              fontWeight: FontWeight.w500,
            ),
          ),
          deleteIcon: Icon(
            Icons.close,
            size: 16,
            color: AppColors.pureWhite.withValues(alpha: 0.7),
          ),
          onDeleted: onRemove,
          backgroundColor: Colors.transparent,
          side: BorderSide(
            color: AppColors.pureWhite.withValues(alpha: 0.2),
          ),
        ),
      ),
    );
  }
  
  Widget _buildVineyardList() {
    if (_isLoading) {
      return const Center(child: CircularProgressIndicator());
    }
    
    if (_errorMessage.isNotEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.error_outline, size: 48, color: Colors.red),
            const SizedBox(height: 16),
            Text(
              'Error loading vineyards',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 8),
            Text(_errorMessage),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: _retryLoading,
              child: const Text('Retry'),
            ),
          ],
        ),
      );
    }
    
    if (_filteredVineyards.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.search_off, size: 48, color: Colors.grey),
            const SizedBox(height: 16),
            Text(
              'No vineyards found',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 8),
            const Text('Try adjusting your search or filters'),
          ],
        ),
      );
    }
    
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: _filteredVineyards.length,
      itemBuilder: (context, index) {
        final vineyard = _filteredVineyards[index];
        return _buildVineyardCard(vineyard);
      },
    );
  }
  
  Widget _buildVineyardCard(VineyardModel vineyard) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: FrostedGlassContainer(
        borderRadius: 16,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Vineyard image with classification overlay
            Stack(
              children: [
                ClipRRect(
                  borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
                  child: Container(
                    height: 200,
                    width: double.infinity,
                    color: AppColors.withValues(
                      color: AppColors.burgundyRed,
                      alpha: 0.1,
                    ),
                    child: vineyard.imageUrl != null
                        ? Image.network(
                            vineyard.imageUrl!,
                            fit: BoxFit.cover,
                            errorBuilder: (_, __, ___) => Icon(
                              Icons.landscape,
                              size: 48,
                              color: AppColors.pureWhite.withValues(alpha: 0.3),
                            ),
                          )
                        : Icon(
                            Icons.landscape,
                            size: 48,
                            color: AppColors.pureWhite.withValues(alpha: 0.3),
                          ),
                  ),
                ),
                Positioned(
                  bottom: 0,
                  left: 0,
                  right: 0,
                  child: Container(
                    padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Colors.transparent,
                          AppColors.sophisticatedBurgundy.withValues(alpha: 0.8),
                        ],
                      ),
                    ),
                    child: Text(
                      vineyard.classification,
                      style: GoogleFonts.playfairDisplay(
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                        color: AppColors.pureWhite,
                        letterSpacing: 1.2,
                      ),
                    ),
                  ),
                ),
              ],
            ),

            // Vineyard details
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    vineyard.name,
                    style: GoogleFonts.playfairDisplay(
                      fontSize: 24,
                      fontWeight: FontWeight.w500,
                      color: AppColors.pureWhite,
                      letterSpacing: 0.5,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '${vineyard.village}, ${vineyard.region}',
                    style: AppTypography.bodyMedium.copyWith(
                      color: AppColors.pureWhite.withValues(alpha: 0.8),
                      letterSpacing: 0.5,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    vineyard.description,
                    style: AppTypography.bodyMedium.copyWith(
                      color: AppColors.pureWhite.withValues(alpha: 0.7),
                      height: 1.5,
                    ),
                    maxLines: 3,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      _buildInfoChip(Icons.straighten, '${vineyard.size} ha'),
                      const SizedBox(width: 8),
                      _buildInfoChip(Icons.wine_bar, vineyard.grapeVarieties.join(', ')),
                    ],
                  ),
                ],
              ),
            ),

            // Action buttons
            Padding(
              padding: const EdgeInsets.fromLTRB(8, 0, 8, 8),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  TextButton(
                    onPressed: () {
                      // TODO: Navigate to vineyard details
                    },
                    style: TextButton.styleFrom(
                      foregroundColor: AppColors.goldenGrape,
                    ),
                    child: Text(
                      'DETAILS',
                      style: AppTypography.button.copyWith(
                        letterSpacing: 1.2,
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  TextButton(
                    onPressed: () {
                      // TODO: Show on map
                    },
                    style: TextButton.styleFrom(
                      foregroundColor: AppColors.goldenGrape,
                    ),
                    child: Text(
                      'VIEW ON MAP',
                      style: AppTypography.button.copyWith(
                        letterSpacing: 1.2,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
  
  Widget _buildInfoChip(IconData icon, String label) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: AppColors.pureWhite.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: AppColors.pureWhite.withValues(alpha: 0.2),
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            icon,
            size: 16,
            color: AppColors.pureWhite.withValues(alpha: 0.8),
          ),
          const SizedBox(width: 6),
          Text(
            label,
            style: AppTypography.bodySmall.copyWith(
              color: AppColors.pureWhite.withValues(alpha: 0.8),
              letterSpacing: 0.5,
            ),
          ),
        ],
      ),
    );
  }
  
  void _filterVineyards(String query) {
    setState(() {
      if (query.isEmpty) {
        _applyFilters();
      } else {
        final lowercaseQuery = query.toLowerCase();
        _filteredVineyards = _vineyards.where((vineyard) {
          return vineyard.name.toLowerCase().contains(lowercaseQuery) ||
                 vineyard.village.toLowerCase().contains(lowercaseQuery) ||
                 vineyard.region.toLowerCase().contains(lowercaseQuery);
        }).toList();
        
        // Apply any active filters
        _applyFiltersToCurrentList();
      }
    });
  }
  
  void _applyFilters() {
    setState(() {
      _filteredVineyards = List.from(_vineyards);
      _applyFiltersToCurrentList();
    });
  }
  
  void _applyFiltersToCurrentList() {
    if (_selectedRegion != 'All Regions') {
      _filteredVineyards = _filteredVineyards
          .where((v) => v.region == _selectedRegion)
          .toList();
    }
    
    if (_selectedClassification != 'All Classifications') {
      _filteredVineyards = _filteredVineyards
          .where((v) => v.classification == _selectedClassification)
          .toList();
    }
    
    // Apply sorting
    _sortVineyards();
  }
  
  void _sortVineyards() {
    switch (_selectedSortOption) {
      case 'Name (A-Z)':
        _filteredVineyards.sort((a, b) => a.name.compareTo(b.name));
        break;
      case 'Name (Z-A)':
        _filteredVineyards.sort((a, b) => b.name.compareTo(a.name));
        break;
      case 'Classification (High to Low)':
        _filteredVineyards.sort((a, b) {
          final aValue = _getClassificationValue(a.classification);
          final bValue = _getClassificationValue(b.classification);
          return bValue.compareTo(aValue);
        });
        break;
      case 'Size (Large to Small)':
        _filteredVineyards.sort((a, b) => b.size.compareTo(a.size));
        break;
      case 'Size (Small to Large)':
        _filteredVineyards.sort((a, b) => a.size.compareTo(b.size));
        break;
    }
  }
  
  int _getClassificationValue(String classification) {
    switch (classification) {
      case 'Grand Cru':
        return 4;
      case 'Premier Cru':
        return 3;
      case 'Village':
        return 2;
      case 'Regional':
        return 1;
      default:
        return 0;
    }
  }
  
  void _showFilterDialog() {
    showDialog(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setState) {
          return AlertDialog(
            title: Text(
              'Filter Vineyards',
              style: GoogleFonts.playfairDisplay(
                fontSize: 24,
                fontWeight: FontWeight.w500,
                color: AppColors.pureWhite,
                letterSpacing: 0.5,
              ),
            ),
            backgroundColor: AppColors.sophisticatedBurgundy,
            content: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Region',
                    style: GoogleFonts.playfairDisplay(
                      fontSize: 18,
                      fontWeight: FontWeight.w500,
                      color: AppColors.pureWhite,
                      letterSpacing: 0.5,
                    ),
                  ),
                  const SizedBox(height: 8),
                  _buildRadioListTile<String>(
                    'All Regions',
                    _selectedRegion,
                    (value) => setState(() => _selectedRegion = value!),
                  ),
                  _buildRadioListTile<String>(
                    'Côte de Nuits',
                    _selectedRegion,
                    (value) => setState(() => _selectedRegion = value!),
                  ),
                  _buildRadioListTile<String>(
                    'Côte de Beaune',
                    _selectedRegion,
                    (value) => setState(() => _selectedRegion = value!),
                  ),
                  
                  Divider(color: AppColors.pureWhite.withValues(alpha: 0.2)),
                  
                  Text(
                    'Classification',
                    style: GoogleFonts.playfairDisplay(
                      fontSize: 18,
                      fontWeight: FontWeight.w500,
                      color: AppColors.pureWhite,
                      letterSpacing: 0.5,
                    ),
                  ),
                  const SizedBox(height: 8),
                  _buildRadioListTile<String>(
                    'All Classifications',
                    _selectedClassification,
                    (value) => setState(() => _selectedClassification = value!),
                  ),
                  _buildRadioListTile<String>(
                    'Grand Cru',
                    _selectedClassification,
                    (value) => setState(() => _selectedClassification = value!),
                  ),
                  _buildRadioListTile<String>(
                    'Premier Cru',
                    _selectedClassification,
                    (value) => setState(() => _selectedClassification = value!),
                  ),
                  _buildRadioListTile<String>(
                    'Village',
                    _selectedClassification,
                    (value) => setState(() => _selectedClassification = value!),
                  ),
                  _buildRadioListTile<String>(
                    'Regional',
                    _selectedClassification,
                    (value) => setState(() => _selectedClassification = value!),
                  ),
                  
                  Divider(color: AppColors.pureWhite.withValues(alpha: 0.2)),
                  
                  Text(
                    'Sort By',
                    style: GoogleFonts.playfairDisplay(
                      fontSize: 18,
                      fontWeight: FontWeight.w500,
                      color: AppColors.pureWhite,
                      letterSpacing: 0.5,
                    ),
                  ),
                  const SizedBox(height: 8),
                  _buildRadioListTile<String>(
                    'Name (A-Z)',
                    _selectedSortOption,
                    (value) => setState(() => _selectedSortOption = value!),
                  ),
                  _buildRadioListTile<String>(
                    'Name (Z-A)',
                    _selectedSortOption,
                    (value) => setState(() => _selectedSortOption = value!),
                  ),
                  _buildRadioListTile<String>(
                    'Classification (High to Low)',
                    _selectedSortOption,
                    (value) => setState(() => _selectedSortOption = value!),
                  ),
                  _buildRadioListTile<String>(
                    'Size (Large to Small)',
                    _selectedSortOption,
                    (value) => setState(() => _selectedSortOption = value!),
                  ),
                  _buildRadioListTile<String>(
                    'Size (Small to Large)',
                    _selectedSortOption,
                    (value) => setState(() => _selectedSortOption = value!),
                  ),
                ],
              ),
            ),
            actions: [
              TextButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                style: TextButton.styleFrom(
                  foregroundColor: AppColors.goldenGrape,
                ),
                child: Text(
                  'CANCEL',
                  style: AppTypography.button.copyWith(
                    letterSpacing: 1.2,
                  ),
                ),
              ),
              TextButton(
                onPressed: () {
                  Navigator.pop(context);
                  _applyFilters();
                },
                style: TextButton.styleFrom(
                  foregroundColor: AppColors.goldenGrape,
                ),
                child: Text(
                  'APPLY',
                  style: AppTypography.button.copyWith(
                    letterSpacing: 1.2,
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
  
  Widget _buildRadioListTile<T>(String title, T groupValue, ValueChanged<T?> onChanged) {
    return RadioListTile<T>(
      title: Text(
        title,
        style: AppTypography.bodyMedium.copyWith(
          color: AppColors.pureWhite,
          letterSpacing: 0.5,
        ),
      ),
      value: title as T,
      groupValue: groupValue,
      onChanged: onChanged,
      activeColor: AppColors.goldenGrape,
      dense: true,
      contentPadding: EdgeInsets.zero,
    );
  }
  
  void _retryLoading() {
    setState(() {
      _isLoading = true;
      _errorMessage = '';
    });
    
    // Simulate loading data
    Future.delayed(const Duration(seconds: 1), () {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    });
  }
} 