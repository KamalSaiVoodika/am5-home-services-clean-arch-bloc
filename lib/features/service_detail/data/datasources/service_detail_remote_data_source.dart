import '../../../../core/network/dio_client.dart';
import '../models/service_detail_model.dart';

abstract class ServiceDetailRemoteDataSource {
  Future<ServiceDetailModel> fetchServiceDetails(String serviceId);
}

class ServiceDetailRemoteDataSourceImpl implements ServiceDetailRemoteDataSource {
  final DioClient dioClient;

  ServiceDetailRemoteDataSourceImpl({required this.dioClient});

  @override
  Future<ServiceDetailModel> fetchServiceDetails(String serviceId) async {
    final response = await dioClient.dio.get('/products/$serviceId');

    if (response.statusCode == 200) {
      return ServiceDetailModel.fromJson(response.data);
    } else {
      throw Exception("Failed to load service details from remote servers.");
    }
  }
}