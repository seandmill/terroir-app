import '../entities/vineyard.dart';

abstract class VineyardRepository {
  /// Get a list of all vineyards
  Future<List<Vineyard>> getVineyards();
  
  /// Get a vineyard by ID
  Future<Vineyard> getVineyardById(String id);
  
  /// Get vineyards by village ID
  Future<List<Vineyard>> getVineyardsByVillageId(String villageId);
  
  /// Get vineyards by producer ID
  Future<List<Vineyard>> getVineyardsByProducerId(String producerId);
  
  /// Get vineyards by classification
  Future<List<Vineyard>> getVineyardsByClassification(VineyardClassification classification);
  
  /// Search vineyards by name
  Future<List<Vineyard>> searchVineyards(String query);
} 