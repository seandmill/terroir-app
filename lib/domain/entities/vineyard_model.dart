import 'package:equatable/equatable.dart';

class VineyardModel extends Equatable {
  final String id;
  final String name;
  final String region;
  final String village;
  final String classification;
  final double size; // in hectares
  final List<String> grapeVarieties;
  final String description;
  final String? imageUrl;
  final double? latitude;
  final double? longitude;
  final Map<String, dynamic>? metadata;

  const VineyardModel({
    required this.id,
    required this.name,
    required this.region,
    required this.village,
    required this.classification,
    required this.size,
    required this.grapeVarieties,
    required this.description,
    this.imageUrl,
    this.latitude,
    this.longitude,
    this.metadata,
  });

  @override
  List<Object?> get props => [
        id,
        name,
        region,
        village,
        classification,
        size,
        grapeVarieties,
        description,
        imageUrl,
        latitude,
        longitude,
        metadata,
      ];

  VineyardModel copyWith({
    String? id,
    String? name,
    String? region,
    String? village,
    String? classification,
    double? size,
    List<String>? grapeVarieties,
    String? description,
    String? imageUrl,
    double? latitude,
    double? longitude,
    Map<String, dynamic>? metadata,
  }) {
    return VineyardModel(
      id: id ?? this.id,
      name: name ?? this.name,
      region: region ?? this.region,
      village: village ?? this.village,
      classification: classification ?? this.classification,
      size: size ?? this.size,
      grapeVarieties: grapeVarieties ?? this.grapeVarieties,
      description: description ?? this.description,
      imageUrl: imageUrl ?? this.imageUrl,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      metadata: metadata ?? this.metadata,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'region': region,
      'village': village,
      'classification': classification,
      'size': size,
      'grapeVarieties': grapeVarieties,
      'description': description,
      'imageUrl': imageUrl,
      'latitude': latitude,
      'longitude': longitude,
      'metadata': metadata,
    };
  }

  factory VineyardModel.fromJson(Map<String, dynamic> json) {
    return VineyardModel(
      id: json['id'] as String,
      name: json['name'] as String,
      region: json['region'] as String,
      village: json['village'] as String,
      classification: json['classification'] as String,
      size: (json['size'] as num).toDouble(),
      grapeVarieties: List<String>.from(json['grapeVarieties'] as List),
      description: json['description'] as String,
      imageUrl: json['imageUrl'] as String?,
      latitude: json['latitude'] != null ? (json['latitude'] as num).toDouble() : null,
      longitude: json['longitude'] != null ? (json['longitude'] as num).toDouble() : null,
      metadata: json['metadata'] as Map<String, dynamic>?,
    );
  }
} 