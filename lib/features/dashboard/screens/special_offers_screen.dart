import 'package:first_app/features/dashboard/widgets/offer_banner.dart';
import 'package:flutter/material.dart';

class SpecialOffersScreen extends StatelessWidget {
  const SpecialOffersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final List<Map<String, dynamic>> offers = [
// ... (rest of offers remains same)
      {
        "title": "20%",
        "subtitle": "Black Friday",
        "desc": "Get discount for every order, only valid for today",
        "image": "https://pngimg.com/uploads/armchair/armchair_PNG7035.png",
        "color": const Color.fromARGB(255, 224, 223, 211),
      },
    ];

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: isDark ? Colors.white : Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          "Special Offers",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.more_horiz_outlined),
            onPressed: () {},
          ),
        ],
        centerTitle: false,
        elevation: 0,
        backgroundColor: Colors.transparent,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        itemCount: offers.length,
        itemBuilder: (context, index) {
          return Padding(
            padding: const EdgeInsets.only(bottom: 20),
            child: OfferCard(offer: offers[index]),
          );
        },
      ),
    );
  }
}
