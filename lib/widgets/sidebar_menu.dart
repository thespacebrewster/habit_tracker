import 'package:flutter/material.dart';
import '../utils/colors.dart';

class SidebarMenu extends StatelessWidget {
  final VoidCallback onClose;
  final String currentView;
  final Function(String) onViewChanged;

  const SidebarMenu({
    super.key,
    required this.onClose,
    required this.currentView,
    required this.onViewChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 280,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            AppColors.electricBlueStart,
            AppColors.electricBlueEnd,
          ],
        ),
      ),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Menu',
                    style: TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  IconButton(
                    onPressed: onClose,
                    icon: const Icon(Icons.close, color: Colors.white),
                    style: IconButton.styleFrom(
                      backgroundColor: Colors.white.withOpacity(0.2),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 48),

              // Menu Items
              _buildMenuItem(
                icon: Icons.home,
                label: 'Dashboard',
                isActive: currentView == 'dashboard',
                onTap: () => onViewChanged('dashboard'),
              ),
              const SizedBox(height: 16),
              _buildMenuItem(
                icon: Icons.trending_up,
                label: 'Progress',
                isActive: currentView == 'progress',
                onTap: () => onViewChanged('progress'),
              ),
              const SizedBox(height: 16),
              _buildMenuItem(
                icon: Icons.emoji_events,
                label: 'Achievements',
                isActive: currentView == 'achievements',
                onTap: () => onViewChanged('achievements'),
              ),
              const SizedBox(height: 16),
              _buildMenuItem(
                icon: Icons.person,
                label: 'Profile',
                isActive: currentView == 'profile',
                onTap: () => onViewChanged('profile'),
              ),
              const SizedBox(height: 16),
              _buildMenuItem(
                icon: Icons.settings,
                label: 'Settings',
                isActive: currentView == 'settings',
                onTap: () => onViewChanged('settings'),
              ),

              const Spacer(),

              // User Profile Card
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Row(
                  children: [
                    Container(
                      width: 48,
                      height: 48,
                      decoration: const BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                      ),
                      child: Center(
                        child: Icon(
                          Icons.person,
                          color: AppColors.electricBlueStart,
                          size: 24,
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    const Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'John Doe',
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                          ),
                          Text(
                            'Level 5 • 127 XP',
                            style: TextStyle(
                              color: Colors.white70,
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildMenuItem({
    required IconData icon,
    required String label,
    required bool isActive,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        decoration: BoxDecoration(
          color: isActive ? Colors.white.withOpacity(0.2) : Colors.transparent,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          children: [
            Icon(
              icon,
              color: Colors.white,
              size: 24,
            ),
            const SizedBox(width: 16),
            Text(
              label,
              style: TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: isActive ? FontWeight.bold : FontWeight.normal,
              ),
            ),
          ],
        ),
      ),
    );
  }
}