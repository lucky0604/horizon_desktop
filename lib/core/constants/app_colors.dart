import 'package:flutter/material.dart';

/// 现代化Discord风格的颜色常量
class AppColors {
  // 基础色彩 - 更现代化的紫色系
  static const Color primary = Color(0xFF6C5CE7);
  static const Color primaryDark = Color(0xFF5A4FCF);
  static const Color primaryLight = Color(0xFF8B7ED8);
  
  // 辅助色彩 - 更有活力的颜色
  static const Color secondary = Color(0xFF00CEC9);
  static const Color accent = Color(0xFFFF7675);
  static const Color highlight = Color(0xFFFFD93D);
  
  // 成功、警告、错误色彩 - 更鲜艳的颜色
  static const Color success = Color(0xFF00B894);
  static const Color warning = Color(0xFFFFB800);
  static const Color error = Color(0xFFE84393);
  static const Color info = Color(0xFF00CEC9);
  
  // 背景色彩 - 更深沉的现代化背景
  static const Color background = Color(0xFF1A1A2E);
  static const Color backgroundDark = Color(0xFF16213E);
  static const Color backgroundLight = Color(0xFF0F3460);
  static const Color backgroundCard = Color(0xFF1A1A2E);
  
  // 表面色彩 - 增加层次感
  static const Color surface = Color(0xFF1A1A2E);
  static const Color surfaceDark = Color(0xFF16213E);
  static const Color surfaceLight = Color(0xFF0F3460);
  
  // 文字色彩 - 更清晰的层次
  static const Color textPrimary = Color(0xFFFFFFFF);
  static const Color textSecondary = Color(0xFFB2B2B2);
  static const Color textTertiary = Color(0xFF8E8E93);
  static const Color textDisabled = Color(0xFF636366);
  
  // 边框色彩 - 更微妙的边框
  static const Color border = Color(0xFF2A2A3A);
  static const Color borderLight = Color(0xFF3A3A4A);
  static const Color borderDark = Color(0xFF1A1A2A);
  
  // 悬停和选中状态 - 更有活力
  static const Color hover = Color(0xFF2A2A3A);
  static const Color selected = Color(0xFF6C5CE7);
  static const Color selectedLight = Color(0x1A6C5CE7);
  
  // 分割线
  static const Color divider = Color(0xFF2A2A3A);
  
  // 侧边栏特定颜色 - 现代化渐变
  static const Color sidebarBackground = Color(0xFF16213E);
  static const Color sidebarSelected = Color(0xFF6C5CE7);
  static const Color sidebarHover = Color(0xFF1A1A2E);
  
  // 导航栏特定颜色
  static const Color navigationBackground = Color(0xFF1A1A2E);
  static const Color navigationSelected = Color(0xFF6C5CE7);
  static const Color navigationHover = Color(0xFF2A2A3A);
  
  // 内容区域特定颜色
  static const Color contentBackground = Color(0xFF0F3460);
  static const Color contentCard = Color(0xFF1A1A2E);
  
  // 透明度颜色
  static const Color overlay = Color(0x80000000);
  static const Color scrim = Color(0x40000000);
  
  // 渐变色彩 - 现代化渐变效果
  static const LinearGradient primaryGradient = LinearGradient(
    colors: [Color(0xFF6C5CE7), Color(0xFF00CEC9)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
  
  static const LinearGradient secondaryGradient = LinearGradient(
    colors: [Color(0xFF00CEC9), Color(0xFF0984E3)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
  
  static const LinearGradient backgroundGradient = LinearGradient(
    colors: [Color(0xFF1A1A2E), Color(0xFF16213E), Color(0xFF0F3460)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
  
  static const LinearGradient cardGradient = LinearGradient(
    colors: [Color(0xFF1A1A2E), Color(0xFF16213E)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
  
  // 霓虹效果颜色
  static const Color neonPink = Color(0xFFFF006E);
  static const Color neonBlue = Color(0xFF0066FF);
  static const Color neonGreen = Color(0xFF00FF88);
  static const Color neonPurple = Color(0xFF8B00FF);
  
  // 游戏相关颜色 - 更鲜艳的版本
  static const Color wowGold = Color(0xFFFFD700);
  static const Color wowBlue = Color(0xFF00D4FF);
  static const Color wowGreen = Color(0xFF00FF88);
  static const Color wowPurple = Color(0xFF8B00FF);
  static const Color wowOrange = Color(0xFFFF8C00);
  
  // 职业颜色 - 更鲜艳的版本
  static const Map<String, Color> classColors = {
    'warrior': Color(0xFFFFB347),
    'paladin': Color(0xFFFF69B4),
    'hunter': Color(0xFF32CD32),
    'rogue': Color(0xFFFFD700),
    'priest': Color(0xFFFFFFFF),
    'death_knight': Color(0xFFFF1493),
    'shaman': Color(0xFF00BFFF),
    'mage': Color(0xFF00CED1),
    'warlock': Color(0xFF9370DB),
    'monk': Color(0xFF00FF7F),
    'druid': Color(0xFFFF7F00),
    'demon_hunter': Color(0xFFDA70D6),
    'evoker': Color(0xFF20B2AA),
  };
  
  // 品质颜色 - 更鲜艳的版本
  static const Map<String, Color> qualityColors = {
    'poor': Color(0xFFB0B0B0),
    'common': Color(0xFFFFFFFF),
    'uncommon': Color(0xFF32CD32),
    'rare': Color(0xFF00BFFF),
    'epic': Color(0xFF9370DB),
    'legendary': Color(0xFFFF8C00),
    'artifact': Color(0xFFFFD700),
    'heirloom': Color(0xFFFFD700),
  };
  
  // 状态指示器颜色
  static const Color statusOnline = Color(0xFF00FF88);
  static const Color statusAway = Color(0xFFFFD93D);
  static const Color statusBusy = Color(0xFFFF7675);
  static const Color statusOffline = Color(0xFF8E8E93);
  
  // 动画颜色
  static const Color shimmerBase = Color(0xFF2A2A3A);
  static const Color shimmerHighlight = Color(0xFF3A3A4A);
}

/// 明亮主题颜色（未来扩展用）
class AppLightColors {
  static const Color primary = Color(0xFF6C5CE7);
  static const Color background = Color(0xFFFFFFFF);
  static const Color surface = Color(0xFFF8F9FA);
  static const Color textPrimary = Color(0xFF2D3748);
  static const Color textSecondary = Color(0xFF718096);
  // ... 更多明亮主题颜色
} 