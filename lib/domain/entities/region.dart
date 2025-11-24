import 'package:equatable/equatable.dart';

class Region extends Equatable {
  final String id;
  final String name;
  final String description;
  final String? parentRegionId;
  final String imageUrl;
  final List<Map<String, double>> geoPolygon;
  final List<String> villageIds;
  final Map<String, dynamic>? additionalInfo;

  const Region({
    required this.id,
    required this.name,
    required this.description,
    this.parentRegionId,
    required this.imageUrl,
    required this.geoPolygon,
    required this.villageIds,
    this.additionalInfo,
  });

  @override
  List<Object?> get props => [
        id,
        name,
        description,
        parentRegionId,
        imageUrl,
        geoPolygon,
        villageIds,
        additionalInfo,
      ];
} 