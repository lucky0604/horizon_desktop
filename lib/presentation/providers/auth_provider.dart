import 'dart:async';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/services/local_auth_service.dart';
import '../../data/models/user.dart';

// 本地认证服务提供者
final localAuthServiceProvider = Provider<LocalAuthService>((ref) {
  print('🔧 创建 LocalAuthService 实例');
  return LocalAuthService();
});

// 认证状态提供者
final authStateProvider = StateProvider<HorizonAuthState>((ref) {
  print('📡 创建 authStateProvider');
  // 初始化为未认证状态
  return HorizonAuthState.unauthenticated();
});

// 当前用户提供者
final currentUserProvider = Provider<HorizonUser?>((ref) {
  final authState = ref.watch(authStateProvider);
  return authState.user;
});

// 认证控制器
final authControllerProvider = StateNotifierProvider<AuthController, HorizonAuthState>((ref) {
  print('🎮 创建 AuthController 实例');
  final authService = ref.watch(localAuthServiceProvider);
  return AuthController(authService, ref);
});

class AuthController extends StateNotifier<HorizonAuthState> {
  final LocalAuthService _authService;
  final Ref _ref;
  late StreamSubscription<HorizonAuthState> _authStateSubscription;

  AuthController(this._authService, this._ref) : super(HorizonAuthState.unauthenticated()) {
    print('🎮 AuthController 构造函数被调用');
    // 初始化数据库连接
    _initialize();
  }

  Future<void> _initialize() async {
    try {
      print('🔄 正在初始化认证服务...');
      await _authService.initialize();
      print('✅ 认证服务初始化完成');
      
      // 初始化完成后开始监听认证状态变化
      print('🔗 开始监听认证状态变化');
      _authStateSubscription = _authService.authStateChanges.listen((authState) {
        print('🎛️ AuthController - 状态更新: ${authState.isAuthenticated ? "已登录" : "未登录"}');
        if (authState.user != null) {
          print('👤 用户信息: ${authState.user!.name} (${authState.user!.email})');
        }
        // 更新状态提供者
        _ref.read(authStateProvider.notifier).state = authState;
        state = authState;
      });
    } catch (e, stackTrace) {
      print('❌ 认证服务初始化失败: $e');
      print('_STACK_TRACE_: $stackTrace');
      final errorState = HorizonAuthState.error('数据库连接失败: $e');
      _ref.read(authStateProvider.notifier).state = errorState;
      state = errorState;
    }
  }

  // 登录
  Future<void> signIn({
    required String email,
    required String password,
  }) async {
    print('🔐 尝试登录: $email');
    state = HorizonAuthState.loading();
    _ref.read(authStateProvider.notifier).state = HorizonAuthState.loading();
    
    final result = await _authService.signIn(
      email: email,
      password: password,
    );

    if (result.isSuccess && result.user != null) {
      print('✅ 登录成功');
      final authState = HorizonAuthState.authenticated(result.user!);
      _ref.read(authStateProvider.notifier).state = authState;
      state = authState;
    } else {
      print('❌ 登录失败: ${result.error}');
      final errorState = HorizonAuthState.error(result.error ?? '登录失败');
      _ref.read(authStateProvider.notifier).state = errorState;
      state = errorState;
    }
  }

  // 注册
  Future<void> signUp({
    required String email,
    required String password,
    String? displayName,
  }) async {
    print('📝 尝试注册: $email');
    state = HorizonAuthState.loading();
    _ref.read(authStateProvider.notifier).state = HorizonAuthState.loading();
    
    final result = await _authService.signUp(
      email: email,
      password: password,
      displayName: displayName,
    );

    if (result.isSuccess && result.user != null) {
      print('🎉 注册成功 - 正在设置认证状态');
      final authState = HorizonAuthState.authenticated(result.user!);
      _ref.read(authStateProvider.notifier).state = authState;
      state = authState;
    } else {
      print('❌ 注册失败: ${result.error}');
      final errorState = HorizonAuthState.error(result.error ?? '注册失败');
      _ref.read(authStateProvider.notifier).state = errorState;
      state = errorState;
    }
  }

  // 登出
  Future<void> signOut() async {
    print('🚪 尝试登出');
    state = HorizonAuthState.loading();
    _ref.read(authStateProvider.notifier).state = HorizonAuthState.loading();
    
    final result = await _authService.signOut();
    
    if (result.isSuccess) {
      print('✅ 登出成功');
      final authState = HorizonAuthState.unauthenticated();
      _ref.read(authStateProvider.notifier).state = authState;
      state = authState;
    } else {
      print('❌ 登出失败: ${result.error}');
      final errorState = HorizonAuthState.error(result.error ?? '登出失败');
      _ref.read(authStateProvider.notifier).state = errorState;
      state = errorState;
    }
  }

  // 重置密码
  Future<void> resetPassword(String email) async {
    state = HorizonAuthState.loading();
    _ref.read(authStateProvider.notifier).state = HorizonAuthState.loading();
    
    final result = await _authService.resetPassword(email);
    
    if (result.isSuccess) {
      final authState = HorizonAuthState.unauthenticated();
      _ref.read(authStateProvider.notifier).state = authState;
      state = authState;
    } else {
      final errorState = HorizonAuthState.error(result.error ?? '重置密码失败');
      _ref.read(authStateProvider.notifier).state = errorState;
      state = errorState;
    }
  }

  // 清除错误
  void clearError() {
    if (state.error != null) {
      final newState = state.copyWith(error: null);
      _ref.read(authStateProvider.notifier).state = newState;
      state = newState;
    }
  }

  @override
  void dispose() {
    print('🧹 清理 AuthController 资源');
    _authStateSubscription.cancel();
    super.dispose();
  }
}