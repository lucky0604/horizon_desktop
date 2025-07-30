import 'package:json_annotation/json_annotation.dart';

part 'navigation_item.g.dart';

@JsonSerializable()
class NavigationItem {
  final String id;
  final String title;
  final String icon;
  final String route;
  final bool enabled;
  final int order;
  final String description;

  const NavigationItem({
    required this.id,
    required this.title,
    required this.icon,
    required this.route,
    required this.enabled,
    required this.order,
    required this.description,
  });

  factory NavigationItem.fromJson(Map<String, dynamic> json) => _$NavigationItemFromJson(json);
  Map<String, dynamic> toJson() => _$NavigationItemToJson(this);

  NavigationItem copyWith({
    String? id,
    String? title,
    String? icon,
    String? route,
    bool? enabled,
    int? order,
    String? description,
  }) {
    return NavigationItem(
      id: id ?? this.id,
      title: title ?? this.title,
      icon: icon ?? this.icon,
      route: route ?? this.route,
      enabled: enabled ?? this.enabled,
      order: order ?? this.order,
      description: description ?? this.description,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is NavigationItem &&
        other.id == id &&
        other.title == title &&
        other.icon == icon &&
        other.route == route &&
        other.enabled == enabled &&
        other.order == order &&
        other.description == description;
  }

  @override
  int get hashCode {
    return Object.hash(
      id,
      title,
      icon,
      route,
      enabled,
      order,
      description,
    );
  }

  @override
  String toString() {
    return 'NavigationItem(id: $id, title: $title, route: $route, enabled: $enabled)';
  }
}

@JsonSerializable()
class NavigationItemList {
  @JsonKey(name: 'navigation_items')
  final List<NavigationItem> navigationItems;

  const NavigationItemList({
    required this.navigationItems,
  });

  factory NavigationItemList.fromJson(Map<String, dynamic> json) => _$NavigationItemListFromJson(json);
  Map<String, dynamic> toJson() => _$NavigationItemListToJson(this);
} 