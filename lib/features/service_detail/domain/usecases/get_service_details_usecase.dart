import '../entities/service_detail_entity.dart';
import '../repositories/service_detail_repository.dart';

class GetServiceDetailsUseCase {
  final ServiceDetailRepository repository;

  GetServiceDetailsUseCase(this.repository);

  Future<ServiceDetailEntity> call(String serviceId) async {
    return await repository.getServiceDetails(serviceId);
  }
}