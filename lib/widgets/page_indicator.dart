import 'package:flutter/material.dart';

class PageIndicator extends StatelessWidget {
  final int count;
  final int currentIndex;
  final Color? activeColor;
  final Color? inactiveColor;
  final double activeWidth;
  final double inactiveWidth;
  final double height;

  const PageIndicator({
    super.key,
    required this.count,
    required this.currentIndex,
    this.activeColor,
    this.inactiveColor,
    this.activeWidth = 30,
    this.inactiveWidth = 10,
    this.height = 10,
  });


  @override
  Widget build(BuildContext context) {
    final effectiveActive = activeColor ?? Theme.of(context).colorScheme.onSurface;
    final effectiveInactive = inactiveColor ?? 
        (Theme.of(context).brightness == Brightness.light 
            ? Colors.grey.shade300 
            : Colors.grey.shade700);

    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(
        count,
        (index) => AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          margin: const EdgeInsets.symmetric(horizontal: 4),
          width: currentIndex == index ? activeWidth : inactiveWidth,
          height: height,
          decoration: BoxDecoration(
            color: currentIndex == index ? effectiveActive : effectiveInactive,
            borderRadius: BorderRadius.circular(height / 2),
          ),
        ),
      ),
    );
  }
}

