import '../entities/service_entity.dart';
import '../repositories/service_repository.dart';

class GetServicesUseCase {
  final ServiceRepository repository;

  GetServicesUseCase(this.repository);

  Future<List<ServiceEntity>> call({
    required int limit,
    required int skip,
    String? searchQuery,
    String? category,
  }) {
    return repository.getServices(
      limit: limit,
      skip: skip,
      searchQuery: searchQuery,
      category: category,
    );
  }
}