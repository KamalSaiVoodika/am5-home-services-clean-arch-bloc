import 'package:am5_home_services_clean_arch_bloc/core/presentation/no_internet_screen.dart';
import 'package:am5_home_services_clean_arch_bloc/features/cart/presentation/bloc/cart_bloc.dart';
import 'package:am5_home_services_clean_arch_bloc/features/cart/presentation/bloc/cart_event.dart';
import 'package:am5_home_services_clean_arch_bloc/features/service_detail/presentation/bloc/service_detail_bloc.dart';
import 'package:am5_home_services_clean_arch_bloc/features/service_detail/presentation/bloc/service_detail_event.dart';
import 'package:am5_home_services_clean_arch_bloc/features/service_detail/presentation/bloc/service_detail_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../../../../core/di/injection_container.dart';
import '../../../cart/domain/entities/cart_item_entity.dart';

class ServiceDetailPage extends StatefulWidget {
  final String serviceId;
  const ServiceDetailPage({super.key, required this.serviceId});

  @override
  State<ServiceDetailPage> createState() => _ServiceDetailPageState();
}

class _ServiceDetailPageState extends State<ServiceDetailPage> {
  late ServiceDetailBloc _detailBloc;

  @override
  void initState() {
    super.initState();
    _detailBloc = sl<ServiceDetailBloc>()..add(FetchServiceDetailEvent(widget.serviceId));
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => _detailBloc,
      child: Scaffold(
        appBar: AppBar(title: const Text('Service Details')),
        body: BlocBuilder<ServiceDetailBloc, ServiceDetailState>(
          builder: (context, state) {
            if (state.status == DetailStatus.loading || state.status == DetailStatus.initial) {
              return const Center(child: CircularProgressIndicator());
            }
            /* if (state.status == DetailStatus.failure) {
              return Center(child: Text(state.errorMessage));
            } */

            if (state.status == DetailStatus.failure) {
              if (state.errorMessage.contains('No Internet Connection')) {
                return NoInternetScreen(
                  onRetry: () {
                    context.read<ServiceDetailBloc>().add(FetchServiceDetailEvent(widget.serviceId));
                  },
                );
              }
              return Center(child: Text(state.errorMessage));
            }

            final data = state.details!;

            return Column(
              children: [
                Expanded(
                  child: SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Image Carousel Placeholder Frame
                        SizedBox(
                          height: 250,
                          child: PageView.builder(
                            itemCount: data.images.length,
                            itemBuilder: (ctx, idx) => CachedNetworkImage(
                              imageUrl: data.images[idx],
                              fit: BoxFit.cover,
                              width: double.infinity,
                              errorWidget: (_, __, ___) => const Icon(Icons.broken_image, size: 50),
                            ),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(16.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(data.name, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                              const SizedBox(height: 8),
                              Text(
                                '₹${data.price.toStringAsFixed(2)}',
                                style: const TextStyle(fontSize: 20, color: Colors.indigo, fontWeight: FontWeight.bold),
                              ),
                              const SizedBox(height: 8),
                              Row(
                                children: [
                                  const Icon(Icons.star, color: Colors.amber, size: 20),
                                  const SizedBox(width: 4),
                                  Text('${data.rating} • (${data.reviews.length} Verified Reviews)', style: const TextStyle(fontWeight: FontWeight.w600)),
                                ],
                              ),
                              const Padding(padding: EdgeInsets.symmetric(vertical: 12), child: Divider()),
                              const Text('Description', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                              const SizedBox(height: 6),
                              Text(data.description, style: TextStyle(color: Colors.grey[700], height: 1.4)),
                              const Padding(padding: EdgeInsets.symmetric(vertical: 12), child: Divider()),
                              const Text('Customer Reviews', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                              const SizedBox(height: 8),
                              _buildReviewsList(data),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                // Persistent Bottom Action Bar Layer
                _buildBottomActionBar(context, data),
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _buildReviewsList(dynamic data) {
    if (data.reviews.isEmpty) return const Text('No reviews for this service yet.');
    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: data.reviews.length,
      itemBuilder: (ctx, idx) {
        final review = data.reviews[idx];
        return Padding(
          padding: const EdgeInsets.only(bottom: 12.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(review.reviewerName, style: const TextStyle(fontWeight: FontWeight.bold)),
                  Row(
                    children: [
                      const Icon(Icons.star, color: Colors.amber, size: 14),
                      Text('${review.rating}', style: const TextStyle(fontSize: 12)),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 4),
              Text(review.comment, style: TextStyle(color: Colors.grey[600], fontSize: 13)),
            ],
          ),
        );
      },
    );
  }

  Widget _buildBottomActionBar(BuildContext context, dynamic data) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.05), blurRadius: 10, offset: const Offset(0, -2))],
      ),
      child: SafeArea(
        child: SizedBox(
          width: double.infinity,
          height: 48,
          child: ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.indigo,
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
            ),
            onPressed: () {
              final cartItem = CartItemEntity(id: data.id, name: data.name, price: data.price, quantity: 1);
              // Dispatches the item across dependency scopes to the Cart Box cache
              sl<CartBloc>().add(AddToCartEvent(cartItem));

              ScaffoldMessenger.of(
                context,
              ).showSnackBar(SnackBar(content: Text('${data.name} added to cart!'), backgroundColor: Colors.green, duration: const Duration(seconds: 2)));
            },
            child: const Text('Add to Cart', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
          ),
        ),
      ),
    );
  }
}
