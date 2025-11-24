import '../../domain/entities/vineyard.dart';

class VineyardModel extends Vineyard {
  const VineyardModel({
    required super.id,
    required super.name,
    required super.description,
    required super.classification,
    required super.villageId,
    required super.villageName,
    required super.sizeHectares,
    required super.primaryGrape,
    required super.soilType,
    required super.elevation,
    required super.geoPolygon,
    required super.imageUrl,
    required super.producerIds,
  });

  factory VineyardModel.fromJson(Map<String, dynamic> json) {
    return VineyardModel(
      id: json['id'],
      name: json['name'],
      description: json['description'],
      classification: _parseClassification(json['classification']),
      villageId: json['village_id'],
      villageName: json['village_name'],
      sizeHectares: json['size_hectares'].toDouble(),
      primaryGrape: json['primary_grape'],
      soilType: json['soil_type'],
      elevation: json['elevation'].toDouble(),
      geoPolygon: _parseGeoPolygon(json['geo_polygon']),
      imageUrl: json['image_url'] ?? '',
      producerIds: List<String>.from(json['producer_ids'] ?? []),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'description': description,
      'classification': _classificationToString(classification),
      'village_id': villageId,
      'village_name': villageName,
      'size_hectares': sizeHectares,
      'primary_grape': primaryGrape,
      'soil_type': soilType,
      'elevation': elevation,
      'geo_polygon': geoPolygon,
      'image_url': imageUrl,
      'producer_ids': producerIds,
    };
  }

  static VineyardClassification _parseClassification(String classification) {
    switch (classification.toLowerCase()) {
      case 'grand_cru':
        return VineyardClassification.grandCru;
      case 'premier_cru':
        return VineyardClassification.premierCru;
      case 'village':
        return VineyardClassification.village;
      case 'regional':
        return VineyardClassification.regional;
      default:
        return VineyardClassification.village;
    }
  }

  static String _classificationToString(VineyardClassification classification) {
    switch (classification) {
      case VineyardClassification.grandCru:
        return 'grand_cru';
      case VineyardClassification.premierCru:
        return 'premier_cru';
      case VineyardClassification.village:
        return 'village';
      case VineyardClassification.regional:
        return 'regional';
    }
  }

  static List<Map<String, double>> _parseGeoPolygon(dynamic geoPolygon) {
    if (geoPolygon is List) {
      return List<Map<String, double>>.from(
        geoPolygon.map((point) => {
          'lat': (point['lat'] ?? point['latitude']).toDouble(),
          'lng': (point['lng'] ?? point['longitude']).toDouble(),
        }),
      );
    }
    return [];
  }
} 