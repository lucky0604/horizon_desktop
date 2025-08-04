import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/theme/app_theme.dart';
import '../../../data/models/game_module.dart';
import '../../../presentation/providers/game_module_provider.dart';
import '../../../presentation/providers/auth_provider.dart';

class Sidebar extends ConsumerStatefulWidget {
  final bool isExpanded;
  final VoidCallback? onToggle;

  const Sidebar({
    super.key,
    this.isExpanded = false,
    this.onToggle,
  });

  @override
  ConsumerState<Sidebar> createState() => _SidebarState();
}

class _SidebarState extends ConsumerState<Sidebar> {
  String? _selectedGameId;

  @override
  Widget build(BuildContext context) {
    final gameModules = ref.watch(gameModuleProvider);
    
    return AnimatedContainer(
      duration: AppConstants.animationMedium,
      curve: Curves.easeInOut,
      width: widget.isExpanded 
          ? AppConstants.sidebarExpandedWidth 
          : AppConstants.sidebarCollapsedWidth,
      height: double.infinity,
      decoration: BoxDecoration(
        gradient: AppColors.cardGradient,
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withOpacity(0.1),
            blurRadius: 15,
            offset: const Offset(4, 0),
          ),
        ],
      ),
      child: Column(
        children: [
          // 顶部切换按钮
          _buildToggleButton(),
          
          // 游戏模块列表
          Expanded(
            child: gameModules.when(
              data: (modules) => _buildGameModuleList(modules.gameModules),
              loading: () => _buildLoadingState(),
              error: (error, stackTrace) => _buildErrorState(),
            ),
          ),
          
          // 底部设置按钮
          _buildBottomActions(),
        ],
      ),
    );
  }

  Widget _buildToggleButton() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(AppConstants.paddingMedium),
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
      child: AnimatedSwitcher(
        duration: AppConstants.animationMedium,
        transitionBuilder: (child, animation) {
          return ScaleTransition(
            scale: animation,
            child: child,
          );
        },
        child: widget.isExpanded
            ? Container(
                key: const ValueKey('expanded'),
                decoration: BoxDecoration(
                  color: AppColors.textPrimary.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(AppConstants.radiusMedium),
                  border: Border.all(
                    color: AppColors.textPrimary.withOpacity(0.2),
                    width: 1,
                  ),
                ),
                child: IconButton(
                  onPressed: widget.onToggle,
                  icon: AnimatedRotation(
                    turns: widget.isExpanded ? 0.5 : 0,
                    duration: AppConstants.animationMedium,
                    child: Icon(
                      Icons.menu,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  tooltip: widget.isExpanded ? 'Collapse Sidebar' : 'Expand Sidebar',
                ),
              )
            : Center(
                key: const ValueKey('collapsed'),
                child: Container(
                  width: 50,
                  height: 50,
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: AppColors.primaryGradient,
                  ),
                  child: IconButton(
                    onPressed: widget.onToggle,
                    icon: AnimatedRotation(
                      turns: widget.isExpanded ? 0.5 : 0,
                      duration: AppConstants.animationMedium,
                      child: Icon(
                        Icons.menu,
                        color: AppColors.textPrimary,
                      ),
                    ),
                    tooltip: widget.isExpanded ? 'Collapse Sidebar' : 'Expand Sidebar',
                  ),
                ),
              ),
      ),
    ).animate().slideX(
      begin: -0.5,
      duration: const Duration(milliseconds: 400),
      curve: Curves.easeOutCubic,
    );
  }

  Widget _buildGameModuleList(List<GameModule> modules) {
    return ListView.separated(
      padding: const EdgeInsets.all(AppConstants.paddingMedium),
      itemCount: modules.length,
      separatorBuilder: (context, index) => const SizedBox(
        height: AppConstants.paddingMedium,
      ),
      itemBuilder: (context, index) {
        final module = modules[index];
        return _buildGameModuleItem(module, index);
      },
    );
  }

  Widget _buildGameModuleItem(GameModule module, int index) {
    final isSelected = _selectedGameId == module.id;
    final isEnabled = module.enabled;
    
    return Tooltip(
      message: widget.isExpanded ? '' : module.name,
      child: Container(
        decoration: (isSelected && widget.isExpanded)
            ? AppStyles.neonCardDecoration 
            : widget.isExpanded
                ? BoxDecoration(
                    color: AppColors.surfaceDark.withOpacity(0.3),
                    borderRadius: BorderRadius.circular(AppConstants.radiusLarge),
                    border: Border.all(
                      color: AppColors.divider.withOpacity(0.3),
                      width: 1,
                    ),
                  )
                : const BoxDecoration(
                    shape: BoxShape.circle, // 缩起状态使用完美圆形
                    color: Color.fromRGBO(255, 255, 255, 0.05), // 半透明背景
                  ),
        child: widget.isExpanded
          ? // 展开状态 - 使用正常布局
            Material(
                color: Colors.transparent,
                child: InkWell(
                  onTap: isEnabled ? () => _onGameModuleSelected(module) : null,
                  borderRadius: BorderRadius.circular(AppConstants.radiusLarge),
                  child: Container(
                    padding: const EdgeInsets.all(AppConstants.paddingMedium),
                    child: Row(
                      children: [
                        // 游戏图标
                        _buildGameIcon(module, isEnabled, isSelected),
                        
                        const SizedBox(width: AppConstants.paddingMedium),
                        Expanded(
                          child: _buildGameInfo(module, isEnabled),
                        ),
                        
                        // 状态指示器
                        if (!isEnabled)
                          Icon(
                            Icons.lock_outline,
                            color: AppColors.textDisabled,
                            size: 16,
                          ),
                        
                        // 选中指示器
                        if (isSelected)
                          Container(
                            width: 4,
                            height: 20,
                            decoration: BoxDecoration(
                              gradient: AppColors.primaryGradient,
                              borderRadius: BorderRadius.circular(2),
                            ),
                          ),
                      ],
                    ),
                  ),
                ),
              )
          : // 缩起状态 - 使用完美圆形布局
            Material(
                color: Colors.transparent,
                child: InkWell(
                  onTap: isEnabled ? () => _onGameModuleSelected(module) : null,
                  borderRadius: BorderRadius.circular(28), // 匹配圆形图标
                  child: Container(
                    // 在缩起状态下移除padding，使图标能够真正居中
                    padding: EdgeInsets.zero,
                    constraints: const BoxConstraints(
                      minHeight: 56,
                      minWidth: 56,
                    ),
                    child: Center(
                      child: _buildCollapsedGameIcon(module, isEnabled, isSelected),
                    ),
                  ),
                ),
              ),
      ).animate().slideX(
        begin: widget.isExpanded ? 0.5 : 0.3,
        delay: Duration(milliseconds: 200 + (index * 100)),
        duration: const Duration(milliseconds: 600),
        curve: Curves.easeOutCubic,
      ).fadeIn(
        delay: Duration(milliseconds: 200 + (index * 100)),
        duration: const Duration(milliseconds: 600),
      ),
    );
  }

  Widget _buildGameIcon(GameModule module, bool isEnabled, bool isSelected) {
    return AnimatedContainer(
      duration: AppConstants.animationMedium,
      curve: Curves.easeInOut,
      width: 40,
      height: 40,
      decoration: BoxDecoration(
        gradient: isEnabled 
            ? (isSelected ? AppColors.primaryGradient : AppColors.secondaryGradient)
            : null,
        color: !isEnabled ? AppColors.textDisabled.withOpacity(0.3) : null,
        borderRadius: BorderRadius.circular(AppConstants.radiusMedium),
        boxShadow: isSelected && isEnabled ? [
          BoxShadow(
            color: AppColors.primary.withOpacity(0.4),
            blurRadius: 8,
            spreadRadius: 1,
          ),
        ] : null,
      ),
      child: Icon(
        _getGameIcon(module.id),
        color: isEnabled ? AppColors.textPrimary : AppColors.textDisabled,
        size: 22,
      ),
    );
  }

  Widget _buildCollapsedGameIcon(GameModule module, bool isEnabled, bool isSelected) {
    return AnimatedContainer(
      duration: AppConstants.animationMedium,
      curve: Curves.easeInOut,
      width: 56, // 更大的圆形按钮
      height: 56, // 更大的圆形按钮
      decoration: BoxDecoration(
        shape: BoxShape.circle, // 完美圆形
        gradient: isEnabled 
            ? (isSelected ? AppColors.primaryGradient : AppColors.secondaryGradient)
            : null,
        color: !isEnabled ? AppColors.textDisabled.withOpacity(0.3) : null,
        boxShadow: isSelected && isEnabled ? [
          BoxShadow(
            color: AppColors.primary.withOpacity(0.4),
            blurRadius: 12,
            spreadRadius: 2,
          ),
        ] : null,
      ),
      child: Icon(
        _getGameIcon(module.id),
        color: isEnabled ? AppColors.textPrimary : AppColors.textDisabled,
        size: 28, // 更大的图标
      ),
    );
  }

  Widget _buildGameInfo(GameModule module, bool isEnabled) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          module.name,
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
            color: isEnabled ? AppColors.textPrimary : AppColors.textDisabled,
            fontWeight: FontWeight.w600,
          ),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        if (module.version.isNotEmpty) ...[
          const SizedBox(height: 2),
          Text(
            'v${module.version}',
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
              color: isEnabled ? AppColors.textSecondary : AppColors.textDisabled,
            ),
          ),
        ],
        if (!isEnabled) ...[
          const SizedBox(height: 2),
          Text(
            'Coming Soon',
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
              color: AppColors.warning,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ],
    );
  }

  Widget _buildBottomActions() {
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
      child: Column(
        children: [
          // 用户状态信息
          _buildUserStatus(),
          
          const SizedBox(height: AppConstants.paddingMedium),
          
          // 设置按钮
          _buildBottomButton(
            icon: Icons.settings,
            tooltip: 'Settings',
            onTap: () => _onSettingsPressed(),
          ),
          
          const SizedBox(height: AppConstants.paddingSmall),
          
          // 帮助按钮
          _buildBottomButton(
            icon: Icons.help_outline,
            tooltip: 'Help & Support',
            onTap: () => _onHelpPressed(),
          ),
          
          const SizedBox(height: AppConstants.paddingSmall),
          
          // 退出按钮
          _buildBottomButton(
            icon: Icons.logout,
            tooltip: 'Logout',
            onTap: () => _onLogoutPressed(),
          ),
        ],
      ),
    ).animate().slideY(
      begin: 1,
      delay: const Duration(milliseconds: 800),
      duration: const Duration(milliseconds: 600),
      curve: Curves.easeOutCubic,
    );
  }

  Widget _buildUserStatus() {
    final currentUser = ref.watch(currentUserProvider);
    
    if (widget.isExpanded) {
      // 展开状态显示完整用户信息
      return Container(
        padding: const EdgeInsets.all(AppConstants.paddingMedium),
        decoration: BoxDecoration(
          gradient: AppColors.cardGradient,
          borderRadius: BorderRadius.circular(AppConstants.radiusMedium),
          border: Border.all(
            color: AppColors.primary.withOpacity(0.3),
            width: 1,
          ),
        ),
        child: Row(
          children: [
            Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                gradient: AppColors.secondaryGradient,
                borderRadius: BorderRadius.circular(18),
                boxShadow: [
                  BoxShadow(
                    color: AppColors.secondary.withOpacity(0.3),
                    blurRadius: 6,
                    spreadRadius: 1,
                  ),
                ],
              ),
              child: currentUser?.avatarUrl != null
                  ? ClipRRect(
                      borderRadius: BorderRadius.circular(18),
                      child: Image.network(
                        currentUser!.avatarUrl!,
                        width: 36,
                        height: 36,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) {
                          return const Icon(
                            Icons.person,
                            color: AppColors.textPrimary,
                            size: 20,
                          );
                        },
                      ),
                    )
                  : const Icon(
                      Icons.person,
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
                    currentUser?.name ?? 'Guest',
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: AppColors.textPrimary,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Row(
                    children: [
                      AppStyles.statusIndicator(
                        currentUser?.isOnline == true 
                            ? AppColors.statusOnline 
                            : AppColors.statusOffline,
                      ),
                      const SizedBox(width: 6),
                      Text(
                        currentUser?.isOnline == true ? 'Online' : 'Offline',
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: currentUser?.isOnline == true 
                              ? AppColors.statusOnline 
                              : AppColors.statusOffline,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ).animate().slideY(
        begin: 0.5,
        delay: const Duration(milliseconds: 700),
        duration: const Duration(milliseconds: 600),
        curve: Curves.easeOutCubic,
      );
    } else {
      // 收起状态只显示状态指示器
      return Center(
        child: Container(
          width: 50,
          height: 50,
          decoration: BoxDecoration(
            gradient: AppColors.secondaryGradient,
            borderRadius: BorderRadius.circular(25),
            boxShadow: [
              BoxShadow(
                color: AppColors.secondary.withOpacity(0.3),
                blurRadius: 6,
                spreadRadius: 1,
              ),
            ],
          ),
          child: Stack(
            children: [
              Center(
                child: currentUser?.avatarUrl != null
                    ? ClipRRect(
                        borderRadius: BorderRadius.circular(25),
                        child: Image.network(
                          currentUser!.avatarUrl!,
                          width: 50,
                          height: 50,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) {
                            return const Icon(
                              Icons.person,
                              color: AppColors.textPrimary,
                              size: 24,
                            );
                          },
                        ),
                      )
                    : const Icon(
                        Icons.person,
                        color: AppColors.textPrimary,
                        size: 24,
                      ),
              ),
              Positioned(
                right: 2,
                top: 2,
                child: AppStyles.statusIndicator(
                  currentUser?.isOnline == true 
                      ? AppColors.statusOnline 
                      : AppColors.statusOffline,
                ),
              ),
            ],
          ),
        ),
      ).animate().scale(
        delay: const Duration(milliseconds: 700),
        duration: const Duration(milliseconds: 400),
        curve: Curves.bounceOut,
      );
    }
  }

  Widget _buildBottomButton({
    required IconData icon,
    required String tooltip,
    required VoidCallback onTap,
  }) {
    return AnimatedSwitcher(
      duration: AppConstants.animationMedium,
      transitionBuilder: (child, animation) {
        return ScaleTransition(
          scale: animation,
          child: child,
        );
      },
      child: widget.isExpanded
          ? SizedBox(
              key: const ValueKey('expanded'),
              width: double.infinity,
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(AppConstants.radiusMedium),
                  gradient: AppColors.primaryGradient.withOpacity(0.1),
                ),
                child: IconButton(
                  onPressed: onTap,
                  icon: Icon(
                    icon,
                    color: AppColors.textSecondary,
                  ),
                  tooltip: tooltip,
                ),
              ),
            )
          : Center(
              key: const ValueKey('collapsed'),
              child: Container(
                width: 50,
                height: 50,
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: AppColors.primaryGradient,
                ),
                child: IconButton(
                  onPressed: onTap,
                  icon: Icon(
                    icon,
                    color: AppColors.textSecondary,
                  ),
                  tooltip: tooltip,
                ),
              ),
            ),
    );
  }

  Widget _buildLoadingState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              shape: widget.isExpanded ? BoxShape.rectangle : BoxShape.circle,
              borderRadius: widget.isExpanded ? BorderRadius.circular(20) : null,
              gradient: AppColors.primaryGradient,
            ),
            child: const CircularProgressIndicator(
              valueColor: AlwaysStoppedAnimation<Color>(AppColors.textPrimary),
              strokeWidth: 2,
            ),
          ).animate(
            onPlay: (controller) => controller.repeat(),
          ).rotate(
            duration: const Duration(seconds: 2),
          ),
          if (widget.isExpanded) ...[
            const SizedBox(height: AppConstants.paddingMedium),
            Text(
              'Loading Games...',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: AppColors.textSecondary,
              ),
            ).animate().fadeIn(
              delay: const Duration(milliseconds: 500),
              duration: const Duration(milliseconds: 600),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildErrorState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 50,
            height: 50,
            decoration: BoxDecoration(
              shape: widget.isExpanded ? BoxShape.rectangle : BoxShape.circle,
              borderRadius: widget.isExpanded ? BorderRadius.circular(25) : null,
              color: AppColors.error.withOpacity(0.1),
              border: Border.all(
                color: AppColors.error.withOpacity(0.3),
                width: 2,
              ),
            ),
            child: Icon(
              Icons.error_outline,
              color: AppColors.error,
              size: 24,
            ),
          ).animate().scale(
            delay: const Duration(milliseconds: 200),
            duration: const Duration(milliseconds: 600),
            curve: Curves.elasticOut,
          ),
          if (widget.isExpanded) ...[
            const SizedBox(height: AppConstants.paddingMedium),
            Text(
              'Failed to load',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: AppColors.textPrimary,
                fontWeight: FontWeight.w500,
              ),
            ).animate().fadeIn(
              delay: const Duration(milliseconds: 400),
              duration: const Duration(milliseconds: 600),
            ),
            const SizedBox(height: AppConstants.paddingSmall),
            TextButton(
              onPressed: () => ref.refresh(gameModuleProvider),
              child: Text(
                'Retry',
                style: TextStyle(
                  color: AppColors.primary,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ).animate().fadeIn(
              delay: const Duration(milliseconds: 600),
              duration: const Duration(milliseconds: 600),
            ),
          ],
        ],
      ),
    );
  }

  IconData _getGameIcon(String gameId) {
    switch (gameId) {
      case 'wow':
        return Icons.shield;
      case 'ff14':
        return Icons.auto_awesome;
      case 'diablo4':
        return Icons.whatshot;
      default:
        return Icons.sports_esports;
    }
  }

  void _onGameModuleSelected(GameModule module) {
    setState(() {
      _selectedGameId = module.id;
    });
    
    // 通知provider更新选中的游戏模块
    ref.read(selectedGameModuleProvider.notifier).state = module.id;
  }

  void _onSettingsPressed() {
    // TODO: 实现设置页面导航
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Settings feature coming soon!'),
        backgroundColor: AppColors.primary,
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  void _onHelpPressed() {
    // TODO: 实现帮助页面导航
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Help & Support feature coming soon!'),
        backgroundColor: AppColors.info,
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  void _onLogoutPressed() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppColors.surface,
        title: Text(
          '确认退出',
          style: Theme.of(context).textTheme.headlineSmall?.copyWith(
            color: AppColors.textPrimary,
          ),
        ),
        content: Text(
          '确定要退出登录吗？',
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
            color: AppColors.textSecondary,
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: Text(
              '取消',
              style: TextStyle(color: AppColors.textSecondary),
            ),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.of(context).pop();
              _performLogout();
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.error,
              foregroundColor: AppColors.textPrimary,
            ),
            child: Text('退出'),
          ),
        ],
      ),
    );
  }

  void _performLogout() async {
    try {
      final authController = ref.read(authControllerProvider.notifier);
      await authController.signOut();
      
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('已成功退出登录'),
            backgroundColor: AppColors.success,
            behavior: SnackBarBehavior.floating,
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('退出登录失败: $e'),
            backgroundColor: AppColors.error,
            behavior: SnackBarBehavior.floating,
          ),
        );
      }
    }
  }
}

