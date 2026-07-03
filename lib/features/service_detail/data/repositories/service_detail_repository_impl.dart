import '../../domain/entities/service_detail_entity.dart';
import '../../domain/repositories/service_detail_repository.dart';
import '../datasources/service_detail_remote_data_source.dart';

class ServiceDetailRepositoryImpl implements ServiceDetailRepository {
  final ServiceDetailRemoteDataSource remoteDataSource;

  ServiceDetailRepositoryImpl({required this.remoteDataSource});

  @override
  Future<ServiceDetailEntity> getServiceDetails(String serviceId) async {
    return await remoteDataSource.fetchServiceDetails(serviceId);
  }
}