import '../../../../core/network/dio_client.dart';
import '../models/service_model.dart';

abstract class ServiceRemoteDataSource {
  Future<List<ServiceModel>> getServices({
    required int limit,
    required int skip,
    String? searchQuery,
    String? category,
  });
}

class ServiceRemoteDataSourceImpl implements ServiceRemoteDataSource {
  final DioClient dioClient;

  ServiceRemoteDataSourceImpl({required this.dioClient});

  @override
  Future<List<ServiceModel>> getServices({
    required int limit,
    required int skip,
    String? searchQuery,
    String? category,
  }) async {
    String path = '/products';
    final Map<String, dynamic> queryParams = {
      'limit': limit,
      'skip': skip,
    };

    if (category != null && category.isNotEmpty && category != 'All') {
      path = '/products/category/$category';
    } else if (searchQuery != null && searchQuery.isNotEmpty) {
      path = '/products/search';
      queryParams['q'] = searchQuery;
    }

    final response = await dioClient.dio.get(path, queryParameters: queryParams);

    if (response.statusCode == 200) {
      final List products = response.data['products'] ?? [];
      return products.map((json) => ServiceModel.fromJson(json)).toList();
    } else {
      throw Exception("Failed to load home services from server.");
    }
  }
}