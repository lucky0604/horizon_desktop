import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/constants/app_colors.dart';
import '../../../presentation/providers/navigation_provider.dart';

class BreadcrumbNavigation extends ConsumerWidget {
  const BreadcrumbNavigation({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final breadcrumbs = ref.watch(breadcrumbProvider);

    if (breadcrumbs.isEmpty) {
      return const SizedBox.shrink();
    }

    return Row(
      children: [
        // 主页图标
        Icon(
          Icons.home,
          size: 16,
          color: AppColors.textTertiary,
        ),
        
        // 面包屑项目
        ...breadcrumbs.asMap().entries.expand((entry) {
          final index = entry.key;
          final breadcrumb = entry.value;
          final isLast = index == breadcrumbs.length - 1;

          return [
            // 分隔符
            const SizedBox(width: AppConstants.paddingSmall),
            Icon(
              Icons.chevron_right,
              size: 16,
              color: AppColors.textTertiary,
            ),
            const SizedBox(width: AppConstants.paddingSmall),
            
            // 面包屑项目
            BreadcrumbItemWidget(
              title: breadcrumb.title,
              isActive: isLast,
              onTap: isLast ? null : () => _onBreadcrumbTap(ref, breadcrumb),
            ),
          ];
        }),
      ],
    );
  }

  void _onBreadcrumbTap(WidgetRef ref, dynamic breadcrumb) {
    // TODO: 实现面包屑导航
  }
}

class BreadcrumbItemWidget extends StatelessWidget {
  final String title;
  final bool isActive;
  final VoidCallback? onTap;

  const BreadcrumbItemWidget({
    super.key,
    required this.title,
    this.isActive = false,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(AppConstants.radiusSmall),
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: AppConstants.paddingSmall,
          vertical: 2,
        ),
        child: Text(
          title,
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
            color: isActive ? AppColors.textPrimary : AppColors.textSecondary,
            fontWeight: isActive ? FontWeight.w500 : FontWeight.normal,
          ),
        ),
      ),
    );
  }
} 