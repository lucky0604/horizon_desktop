// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

HorizonUser _$HorizonUserFromJson(Map<String, dynamic> json) => HorizonUser(
      id: json['id'] as String,
      email: json['email'] as String,
      displayName: json['displayName'] as String?,
      avatarUrl: json['avatarUrl'] as String?,
      createdAt: DateTime.parse(json['createdAt'] as String),
      lastSeen: DateTime.parse(json['lastSeen'] as String),
      preferences:
          UserPreferences.fromJson(json['preferences'] as Map<String, dynamic>),
      linkedGames: (json['linkedGames'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
    );

Map<String, dynamic> _$HorizonUserToJson(HorizonUser instance) =>
    <String, dynamic>{
      'id': instance.id,
      'email': instance.email,
      'displayName': instance.displayName,
      'avatarUrl': instance.avatarUrl,
      'createdAt': instance.createdAt.toIso8601String(),
      'lastSeen': instance.lastSeen.toIso8601String(),
      'preferences': instance.preferences,
      'linkedGames': instance.linkedGames,
    };

UserPreferences _$UserPreferencesFromJson(Map<String, dynamic> json) =>
    UserPreferences(
      theme: json['theme'] as String? ?? 'dark',
      language: json['language'] as String? ?? 'zh_CN',
      enableNotifications: json['enableNotifications'] as bool? ?? true,
      autoSyncData: json['autoSyncData'] as bool? ?? true,
      gameSettings: json['gameSettings'] as Map<String, dynamic>? ?? const {},
    );

Map<String, dynamic> _$UserPreferencesToJson(UserPreferences instance) =>
    <String, dynamic>{
      'theme': instance.theme,
      'language': instance.language,
      'enableNotifications': instance.enableNotifications,
      'autoSyncData': instance.autoSyncData,
      'gameSettings': instance.gameSettings,
    };

HorizonAuthState _$HorizonAuthStateFromJson(Map<String, dynamic> json) =>
    HorizonAuthState(
      user: json['user'] == null
          ? null
          : HorizonUser.fromJson(json['user'] as Map<String, dynamic>),
      isLoading: json['isLoading'] as bool? ?? false,
      error: json['error'] as String?,
      isAuthenticated: json['isAuthenticated'] as bool? ?? false,
    );

Map<String, dynamic> _$HorizonAuthStateToJson(HorizonAuthState instance) =>
    <String, dynamic>{
      'user': instance.user,
      'isLoading': instance.isLoading,
      'error': instance.error,
      'isAuthenticated': instance.isAuthenticated,
    };
