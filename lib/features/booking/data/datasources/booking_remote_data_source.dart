import '../../../../core/network/dio_client.dart';
import '../models/booking_request_model.dart';

abstract class BookingRemoteDataSource {
  Future<bool> postBooking(BookingRequestModel model);
}

class BookingRemoteDataSourceImpl implements BookingRemoteDataSource {
  final DioClient dioClient;

  BookingRemoteDataSourceImpl(this.dioClient);

  @override
  Future<bool> postBooking(BookingRequestModel model) async {
    try {
      final response = await dioClient.dio.post('/posts/add', data: {'title': 'App Service Booking - ${model.date}', 'userId': 1, 'body': model.toJson()});
      return response.statusCode == 200 || response.statusCode == 201;
    } catch (e) {
      throw Exception("Failed to send booking to server: $e");
    }
  }
}
