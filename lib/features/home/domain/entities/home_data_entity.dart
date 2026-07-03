import 'package:equatable/equatable.dart';

class PopularServiceEntity extends Equatable {
  final String id;
  final String name;
  final double price;
  final double rating;
  final String image;

  const PopularServiceEntity({
    required this.id,
    required this.name,
    required this.price,
    required this.rating,
    required this.image,
  });

  @override
  List<Object?> get props => [id, name, price, rating, image];
}

class HomeDataEntity extends Equatable {
  final String currentAddress;
  final List<String> categories;
  final List<String> bannerUrls;
  final List<PopularServiceEntity> popularServices;

  const HomeDataEntity({
    required this.currentAddress,
    required this.categories,
    required this.bannerUrls,
    required this.popularServices,
  });

  @override
  List<Object?> get props => [currentAddress, categories, bannerUrls, popularServices];
}