import '../../domain/entities/home_data_entity.dart';

class PopularServiceModel extends PopularServiceEntity {
  const PopularServiceModel({required super.id, required super.name, required super.price, required super.rating, required super.image});

  factory PopularServiceModel.fromJson(Map<String, dynamic> json) {
    return PopularServiceModel(
      id: json['id'].toString(),
      name: json['title'] ?? '',
      price: (json['price'] as num).toDouble(),
      rating: (json['rating'] as num?)?.toDouble() ?? 0.0,
      image: (json['images'] as List?)?.isNotEmpty == true ? json['images'][0] : '',
    );
  }
}

class HomeDataModel extends HomeDataEntity {
  const HomeDataModel({required super.currentAddress, required super.categories, required super.bannerUrls, required super.popularServices});

  factory HomeDataModel.fromJson(Map<String, dynamic> json, String cachedAddress) {
    var popularRaw = json['products'] as List? ?? [];
    List<PopularServiceModel> popularList = popularRaw
        .take(5) // Extract top 5 popular services
        .map((item) => PopularServiceModel.fromJson(item))
        .toList();

    return HomeDataModel(
      currentAddress: cachedAddress,
      categories: const ['AC Repair', 'Cleaning', 'Plumbing', 'Electrician', 'Salon', 'Painting'],
      bannerUrls: const ['https://images.unsplash.com/photo-1621905251189-08b45d6a269e?q=80&w=600', 'https://images.unsplash.com/photo-1581578731548-c64695cc6952?q=80&w=600'],
      popularServices: popularList,
    );
  }
}
