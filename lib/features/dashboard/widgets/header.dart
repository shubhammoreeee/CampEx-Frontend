import 'package:first_app/features/dashboard/screens/notification_screen.dart';
import 'package:first_app/features/dashboard/screens/wishlist_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';

class HeaderWidget extends StatelessWidget {
  final String name;
  final String greeting;
  final String imageUrl;

  const HeaderWidget({
    super.key,
    required this.name,
    required this.greeting,
    required this.imageUrl,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // LEFT SIDE
          Row(
            children: [
              CircleAvatar(
                radius: 24,
                backgroundImage: NetworkImage(imageUrl),
                backgroundColor: Theme.of(context).colorScheme.surface,
              ),
              const SizedBox(width: 16),

              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    greeting,
                    style: TextStyle(
                      fontSize: 14,
                      color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.6),
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    name,
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Theme.of(context).colorScheme.onSurface,
                    ),
                  ),
                ],
              ),
            ],
          ),

          // RIGHT SIDE ICONS
          Row(
            children: [
              IconButton(
                icon: Icon(CupertinoIcons.bell, color: Theme.of(context).colorScheme.onSurface),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const NotificationScreen()),
                  );
                },
              ),
              IconButton(
                icon: Icon(CupertinoIcons.heart, color: Theme.of(context).colorScheme.onSurface),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const WishlistScreen()),
                  );
                },
              ),
            ],
          ),
        ],
      ),
    );
  }
}