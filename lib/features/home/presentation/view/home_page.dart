import 'package:am5_home_services_clean_arch_bloc/core/presentation/no_internet_screen.dart';
import 'package:am5_home_services_clean_arch_bloc/features/cart/presentation/bloc/cart_bloc.dart';
import 'package:am5_home_services_clean_arch_bloc/features/cart/presentation/bloc/cart_state.dart';
import 'package:am5_home_services_clean_arch_bloc/features/cart/presentation/view/cart_screen_view.dart';
import 'package:am5_home_services_clean_arch_bloc/features/home/presentation/bloc/home_bloc.dart';
import 'package:am5_home_services_clean_arch_bloc/features/home/presentation/bloc/home_event.dart';
import 'package:am5_home_services_clean_arch_bloc/features/home/presentation/bloc/home_state.dart';
import 'package:am5_home_services_clean_arch_bloc/features/service/presentation/view/service_view.dart';
import 'package:am5_home_services_clean_arch_bloc/features/service_detail/presentation/view/service_detail_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:cached_network_image/cached_network_image.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        title: BlocBuilder<HomeBloc, HomeState>(
          builder: (context, state) {
            final address = state.data?.currentAddress ?? 'Loading Address...';
            return Row(
              children: [
                const Icon(Icons.location_on, color: Colors.indigo),
                const SizedBox(width: 8),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'YOUR LOCATION',
                        style: TextStyle(fontSize: 10, color: Colors.grey, fontWeight: FontWeight.bold),
                      ),
                      Text(
                        address,
                        style: const TextStyle(fontSize: 14, color: Colors.black, fontWeight: FontWeight.w600),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
              ],
            );
          },
        ),
        actions: [
          BlocBuilder<CartBloc, CartState>(
            builder: (context, cartState) {
              final int totalItemsCount = cartState.items.fold(0, (sum, item) => sum + item.quantity);

              return Padding(
                padding: const EdgeInsets.only(right: 12.0),
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    IconButton(
                      icon: const Icon(Icons.shopping_cart_outlined, color: Colors.indigo, size: 28),
                      onPressed: () {
                        Navigator.push(context, MaterialPageRoute(builder: (_) => const CartPage()));
                      },
                    ),
                    if (totalItemsCount > 0)
                      Positioned(
                        right: 4,
                        top: 4,
                        child: Container(
                          padding: const EdgeInsets.all(4),
                          decoration: const BoxDecoration(color: Colors.red, shape: BoxShape.circle),
                          constraints: const BoxConstraints(minWidth: 18, minHeight: 18),
                          child: Text(
                            '$totalItemsCount',
                            style: const TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold),
                            textAlign: TextAlign.center,
                          ),
                        ),
                      ),
                  ],
                ),
              );
            },
          ),
        ],
      ),
      body: BlocBuilder<HomeBloc, HomeState>(
        builder: (context, state) {
          if (state.status == HomeStatus.loading || state.status == HomeStatus.initial) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state.status == HomeStatus.failure) {
            if (state.errorMessage.contains('No Internet Connection')) {
              return NoInternetScreen(
                onRetry: () {
                  context.read<HomeBloc>().add(const FetchHomeDataEvent());
                },
              );
            }
            return Center(child: Text(state.errorMessage));
          }

          final dashboard = state.data!;

          return RefreshIndicator(
            onRefresh: () async {
              context.read<HomeBloc>().add(const FetchHomeDataEvent());
            },
            child: ListView(
              physics: const AlwaysScrollableScrollPhysics(),
              children: [
                // 1. Search Bar Field Component
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: GestureDetector(
                    onTap: () {
                      Navigator.push(context, MaterialPageRoute(builder: (_) => const ServiceListPage()));
                    },
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                      decoration: BoxDecoration(
                        color: Colors.grey[100],
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: Colors.grey[300]!),
                      ),
                      child: const Row(
                        children: [
                          Icon(Icons.search, color: Colors.grey),
                          SizedBox(width: 12),
                          Expanded(
                            child: Text(
                              'Search for AC Repair, Cleaning, Plumbing...',
                              style: TextStyle(color: Colors.grey),
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),

                SizedBox(
                  height: 160,
                  child: PageView.builder(
                    itemCount: dashboard.bannerUrls.length,
                    itemBuilder: (context, index) => Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16.0),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(16),
                        child: CachedNetworkImage(imageUrl: dashboard.bannerUrls[index], fit: BoxFit.cover, width: double.infinity),
                      ),
                    ),
                  ),
                ),

                const Padding(
                  padding: EdgeInsets.only(left: 16.0, right: 16.0, top: 24.0, bottom: 12.0),
                  child: Text('Service Categories', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                ),
                GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 3, crossAxisSpacing: 12, mainAxisSpacing: 12, childAspectRatio: 0.95),
                  itemCount: dashboard.categories.length,
                  itemBuilder: (context, index) {
                    final catName = dashboard.categories[index];
                    return _CategoryGridTile(categoryName: catName);
                  },
                ),

                const Padding(
                  padding: EdgeInsets.only(left: 16.0, right: 16.0, top: 28.0, bottom: 12.0),
                  child: Text('Popular Services Today', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                ),
                SizedBox(
                  height: 190,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    padding: const EdgeInsets.only(left: 16),
                    itemCount: dashboard.popularServices.length,
                    itemBuilder: (context, index) {
                      final item = dashboard.popularServices[index];
                      return GestureDetector(
                        onTap: () {
                          Navigator.push(context, MaterialPageRoute(builder: (_) => ServiceDetailPage(serviceId: item.id)));
                        },
                        child: Container(
                          width: 140,
                          margin: const EdgeInsets.only(right: 12),
                          child: Card(
                            elevation: 1,
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                ClipRRect(
                                  borderRadius: const BorderRadius.only(topLeft: Radius.circular(12), topRight: Radius.circular(12)),
                                  child: CachedNetworkImage(
                                    imageUrl: item.image,
                                    height: 90,
                                    width: double.infinity,
                                    fit: BoxFit.cover,
                                    errorWidget: (_, _, _) => const Icon(Icons.broken_image),
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        item.name,
                                        style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                      const SizedBox(height: 2),
                                      Text(
                                        '₹${item.price.toStringAsFixed(2)}',
                                        style: const TextStyle(color: Colors.indigo, fontWeight: FontWeight.w600, fontSize: 12),
                                      ),
                                      Row(
                                        children: [
                                          const Icon(Icons.star, color: Colors.amber, size: 12),
                                          const SizedBox(width: 2),
                                          Text('${item.rating}', style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold)),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),
                const SizedBox(height: 32),
              ],
            ),
          );
        },
      ),
    );
  }
}

// Keeping your sub-widgets unchanged below...
class _CategoryGridTile extends StatelessWidget {
  final String categoryName;
  const _CategoryGridTile({required this.categoryName});

  IconData _getIconForCategory(String name) {
    switch (name) {
      case 'AC Repair':
        return Icons.ac_unit_rounded;
      case 'Cleaning':
        return Icons.cleaning_services_rounded;
      case 'Plumbing':
        return Icons.plumbing_rounded;
      case 'Electrician':
        return Icons.electrical_services_rounded;
      case 'Salon':
        return Icons.face_retouching_natural_rounded;
      case 'Painting':
        return Icons.format_paint_rounded;
      default:
        return Icons.construction_rounded;
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(context, MaterialPageRoute(builder: (_) => const ServiceListPage()));
      },
      child: Container(
        decoration: BoxDecoration(color: Colors.indigo[50]?.withValues(alpha: 0.6), borderRadius: BorderRadius.circular(16)),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircleAvatar(
              radius: 24,
              backgroundColor: Colors.indigo[100],
              child: Icon(_getIconForCategory(categoryName), color: Colors.indigo, size: 24),
            ),
            const SizedBox(height: 8),
            Text(
              categoryName,
              style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: Colors.black87),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
