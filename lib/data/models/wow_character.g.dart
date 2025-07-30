// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'wow_character.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

WowCharacter _$WowCharacterFromJson(Map<String, dynamic> json) => WowCharacter(
      id: json['id'] as String,
      name: json['name'] as String,
      realm: json['realm'] as String,
      level: (json['level'] as num).toInt(),
      characterClass: json['class'] as String,
      race: json['race'] as String,
      gender: json['gender'] as String,
      guild: json['guild'] as String?,
      avatar: json['avatar'] as String,
      lastLogin: json['last_login'] as String,
      isMain: json['is_main'] as bool,
      itemLevel: (json['item_level'] as num).toInt(),
      specialization: Specialization.fromJson(
          json['specialization'] as Map<String, dynamic>),
      stats: CharacterStats.fromJson(json['stats'] as Map<String, dynamic>),
      equipment: (json['equipment'] as List<dynamic>)
          .map((e) => Equipment.fromJson(e as Map<String, dynamic>))
          .toList(),
      talents: Talents.fromJson(json['talents'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$WowCharacterToJson(WowCharacter instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'realm': instance.realm,
      'level': instance.level,
      'class': instance.characterClass,
      'race': instance.race,
      'gender': instance.gender,
      'guild': instance.guild,
      'avatar': instance.avatar,
      'last_login': instance.lastLogin,
      'is_main': instance.isMain,
      'item_level': instance.itemLevel,
      'specialization': instance.specialization,
      'stats': instance.stats,
      'equipment': instance.equipment,
      'talents': instance.talents,
    };

Specialization _$SpecializationFromJson(Map<String, dynamic> json) =>
    Specialization(
      active: json['active'] as String,
      name: json['name'] as String,
      icon: json['icon'] as String,
    );

Map<String, dynamic> _$SpecializationToJson(Specialization instance) =>
    <String, dynamic>{
      'active': instance.active,
      'name': instance.name,
      'icon': instance.icon,
    };

CharacterStats _$CharacterStatsFromJson(Map<String, dynamic> json) =>
    CharacterStats(
      intellect: (json['intellect'] as num?)?.toInt(),
      strength: (json['strength'] as num?)?.toInt(),
      agility: (json['agility'] as num?)?.toInt(),
      stamina: (json['stamina'] as num).toInt(),
      criticalStrike: (json['critical_strike'] as num).toInt(),
      haste: (json['haste'] as num).toInt(),
      mastery: (json['mastery'] as num).toInt(),
      versatility: (json['versatility'] as num).toInt(),
    );

Map<String, dynamic> _$CharacterStatsToJson(CharacterStats instance) =>
    <String, dynamic>{
      'intellect': instance.intellect,
      'strength': instance.strength,
      'agility': instance.agility,
      'stamina': instance.stamina,
      'critical_strike': instance.criticalStrike,
      'haste': instance.haste,
      'mastery': instance.mastery,
      'versatility': instance.versatility,
    };

Equipment _$EquipmentFromJson(Map<String, dynamic> json) => Equipment(
      slot: json['slot'] as String,
      itemId: (json['item_id'] as num).toInt(),
      name: json['name'] as String,
      itemLevel: (json['item_level'] as num).toInt(),
      quality: json['quality'] as String,
      icon: json['icon'] as String,
    );

Map<String, dynamic> _$EquipmentToJson(Equipment instance) => <String, dynamic>{
      'slot': instance.slot,
      'item_id': instance.itemId,
      'name': instance.name,
      'item_level': instance.itemLevel,
      'quality': instance.quality,
      'icon': instance.icon,
    };

Talents _$TalentsFromJson(Map<String, dynamic> json) => Talents(
      classTalents: (json['class_talents'] as List<dynamic>)
          .map((e) => Talent.fromJson(e as Map<String, dynamic>))
          .toList(),
      specTalents: (json['spec_talents'] as List<dynamic>)
          .map((e) => Talent.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$TalentsToJson(Talents instance) => <String, dynamic>{
      'class_talents': instance.classTalents,
      'spec_talents': instance.specTalents,
    };

Talent _$TalentFromJson(Map<String, dynamic> json) => Talent(
      id: json['id'] as String,
      name: json['name'] as String,
      rank: (json['rank'] as num).toInt(),
      maxRank: (json['max_rank'] as num).toInt(),
      icon: json['icon'] as String,
    );

Map<String, dynamic> _$TalentToJson(Talent instance) => <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'rank': instance.rank,
      'max_rank': instance.maxRank,
      'icon': instance.icon,
    };

WowCharacterList _$WowCharacterListFromJson(Map<String, dynamic> json) =>
    WowCharacterList(
      characters: (json['characters'] as List<dynamic>)
          .map((e) => WowCharacter.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$WowCharacterListToJson(WowCharacterList instance) =>
    <String, dynamic>{
      'characters': instance.characters,
    };
