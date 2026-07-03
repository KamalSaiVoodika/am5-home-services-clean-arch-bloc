import 'package:am5_home_services_clean_arch_bloc/features/service/data/datasources/services_remote_data_source.dart';

import '../../domain/entities/service_entity.dart';
import '../../domain/repositories/service_repository.dart';

class ServiceRepositoryImpl implements ServiceRepository {
  final ServiceRemoteDataSource remoteDataSource;

  ServiceRepositoryImpl({required this.remoteDataSource});

  @override
  Future<List<ServiceEntity>> getServices({
    required int limit,
    required int skip,
    String? searchQuery,
    String? category,
  }) async {
    return await remoteDataSource.getServices(
      limit: limit,
      skip: skip,
      searchQuery: searchQuery,
      category: category,
    );
  }
}