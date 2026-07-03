import 'package:am5_home_services_clean_arch_bloc/features/booking/domain/usecases/confirm_booking_usecase.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'booking_event.dart';
import 'booking_state.dart';

class BookingBloc extends Bloc<BookingEvent, BookingState> {
  final ConfirmBookingUseCase confirmBookingUseCase;

  BookingBloc({required this.confirmBookingUseCase}) : super(const BookingState()) {
    on<SubmitBookingEvent>(_onSubmitBooking);
  }

  Future<void> _onSubmitBooking(SubmitBookingEvent event, Emitter<BookingState> emit) async {
    emit(state.copyWith(status: BookingStatus.loading));
    try {
      final isSuccess = await confirmBookingUseCase(event.bookingDetails);
      if (isSuccess) {
        emit(state.copyWith(status: BookingStatus.success));
      } else {
        emit(state.copyWith(status: BookingStatus.failure, errorMessage: "Booking verification failed."));
      }
    } catch (e) {
      emit(state.copyWith(status: BookingStatus.failure, errorMessage: e.toString()));
    }
  }
}