// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'game_module.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GameModule _$GameModuleFromJson(Map<String, dynamic> json) => GameModule(
      id: json['id'] as String,
      name: json['name'] as String,
      icon: json['icon'] as String,
      enabled: json['enabled'] as bool,
      order: (json['order'] as num).toInt(),
      description: json['description'] as String,
      version: json['version'] as String,
      features:
          (json['features'] as List<dynamic>).map((e) => e as String).toList(),
    );

Map<String, dynamic> _$GameModuleToJson(GameModule instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'icon': instance.icon,
      'enabled': instance.enabled,
      'order': instance.order,
      'description': instance.description,
      'version': instance.version,
      'features': instance.features,
    };

GameModuleList _$GameModuleListFromJson(Map<String, dynamic> json) =>
    GameModuleList(
      gameModules: (json['game_modules'] as List<dynamic>)
          .map((e) => GameModule.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$GameModuleListToJson(GameModuleList instance) =>
    <String, dynamic>{
      'game_modules': instance.gameModules,
    };
