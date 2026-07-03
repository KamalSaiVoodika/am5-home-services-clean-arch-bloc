import 'package:am5_home_services_clean_arch_bloc/features/booking/presentation/bloc/booking_bloc.dart';
import 'package:am5_home_services_clean_arch_bloc/features/booking/presentation/bloc/booking_event.dart';
import 'package:am5_home_services_clean_arch_bloc/features/booking/presentation/bloc/booking_state.dart';
import 'package:am5_home_services_clean_arch_bloc/features/booking/presentation/view/booking_success_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/di/injection_container.dart';
import '../../../cart/domain/entities/cart_item_entity.dart';
import '../../domain/entities/booking_request_entity.dart';

class BookingPage extends StatefulWidget {
  final List<CartItemEntity> checkoutItems;

  const BookingPage({super.key, required this.checkoutItems});

  @override
  State<BookingPage> createState() => _BookingPageState();
}

class _BookingPageState extends State<BookingPage> {
  final _formKey = GlobalKey<FormState>();
  final _addressController = TextEditingController();
  String _selectedDate = "Select Date";
  String _selectedTimeSlot = "Select Time Slot";

  @override
  void dispose() {
    _addressController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => sl<BookingBloc>(),
      child: Scaffold(
        appBar: AppBar(title: const Text("Schedule Booking")),
        body: BlocConsumer<BookingBloc, BookingState>(
          listener: (context, state) {
            if (state.status == BookingStatus.success) {
              Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (_) => const BookingSuccessPage()), (route) => route.isFirst);
            } else if (state.status == BookingStatus.failure) {
              ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(state.errorMessage), backgroundColor: Colors.red));
            }
          },
          builder: (context, state) {
            return Form(
              key: _formKey,
              child: ListView(
                padding: const EdgeInsets.all(16.0),
                children: [
                  ListTile(
                    title: Text(_selectedDate),
                    trailing: const Icon(Icons.calendar_today, color: Colors.indigo),
                    onTap: () async {
                      DateTime? picked = await showDatePicker(
                        context: context,
                        initialDate: DateTime.now(),
                        firstDate: DateTime.now(),
                        lastDate: DateTime.now().add(const Duration(days: 14)),
                      );
                      if (picked != null) {
                        setState(() => _selectedDate = picked.toString().split(' ')[0]);
                      }
                    },
                  ),
                  const Divider(),
                  ListTile(
                    title: Text(_selectedTimeSlot),
                    trailing: const Icon(Icons.access_time, color: Colors.indigo),
                    onTap: () {
                      _showTimeSlotPicker(context);
                    },
                  ),
                  const Divider(),
                  const SizedBox(height: 16),
                  TextFormField(
                    controller: _addressController,
                    maxLines: 3,
                    decoration: InputDecoration(
                      labelText: "Delivery Address",
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                    ),
                    validator: (val) => val == null || val.isEmpty ? "Please enter your valid address" : null,
                  ),
                  const SizedBox(height: 32),
                  state.status == BookingStatus.loading
                      ? const Center(child: CircularProgressIndicator())
                      : ElevatedButton(
                          style: ElevatedButton.styleFrom(padding: const EdgeInsets.symmetric(vertical: 14), backgroundColor: Colors.indigo, foregroundColor: Colors.white),
                          onPressed: () {
                            if (_selectedDate == "Select Date" || _selectedTimeSlot == "Select Time Slot") {
                              ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Please select a valid date and time slot.")));
                              return;
                            }
                            if (_formKey.currentState!.validate()) {
                              final booking = BookingRequestEntity(date: _selectedDate, timeSlot: _selectedTimeSlot, address: _addressController.text, items: widget.checkoutItems);
                              context.read<BookingBloc>().add(SubmitBookingEvent(booking));
                            }
                          },
                          child: const Text("Confirm & Complete Booking", style: TextStyle(fontSize: 16)),
                        ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  void _showTimeSlotPicker(BuildContext context) {
    final slots = ["09:00 AM - 12:00 PM", "12:00 PM - 03:00 PM", "03:00 PM - 06:00 PM", "06:00 PM - 09:00 PM"];
    showModalBottomSheet(
      context: context,
      builder: (_) => ListView.builder(
        shrinkWrap: true,
        itemCount: slots.length,
        itemBuilder: (_, i) => ListTile(
          title: Text(slots[i]),
          onTap: () {
            setState(() => _selectedTimeSlot = slots[i]);
            Navigator.pop(context);
          },
        ),
      ),
    );
  }
}
