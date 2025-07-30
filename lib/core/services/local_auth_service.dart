import 'dart:async';
import 'dart:math';
import '../../data/models/user.dart';

class LocalAuthService {
  static final LocalAuthService _instance = LocalAuthService._internal();
  factory LocalAuthService() => _instance;
  LocalAuthService._internal();

  final StreamController<HorizonAuthState> _authStateController = 
      StreamController<HorizonAuthState>.broadcast();
  bool _hasSentInitialState = false;
  final Map<String, _MockUser> _users = {};
  HorizonUser? _currentUser;

  // 初始化服务
  Future<void> initialize() async {
    print('🔄 模拟认证服务开始初始化...');
    
    // 添加一个测试用户
    _users['test@example.com'] = _MockUser(
      id: '1',
      email: 'test@example.com',
      passwordHash: _hashPassword('password123'),
      displayName: 'Test User',
      createdAt: DateTime.now(),
      lastSeen: DateTime.now(),
    );
    
    print('✅ 模拟认证服务初始化完成');
  }

  // 认证状态流
  Stream<HorizonAuthState> get authStateChanges {
    print('🔍 authStateChanges 流被访问');
    if (!_hasSentInitialState) {
      print('📤 发送初始未认证状态');
      _authStateController.add(HorizonAuthState.unauthenticated());
      _hasSentInitialState = true;
    }
    return _authStateController.stream;
  }

  // 当前用户
  HorizonUser? get currentUser => _currentUser;

  // 用户注册
  Future<AuthResult> signUp({
    required String email,
    required String password,
    String? displayName,
  }) async {
    print('📝 尝试注册用户: $email');
    try {
      // 检查邮箱是否已存在
      if (_users.containsKey(email)) {
        print('❌ 邮箱已被注册: $email');
        return AuthResult.error('该邮箱已被注册');
      }

      // 创建新用户
      final newUser = _MockUser(
        id: '${_users.length + 1}',
        email: email,
        passwordHash: _hashPassword(password),
        displayName: displayName ?? email.split('@').first,
        createdAt: DateTime.now(),
        lastSeen: DateTime.now(),
      );

      _users[email] = newUser;
      final horizonUser = _mockUserToHorizonUser(newUser);
      _currentUser = horizonUser;
      print('📤 发送注册成功状态');
      _authStateController.add(HorizonAuthState.authenticated(horizonUser));
      
      print('✅ 用户注册成功: $email');
      return AuthResult.success(horizonUser);
    } catch (e) {
      print('❌ 注册错误: $e');
      return AuthResult.error('注册时发生错误: $e');
    }
  }

  // 用户登录
  Future<AuthResult> signIn({
    required String email,
    required String password,
  }) async {
    print('🔐 尝试登录用户: $email');
    try {
      final mockUser = _users[email];
      if (mockUser == null) {
        print('❌ 用户不存在: $email');
        return AuthResult.error('用户不存在');
      }

      final inputPasswordHash = _hashPassword(password);
      if (mockUser.passwordHash != inputPasswordHash) {
        print('❌ 密码错误: $email');
        return AuthResult.error('密码错误');
      }

      // 更新最后登录时间
      _users[email] = mockUser.copyWith(lastSeen: DateTime.now());
      
      final horizonUser = _mockUserToHorizonUser(_users[email]!);
      _currentUser = horizonUser;
      print('📤 发送登录成功状态');
      _authStateController.add(HorizonAuthState.authenticated(horizonUser));
      
      print('✅ 用户登录成功: $email');
      return AuthResult.success(horizonUser);
    } catch (e) {
      print('❌ 登录错误: $e');
      return AuthResult.error('登录时发生错误: $e');
    }
  }

  // 用户登出
  Future<AuthResult> signOut() async {
    print('🚪 尝试登出用户');
    try {
      _currentUser = null;
      print('📤 发送登出状态');
      _authStateController.add(HorizonAuthState.unauthenticated());
      print('✅ 用户登出成功');
      return AuthResult.success(null);
    } catch (e) {
      print('❌ 登出错误: $e');
      return AuthResult.error('登出失败: $e');
    }
  }

  // 重置密码（简化版本）
  Future<AuthResult> resetPassword(String email) async {
    try {
      return AuthResult.success(null);
    } catch (e) {
      return AuthResult.error('重置密码失败: $e');
    }
  }

  // 密码加密（模拟）
  String _hashPassword(String password) {
    // 简单的模拟哈希，实际应用中应使用更强的哈希算法
    return 'hashed_$password';
  }

  // 将模拟用户转换为 HorizonUser
  HorizonUser _mockUserToHorizonUser(_MockUser mockUser) {
    return HorizonUser(
      id: mockUser.id,
      email: mockUser.email,
      displayName: mockUser.displayName,
      avatarUrl: null,
      createdAt: mockUser.createdAt,
      lastSeen: mockUser.lastSeen,
      preferences: const UserPreferences(),
      linkedGames: const [],
    );
  }

  // 关闭服务
  Future<void> close() async {
    print('🚫 关闭认证服务');
    await _authStateController.close();
  }
}

// 模拟用户类
class _MockUser {
  final String id;
  final String email;
  final String passwordHash;
  final String displayName;
  final DateTime createdAt;
  final DateTime lastSeen;

  _MockUser({
    required this.id,
    required this.email,
    required this.passwordHash,
    required this.displayName,
    required this.createdAt,
    required this.lastSeen,
  });

  _MockUser copyWith({
    String? id,
    String? email,
    String? passwordHash,
    String? displayName,
    DateTime? createdAt,
    DateTime? lastSeen,
  }) {
    return _MockUser(
      id: id ?? this.id,
      email: email ?? this.email,
      passwordHash: passwordHash ?? this.passwordHash,
      displayName: displayName ?? this.displayName,
      createdAt: createdAt ?? this.createdAt,
      lastSeen: lastSeen ?? this.lastSeen,
    );
  }
}

// 认证结果类
class AuthResult {
  final HorizonUser? user;
  final String? error;
  final bool isSuccess;

  const AuthResult._({
    this.user,
    this.error,
    required this.isSuccess,
  });

  factory AuthResult.success(HorizonUser? user) => AuthResult._(
        user: user,
        isSuccess: true,
      );

  factory AuthResult.error(String error) => AuthResult._(
        error: error,
        isSuccess: false,
      );
}