import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/theme/app_theme.dart';
import '../../../presentation/providers/game_module_provider.dart';
import '../../../presentation/providers/navigation_provider.dart';
import '../common/breadcrumb.dart';
import '../common/empty_state.dart';

class MainContent extends ConsumerStatefulWidget {
  final Widget? child;
  
  const MainContent({
    super.key,
    this.child,
  });

  @override
  ConsumerState<MainContent> createState() => _MainContentState();
}

class _MainContentState extends ConsumerState<MainContent> {
  @override
  Widget build(BuildContext context) {
    final currentGame = ref.watch(currentGameModuleProvider);
    final currentNavigation = ref.watch(currentNavigationProvider);
    
    return Container(
      width: double.infinity,
      height: double.infinity,
      color: AppColors.contentBackground,
      child: Column(
        children: [
          // 面包屑导航
          _buildBreadcrumbSection(),
          
          // 分割线
          AppStyles.horizontalDivider,
          
          // 主内容区域
          Expanded(
            child: widget.child ?? _buildDefaultContent(currentGame?.name, currentNavigation?.title),
          ),
        ],
      ),
    );
  }

  Widget _buildBreadcrumbSection() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(AppConstants.paddingMedium),
      color: AppColors.backgroundDark,
      child: const BreadcrumbNavigation(),
    );
  }

  Widget _buildDefaultContent(String? gameName, String? navigationTitle) {
    return Container(
      padding: const EdgeInsets.all(AppConstants.paddingLarge),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 页面标题
          if (navigationTitle != null) ...[
            Text(
              navigationTitle,
              style: Theme.of(context).textTheme.displayMedium?.copyWith(
                color: AppColors.textPrimary,
              ),
            ),
            const SizedBox(height: AppConstants.paddingSmall),
          ],
          
          // 游戏模块信息
          if (gameName != null) ...[
            Text(
              '$gameName 模块',
              style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                color: AppColors.textSecondary,
              ),
            ),
            const SizedBox(height: AppConstants.paddingLarge),
          ],
          
          // 默认内容
          Expanded(
            child: _buildWelcomeContent(),
          ),
        ],
      ),
    );
  }

  Widget _buildWelcomeContent() {
    return const EmptyState(
      icon: Icons.dashboard,
      title: '欢迎使用 Horizon Desktop',
      description: '选择左侧的游戏模块和功能菜单开始使用',
      actionText: '开始使用',
    );
  }
}

/// 内容页面包装器
class ContentPageWrapper extends StatelessWidget {
  final String title;
  final String? subtitle;
  final Widget child;
  final List<Widget>? actions;
  final bool showBackButton;
  final VoidCallback? onBackPressed;

  const ContentPageWrapper({
    super.key,
    required this.title,
    this.subtitle,
    required this.child,
    this.actions,
    this.showBackButton = false,
    this.onBackPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: double.infinity,
      color: AppColors.contentBackground,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 页面头部
          _buildPageHeader(context),
          
          // 分割线
          AppStyles.horizontalDivider,
          
          // 页面内容
          Expanded(
            child: child,
          ),
        ],
      ),
    );
  }

  Widget _buildPageHeader(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(AppConstants.paddingLarge),
      color: AppColors.backgroundDark,
      child: Row(
        children: [
          // 返回按钮
          if (showBackButton) ...[
            IconButton(
              onPressed: onBackPressed,
              icon: const Icon(Icons.arrow_back),
              style: AppStyles.navigationButtonStyle,
            ),
            const SizedBox(width: AppConstants.paddingMedium),
          ],
          
          // 标题区域
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: Theme.of(context).textTheme.displayMedium?.copyWith(
                    color: AppColors.textPrimary,
                  ),
                ),
                if (subtitle != null) ...[
                  const SizedBox(height: AppConstants.paddingSmall),
                  Text(
                    subtitle!,
                    style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                      color: AppColors.textSecondary,
                    ),
                  ),
                ],
              ],
            ),
          ),
          
          // 操作按钮
          if (actions != null) ...[
            const SizedBox(width: AppConstants.paddingMedium),
            Row(
              mainAxisSize: MainAxisSize.min,
              children: actions!,
            ),
          ],
        ],
      ),
    );
  }
}

/// 内容卡片组件
class ContentCard extends StatelessWidget {
  final String? title;
  final Widget child;
  final EdgeInsets? padding;
  final List<Widget>? actions;

  const ContentCard({
    super.key,
    this.title,
    required this.child,
    this.padding,
    this.actions,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: AppStyles.cardDecoration,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 卡片标题
          if (title != null) ...[
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(AppConstants.paddingMedium),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      title!,
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        color: AppColors.textPrimary,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                  if (actions != null) ...[
                    const SizedBox(width: AppConstants.paddingMedium),
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: actions!,
                    ),
                  ],
                ],
              ),
            ),
            AppStyles.horizontalDivider,
          ],
          
          // 卡片内容
          Expanded(
            child: Container(
              padding: padding ?? const EdgeInsets.all(AppConstants.paddingMedium),
              child: child,
            ),
          ),
        ],
      ),
    );
  }
}

/// 内容网格布局
class ContentGrid extends StatelessWidget {
  final List<Widget> children;
  final int crossAxisCount;
  final double? crossAxisSpacing;
  final double? mainAxisSpacing;
  final double? childAspectRatio;

  const ContentGrid({
    super.key,
    required this.children,
    this.crossAxisCount = 2,
    this.crossAxisSpacing,
    this.mainAxisSpacing,
    this.childAspectRatio,
  });

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      padding: const EdgeInsets.all(AppConstants.paddingMedium),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: crossAxisCount,
        crossAxisSpacing: crossAxisSpacing ?? AppConstants.paddingMedium,
        mainAxisSpacing: mainAxisSpacing ?? AppConstants.paddingMedium,
        childAspectRatio: childAspectRatio ?? 1.0,
      ),
      itemCount: children.length,
      itemBuilder: (context, index) => children[index],
    );
  }
}

/// 响应式内容布局
class ResponsiveContentLayout extends StatelessWidget {
  final Widget mobileLayout;
  final Widget tabletLayout;
  final Widget desktopLayout;

  const ResponsiveContentLayout({
    super.key,
    required this.mobileLayout,
    required this.tabletLayout,
    required this.desktopLayout,
  });

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        if (constraints.maxWidth < 600) {
          return mobileLayout;
        } else if (constraints.maxWidth < 1200) {
          return tabletLayout;
        } else {
          return desktopLayout;
        }
      },
    );
  }
} 