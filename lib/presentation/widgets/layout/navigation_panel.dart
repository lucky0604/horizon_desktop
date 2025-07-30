import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/theme/app_theme.dart';
import '../../../data/models/navigation_item.dart';
import '../../providers/navigation_provider.dart';
import '../../providers/game_module_provider.dart';
import '../common/empty_state.dart';

class NavigationPanel extends ConsumerWidget {
  const NavigationPanel({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selectedGame = ref.watch(selectedGameModuleProvider);
    final navigation = ref.watch(navigationProvider);
    
    return Container(
      width: AppConstants.navigationWidth,
      decoration: BoxDecoration(
        gradient: AppColors.cardGradient,
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withOpacity(0.1),
            blurRadius: 10,
            offset: const Offset(2, 0),
          ),
        ],
      ),
      child: Column(
        children: [
          _buildHeader(context, selectedGame),
          Expanded(
            child: navigation.when(
              data: (navList) => _buildNavigationList(context, navList.navigationItems),
              loading: () => _buildLoadingState(context),
              error: (error, stackTrace) => _buildErrorState(context, error),
            ),
          ),
          _buildFooter(context),
        ],
      ),
    );
  }

  Widget _buildHeader(BuildContext context, String? selectedGame) {
    return Container(
      padding: const EdgeInsets.all(AppConstants.paddingLarge),
      decoration: BoxDecoration(
        gradient: AppColors.primaryGradient,
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withOpacity(0.3),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: AppColors.textPrimary.withOpacity(0.2),
              borderRadius: BorderRadius.circular(AppConstants.radiusMedium),
            ),
            child: const Icon(
              Icons.gamepad,
              color: AppColors.textPrimary,
              size: 24,
            ),
          ).animate().scale(
            delay: const Duration(milliseconds: 300),
            duration: const Duration(milliseconds: 400),
            curve: Curves.bounceOut,
          ),
          const SizedBox(width: AppConstants.paddingMedium),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  selectedGame ?? 'No Game Selected',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    color: AppColors.textPrimary,
                    fontWeight: FontWeight.w600,
                  ),
                ).animate().fadeIn(
                  delay: const Duration(milliseconds: 200),
                  duration: const Duration(milliseconds: 600),
                ),
                const SizedBox(height: 4),
                Text(
                  'Gaming Hub',
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: AppColors.textPrimary.withOpacity(0.8),
                  ),
                ).animate().fadeIn(
                  delay: const Duration(milliseconds: 400),
                  duration: const Duration(milliseconds: 600),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }



  Widget _buildNavigationList(BuildContext context, List<NavigationItem> items) {
    if (items.isEmpty) {
      return const EmptyState(
        icon: Icons.navigation,
        title: 'No Navigation Items',
        description: 'Select a game to view available features',
      );
    }

    return ListView.separated(
      padding: const EdgeInsets.all(AppConstants.paddingMedium),
      itemCount: items.length,
      separatorBuilder: (context, index) => const SizedBox(height: AppConstants.paddingSmall),
      itemBuilder: (context, index) {
        final item = items[index];
        return _buildNavigationItem(context, item, index);
      },
    );
  }

  Widget _buildNavigationItem(BuildContext context, NavigationItem item, int index) {
    return Container(
      decoration: AppStyles.neonCardDecoration,
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () {
            // TODO: 实现导航逻辑
          },
          borderRadius: BorderRadius.circular(AppConstants.radiusLarge),
          child: Container(
            padding: const EdgeInsets.all(AppConstants.paddingMedium),
            child: Row(
              children: [
                Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    gradient: AppColors.primaryGradient,
                    borderRadius: BorderRadius.circular(AppConstants.radiusMedium),
                    boxShadow: [
                      BoxShadow(
                        color: AppColors.primary.withOpacity(0.3),
                        blurRadius: 6,
                        spreadRadius: 1,
                      ),
                    ],
                  ),
                  child: Icon(
                    _getIconForRoute(item.route),
                    color: AppColors.textPrimary,
                    size: 20,
                  ),
                ),
                const SizedBox(width: AppConstants.paddingMedium),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        item.title,
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: AppColors.textPrimary,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      if (item.description != null)
                        Text(
                          item.description!,
                          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            color: AppColors.textSecondary,
                          ),
                        ),
                    ],
                  ),
                ),
                Icon(
                  Icons.arrow_forward_ios,
                  color: AppColors.textTertiary,
                  size: 16,
                ),
              ],
            ),
          ),
        ),
      ),
    ).animate().slideX(
      begin: 0.5,
      delay: Duration(milliseconds: 100 + (index * 50)),
      duration: const Duration(milliseconds: 600),
      curve: Curves.easeOutCubic,
    ).fadeIn(
      delay: Duration(milliseconds: 100 + (index * 50)),
      duration: const Duration(milliseconds: 600),
    );
  }

  Widget _buildFooter(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppConstants.paddingMedium),
      decoration: BoxDecoration(
        color: AppColors.surfaceDark.withOpacity(0.5),
        border: Border(
          top: BorderSide(
            color: AppColors.divider.withOpacity(0.5),
            width: 1,
          ),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          _buildFooterButton(
            context,
            Icons.refresh,
            'Refresh',
            () {
              // TODO: 刷新逻辑
            },
          ),
          _buildFooterButton(
            context,
            Icons.notifications,
            'Notifications',
            () {
              // TODO: 通知逻辑
            },
          ),
          _buildFooterButton(
            context,
            Icons.help_outline,
            'Help',
            () {
              // TODO: 帮助逻辑
            },
          ),
        ],
      ),
    ).animate().slideY(
      begin: 1,
      delay: const Duration(milliseconds: 1200),
      duration: const Duration(milliseconds: 600),
      curve: Curves.easeOutCubic,
    );
  }

  Widget _buildFooterButton(BuildContext context, IconData icon, String tooltip, VoidCallback onPressed) {
    return Tooltip(
      message: tooltip,
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(AppConstants.radiusSmall),
          gradient: AppColors.primaryGradient.withOpacity(0.1),
        ),
        child: IconButton(
          onPressed: onPressed,
          icon: Icon(icon, color: AppColors.textSecondary),
          splashRadius: 20,
        ),
      ),
    );
  }

  Widget _buildLoadingState(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              gradient: AppColors.primaryGradient,
            ),
            child: const CircularProgressIndicator(
              valueColor: AlwaysStoppedAnimation<Color>(AppColors.textPrimary),
              strokeWidth: 2,
            ),
          ).animate(
            onPlay: (controller) => controller.repeat(),
          ).rotate(duration: const Duration(seconds: 2)),
          const SizedBox(height: AppConstants.paddingMedium),
          Text(
            'Loading Navigation...',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: AppColors.textSecondary,
            ),
          ).animate().fadeIn(
            delay: const Duration(milliseconds: 500),
            duration: const Duration(milliseconds: 600),
          ),
        ],
      ),
    );
  }

  Widget _buildErrorState(BuildContext context, Object error) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 60,
            height: 60,
            decoration: BoxDecoration(
              color: AppColors.error.withOpacity(0.1),
              borderRadius: BorderRadius.circular(30),
              border: Border.all(
                color: AppColors.error.withOpacity(0.3),
                width: 2,
              ),
            ),
            child: Icon(
              Icons.error_outline,
              color: AppColors.error,
              size: 30,
            ),
          ).animate().scale(
            delay: const Duration(milliseconds: 200),
            duration: const Duration(milliseconds: 600),
            curve: Curves.elasticOut,
          ),
          const SizedBox(height: AppConstants.paddingMedium),
          Text(
            'Failed to load navigation',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: AppColors.textPrimary,
              fontWeight: FontWeight.w500,
            ),
          ).animate().fadeIn(
            delay: const Duration(milliseconds: 400),
            duration: const Duration(milliseconds: 600),
          ),
          const SizedBox(height: AppConstants.paddingSmall),
          Text(
            error.toString(),
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
              color: AppColors.textSecondary,
            ),
            textAlign: TextAlign.center,
          ).animate().fadeIn(
            delay: const Duration(milliseconds: 600),
            duration: const Duration(milliseconds: 600),
          ),
        ],
      ),
    );
  }

  IconData _getIconForRoute(String route) {
    switch (route) {
      case '/character-management':
        return Icons.people;
      case '/character-info':
        return Icons.person;
      case '/dps-simulation':
        return Icons.speed;
      case '/simulation-history':
        return Icons.history;
      case '/settings':
        return Icons.settings;
      default:
        return Icons.dashboard;
    }
  }
} 