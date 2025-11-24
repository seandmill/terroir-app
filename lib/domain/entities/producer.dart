import 'package:equatable/equatable.dart';

class Producer extends Equatable {
  final String id;
  final String name;
  final String description;
  final int foundedYear;
  final String website;
  final String imageUrl;
  final String primaryVillageId;
  final String primaryVillageName;
  final List<String> vineyardIds;
  final Map<String, dynamic>? additionalInfo;

  const Producer({
    required this.id,
    required this.name,
    required this.description,
    required this.foundedYear,
    required this.website,
    required this.imageUrl,
    required this.primaryVillageId,
    required this.primaryVillageName,
    required this.vineyardIds,
    this.additionalInfo,
  });

  @override
  List<Object?> get props => [
        id,
        name,
        description,
        foundedYear,
        website,
        imageUrl,
        primaryVillageId,
        primaryVillageName,
        vineyardIds,
        additionalInfo,
      ];
} 