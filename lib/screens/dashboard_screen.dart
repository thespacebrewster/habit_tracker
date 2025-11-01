import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/habit_provider.dart';
import '../widgets/sidebar_menu.dart';
import '../widgets/habit_tile.dart';
import '../widgets/stat_card.dart';
import '../widgets/add_habit_dialog.dart';
import '../utils/colors.dart';
import 'progress_screen.dart';
import 'achievements_screen.dart';
import 'profile_screen.dart';
import 'settings_screen.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen>
    with SingleTickerProviderStateMixin {
  bool _isSidebarOpen = false;
  late AnimationController _animationController;
  late Animation<double> _scaleAnimation;
  late Animation<Offset> _slideAnimation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );

    _scaleAnimation = Tween<double>(begin: 1.0, end: 0.95).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeInOut),
    );

    _slideAnimation = Tween<Offset>(
      begin: Offset.zero,
      end: const Offset(0.45, 0),
    ).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  void _toggleSidebar() {
    setState(() {
      _isSidebarOpen = !_isSidebarOpen;
      if (_isSidebarOpen) {
        _animationController.forward();
      } else {
        _animationController.reverse();
      }
    });
  }

  Widget _buildCurrentView(HabitProvider provider) {
    switch (provider.currentView) {
      case 'progress':
        return ProgressScreen(onMenuTap: _toggleSidebar);
      case 'achievements':
        return AchievementsScreen(onMenuTap: _toggleSidebar);
      case 'profile':
        return ProfileScreen(onMenuTap: _toggleSidebar);
      case 'settings':
        return SettingsScreen(onMenuTap: _toggleSidebar);
      default:
        return _buildDashboardView(provider);
    }
  }

  Widget _buildDashboardView(HabitProvider provider) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Header
        Row(
          children: [
            IconButton(
              onPressed: _toggleSidebar,
              icon: const Icon(Icons.menu, color: Colors.white),
              style: IconButton.styleFrom(
                backgroundColor: AppColors.electricBlueStart,
                padding: const EdgeInsets.all(12),
              ),
            ),
            const SizedBox(width: 16),
            const Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Daily Habits',
                    style: TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  Text(
                    'Track your progress and build consistency',
                    style: TextStyle(
                      fontSize: 16,
                      color: AppColors.gray400,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
        const SizedBox(height: 32),

        // Stats Cards
        Row(
          children: [
            Expanded(
              child: StatCard(
                title: 'Total Habits',
                value: provider.totalHabits.toString(),
                gradient: AppColors.electricBlueGradient,
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: StatCard(
                title: 'Completed Today',
                value: provider.completedToday.toString(),
                gradient: AppColors.cyanGradient,
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: StatCard(
                title: 'Best Streak',
                value: '${provider.bestStreak} 🔥',
                gradient: AppColors.purpleGradient,
              ),
            ),
          ],
        ),
        const SizedBox(height: 32),

        // Habits Grid
        Expanded(
          child: GridView.builder(
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 16,
              mainAxisSpacing: 16,
              childAspectRatio: 1.3,
            ),
            itemCount: provider.habits.length,
            itemBuilder: (context, index) {
              final habit = provider.habits[index];
              return HabitTile(
                habit: habit,
                onTap: () => provider.toggleHabit(habit.id),
              );
            },
          ),
        ),

        // Add Habit Button
        const SizedBox(height: 16),
        SizedBox(
          width: double.infinity,
          child: OutlinedButton.icon(
            onPressed: () {
              showDialog(
                context: context,
                builder: (context) => AddHabitDialog(
                  onAdd: (name, icon) {
                    provider.addHabit(name, icon);
                  },
                ),
              );
            },
            icon: const Icon(Icons.add),
            label: const Text(
              'Add New Habit',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            style: OutlinedButton.styleFrom(
              padding: const EdgeInsets.all(20),
              side: const BorderSide(color: Colors.white30, width: 2),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<HabitProvider>(
      builder: (context, provider, child) {
        return Scaffold(
          backgroundColor: AppColors.darkCharcoal,
          body: Stack(
            children: [
              // Main Content (FIRST - so sidebar appears on top)
              AnimatedBuilder(
                animation: _animationController,
                builder: (context, child) {
                  return Transform.scale(
                    scale: _scaleAnimation.value,
                    child: Transform.translate(
                      offset: Offset(
                        _slideAnimation.value.dx * MediaQuery.of(context).size.width,
                        0,
                      ),
                      child: GestureDetector(
                        onHorizontalDragEnd: (details) {
                          if (details.primaryVelocity! > 0 && !_isSidebarOpen) {
                            _toggleSidebar();
                          } else if (details.primaryVelocity! < 0 && _isSidebarOpen) {
                            _toggleSidebar();
                          }
                        },
                        child: Stack(
                          children: [
                            // Main Container with smoky blue background
                            ClipRRect(
                              borderRadius: _isSidebarOpen
                                  ? BorderRadius.circular(24)
                                  : BorderRadius.zero,
                              child: Container(
                                decoration: BoxDecoration(
                                  gradient: LinearGradient(
                                    begin: Alignment.topLeft,
                                    end: Alignment.bottomRight,
                                    colors: [
                                      AppColors.darkCharcoal.withBlue(60),  // Smoky blue
                                      AppColors.darkCharcoal,
                                      AppColors.darkCharcoal.withBlue(50),  // Smoky blue
                                      AppColors.electricBlueStart.withOpacity(0.1),  // Subtle electric blue glow
                                    ],
                                    stops: const [0.0, 0.4, 0.7, 1.0],
                                  ),
                                  borderRadius: _isSidebarOpen
                                      ? BorderRadius.circular(24)
                                      : BorderRadius.zero,
                                  border: _isSidebarOpen
                                      ? Border.all(
                                          color: AppColors.electricBlueStart.withOpacity(0.3),
                                          width: 1,
                                        )
                                      : null,
                                  boxShadow: _isSidebarOpen
                                      ? [
                                          BoxShadow(
                                            color: Colors.black.withOpacity(0.5),
                                            blurRadius: 20,
                                            spreadRadius: -5,
                                            offset: const Offset(-5, 0),
                                          ),
                                        ]
                                      : null,
                                ),
                                child: Stack(
                                  children: [
                                    // Washout effects
                                    Positioned(
                                      top: -100,
                                      left: -100,
                                      child: Container(
                                        width: 300,
                                        height: 300,
                                        decoration: BoxDecoration(
                                          gradient: RadialGradient(
                                            colors: [
                                              AppColors.electricBlueStart.withOpacity(0.15),
                                              Colors.transparent,
                                            ],
                                          ),
                                        ),
                                      ),
                                    ),
                                    Positioned(
                                      bottom: -100,
                                      right: -100,
                                      child: Container(
                                        width: 300,
                                        height: 300,
                                        decoration: BoxDecoration(
                                          gradient: RadialGradient(
                                            colors: [
                                              AppColors.electricBlueEnd.withOpacity(0.1),
                                              Colors.transparent,
                                            ],
                                          ),
                                        ),
                                      ),
                                    ),

                                    // Content
                                    SafeArea(
                                      child: Padding(
                                        padding: const EdgeInsets.all(24.0),
                                        child: _buildCurrentView(provider),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),

                            // Overlay when sidebar is open
                            if (_isSidebarOpen)
                              Positioned.fill(
                                child: GestureDetector(
                                  onTap: _toggleSidebar,
                                  child: Container(
                                    decoration: BoxDecoration(
                                      color: Colors.black.withOpacity(0.3),
                                      borderRadius: _isSidebarOpen
                                          ? BorderRadius.circular(24)
                                          : BorderRadius.zero,
                                    ),
                                  ),
                                ),
                              ),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),

              // Sidebar (LAST - so it appears on top of main content)
              if (_isSidebarOpen)
                SidebarMenu(
                  onClose: _toggleSidebar,
                  currentView: provider.currentView,
                  onViewChanged: (view) {
                    provider.setCurrentView(view);
                    _toggleSidebar();
                  },
                ),
            ],
          ),
        );
      },
    );
  }
}