import 'package:flutter/material.dart';

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    Widget _buildSectionHeader(String title) {
      return Padding(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
        child: Text(
          title,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
      );
    }

    Widget _buildNotificationItem({
      required IconData icon,
      required String title,
      required String description,
    }) {
      return Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: isDark ? const Color(0xFF1E1E1E) : Colors.white,
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              if (!isDark)
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.05),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                ),
            ],
          ),
          child: Row(
            children: [
              Container(
                height: 50,
                width: 50,
                decoration: BoxDecoration(
                  color: isDark ? Colors.white12 : Colors.black,
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  icon, 
                  color: isDark ? Colors.white : Colors.white, 
                  size: 24
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      description,
                      style: TextStyle(
                        fontSize: 14,
                        color: isDark ? Colors.grey.shade400 : Colors.grey.shade600,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: isDark ? Colors.white : Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          "Notification",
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
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildSectionHeader("Today"),
            _buildNotificationItem(
              icon: Icons.percent,
              title: "30% Special Discount!",
              description: "Special promotion only valid today",
            ),
            _buildSectionHeader("Yesterday"),
            _buildNotificationItem(
              icon: Icons.account_balance_wallet_outlined,
              title: "Top Up E-Wallet Successful!",
              description: "You have to top up your e-wallet",
            ),
            _buildNotificationItem(
              icon: Icons.location_on_outlined,
              title: "New Services Available!",
              description: "Now you can track orders in real time",
            ),
            _buildSectionHeader("December 22, 2024"),
            _buildNotificationItem(
              icon: Icons.credit_card_outlined,
              title: "Credit Card Connected!",
              description: "Credit Card has been linked!",
            ),
            _buildNotificationItem(
              icon: Icons.person_outline,
              title: "Account Setup Successful!",
              description: "Your account has been created!",
            ),
          ],
        ),
      ),
    );
  }
}
