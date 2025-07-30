import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/theme/app_theme.dart';
import '../../../data/models/game_module.dart';
import '../../providers/game_module_provider.dart';
import 'sidebar.dart';
import 'navigation_panel.dart';

class MainLayout extends ConsumerStatefulWidget {
  final Widget child;
  
  const MainLayout({super.key, required this.child});

  @override
  ConsumerState<MainLayout> createState() => _MainLayoutState();
}

class _MainLayoutState extends ConsumerState<MainLayout> {
  bool _isSidebarExpanded = false;

  @override
  Widget build(BuildContext context) {
    final gameModules = ref.watch(gameModuleProvider);
    
    return Container(
      decoration: const BoxDecoration(
        gradient: AppColors.backgroundGradient,
      ),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        body: gameModules.when(
          data: (moduleList) => _buildMainContent(context, moduleList.gameModules),
          loading: () => _buildLoadingScreen(context),
          error: (error, stackTrace) => _buildErrorScreen(context, error),
        ),
      ),
    );
  }
  
  Widget _buildMainContent(BuildContext context, List<GameModule> modules) {
    return Row(
      children: [
        // 左侧游戏模块栏
        Sidebar(
          isExpanded: _isSidebarExpanded,
          onToggle: () {
            setState(() {
              _isSidebarExpanded = !_isSidebarExpanded;
            });
          },
        ).animate().slideX(
          begin: -1,
          duration: const Duration(milliseconds: 600),
          curve: Curves.easeOutCubic,
        ),
        
        // 分割线
        AppStyles.verticalDivider,
        
        // 中间功能菜单栏
        const NavigationPanel().animate().slideX(
          begin: -0.5,
          duration: const Duration(milliseconds: 800),
          curve: Curves.easeOutCubic,
        ),
        
        // 分割线
        AppStyles.verticalDivider,
        
        // 右侧主内容区域
        Expanded(
          child: Container(
            decoration: BoxDecoration(
              color: AppColors.contentBackground.withOpacity(0.3),
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(AppConstants.radiusLarge),
                bottomLeft: Radius.circular(AppConstants.radiusLarge),
              ),
            ),
            child: widget.child.animate().fadeIn(
              duration: const Duration(milliseconds: 1000),
              curve: Curves.easeOut,
            ).slideY(
              begin: 0.1,
              duration: const Duration(milliseconds: 1000),
              curve: Curves.easeOutCubic,
            ),
          ),
        ),
      ],
    );
  }
  
  Widget _buildLoadingScreen(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        gradient: AppColors.backgroundGradient,
      ),
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // 现代化的加载动画
            Container(
              width: 60,
              height: 60,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(30),
                gradient: AppColors.primaryGradient,
                boxShadow: [
                  BoxShadow(
                    color: AppColors.primary.withOpacity(0.3),
                    blurRadius: 20,
                    spreadRadius: 2,
                  ),
                ],
              ),
              child: const CircularProgressIndicator(
                valueColor: AlwaysStoppedAnimation<Color>(AppColors.textPrimary),
                strokeWidth: 3,
              ),
            ).animate(
              onPlay: (controller) => controller.repeat(),
            ).rotate(
              duration: const Duration(seconds: 2),
            ).shimmer(
              duration: const Duration(milliseconds: 1500),
              color: AppColors.primary.withOpacity(0.3),
            ),
            
            const SizedBox(height: AppConstants.paddingLarge),
            
            Text(
              'Loading Horizon Desktop...',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                color: AppColors.textPrimary,
                fontWeight: FontWeight.w600,
              ),
            ).animate().fadeIn(
              delay: const Duration(milliseconds: 500),
              duration: const Duration(milliseconds: 800),
            ),
            
            const SizedBox(height: AppConstants.paddingSmall),
            
            Text(
              'Initializing gaming modules',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: AppColors.textSecondary,
              ),
            ).animate().fadeIn(
              delay: const Duration(milliseconds: 800),
              duration: const Duration(milliseconds: 800),
            ),
          ],
        ),
      ),
    );
  }
  
  Widget _buildErrorScreen(BuildContext context, Object error) {
    return Container(
      decoration: const BoxDecoration(
        gradient: AppColors.backgroundGradient,
      ),
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // 错误图标
            Container(
              width: 80,
              height: 80,
              decoration: BoxDecoration(
                color: AppColors.error.withOpacity(0.1),
                borderRadius: BorderRadius.circular(40),
                border: Border.all(
                  color: AppColors.error.withOpacity(0.3),
                  width: 2,
                ),
              ),
              child: Icon(
                Icons.error_outline,
                size: 40,
                color: AppColors.error,
              ),
            ).animate().scale(
              delay: const Duration(milliseconds: 200),
              duration: const Duration(milliseconds: 600),
              curve: Curves.elasticOut,
            ),
            
            const SizedBox(height: AppConstants.paddingLarge),
            
            Text(
              'Something went wrong',
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                color: AppColors.textPrimary,
                fontWeight: FontWeight.w600,
              ),
            ).animate().fadeIn(
              delay: const Duration(milliseconds: 400),
              duration: const Duration(milliseconds: 800),
            ),
            
            const SizedBox(height: AppConstants.paddingSmall),
            
            Text(
              error.toString(),
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: AppColors.textSecondary,
              ),
              textAlign: TextAlign.center,
            ).animate().fadeIn(
              delay: const Duration(milliseconds: 600),
              duration: const Duration(milliseconds: 800),
            ),
            
            const SizedBox(height: AppConstants.paddingLarge),
            
            Container(
              decoration: AppStyles.gradientButtonDecoration,
              child: ElevatedButton(
                onPressed: () {
                  // 刷新应用
                  ref.refresh(gameModuleProvider);
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.transparent,
                  shadowColor: Colors.transparent,
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppConstants.paddingLarge * 2,
                    vertical: AppConstants.paddingMedium,
                  ),
                ),
                child: const Text(
                  'Retry',
                  style: TextStyle(
                    color: AppColors.textPrimary,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ).animate().fadeIn(
              delay: const Duration(milliseconds: 800),
              duration: const Duration(milliseconds: 800),
            ).scale(
              delay: const Duration(milliseconds: 800),
              duration: const Duration(milliseconds: 400),
              curve: Curves.easeOutBack,
            ),
          ],
        ),
      ),
    );
  }
}

