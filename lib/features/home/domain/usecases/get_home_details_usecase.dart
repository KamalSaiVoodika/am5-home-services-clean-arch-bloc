import 'package:am5_home_services_clean_arch_bloc/features/home/domain/repositories/home_data_repository.dart';

import '../entities/home_data_entity.dart';

class GetHomeDataUseCase {
  final HomeRepository repository;

  GetHomeDataUseCase(this.repository);

  Future<HomeDataEntity> call() async {
    return await repository.getHomeData();
  }
}