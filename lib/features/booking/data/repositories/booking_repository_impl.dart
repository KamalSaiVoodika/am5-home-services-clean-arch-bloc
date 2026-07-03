import '../../domain/entities/booking_request_entity.dart';
import '../../domain/repositories/booking_repository.dart';
import '../datasources/booking_remote_data_source.dart';
import '../models/booking_request_model.dart';

class BookingRepositoryImpl implements BookingRepository {
  final BookingRemoteDataSource remoteDataSource;

  BookingRepositoryImpl(this.remoteDataSource);

  @override
  Future<bool> confirmBooking(BookingRequestEntity booking) async {
    final model = BookingRequestModel(
      date: booking.date,
      timeSlot: booking.timeSlot,
      address: booking.address,
      items: booking.items,
    );
    return await remoteDataSource.postBooking(model);
  }
}