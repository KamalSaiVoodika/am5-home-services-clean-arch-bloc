import '../entities/booking_request_entity.dart';

abstract class BookingRepository {
  Future<bool> confirmBooking(BookingRequestEntity booking);
}