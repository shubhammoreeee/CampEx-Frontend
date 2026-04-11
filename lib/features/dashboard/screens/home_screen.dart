import 'package:first_app/features/dashboard/widgets/category.dart';
import 'package:first_app/features/dashboard/widgets/header.dart';
import 'package:first_app/features/dashboard/widgets/offer.dart';
import 'package:first_app/features/dashboard/widgets/product_list.dart';
import 'package:first_app/features/dashboard/widgets/search_bar.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
  titleSpacing: 0, // important for alignment
  title: HeaderWidget(
    name: "Andrew Ainsley",
    greeting: "Good Morning 👋",
    imageUrl: "https://pngimg.com/uploads/armchair/armchair_PNG7035.png",
  ),
),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SearchBarWidget(
  onChanged: (value) {
    print("Search: $value");
  },
  onFilterTap: () {
    print("Open filter");
  },
),
SpecialOffersSection(),
CategorySection(),
MostPopularSection(),
            ],
          )
        ),
        ),
      ),
    );
  }
}
