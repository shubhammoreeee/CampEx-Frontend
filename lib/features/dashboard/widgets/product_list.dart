import 'package:first_app/features/dashboard/screens/most_popular_all_screen.dart';
import 'package:first_app/features/dashboard/widgets/filter_chips.dart';
import 'package:first_app/features/dashboard/widgets/product_card.dart';
import 'package:first_app/features/dashboard/widgets/product_data.dart';
import 'package:flutter/material.dart';

class MostPopularSection extends StatefulWidget {
  const MostPopularSection({super.key});

  @override
  State<MostPopularSection> createState() => _MostPopularSectionState();
}

class _MostPopularSectionState extends State<MostPopularSection> {
  String selectedFilter = "All";
  final List<String> filters = ["All", "Sofa", "Chair", "Table", "Kitchen", "Lamp", "Cupboard", "Vase", "Others"];

  @override
  Widget build(BuildContext context) {
    // Filter products
    final filteredProducts = selectedFilter == "All" 
        ? products 
        : products.where((p) => p["category"] == selectedFilter).toList();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [

        // HEADER
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              "Most Popular",
              style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const MostPopularAllScreen()),
                );
              },
              child: Text(
                "See All",
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Theme.of(context).colorScheme.onSurface,
                ),
              ),
            ),
          ],
        ),

        const SizedBox(height: 8),

        // FILTERS
        FilterChipsWidget(
          filters: filters,
          selectedFilter: selectedFilter,
          onSelected: (filter) {
            setState(() {
              selectedFilter = filter;
            });
          },
        ),

        const SizedBox(height: 8),

        // GRID
        GridView.builder(
          itemCount: filteredProducts.length,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            mainAxisSpacing: 12,
            crossAxisSpacing: 10,
            childAspectRatio: 0.72,
          ),
          itemBuilder: (context, index) {
            return ProductCard(product: filteredProducts[index]);
          },
        ),
      ],
    );
  }
}