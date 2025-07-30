import 'package:flutter/material.dart';
import '../constants/app_colors.dart';
import '../constants/app_constants.dart';

/// 应用主题配置
class AppTheme {
  /// 深色主题
  static ThemeData get darkTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      
      // 基础色彩方案
      colorScheme: const ColorScheme.dark(
        primary: AppColors.primary,
        primaryContainer: AppColors.primaryLight,
        secondary: AppColors.secondary,
        secondaryContainer: AppColors.accent,
        surface: AppColors.surface,
        background: AppColors.background,
        error: AppColors.error,
        onPrimary: AppColors.textPrimary,
        onSecondary: AppColors.textPrimary,
        onSurface: AppColors.textPrimary,
        onBackground: AppColors.textPrimary,
        onError: AppColors.textPrimary,
        outline: AppColors.border,
        inversePrimary: AppColors.highlight,
      ),
      
      // 应用栏主题
      appBarTheme: const AppBarTheme(
        backgroundColor: AppColors.background,
        foregroundColor: AppColors.textPrimary,
        elevation: 0,
        centerTitle: true,
        titleTextStyle: TextStyle(
          fontSize: AppConstants.fontSizeTitle,
          fontWeight: FontWeight.w600,
          color: AppColors.textPrimary,
        ),
      ),
      
