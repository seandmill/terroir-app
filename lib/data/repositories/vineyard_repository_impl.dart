import 'package:supabase_flutter/supabase_flutter.dart';

import '../../domain/entities/vineyard.dart';
import '../../domain/repositories/vineyard_repository.dart';
import '../models/vineyard_model.dart';

class VineyardRepositoryImpl implements VineyardRepository {
  final SupabaseClient _supabaseClient;

  VineyardRepositoryImpl(this._supabaseClient);

  @override
  Future<List<Vineyard>> getVineyards() async {
    try {
      final response = await _supabaseClient
          .from('vineyards')
          .select()
          .order('name');

      final data = response as List<dynamic>;
      return data.map((json) => VineyardModel.fromJson(json)).toList();
    } catch (e) {
      throw Exception('Failed to get vineyards: $e');
    }
  }

  @override
  Future<Vineyard> getVineyardById(String id) async {
    try {
      final response = await _supabaseClient
          .from('vineyards')
          .select()
          .eq('id', id)
          .single();

      return VineyardModel.fromJson(response);
    } catch (e) {
      throw Exception('Failed to get vineyard by ID: $e');
    }
  }

  @override
  Future<List<Vineyard>> getVineyardsByVillageId(String villageId) async {
    try {
      final response = await _supabaseClient
          .from('vineyards')
          .select()
          .eq('village_id', villageId)
          .order('name');

      final data = response as List<dynamic>;
      return data.map((json) => VineyardModel.fromJson(json)).toList();
    } catch (e) {
      throw Exception('Failed to get vineyards by village ID: $e');
    }
  }

  @override
  Future<List<Vineyard>> getVineyardsByProducerId(String producerId) async {
    try {
      final response = await _supabaseClient
          .from('vineyards')
          .select()
          .contains('producer_ids', [producerId])
          .order('name');

      final data = response as List<dynamic>;
      return data.map((json) => VineyardModel.fromJson(json)).toList();
    } catch (e) {
      throw Exception('Failed to get vineyards by producer ID: $e');
    }
  }

  @override
  Future<List<Vineyard>> getVineyardsByClassification(
      VineyardClassification classification) async {
    try {
      final classificationStr = _getClassificationString(classification);
      final response = await _supabaseClient
          .from('vineyards')
          .select()
          .eq('classification', classificationStr)
          .order('name');

      final data = response as List<dynamic>;
      return data.map((json) => VineyardModel.fromJson(json)).toList();
    } catch (e) {
      throw Exception('Failed to get vineyards by classification: $e');
    }
  }

  @override
  Future<List<Vineyard>> searchVineyards(String query) async {
    try {
      final response = await _supabaseClient
          .from('vineyards')
          .select()
          .ilike('name', '%$query%')
          .order('name');

      final data = response as List<dynamic>;
      return data.map((json) => VineyardModel.fromJson(json)).toList();
    } catch (e) {
      throw Exception('Failed to search vineyards: $e');
    }
  }

  String _getClassificationString(VineyardClassification classification) {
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
} 