/// 响应式布局组件
class ResponsiveMainLayout extends ConsumerStatefulWidget {
  final Widget child;
  
  const ResponsiveMainLayout({
    super.key,
    required this.child,
  });

  @override
  ConsumerState<ResponsiveMainLayout> createState() => _ResponsiveMainLayoutState();
}

class _ResponsiveMainLayoutState extends ConsumerState<ResponsiveMainLayout> {
  bool _isSidebarExpanded = false;
  bool _isNavigationVisible = true;

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    
    // 根据屏幕宽度调整布局
    if (screenWidth < AppConstants.minAppWidth) {
      // 小屏幕：隐藏导航栏，侧边栏变为抽屉
      return _buildMobileLayout();
    } else if (screenWidth < AppConstants.minAppWidth + 200) {
      // 中等屏幕：折叠侧边栏
      return _buildTabletLayout();
    } else {
      // 大屏幕：标准布局
      return _buildDesktopLayout();
    }
  }

  Widget _buildMobileLayout() {
    return Scaffold(
      backgroundColor: AppColors.background,
      drawer: const Drawer(
        child: Sidebar(isExpanded: true),
      ),
      body: Row(
        children: [
          if (_isNavigationVisible) ...[
            const NavigationPanel(),
            AppStyles.verticalDivider,
          ],
          Expanded(
            child: Container(
              color: AppColors.contentBackground,
              child: widget.child,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTabletLayout() {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Row(
        children: [
          const Sidebar(isExpanded: false),
          AppStyles.verticalDivider,
          const NavigationPanel(),
          AppStyles.verticalDivider,
          Expanded(
            child: Container(
              color: AppColors.contentBackground,
              child: widget.child,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDesktopLayout() {
    return MainLayout(child: widget.child);
  }
}

/// 窗口控制栏
class WindowControls extends StatelessWidget {
  const WindowControls({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 32,
      color: AppColors.backgroundDark,
      child: Row(
        children: [
          // 应用标题
          Expanded(
            child: Container(
              padding: const EdgeInsets.symmetric(
                horizontal: AppConstants.paddingMedium,
              ),
              child: Row(
                children: [
                  Icon(
                    Icons.gamepad,
                    color: AppColors.primary,
                    size: 16,
                  ),
                  const SizedBox(width: AppConstants.paddingSmall),
                  Text(
                    AppConstants.appName,
                    style: Theme.of(context).textTheme.labelMedium?.copyWith(
                      color: AppColors.textPrimary,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
          ),
          
          // 窗口控制按钮（最小化、最大化、关闭）
          Row(
            children: [
              _WindowControlButton(
                icon: Icons.minimize,
                onTap: () {
                  // TODO: 实现最小化
                },
              ),
              _WindowControlButton(
                icon: Icons.crop_square,
                onTap: () {
                  // TODO: 实现最大化/还原
                },
              ),
              _WindowControlButton(
                icon: Icons.close,
                onTap: () {
                  // TODO: 实现关闭
                },
                isClose: true,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _WindowControlButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;
  final bool isClose;

  const _WindowControlButton({
    required this.icon,
    required this.onTap,
    this.isClose = false,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 46,
      height: 32,
      child: InkWell(
        onTap: onTap,
        hoverColor: isClose ? AppColors.error : AppColors.hover,
        child: Icon(
          icon,
          color: AppColors.textSecondary,
          size: 16,
        ),
      ),
    );
  }
} 