import 'package:flutter/material.dart';

class AppLogoWithText extends StatelessWidget {
  final double logoSize;
  final double fontSize;
  final Color? logoColor;
  final Color? textColor;
  final double spacing;

  const AppLogoWithText({
    super.key,
    this.logoSize = 50,
    this.fontSize = 36,
    this.logoColor,
    this.textColor,
    this.spacing = 12,
  });


  @override
  Widget build(BuildContext context) {
    // Determine colors based on theme if not provided
    final effectiveLogoColor = logoColor ?? Theme.of(context).colorScheme.onSurface;
    final effectiveTextColor = textColor ?? Theme.of(context).colorScheme.onSurface;

    return Row(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        // The Funica Stylized Logo
        Container(
          width: logoSize,
          height: logoSize,
          decoration: BoxDecoration(
            color: effectiveLogoColor,
            shape: BoxShape.circle,
          ),
          padding: EdgeInsets.symmetric(
            horizontal: logoSize * 0.2,
            vertical: logoSize * 0.24,
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                height: logoSize * 0.1,
                width: logoSize * 0.6,
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.surface, // Background color for cutout
                  borderRadius: BorderRadius.circular(logoSize * 0.05),
                ),
              ),
              SizedBox(height: logoSize * 0.08),
              Container(
                height: logoSize * 0.1,
                width: logoSize * 0.4,
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.surface,
                  borderRadius: BorderRadius.circular(logoSize * 0.05),
                ),
              ),
              SizedBox(height: logoSize * 0.08),
              Container(
                height: logoSize * 0.1,
                width: logoSize * 0.24,
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.surface,
                  borderRadius: BorderRadius.circular(logoSize * 0.05),
                ),
              ),
            ],
          ),
        ),
        SizedBox(width: spacing),
        Text(
          "Funica",
          style: TextStyle(
            fontSize: fontSize,
            fontWeight: FontWeight.bold,
            color: effectiveTextColor,
            letterSpacing: -0.5,
          ),
        ),
      ],
    );
  }
}

