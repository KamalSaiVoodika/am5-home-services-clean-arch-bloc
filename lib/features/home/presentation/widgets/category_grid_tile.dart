import 'package:am5_home_services_clean_arch_bloc/features/service/presentation/view/service_view.dart';
import 'package:flutter/material.dart';

class CategoryGridTile extends StatelessWidget {
  final String categoryName;

  const CategoryGridTile({super.key, required this.categoryName});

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
