import 'package:flutter/material.dart';
import '../models/onboarding_model.dart';
import '../widgets/onboarding_page.dart';
import '../../auth/screens/auth_selection_screen.dart';
import '../../../widgets/custom_button.dart';
import '../../../widgets/page_indicator.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController controller = PageController();
  int currentIndex = 0;

  final List<OnboardingModel> pages = [
    OnboardingModel(
      image: "assets/images/o1.png",
      title: "We provide high quality products just for you",
    ),
    OnboardingModel(
      image: "assets/images/o3.png", // Image with satisfaction/document
      title: "Your satisfaction is our number one priority",
    ),
    OnboardingModel(
      image: "assets/images/o2.png", // Image with house needs/tablet
      title: "Let's fulfill your house needs with Funica right now!",
    ),
  ];

  void nextPage() {
    if (currentIndex < pages.length - 1) {
      controller.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.ease,
      );
    } else {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) => const AuthSelectionScreen(),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Expanded(
            child: PageView.builder(
              controller: controller,
              itemCount: pages.length,
              onPageChanged: (index) {
                setState(() {
                  currentIndex = index;
                });
              },
              itemBuilder: (_, index) {
                return OnboardingPage(data: pages[index]);
              },
            ),
          ),

          // Indicators
          PageIndicator(
            count: pages.length,
            currentIndex: currentIndex,
          ),

          SizedBox(height: 10), // 🔽 small gap

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 20.0),
            child: CustomButton(
              text: currentIndex == pages.length - 1 ? "Get Started" : "Next",
              onPressed: nextPage,
            ),
          ),
        ],
      ),
    );
  }
}

