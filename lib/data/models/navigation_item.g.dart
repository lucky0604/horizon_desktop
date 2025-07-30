// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'navigation_item.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

NavigationItem _$NavigationItemFromJson(Map<String, dynamic> json) =>
    NavigationItem(
      id: json['id'] as String,
      title: json['title'] as String,
      icon: json['icon'] as String,
      route: json['route'] as String,
      enabled: json['enabled'] as bool,
      order: (json['order'] as num).toInt(),
      description: json['description'] as String,
    );

Map<String, dynamic> _$NavigationItemToJson(NavigationItem instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'icon': instance.icon,
      'route': instance.route,
      'enabled': instance.enabled,
      'order': instance.order,
      'description': instance.description,
    };

NavigationItemList _$NavigationItemListFromJson(Map<String, dynamic> json) =>
    NavigationItemList(
      navigationItems: (json['navigation_items'] as List<dynamic>)
          .map((e) => NavigationItem.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$NavigationItemListToJson(NavigationItemList instance) =>
    <String, dynamic>{
      'navigation_items': instance.navigationItems,
    };
