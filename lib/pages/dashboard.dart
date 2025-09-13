// pages/dashboard.dart
import 'package:flutter/material.dart';
import 'plant_tree.dart';
import 'ecocoins_page.dart';
import 'rewards_page.dart';
import 'maintain_page.dart';
import 'profile_page.dart';

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(207, 241, 234, 210),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildHeader(context),
                const SizedBox(height: 20),
                _buildStatsSection(context),
                const SizedBox(height: 24),
                _buildQuickActionsSection(context),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        const Text(
          "Welcome back",
          style: TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.bold,
            color: Colors.black,
          ),
        ),
        GestureDetector(
          onTap: () => Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const ProfilePage()),
          ),
          child: Container(
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.1),
                  blurRadius: 8,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: CircleAvatar(
              radius: 24,
              backgroundColor: Colors.transparent,
              child: ClipOval(
                child: Image.asset(
                  'assets/images/coin06.png',
                  width: 48,
                  height: 48,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) {
                    return const Icon(
                      Icons.person,
                      color: Colors.grey,
                      size: 24,
                    );
                  },
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildStatsSection(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: _buildStatCard(
            context: context,
            icon: 'assets/images/coin07.png',
            fallbackIcon: Icons.monetization_on,
            fallbackColor: Colors.orange,
            label: "EcoCoins",
            value: "150",
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const EcoCoinsPage()),
            ),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _buildStatCard(
            context: context,
            icon: 'assets/images/coin01.png',
            fallbackIcon: Icons.eco,
            fallbackColor: Colors.green,
            label: "Trees Planted",
            value: "02",
          ),
        ),
      ],
    );
  }

  Widget _buildStatCard({
    required BuildContext context,
    required String icon,
    required IconData fallbackIcon,
    required Color fallbackColor,
    required String label,
    required String value,
    VoidCallback? onTap,
  }) {
    Widget card = Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.06),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Image.asset(
                icon,
                width: 50,
                height: 50,
                errorBuilder: (context, error, stackTrace) {
                  return Icon(fallbackIcon, color: fallbackColor, size: 24);
                },
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  label,
                  style: const TextStyle(
                    fontSize: 18,
                    color: Color.fromARGB(255, 82, 87, 83),
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            value,
            style: const TextStyle(
              fontSize: 32,
              fontWeight: FontWeight.bold,
              color: Colors.black,
            ),
          ),
        ],
      ),
    );

    return onTap != null
        ? GestureDetector(
            onTap: onTap,
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 150),
              child: card,
            ),
          )
        : card;
  }

  Widget _buildQuickActionsSection(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          "Quick Actions",
          style: TextStyle(
            fontSize: 22,
        
            fontWeight: FontWeight.w600,
            color: Colors.black,
          ),
        ),
        const SizedBox(height: 18),
        ..._buildActionButtons(context),
      ],
    );
  }

  List<Widget> _buildActionButtons(BuildContext context) {
    final actions = [
      ActionButtonData(
        title: 'New Plant',
        color: const Color(0xFFE8F5E8),
        textColor: const Color(0xFF2E7D32),
        icon: 'assets/images/coin08.png',
        fallbackIcon: Icons.park,
        onTap: () => Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const PlantTreePage()),
        ),
      ),
      ActionButtonData(
        title: 'EcoCoins',
        color: const Color(0xFFFFF8E1),
        textColor: const Color(0xFFE65100),
        icon: 'assets/images/coin05.png',
        fallbackIcon: Icons.monetization_on,
        onTap: () => Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const EcoCoinsPage()),
        ),
      ),
      ActionButtonData(
        title: 'Rewards',
        color: const Color(0xFFFFE8E8),
        textColor: const Color(0xFFD32F2F),
        icon: 'assets/images/t4.png',
        fallbackIcon: Icons.card_giftcard,
        onTap: () => Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const RewardsPage()),
        ),
      ),
      ActionButtonData(
        title: 'Maintain',
        color: const Color(0xFFE3F2FD),
        textColor: const Color(0xFF1976D2),
        icon: 'assets/images/t6.png',
        fallbackIcon: Icons.build,
        onTap: () => Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const MaintainPage()),
        ),
      ),
    ];

    return actions
        .map((action) => Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: _buildActionButton(context, action),
            ))
        .toList();
  }

  Widget _buildActionButton(BuildContext context, ActionButtonData action) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: action.onTap,
        borderRadius: BorderRadius.circular(16),
        splashColor: action.textColor.withOpacity(0.1),
        highlightColor: action.textColor.withOpacity(0.05),
        child: Ink(
          decoration: BoxDecoration(
            color: action.color,
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: action.textColor.withOpacity(0.08),
                blurRadius: 8,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 12),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    action.title,
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w600,
                      color: action.textColor,
                    ),
                  ),
                ),
                Image.asset(
                  action.icon,
                  width: 60,
                  height: 60,
                  errorBuilder: (context, error, stackTrace) {
                    return Icon(
                      action.fallbackIcon,
                      size: 32,
                      color: action.textColor,
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// Data class for action buttons
class ActionButtonData {
  final String title;
  final Color color;
  final Color textColor;
  final String icon;
  final IconData fallbackIcon;
  final VoidCallback onTap;

  const ActionButtonData({
    required this.title,
    required this.color,
    required this.textColor,
    required this.icon,
    required this.fallbackIcon,
    required this.onTap,
  });
}