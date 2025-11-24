import 'package:equatable/equatable.dart';

enum VineyardClassification {
  grandCru,
  premierCru,
  village,
  regional,
}

class Vineyard extends Equatable {
  final String id;
  final String name;
  final String description;
  final VineyardClassification classification;
  final String villageId;
  final String villageName;
  final double sizeHectares;
  final String primaryGrape;
  final String soilType;
  final double elevation;
  final List<Map<String, double>> geoPolygon;
  final String imageUrl;
  final List<String> producerIds;

  const Vineyard({
    required this.id,
    required this.name,
    required this.description,
    required this.classification,
    required this.villageId,
    required this.villageName,
    required this.sizeHectares,
    required this.primaryGrape,
    required this.soilType,
    required this.elevation,
    required this.geoPolygon,
    required this.imageUrl,
    required this.producerIds,
  });

  @override
  List<Object?> get props => [
        id,
        name,
        description,
        classification,
        villageId,
        villageName,
        sizeHectares,
        primaryGrape,
        soilType,
        elevation,
        geoPolygon,
        imageUrl,
        producerIds,
      ];

  // Helper method to get the color based on classification
  String get classificationName {
    switch (classification) {
      case VineyardClassification.grandCru:
        return 'Grand Cru';
      case VineyardClassification.premierCru:
        return 'Premier Cru';
      case VineyardClassification.village:
        return 'Village';
      case VineyardClassification.regional:
        return 'Regional';
    }
  }
} 