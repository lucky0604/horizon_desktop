import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter/services.dart';
import 'dart:convert';
import '../../data/models/game_module.dart';

/// 游戏模块列表provider
final gameModuleProvider = FutureProvider<GameModuleList>((ref) async {
  // 从assets加载游戏模块数据
  final String jsonString = await rootBundle.loadString('assets/data/game_modules.json');
  final Map<String, dynamic> jsonMap = json.decode(jsonString);
  return GameModuleList.fromJson(jsonMap);
});

/// 选中的游戏模块ID provider
final selectedGameModuleProvider = StateProvider<String?>((ref) => null);

/// 当前选中的游戏模块provider
final currentGameModuleProvider = Provider<GameModule?>((ref) {
  final selectedId = ref.watch(selectedGameModuleProvider);
  final gameModules = ref.watch(gameModuleProvider);
  
  if (selectedId == null) return null;
  
  return gameModules.whenData((modules) {
    try {
      return modules.gameModules.firstWhere((module) => module.id == selectedId);
    } catch (e) {
      return null;
    }
  }).value;
});

/// 可用的游戏模块provider（只包含启用的模块）
final availableGameModulesProvider = Provider<List<GameModule>>((ref) {
  final gameModules = ref.watch(gameModuleProvider);
  
  return gameModules.when(
    data: (modules) => modules.gameModules.where((module) => module.enabled).toList(),
    loading: () => [],
    error: (error, stackTrace) => [],
  );
});

/// 游戏模块状态provider
final gameModuleStateProvider = StateNotifierProvider<GameModuleStateNotifier, GameModuleState>((ref) {
  return GameModuleStateNotifier(ref);
});

class GameModuleState {
  final String? selectedGameId;
  final bool isLoading;
  final String? error;
  final List<GameModule> modules;

  const GameModuleState({
    this.selectedGameId,
    this.isLoading = false,
    this.error,
    this.modules = const [],
  });

  GameModuleState copyWith({
    String? selectedGameId,
    bool? isLoading,
    String? error,
    List<GameModule>? modules,
  }) {
    return GameModuleState(
      selectedGameId: selectedGameId ?? this.selectedGameId,
      isLoading: isLoading ?? this.isLoading,
      error: error ?? this.error,
      modules: modules ?? this.modules,
    );
  }
}

class GameModuleStateNotifier extends StateNotifier<GameModuleState> {
  final Ref ref;

  GameModuleStateNotifier(this.ref) : super(const GameModuleState()) {
    _loadGameModules();
  }

  Future<void> _loadGameModules() async {
    state = state.copyWith(isLoading: true, error: null);
    
    try {
      final String jsonString = await rootBundle.loadString('assets/data/game_modules.json');
      final Map<String, dynamic> jsonMap = json.decode(jsonString);
      final gameModuleList = GameModuleList.fromJson(jsonMap);
      
      state = state.copyWith(
        modules: gameModuleList.gameModules,
        isLoading: false,
      );
      
      // 如果有启用的模块，自动选择第一个
      final enabledModules = gameModuleList.gameModules.where((m) => m.enabled).toList();
      if (enabledModules.isNotEmpty && state.selectedGameId == null) {
        selectGameModule(enabledModules.first.id);
      }
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        error: e.toString(),
      );
    }
  }

  void selectGameModule(String gameId) {
    final module = state.modules.firstWhere(
      (m) => m.id == gameId,
      orElse: () => throw Exception('Game module not found: $gameId'),
    );
    
    if (module.enabled) {
      state = state.copyWith(selectedGameId: gameId);
      ref.read(selectedGameModuleProvider.notifier).state = gameId;
    }
  }

  void refreshGameModules() {
    _loadGameModules();
  }
} 