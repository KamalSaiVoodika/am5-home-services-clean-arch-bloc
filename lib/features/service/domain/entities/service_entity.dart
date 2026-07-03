import 'package:equatable/equatable.dart';

class ServiceEntity extends Equatable {
  final String id;
  final String name;
  final String description;
  final double price;
  final double rating;
  final String category;
  final List<String> images;

  const ServiceEntity({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.rating,
    required this.category,
    required this.images,
  });

  @override
  List<Object?> get props => [id, name, description, price, rating, category, images];
}