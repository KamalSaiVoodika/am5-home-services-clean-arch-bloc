import 'package:am5_home_services_clean_arch_bloc/features/home/domain/repositories/home_data_repository.dart';

import '../../domain/entities/home_data_entity.dart';
import '../datasources/home_local_data_source.dart';
import '../datasources/home_remote_data_source.dart';
import '../models/home_data_model.dart';

class HomeRepositoryImpl implements HomeRepository {
  final HomeRemoteDataSource remoteDataSource;
  final HomeLocalDataSource localDataSource;

  HomeRepositoryImpl({required this.remoteDataSource, required this.localDataSource});

  @override
  Future<HomeDataEntity> getHomeData() async {
    final address = await localDataSource.getCachedAddress();
    final remoteData = await remoteDataSource.fetchHomeRawLayout();
    return HomeDataModel.fromJson(remoteData, address);
  }
}