import 'package:am5_home_services_clean_arch_bloc/features/booking/presentation/view/booking_screen.view.dart';
import 'package:am5_home_services_clean_arch_bloc/features/cart/presentation/bloc/cart_bloc.dart';
import 'package:am5_home_services_clean_arch_bloc/features/cart/presentation/bloc/cart_event.dart';
import 'package:am5_home_services_clean_arch_bloc/features/cart/presentation/bloc/cart_state.dart';
import 'package:am5_home_services_clean_arch_bloc/features/cart/presentation/widgets/empty_cart_view.dart';
import 'package:am5_home_services_clean_arch_bloc/features/cart/presentation/widgets/order_summary_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CartPage extends StatefulWidget {
  const CartPage({super.key});

  @override
  State<CartPage> createState() => _CartPageState();
}

class _CartPageState extends State<CartPage> {
  @override
  void initState() {
    super.initState();
    context.read<CartBloc>().add(const LoadCartEvent());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Your Cart', style: TextStyle(fontWeight: FontWeight.bold)),
        centerTitle: true,
        elevation: 0,
      ),
      body: BlocBuilder<CartBloc, CartState>(
        builder: (context, state) {
          if (state.status == CartStatus.loading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state.items.isEmpty) {
            return const EmptyCartView();
          }

          // Calculation Breakdown
          double subtotal = state.items.fold(0, (sum, item) => sum + (item.price * item.quantity));
          double platformFee = subtotal > 0 ? 2.50 : 0.0;
          double tax = subtotal * 0.08; // 8% standard service tax
          double grandTotal = subtotal + platformFee + tax;

          return Column(
            children: [
              Expanded(
                child: ListView.separated(
                  padding: const EdgeInsets.all(16.0),
                  itemCount: state.items.length,
                  separatorBuilder: (_, _) => const SizedBox(height: 12),
                  itemBuilder: (context, index) {
                    final item = state.items[index];
                    return Card(
                      elevation: 1,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      child: Padding(
                        padding: const EdgeInsets.all(12.0),
                        child: Row(
                          children: [
                            Container(
                              width: 60,
                              height: 60,
                              decoration: BoxDecoration(color: Colors.indigo[50], borderRadius: BorderRadius.circular(8)),
                              child: const Icon(Icons.build_circle_outlined, color: Colors.indigo, size: 32),
                            ),
                            const SizedBox(width: 16),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    item.name,
                                    style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    '\$${item.price.toStringAsFixed(2)}',
                                    style: TextStyle(color: Colors.grey[700], fontWeight: FontWeight.w600),
                                  ),
                                ],
                              ),
                            ),
                            Row(
                              children: [
                                IconButton(
                                  onPressed: () {
                                    context.read<CartBloc>().add(UpdateQuantityEvent(item.id, -1));
                                  },
                                  icon: Icon(item.quantity == 1 ? Icons.delete_outline : Icons.remove_circle_outline),
                                  color: item.quantity == 1 ? Colors.red : Colors.indigo,
                                ),
                                Text('${item.quantity}', style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                                IconButton(
                                  onPressed: () {
                                    context.read<CartBloc>().add(UpdateQuantityEvent(item.id, 1));
                                  },
                                  icon: const Icon(Icons.add_circle_outline),
                                  color: Colors.indigo,
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
              OrderSummaryCard(
                subtotal: subtotal,
                platformFee: platformFee,
                tax: tax,
                grandTotal: grandTotal,
                onProceed: () {
                  Navigator.push(context, MaterialPageRoute(builder: (_) => BookingPage(checkoutItems: state.items)));
                },
              ),
            ],
          );
        },
      ),
    );
  }
}
