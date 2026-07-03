import '../entities/booking_request_entity.dart';
import '../repositories/booking_repository.dart';

class ConfirmBookingUseCase {
  final BookingRepository repository;

  ConfirmBookingUseCase(this.repository);

  Future<bool> call(BookingRequestEntity booking) async {
    return await repository.confirmBooking(booking);
  }
}
