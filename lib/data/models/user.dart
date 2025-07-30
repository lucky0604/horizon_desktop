import 'package:json_annotation/json_annotation.dart';

part 'user.g.dart';

@JsonSerializable()
class HorizonUser {
  final String id;
  final String email;
  final String? displayName;
  final String? avatarUrl;
  final DateTime createdAt;
  final DateTime lastSeen;
  final UserPreferences preferences;
  final List<String> linkedGames;

  const HorizonUser({
    required this.id,
    required this.email,
    this.displayName,
    this.avatarUrl,
    required this.createdAt,
    required this.lastSeen,
    required this.preferences,
    this.linkedGames = const [],
  });

  factory HorizonUser.fromJson(Map<String, dynamic> json) => 
      _$HorizonUserFromJson(json);

  Map<String, dynamic> toJson() => _$HorizonUserToJson(this);

  HorizonUser copyWith({
    String? id,
    String? email,
    String? displayName,
    String? avatarUrl,
    DateTime? createdAt,
    DateTime? lastSeen,
    UserPreferences? preferences,
    List<String>? linkedGames,
  }) {
    return HorizonUser(
      id: id ?? this.id,
      email: email ?? this.email,
      displayName: displayName ?? this.displayName,
      avatarUrl: avatarUrl ?? this.avatarUrl,
      createdAt: createdAt ?? this.createdAt,
      lastSeen: lastSeen ?? this.lastSeen,
      preferences: preferences ?? this.preferences,
      linkedGames: linkedGames ?? this.linkedGames,
    );
  }

  String get name => displayName ?? email.split('@').first;
  
  bool get isOnline {
    final now = DateTime.now();
    final difference = now.difference(lastSeen);
    return difference.inMinutes < 5; // 5分钟内算在线
  }
}

@JsonSerializable()
class UserPreferences {
  final String theme;
  final String language;
  final bool enableNotifications;
  final bool autoSyncData;
  final Map<String, dynamic> gameSettings;

  const UserPreferences({
    this.theme = 'dark',
    this.language = 'zh_CN',
    this.enableNotifications = true,
    this.autoSyncData = true,
    this.gameSettings = const {},
  });

  factory UserPreferences.fromJson(Map<String, dynamic> json) => 
      _$UserPreferencesFromJson(json);

  Map<String, dynamic> toJson() => _$UserPreferencesToJson(this);

  UserPreferences copyWith({
    String? theme,
    String? language,
    bool? enableNotifications,
    bool? autoSyncData,
    Map<String, dynamic>? gameSettings,
  }) {
    return UserPreferences(
      theme: theme ?? this.theme,
      language: language ?? this.language,
      enableNotifications: enableNotifications ?? this.enableNotifications,
      autoSyncData: autoSyncData ?? this.autoSyncData,
      gameSettings: gameSettings ?? this.gameSettings,
    );
  }
}

@JsonSerializable()
class HorizonAuthState {
  final HorizonUser? user;
  final bool isLoading;
  final String? error;
  final bool isAuthenticated;

  const HorizonAuthState({
    this.user,
    this.isLoading = false,
    this.error,
    this.isAuthenticated = false,
  });

  factory HorizonAuthState.fromJson(Map<String, dynamic> json) => 
      _$HorizonAuthStateFromJson(json);

  Map<String, dynamic> toJson() => _$HorizonAuthStateToJson(this);

  HorizonAuthState copyWith({
    HorizonUser? user,
    bool? isLoading,
    String? error,
    bool? isAuthenticated,
  }) {
    return HorizonAuthState(
      user: user ?? this.user,
      isLoading: isLoading ?? this.isLoading,
      error: error ?? this.error,
      isAuthenticated: isAuthenticated ?? this.isAuthenticated,
    );
  }

  factory HorizonAuthState.loading() => const HorizonAuthState(isLoading: true);
  
  factory HorizonAuthState.authenticated(HorizonUser user) => HorizonAuthState(
    user: user,
    isAuthenticated: true,
  );
  
  factory HorizonAuthState.unauthenticated() => const HorizonAuthState();
  
  factory HorizonAuthState.error(String error) => HorizonAuthState(error: error);
} 