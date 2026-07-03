import 'package:equatable/equatable.dart';
import '../../../cart/domain/entities/cart_item_entity.dart';

class BookingRequestEntity extends Equatable {
  final String date;
  final String timeSlot;
  final String address;
  final List<CartItemEntity> items;

  const BookingRequestEntity({required this.date, required this.timeSlot, required this.address, required this.items});

  @override
  List<Object?> get props => [date, timeSlot, address, items];
}