      // 卡片主题 - 使用渐变和现代化阴影
      cardTheme: CardThemeData(
        color: AppColors.contentCard,
        elevation: 4,
        shadowColor: AppColors.primary.withOpacity(0.1),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppConstants.radiusLarge),
        ),
      ),
      
      // 按钮主题 - 现代化设计
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primary,
          foregroundColor: AppColors.textPrimary,
          elevation: 6,
          shadowColor: AppColors.primary.withOpacity(0.3),
          padding: const EdgeInsets.symmetric(
            horizontal: AppConstants.paddingLarge,
            vertical: AppConstants.paddingMedium,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppConstants.radiusLarge),
          ),
          textStyle: const TextStyle(
            fontSize: AppConstants.fontSizeMedium,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      
      // 文本按钮主题
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: AppColors.primary,
          padding: const EdgeInsets.symmetric(
            horizontal: AppConstants.paddingLarge,
            vertical: AppConstants.paddingMedium,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppConstants.radiusMedium),
          ),
          textStyle: const TextStyle(
            fontSize: AppConstants.fontSizeMedium,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
      
      // 轮廓按钮主题
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: AppColors.primary,
          side: const BorderSide(color: AppColors.primary, width: 2),
          padding: const EdgeInsets.symmetric(
            horizontal: AppConstants.paddingLarge,
            vertical: AppConstants.paddingMedium,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppConstants.radiusMedium),
          ),
          textStyle: const TextStyle(
            fontSize: AppConstants.fontSizeMedium,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
      
      // 输入框主题 - 现代化设计
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: AppColors.surfaceDark,
        contentPadding: const EdgeInsets.all(AppConstants.paddingMedium),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppConstants.radiusMedium),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppConstants.radiusMedium),
          borderSide: const BorderSide(color: AppColors.border),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppConstants.radiusMedium),
          borderSide: const BorderSide(color: AppColors.primary, width: 2),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppConstants.radiusMedium),
          borderSide: const BorderSide(color: AppColors.error, width: 2),
        ),
        labelStyle: const TextStyle(color: AppColors.textSecondary),
        hintStyle: const TextStyle(color: AppColors.textTertiary),
        prefixIconColor: AppColors.textTertiary,
        suffixIconColor: AppColors.textTertiary,
      ),
      
      // 分割线主题
      dividerTheme: const DividerThemeData(
        color: AppColors.divider,
        thickness: 1,
      ),
      
      // 列表项主题
      listTileTheme: const ListTileThemeData(
        textColor: AppColors.textPrimary,
        iconColor: AppColors.textSecondary,
        contentPadding: EdgeInsets.symmetric(
          horizontal: AppConstants.paddingMedium,
          vertical: AppConstants.paddingSmall,
        ),
      ),
      
      // 文本主题 - 更好的层次感
      textTheme: const TextTheme(
        displayLarge: TextStyle(
          color: AppColors.textPrimary,
          fontSize: AppConstants.fontSizeHeading,
          fontWeight: FontWeight.bold,
          letterSpacing: -0.5,
        ),
        displayMedium: TextStyle(
          color: AppColors.textPrimary,
          fontSize: AppConstants.fontSizeTitle,
          fontWeight: FontWeight.w600,
          letterSpacing: -0.25,
        ),
        bodyLarge: TextStyle(
          color: AppColors.textPrimary,
          fontSize: AppConstants.fontSizeLarge,
          letterSpacing: 0.15,
        ),
        bodyMedium: TextStyle(
          color: AppColors.textPrimary,
          fontSize: AppConstants.fontSizeMedium,
          letterSpacing: 0.25,
        ),
        bodySmall: TextStyle(
          color: AppColors.textSecondary,
          fontSize: AppConstants.fontSizeSmall,
          letterSpacing: 0.4,
        ),
        labelLarge: TextStyle(
          color: AppColors.textSecondary,
          fontSize: AppConstants.fontSizeMedium,
          fontWeight: FontWeight.w500,
          letterSpacing: 0.1,
        ),
        labelMedium: TextStyle(
          color: AppColors.textSecondary,
          fontSize: AppConstants.fontSizeSmall,
          fontWeight: FontWeight.w500,
          letterSpacing: 0.5,
        ),
        labelSmall: TextStyle(
          color: AppColors.textTertiary,
          fontSize: AppConstants.fontSizeSmall,
          letterSpacing: 0.5,
        ),
      ),
      
      // 图标主题 - 更现代化
      iconTheme: const IconThemeData(
        color: AppColors.textSecondary,
        size: 24,
      ),
      
      // 滚动条主题 - 现代化设计
      scrollbarTheme: ScrollbarThemeData(
        thumbColor: MaterialStateProperty.all(AppColors.primary.withOpacity(0.6)),
        trackColor: MaterialStateProperty.all(AppColors.surfaceDark),
        thickness: MaterialStateProperty.all(6),
        radius: const Radius.circular(AppConstants.radiusSmall),
        interactive: true,
      ),
      
      // 开关主题 - 现代化设计
      switchTheme: SwitchThemeData(
        thumbColor: MaterialStateProperty.resolveWith((states) {
          if (states.contains(MaterialState.selected)) {
            return AppColors.primary;
          }
          return AppColors.textTertiary;
        }),
        trackColor: MaterialStateProperty.resolveWith((states) {
          if (states.contains(MaterialState.selected)) {
            return AppColors.primary.withOpacity(0.5);
          }
          return AppColors.surfaceDark;
        }),
      ),
      
      // 使用系统默认字体
      // fontFamily: 使用系统默认字体，不指定具体字体
    );
  }
  
  /// 明亮主题（未来扩展用）
  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      // TODO: 实现明亮主题
    );
  }
}

