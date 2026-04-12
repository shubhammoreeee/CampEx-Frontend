import 'dart:math';
import 'package:flutter/material.dart';
import 'package:first_app/features/dashboard/screens/main_screen.dart';
import 'package:first_app/widgets/custom_loader.dart';

class CongratulationScreen extends StatefulWidget {
  const CongratulationScreen({super.key});

  @override
  State<CongratulationScreen> createState() => _CongratulationScreenState();
}

class _CongratulationScreenState extends State<CongratulationScreen> {
  @override
  void initState() {
    super.initState();
    // Auto-redirect after 3 seconds to match the description in the image
    Future.delayed(const Duration(seconds: 3), () {
      if (mounted) {
        Navigator.pushAndRemoveUntil(
          context,
          MaterialPageRoute(builder: (_) => const MainScreen()),
          (route) => false,
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black54, // Dimmed background overlay
      body: Center(
        child: Container(
          width: MediaQuery.of(context).size.width * 0.85,
          padding: const EdgeInsets.symmetric(vertical: 40, horizontal: 24),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(40),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Icon Container with floating decorative dots
              SizedBox(
                height: 160,
                width: 160,
                child: Stack(
                  alignment: Alignment.center,
                  clipBehavior: Clip.none,
                  children: [
                    // Decorative dots around the main circle
                    Positioned(top: 10, left: 20, child: _buildDot(12)),
                    Positioned(top: 0, right: 30, child: _buildDot(8)),
                    Positioned(top: 40, right: -10, child: _buildDot(16)),
                    Positioned(bottom: 50, left: -5, child: _buildDot(10)),
                    Positioned(bottom: -10, left: 40, child: _buildDot(10)),
                    Positioned(bottom: 25, right: 15, child: _buildDot(6)),
                    Positioned(bottom: -5, right: -5, child: _buildDot(8)),
                    
                    // Main Circle
                    Container(
                      width: 130,
                      height: 130,
                      decoration: const BoxDecoration(
                        color: Color(0xFF1F222B),
                        shape: BoxShape.circle,
                      ),
                      child: const Center(
                        child: Icon(
                          Icons.verified_user_rounded, // Shield with check
                          size: 65,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 30),
              
              const Text(
                "Congratulations!",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                  fontFamily: 'Inter',
                ),
              ),
              const SizedBox(height: 16),
              
              const Text(
                "Your account is ready to use. You will\nbe redirected to the Home page in a\nfew seconds..",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 15,
                  color: Colors.black87,
                  height: 1.5,
                ),
              ),
              const SizedBox(height: 32),
              
              // Custom Loader from the provided widget
              const CustomLoader(
                size: 50,
                baseColor: Colors.black,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDot(double size) {
    return Container(
      width: size,
      height: size,
      decoration: const BoxDecoration(
        color: Color(0xFF1F222B),
        shape: BoxShape.circle,
      ),
    );
  }
}
