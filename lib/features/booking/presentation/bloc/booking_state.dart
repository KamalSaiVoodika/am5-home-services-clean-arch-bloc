import 'package:equatable/equatable.dart';

enum BookingStatus { initial, loading, success, failure }

class BookingState extends Equatable {
  final BookingStatus status;
  final String errorMessage;

  const BookingState({this.status = BookingStatus.initial, this.errorMessage = ''});

  BookingState copyWith({BookingStatus? status, String? errorMessage}) {
    return BookingState(status: status ?? this.status, errorMessage: errorMessage ?? this.errorMessage);
  }

  @override
  List<Object?> get props => [status, errorMessage];
}
