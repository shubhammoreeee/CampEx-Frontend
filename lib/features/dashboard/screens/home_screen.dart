import 'package:first_app/features/dashboard/widgets/category.dart';
import 'package:first_app/features/dashboard/widgets/header.dart';
import 'package:first_app/features/dashboard/widgets/offer.dart';
import 'package:first_app/features/dashboard/widgets/product_list.dart';
import 'package:first_app/features/dashboard/widgets/search_bar.dart';
import 'package:flutter/material.dart';
import 'package:first_app/features/dashboard/screens/search_screen.dart';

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

              Hero(
                tag: 'search_bar',
                child: Material(
                  type: MaterialType.transparency,
                  child: SearchBarWidget(
                    readOnly: true,
                    onTap: () {
                      Navigator.push(
                        context,
                        PageRouteBuilder(
                          pageBuilder: (context, animation, secondaryAnimation) => const SearchScreen(),
                          transitionsBuilder: (context, animation, secondaryAnimation, child) {
                            return FadeTransition(opacity: animation, child: child);
                          },
                          transitionDuration: const Duration(milliseconds: 200),
                        ),
                      );
                    },
                    onFilterTap: () {
                      print("Open filter");
                    },
                  ),
                ),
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