/// 自定义组件样式
class AppStyles {
  /// 侧边栏按钮样式 - 现代化设计
  static ButtonStyle get sidebarButtonStyle {
    return ButtonStyle(
      backgroundColor: MaterialStateProperty.resolveWith((states) {
        if (states.contains(MaterialState.selected)) {
          return AppColors.sidebarSelected;
        }
        if (states.contains(MaterialState.hovered)) {
          return AppColors.sidebarHover;
        }
        return Colors.transparent;
      }),
      foregroundColor: MaterialStateProperty.all(AppColors.textPrimary),
      overlayColor: MaterialStateProperty.all(AppColors.primary.withOpacity(0.1)),
      elevation: MaterialStateProperty.resolveWith((states) {
        if (states.contains(MaterialState.selected)) {
          return 4;
        }
        if (states.contains(MaterialState.hovered)) {
          return 2;
        }
        return 0;
      }),
      shadowColor: MaterialStateProperty.all(AppColors.primary.withOpacity(0.2)),
      shape: MaterialStateProperty.all(
        RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppConstants.radiusMedium),
        ),
      ),
      padding: MaterialStateProperty.all(
        const EdgeInsets.all(AppConstants.paddingMedium),
      ),
    );
  }
  
  /// 导航栏按钮样式 - 现代化设计
  static ButtonStyle get navigationButtonStyle {
    return ButtonStyle(
      backgroundColor: MaterialStateProperty.resolveWith((states) {
        if (states.contains(MaterialState.selected)) {
          return AppColors.navigationSelected;
        }
        if (states.contains(MaterialState.hovered)) {
          return AppColors.navigationHover;
        }
        return Colors.transparent;
      }),
      foregroundColor: MaterialStateProperty.all(AppColors.textPrimary),
      overlayColor: MaterialStateProperty.all(AppColors.primary.withOpacity(0.1)),
      elevation: MaterialStateProperty.resolveWith((states) {
        if (states.contains(MaterialState.selected)) {
          return 2;
        }
        return 0;
      }),
      shadowColor: MaterialStateProperty.all(AppColors.primary.withOpacity(0.2)),
      shape: MaterialStateProperty.all(
        RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppConstants.radiusSmall),
        ),
      ),
      padding: MaterialStateProperty.all(
        const EdgeInsets.symmetric(
          horizontal: AppConstants.paddingMedium,
          vertical: AppConstants.paddingSmall,
        ),
      ),
    );
  }
  
  /// 卡片容器样式 - 现代化渐变设计
  static BoxDecoration get cardDecoration {
    return BoxDecoration(
      gradient: AppColors.cardGradient,
      borderRadius: BorderRadius.circular(AppConstants.radiusLarge),
      boxShadow: [
        BoxShadow(
          color: AppColors.primary.withOpacity(0.1),
          blurRadius: 10,
          offset: const Offset(0, 4),
        ),
        BoxShadow(
          color: AppColors.scrim,
          blurRadius: 6,
          offset: const Offset(0, 2),
        ),
      ],
    );
  }
  
  /// 霓虹效果卡片样式
  static BoxDecoration get neonCardDecoration {
    return BoxDecoration(
      color: AppColors.contentCard,
      borderRadius: BorderRadius.circular(AppConstants.radiusLarge),
      border: Border.all(
        color: AppColors.primary.withOpacity(0.3),
        width: 1,
      ),
      boxShadow: [
        BoxShadow(
          color: AppColors.primary.withOpacity(0.3),
          blurRadius: 20,
          spreadRadius: 2,
        ),
      ],
    );
  }
  
  /// 渐变按钮样式
  static BoxDecoration get gradientButtonDecoration {
    return BoxDecoration(
      gradient: AppColors.primaryGradient,
      borderRadius: BorderRadius.circular(AppConstants.radiusLarge),
      boxShadow: [
        BoxShadow(
          color: AppColors.primary.withOpacity(0.3),
          blurRadius: 12,
          offset: const Offset(0, 4),
        ),
      ],
    );
  }
  
  /// 状态指示器样式
  static Widget statusIndicator(Color color) {
    return Container(
      width: 8,
      height: 8,
      decoration: BoxDecoration(
        color: color,
        shape: BoxShape.circle,
        boxShadow: [
          BoxShadow(
            color: color.withOpacity(0.6),
            blurRadius: 4,
            spreadRadius: 1,
          ),
        ],
      ),
    );
  }
  
  /// 分割线样式
  static Widget get verticalDivider {
    return Container(
      width: 1,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            AppColors.divider.withOpacity(0.1),
            AppColors.divider,
            AppColors.divider.withOpacity(0.1),
          ],
        ),
      ),
    );
  }
  
  /// 水平分割线样式
  static Widget get horizontalDivider {
    return Container(
      height: 1,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
          colors: [
            AppColors.divider.withOpacity(0.1),
            AppColors.divider,
            AppColors.divider.withOpacity(0.1),
          ],
        ),
      ),
    );
  }
  
  /// 脉冲动画装饰
  static Widget pulseDecoration(Widget child) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(AppConstants.radiusMedium),
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withOpacity(0.2),
            blurRadius: 8,
            spreadRadius: 2,
          ),
        ],
      ),
      child: child,
    );
  }
} 