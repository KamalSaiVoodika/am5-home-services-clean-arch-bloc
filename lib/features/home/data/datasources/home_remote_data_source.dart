import '../../../../core/network/dio_client.dart';

abstract class HomeRemoteDataSource {
  Future<Map<String, dynamic>> fetchHomeRawLayout();
}

class HomeRemoteDataSourceImpl implements HomeRemoteDataSource {
  final DioClient dioClient;

  HomeRemoteDataSourceImpl({required this.dioClient});

  @override
  Future<Map<String, dynamic>> fetchHomeRawLayout() async {
    // Fetch products to populate the "Popular Services" section
    final response = await dioClient.dio.get('/products?limit=5');
    if (response.statusCode == 200) {
      return response.data;
    } else {
      throw Exception("Failed to load layout endpoints from core API server.");
    }
  }
}