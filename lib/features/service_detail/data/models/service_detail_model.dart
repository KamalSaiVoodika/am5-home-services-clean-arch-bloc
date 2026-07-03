import '../../domain/entities/service_detail_entity.dart';
import 'review_model.dart';

class ServiceDetailModel extends ServiceDetailEntity {
  const ServiceDetailModel({
    required super.id,
    required super.name,
    required super.description,
    required super.price,
    required super.rating,
    required super.category,
    required super.images,
    required super.reviews,
  });

  factory ServiceDetailModel.fromJson(Map<String, dynamic> json) {
    var rawReviews = json['reviews'] as List? ?? [];
    List<ReviewModel> reviewModels = rawReviews.map((r) => ReviewModel.fromJson(r)).toList();

    return ServiceDetailModel(
      id: json['id'].toString(),
      name: json['title'] ?? '',
      description: json['description'] ?? '',
      price: (json['price'] as num).toDouble(),
      rating: (json['rating'] as num?)?.toDouble() ?? 0.0,
      category: json['category'] ?? '',
      images: List<String>.from(json['images'] ?? []),
      reviews: reviewModels,
    );
  }
}
