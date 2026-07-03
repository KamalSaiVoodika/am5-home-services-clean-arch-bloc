import '../entities/service_detail_entity.dart';

abstract class ServiceDetailRepository {
  Future<ServiceDetailEntity> getServiceDetails(String serviceId);
}