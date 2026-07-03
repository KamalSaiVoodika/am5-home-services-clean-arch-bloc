import 'package:equatable/equatable.dart';
import 'review_entity.dart';

class ServiceDetailEntity extends Equatable {
  final String id;
  final String name;
  final String description;
  final double price;
  final double rating;
  final String category;
  final List<String> images;
  final List<ReviewEntity> reviews;

  const ServiceDetailEntity({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.rating,
    required this.category,
    required this.images,
    required this.reviews,
  });

  @override
  List<Object?> get props => [id, name, description, price, rating, category, images, reviews];
}