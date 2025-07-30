import 'package:json_annotation/json_annotation.dart';

part 'wow_character.g.dart';

@JsonSerializable()
class WowCharacter {
  final String id;
  final String name;
  final String realm;
  final int level;
  @JsonKey(name: 'class')
  final String characterClass;
  final String race;
  final String gender;
  final String? guild;
  final String avatar;
  @JsonKey(name: 'last_login')
  final String lastLogin;
  @JsonKey(name: 'is_main')
  final bool isMain;
  @JsonKey(name: 'item_level')
  final int itemLevel;
  final Specialization specialization;
  final CharacterStats stats;
  final List<Equipment> equipment;
  final Talents talents;

  const WowCharacter({
    required this.id,
    required this.name,
    required this.realm,
    required this.level,
    required this.characterClass,
    required this.race,
    required this.gender,
    this.guild,
    required this.avatar,
    required this.lastLogin,
    required this.isMain,
    required this.itemLevel,
    required this.specialization,
    required this.stats,
    required this.equipment,
    required this.talents,
  });

  factory WowCharacter.fromJson(Map<String, dynamic> json) => _$WowCharacterFromJson(json);
  Map<String, dynamic> toJson() => _$WowCharacterToJson(this);

  WowCharacter copyWith({
    String? id,
    String? name,
    String? realm,
    int? level,
    String? characterClass,
    String? race,
    String? gender,
    String? guild,
    String? avatar,
    String? lastLogin,
    bool? isMain,
    int? itemLevel,
    Specialization? specialization,
    CharacterStats? stats,
    List<Equipment>? equipment,
    Talents? talents,
  }) {
    return WowCharacter(
      id: id ?? this.id,
      name: name ?? this.name,
      realm: realm ?? this.realm,
      level: level ?? this.level,
      characterClass: characterClass ?? this.characterClass,
      race: race ?? this.race,
      gender: gender ?? this.gender,
      guild: guild ?? this.guild,
      avatar: avatar ?? this.avatar,
      lastLogin: lastLogin ?? this.lastLogin,
      isMain: isMain ?? this.isMain,
      itemLevel: itemLevel ?? this.itemLevel,
      specialization: specialization ?? this.specialization,
      stats: stats ?? this.stats,
      equipment: equipment ?? this.equipment,
      talents: talents ?? this.talents,
    );
  }
}

@JsonSerializable()
class Specialization {
  final String active;
  final String name;
  final String icon;

  const Specialization({
    required this.active,
    required this.name,
    required this.icon,
  });

  factory Specialization.fromJson(Map<String, dynamic> json) => _$SpecializationFromJson(json);
  Map<String, dynamic> toJson() => _$SpecializationToJson(this);
}

@JsonSerializable()
class CharacterStats {
  final int? intellect;
  final int? strength;
  final int? agility;
  final int stamina;
  @JsonKey(name: 'critical_strike')
  final int criticalStrike;
  final int haste;
  final int mastery;
  final int versatility;

  const CharacterStats({
    this.intellect,
    this.strength,
    this.agility,
    required this.stamina,
    required this.criticalStrike,
    required this.haste,
    required this.mastery,
    required this.versatility,
  });

  factory CharacterStats.fromJson(Map<String, dynamic> json) => _$CharacterStatsFromJson(json);
  Map<String, dynamic> toJson() => _$CharacterStatsToJson(this);
}

@JsonSerializable()
class Equipment {
  final String slot;
  @JsonKey(name: 'item_id')
  final int itemId;
  final String name;
  @JsonKey(name: 'item_level')
  final int itemLevel;
  final String quality;
  final String icon;

  const Equipment({
    required this.slot,
    required this.itemId,
    required this.name,
    required this.itemLevel,
    required this.quality,
    required this.icon,
  });

  factory Equipment.fromJson(Map<String, dynamic> json) => _$EquipmentFromJson(json);
  Map<String, dynamic> toJson() => _$EquipmentToJson(this);
}

@JsonSerializable()
class Talents {
  @JsonKey(name: 'class_talents')
  final List<Talent> classTalents;
  @JsonKey(name: 'spec_talents')
  final List<Talent> specTalents;

  const Talents({
    required this.classTalents,
    required this.specTalents,
  });

  factory Talents.fromJson(Map<String, dynamic> json) => _$TalentsFromJson(json);
  Map<String, dynamic> toJson() => _$TalentsToJson(this);
}

@JsonSerializable()
class Talent {
  final String id;
  final String name;
  final int rank;
  @JsonKey(name: 'max_rank')
  final int maxRank;
  final String icon;

  const Talent({
    required this.id,
    required this.name,
    required this.rank,
    required this.maxRank,
    required this.icon,
  });

  factory Talent.fromJson(Map<String, dynamic> json) => _$TalentFromJson(json);
  Map<String, dynamic> toJson() => _$TalentToJson(this);
}

@JsonSerializable()
class WowCharacterList {
  final List<WowCharacter> characters;

  const WowCharacterList({
    required this.characters,
  });

  factory WowCharacterList.fromJson(Map<String, dynamic> json) => _$WowCharacterListFromJson(json);
  Map<String, dynamic> toJson() => _$WowCharacterListToJson(this);
} 