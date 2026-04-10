import 'dart:math' as math;
import 'package:flutter/material.dart';

class CustomLoader extends StatefulWidget {
  final double size;
  final Color? baseColor;

  const CustomLoader({
    super.key,
    this.size = 40,
    this.baseColor,
  });


  @override
  State<CustomLoader> createState() => _CustomLoaderState();
}

class _CustomLoaderState extends State<CustomLoader> with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final effectiveColor = widget.baseColor ?? Theme.of(context).colorScheme.onSurface;

    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        return SizedBox(
          width: widget.size,
          height: widget.size,
          child: Padding(
            padding: const EdgeInsets.all(2),
            child: Stack(
              children: List.generate(8, (index) {
                final double maxDotSize = widget.size * 0.3;
                final double radius = (widget.size / 2) - (maxDotSize / 2);

                final double angle = (index * 45) * math.pi / 180;
                final int activeIndex = (_controller.value * 8).floor();
                final int distance = (index - activeIndex) % 8;
                final double normalizedDistance = (8 - distance) % 8 / 8.0;

                final double opacity = normalizedDistance.clamp(0.1, 1.0);

                final double dotSize = (widget.size * 0.1) + (widget.size * 0.20 * normalizedDistance);

                return Positioned(
                  left: (widget.size / 2) + radius * math.cos(angle - math.pi / 2) - dotSize / 2,
                  top: (widget.size / 2) + radius * math.sin(angle - math.pi / 2) - dotSize / 2,
                  child: Container(
                    width: dotSize,
                    height: dotSize,
                    decoration: BoxDecoration(
                      color: effectiveColor.withOpacity(opacity),
                      shape: BoxShape.circle,
                    ),
                  ),
                );
              }),
            ),
          ),
        );
      },
    );
  }
}

