import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter/services.dart';
import 'dart:convert';
import '../../data/models/navigation_item.dart';
import 'game_module_provider.dart';

/// 导航菜单provider - 根据选中的游戏模块动态加载
final navigationProvider = FutureProvider<NavigationItemList>((ref) async {
  final selectedGameId = ref.watch(selectedGameModuleProvider);
  
  // 如果没有选中游戏模块，返回空列表
  if (selectedGameId == null) {
    return const NavigationItemList(navigationItems: []);
  }
  
  // 根据游戏模块ID加载对应的导航菜单
  final String jsonString = await rootBundle.loadString('assets/data/${selectedGameId}_navigation.json');
  final Map<String, dynamic> jsonMap = json.decode(jsonString);
  return NavigationItemList.fromJson(jsonMap);
});

/// 选中的导航项ID provider
final selectedNavigationProvider = StateProvider<String?>((ref) => null);

/// 当前选中的导航项provider
final currentNavigationProvider = Provider<NavigationItem?>((ref) {
  final selectedId = ref.watch(selectedNavigationProvider);
  final navigationItems = ref.watch(navigationProvider);
  
  if (selectedId == null) return null;
  
  return navigationItems.whenData((items) {
    try {
      return items.navigationItems.firstWhere((item) => item.id == selectedId);
    } catch (e) {
      return null;
    }
  }).value;
});

/// 可用的导航项provider（只包含启用的导航项）
final availableNavigationProvider = Provider<List<NavigationItem>>((ref) {
  final navigationItems = ref.watch(navigationProvider);
  
  return navigationItems.when(
    data: (items) => items.navigationItems.where((item) => item.enabled).toList(),
    loading: () => [],
    error: (error, stackTrace) => [],
  );
});

/// 导航状态provider
final navigationStateProvider = StateNotifierProvider<NavigationStateNotifier, NavigationState>((ref) {
  return NavigationStateNotifier(ref);
});

class NavigationState {
  final String? selectedGameId;
  final String? selectedNavigationId;
  final List<NavigationItem> navigationItems;
  final bool isLoading;
  final String? error;

  const NavigationState({
    this.selectedGameId,
    this.selectedNavigationId,
    this.navigationItems = const [],
    this.isLoading = false,
    this.error,
  });

  NavigationState copyWith({
    String? selectedGameId,
    String? selectedNavigationId,
    List<NavigationItem>? navigationItems,
    bool? isLoading,
    String? error,
  }) {
    return NavigationState(
      selectedGameId: selectedGameId ?? this.selectedGameId,
      selectedNavigationId: selectedNavigationId ?? this.selectedNavigationId,
      navigationItems: navigationItems ?? this.navigationItems,
      isLoading: isLoading ?? this.isLoading,
      error: error ?? this.error,
    );
  }
}

class NavigationStateNotifier extends StateNotifier<NavigationState> {
  final Ref ref;

  NavigationStateNotifier(this.ref) : super(const NavigationState()) {
    // 监听游戏模块变化
    ref.listen<String?>(selectedGameModuleProvider, (previous, next) {
      if (next != null && next != previous) {
        _loadNavigationItems(next);
      }
    });
  }

  Future<void> _loadNavigationItems(String gameId) async {
    state = state.copyWith(
      selectedGameId: gameId,
      isLoading: true,
      error: null,
    );

    try {
      final String jsonString = await rootBundle.loadString('assets/data/${gameId}_navigation.json');
      final Map<String, dynamic> jsonMap = json.decode(jsonString);
      final navigationList = NavigationItemList.fromJson(jsonMap);

      state = state.copyWith(
        navigationItems: navigationList.navigationItems,
        isLoading: false,
      );

      // 如果有可用的导航项，自动选择第一个
      final enabledItems = navigationList.navigationItems.where((item) => item.enabled).toList();
      if (enabledItems.isNotEmpty) {
        selectNavigationItem(enabledItems.first.id);
      }
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        error: e.toString(),
      );
    }
  }

  void selectNavigationItem(String navigationId) {
    final item = state.navigationItems.firstWhere(
      (item) => item.id == navigationId,
      orElse: () => throw Exception('Navigation item not found: $navigationId'),
    );

    if (item.enabled) {
      state = state.copyWith(selectedNavigationId: navigationId);
      ref.read(selectedNavigationProvider.notifier).state = navigationId;
    }
  }

  void refreshNavigation() {
    if (state.selectedGameId != null) {
      _loadNavigationItems(state.selectedGameId!);
    }
  }
}

/// 导航历史provider
final navigationHistoryProvider = StateNotifierProvider<NavigationHistoryNotifier, List<NavigationHistoryItem>>((ref) {
  return NavigationHistoryNotifier();
});

class NavigationHistoryItem {
  final String gameId;
  final String navigationId;
  final String title;
  final DateTime timestamp;

  const NavigationHistoryItem({
    required this.gameId,
    required this.navigationId,
    required this.title,
    required this.timestamp,
  });
}

class NavigationHistoryNotifier extends StateNotifier<List<NavigationHistoryItem>> {
  NavigationHistoryNotifier() : super([]);

  void addToHistory(NavigationHistoryItem item) {
    // 移除重复项
    state = state.where((existing) => 
      existing.gameId != item.gameId || existing.navigationId != item.navigationId
    ).toList();
    
    // 添加到历史记录开头
    state = [item, ...state];
    
    // 限制历史记录数量
    if (state.length > 20) {
      state = state.take(20).toList();
    }
  }

  void clearHistory() {
    state = [];
  }
}

/// 面包屑导航provider
final breadcrumbProvider = Provider<List<BreadcrumbItem>>((ref) {
  final currentGame = ref.watch(currentGameModuleProvider);
  final currentNavigation = ref.watch(currentNavigationProvider);
  
  final breadcrumbs = <BreadcrumbItem>[];
  
  // 添加游戏模块面包屑
  if (currentGame != null) {
    breadcrumbs.add(BreadcrumbItem(
      id: currentGame.id,
      title: currentGame.name,
      type: BreadcrumbType.game,
    ));
  }
  
  // 添加导航项面包屑
  if (currentNavigation != null) {
    breadcrumbs.add(BreadcrumbItem(
      id: currentNavigation.id,
      title: currentNavigation.title,
      type: BreadcrumbType.navigation,
    ));
  }
  
  return breadcrumbs;
});

class BreadcrumbItem {
  final String id;
  final String title;
  final BreadcrumbType type;

  const BreadcrumbItem({
    required this.id,
    required this.title,
    required this.type,
  });
}

enum BreadcrumbType {
  game,
  navigation,
  page,
} 