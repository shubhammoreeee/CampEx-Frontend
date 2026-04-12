import 'dart:async';
import 'package:first_app/features/dashboard/screens/special_offers_screen.dart';
import 'package:first_app/features/dashboard/widgets/offer_banner.dart';
import 'package:flutter/material.dart';

class SpecialOffersSection extends StatefulWidget {
  const SpecialOffersSection({super.key});

  @override
  State<SpecialOffersSection> createState() => _SpecialOffersSectionState();
}

class _SpecialOffersSectionState extends State<SpecialOffersSection> {
  final PageController _controller = PageController(initialPage: 1000);
  int currentPage = 0;
  late Timer _timer;

  final List<Map<String, dynamic>> offers = [
    {
      "title": "25%",
      "subtitle": "Today's Special!",
      "desc": "Get discount for every order",
      "image": "https://pngimg.com/uploads/armchair/armchair_PNG7035.png",
      "color": const Color.fromARGB(255, 230, 230, 230),
    },
    {
      "title": "40%",
      "subtitle": "Mega Sale!",
      "desc": "Limited time offer",
      "image": "https://pngimg.com/uploads/armchair/armchair_PNG7033.png",
      "color": const Color.fromARGB(255, 228, 243, 255),
    },
    {
      "title": "25%",
      "subtitle": "Today's Special!",
      "desc": "Get discount for every order",
      "image": "https://pngimg.com/uploads/armchair/armchair_PNG7040.png",
      "color": const Color.fromARGB(255, 255, 238, 249),
    },
    {
      "title": "40%",
      "subtitle": "Mega Sale!",
      "desc": "Limited time offer",
      "image": "https://pngimg.com/uploads/armchair/armchair_PNG7043.png",
      "color": const Color.fromARGB(255, 224, 223, 211),
    },
  ];

  @override
  void initState() {
    super.initState();
    _startAutoScroll();
  }

  void _startAutoScroll() {
    _timer = Timer.periodic(const Duration(seconds: 4), (timer) {
      if (!_controller.hasClients) return;

      final nextPage =
          (_controller.page ?? _controller.initialPage).toInt() + 1;

      _controller.animateToPage(
        nextPage,
        duration: const Duration(milliseconds: 500),
        curve: Curves.easeInOut,
      );
    });
  }

  @override
  void dispose() {
    _timer.cancel();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [

        // HEADER
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              "Special Offers",
              style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const SpecialOffersScreen()),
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

        // SLIDER
        SizedBox(
          height: 160,
          child: PageView.builder(
            controller: _controller,
            physics: const BouncingScrollPhysics(),
            onPageChanged: (index) {
              setState(() {
                currentPage = index % offers.length;
              });
            },
            itemBuilder: (context, index) {
              final offer = offers[index % offers.length];
              return OfferCard(offer: offer);
            },
          ),
        ),

        const SizedBox(height: 6),

        // DOTS
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(
            offers.length,
            (index) => AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              margin: const EdgeInsets.symmetric(horizontal: 3),
              width: currentPage == index ? 18 : 6,
              height: 6,
              decoration: BoxDecoration(
                color: currentPage == index
                    ? Theme.of(context).colorScheme.primary
                    : (isDark ? Colors.grey.shade700 : Colors.grey.shade300),
                borderRadius: BorderRadius.circular(10),
              ),
            ),
          ),
        ),
      ],
    );
  }
}