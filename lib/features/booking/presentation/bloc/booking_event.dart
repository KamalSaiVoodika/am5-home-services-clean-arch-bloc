import 'package:am5_home_services_clean_arch_bloc/features/booking/domain/entities/booking_request_entity.dart';
import 'package:equatable/equatable.dart';

abstract class BookingEvent extends Equatable {
  const BookingEvent();
  @override
  List<Object?> get props => [];
}

class SubmitBookingEvent extends BookingEvent {
  final BookingRequestEntity bookingDetails;

  const SubmitBookingEvent(this.bookingDetails);

  @override
  List<Object?> get props => [bookingDetails];
}