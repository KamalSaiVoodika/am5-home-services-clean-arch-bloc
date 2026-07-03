import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

class ShimmerGridOrList extends StatelessWidget {
  const ShimmerGridOrList({super.key});

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: Colors.grey[300]!,
      highlightColor: Colors.grey[100]!,
      child: ListView.builder(
        itemCount: 5,
        padding: const EdgeInsets.all(16),
        itemBuilder: (_, _) => Card(
          margin: const EdgeInsets.only(bottom: 16),
          child: Container(height: 90, color: Colors.white),
        ),
      ),
    );
  }
}