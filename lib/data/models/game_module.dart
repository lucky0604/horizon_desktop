import 'package:json_annotation/json_annotation.dart';

part 'game_module.g.dart';

@JsonSerializable()
class GameModule {
  final String id;
  final String name;
  final String icon;
  final bool enabled;
  final int order;
  final String description;
  final String version;
  final List<String> features;

  const GameModule({
    required this.id,
    required this.name,
    required this.icon,
    required this.enabled,
    required this.order,
    required this.description,
    required this.version,
    required this.features,
  });

  factory GameModule.fromJson(Map<String, dynamic> json) => _$GameModuleFromJson(json);
  Map<String, dynamic> toJson() => _$GameModuleToJson(this);

  GameModule copyWith({
    String? id,
    String? name,
    String? icon,
    bool? enabled,
    int? order,
    String? description,
    String? version,
    List<String>? features,
  }) {
    return GameModule(
      id: id ?? this.id,
      name: name ?? this.name,
      icon: icon ?? this.icon,
      enabled: enabled ?? this.enabled,
      order: order ?? this.order,
      description: description ?? this.description,
      version: version ?? this.version,
      features: features ?? this.features,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is GameModule &&
        other.id == id &&
        other.name == name &&
        other.icon == icon &&
        other.enabled == enabled &&
        other.order == order &&
        other.description == description &&
        other.version == version &&
        _listEquals(other.features, features);
  }

  @override
  int get hashCode {
    return Object.hash(
      id,
      name,
      icon,
      enabled,
      order,
      description,
      version,
      features,
    );
  }

  @override
  String toString() {
    return 'GameModule(id: $id, name: $name, enabled: $enabled, order: $order)';
  }
}

bool _listEquals<T>(List<T>? a, List<T>? b) {
  if (a == null) return b == null;
  if (b == null || a.length != b.length) return false;
  for (int index = 0; index < a.length; index += 1) {
    if (a[index] != b[index]) return false;
  }
  return true;
}

@JsonSerializable()
class GameModuleList {
  @JsonKey(name: 'game_modules')
  final List<GameModule> gameModules;

  const GameModuleList({
    required this.gameModules,
  });

  factory GameModuleList.fromJson(Map<String, dynamic> json) => _$GameModuleListFromJson(json);
  Map<String, dynamic> toJson() => _$GameModuleListToJson(this);
} 