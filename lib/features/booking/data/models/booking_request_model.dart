import '../../domain/entities/booking_request_entity.dart';
import '../../../cart/data/models/cart_item_model.dart';

class BookingRequestModel extends BookingRequestEntity {
  const BookingRequestModel({
    required super.date,
    required super.timeSlot,
    required super.address,
    required super.items,
  });

  Map<String, dynamic> toJson() {
    return {
      'date': date,
      'time_slot': timeSlot,
      'address': address,
      'items': items.map((e) => CartItemModel(
        id: e.id, 
        name: e.name, 
        price: e.price, 
        quantity: e.quantity,
      ).toJson()).toList(),
    };
  }
}