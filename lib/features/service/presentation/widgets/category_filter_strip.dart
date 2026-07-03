import 'package:am5_home_services_clean_arch_bloc/features/service/presentation/bloc/service_bloc.dart';
import 'package:am5_home_services_clean_arch_bloc/features/service/presentation/bloc/service_event.dart';
import 'package:am5_home_services_clean_arch_bloc/features/service/presentation/bloc/service_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CategoryFilterStrip extends StatelessWidget {
  const CategoryFilterStrip({super.key});

  @override
  Widget build(BuildContext context) {
    final categories = ['All', 'beauty', 'fragrances', 'furniture', 'groceries']; // Example real Category slugs matching API data
    return BlocBuilder<ServiceBloc, ServiceState>(
      builder: (context, state) {
        return SizedBox(
          height: 50,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 12),
            itemCount: categories.length,
            itemBuilder: (context, index) {
              final cat = categories[index];
              final isSelected = state.selectedCategory == cat;
              return Padding(
                padding: const EdgeInsets.symmetric(horizontal: 4.0),
                child: ChoiceChip(
                  label: Text(cat.toUpperCase()),
                  selected: isSelected,
                  onSelected: (_) {
                    context.read<ServiceBloc>().add(ChangeCategoryFilterEvent(cat));
                  },
                ),
              );
            },
          ),
        );
      },
    );
  }
}