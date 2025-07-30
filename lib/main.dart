import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:window_manager/window_manager.dart';
import 'core/theme/app_theme.dart';
import 'core/constants/app_constants.dart';
import 'presentation/widgets/layout/main_layout.dart';
import 'presentation/widgets/layout/main_content.dart';
import 'presentation/pages/simple_auth_page.dart';
import 'presentation/providers/auth_provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // 只在桌面平台上配置窗口
  if (!kIsWeb) {
    await _configureWindow();
  }
  runApp(
    const ProviderScope(
      child: HorizonDesktopApp(),
    ),
  );
}

Future<void> _configureWindow() async {
  await windowManager.ensureInitialized();

  WindowOptions windowOptions = const WindowOptions(
    size: Size(AppConstants.minAppWidth, AppConstants.minAppHeight),
    minimumSize: Size(AppConstants.minAppWidth, AppConstants.minAppHeight),
    center: true,
    backgroundColor: Colors.transparent,
    skipTaskbar: false,
    titleBarStyle: TitleBarStyle.hidden,
    windowButtonVisibility: false,
  );

  await windowManager.waitUntilReadyToShow(windowOptions, () async {
    await windowManager.show();
    await windowManager.focus();
  });
}

class HorizonDesktopApp extends ConsumerWidget {
  const HorizonDesktopApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return MaterialApp(
      title: AppConstants.appName,
      debugShowCheckedModeBanner: false,
      theme: AppTheme.darkTheme,
      home: const MainAppScreen(),
    );
  }
}

class MainAppScreen extends ConsumerStatefulWidget {
  const MainAppScreen({super.key});

  @override
  ConsumerState<MainAppScreen> createState() => _MainAppScreenState();
}

class _MainAppScreenState extends ConsumerState<MainAppScreen> with WindowListener {
  @override
  void initState() {
    super.initState();
    // 只在桌面平台上添加窗口监听器
    if (!kIsWeb) {
      windowManager.addListener(this);
    }
  }

  @override
  void dispose() {
    // 只在桌面平台上移除窗口监听器
    if (!kIsWeb) {
      windowManager.removeListener(this);
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // 触发 AuthController 的初始化
    ref.watch(authControllerProvider);
    
    final authState = ref.watch(authStateProvider);
    print('🔍 当前认证状态: ${authState.runtimeType}');
    print('🔍 认证状态详情: $authState');
    
    // 检查状态类型并相应处理
    if (authState.isLoading) {
      print('⏳ 认证状态加载中...');
      return const Center(
        child: CircularProgressIndicator(),
      );
    }
    
    if (authState.error != null) {
      print('❌ 认证状态错误: ${authState.error}');
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.error_outline,
              size: 48,
              color: Colors.red,
            ),
            const SizedBox(height: 16),
            Text(
              '认证系统错误',
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            const SizedBox(height: 8),
            Text(
              authState.error.toString(),
              style: Theme.of(context).textTheme.bodyMedium,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () {
                print('🔄 重试认证服务');
                ref.invalidate(authStateProvider);
              },
              child: const Text('重试'),
            ),
          ],
        ),
      );
    }
    
    print('✅ 认证状态数据: ${authState.isAuthenticated ? "已认证" : "未认证"}');
    if (authState.isAuthenticated) {
      return const MainLayout(
        child: MainContent(),
      );
    } else {
      return const SimpleAuthPage();
    }
  }

  // ... 其他方法保持不变
  @override
  void onWindowClose() async {
    if (kIsWeb) return; // Web平台不需要处理窗口关闭
    
    bool isPreventClose = await windowManager.isPreventClose();
    if (isPreventClose) {
      // 显示确认对话框
      bool shouldClose = await _showCloseConfirmDialog();
      if (shouldClose) {
        await windowManager.destroy();
      }
    }
  }

  Future<bool> _showCloseConfirmDialog() async {
    return await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('确认退出'),
        content: const Text('确定要退出 Horizon Desktop 吗？'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: const Text('取消'),
          ),
          TextButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: const Text('退出'),
          ),
        ],
      ),
    ) ?? false;
  }

  @override
  void onWindowMaximize() {
    // 处理窗口最大化
  }

  @override
  void onWindowUnmaximize() {
    // 处理窗口还原
  }

  @override
  void onWindowMinimize() {
    // 处理窗口最小化
  }

  @override
  void onWindowRestore() {
    // 处理窗口还原
  }

  @override
  void onWindowResize() {
    // 处理窗口大小变化
  }

  @override
  void onWindowMove() {
    // 处理窗口移动
  }

  @override
  void onWindowEnterFullScreen() {
    // 处理进入全屏
  }

  @override
  void onWindowLeaveFullScreen() {
    // 处理退出全屏
  }
}
