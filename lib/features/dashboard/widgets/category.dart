import 'package:first_app/features/dashboard/widgets/category_item.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class CategorySection extends StatelessWidget {
  const CategorySection({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> categories = [
      {"icon": Icons.weekend, "name": "Sofa"},
      {"icon": Icons.chair, "name": "Chair"},
      {"icon": Icons.table_bar, "name": "Table"},
      {"icon": Icons.kitchen, "name": "Kitchen"},
      {"icon": Icons.light, "name": "Lamp"},
      {"icon": Icons.inventory_2, "name": "Cupboard"},
      {"icon": Icons.local_florist, "name": "Vase"},
      {"icon": Icons.more_horiz, "name": "Others"},
    ];

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 16),
      child: GridView.builder(
        itemCount: categories.length,
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 4, 
          mainAxisSpacing: 16,
          crossAxisSpacing: 10,
          childAspectRatio: 0.75,
        ),
        itemBuilder: (context, index) {
          final item = categories[index];

          return CategoryItem(
            icon: item["icon"],
            name: item["name"],
          );
        },
      ),
    );
  }
}