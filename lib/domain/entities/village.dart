import 'package:equatable/equatable.dart';

class Village extends Equatable {
  final String id;
  final String name;
  final String description;
  final String regionId;
  final String regionName;
  final String imageUrl;
  final List<Map<String, double>> geoPolygon;
  final List<String> vineyardIds;
  final List<String> producerIds;
  final Map<String, dynamic>? additionalInfo;

  const Village({
    required this.id,
    required this.name,
    required this.description,
    required this.regionId,
    required this.regionName,
    required this.imageUrl,
    required this.geoPolygon,
    required this.vineyardIds,
    required this.producerIds,
    this.additionalInfo,
  });

  @override
  List<Object?> get props => [
        id,
        name,
        description,
        regionId,
        regionName,
        imageUrl,
        geoPolygon,
        vineyardIds,
        producerIds,
        additionalInfo,
      ];
} 