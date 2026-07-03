import '../entities/service_entity.dart';

abstract class ServiceRepository {
  Future<List<ServiceEntity>> getServices({
    required int limit,
    required int skip,
    String? searchQuery,
    String? category,
  });
}