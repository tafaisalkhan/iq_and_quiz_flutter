import 'package:flutter_riverpod/flutter_riverpod.dart';

class AdState {
  final bool isAdFreePurchased;
  final int userCoins;

  const AdState({
    required this.isAdFreePurchased,
    required this.userCoins,
  });

  factory AdState.initial() {
    return const AdState(
      isAdFreePurchased: false,
      userCoins: 0,
    );
  }

  AdState copyWith({
    bool? isAdFreePurchased,
    int? userCoins,
  }) {
    return AdState(
      isAdFreePurchased: isAdFreePurchased ?? this.isAdFreePurchased,
      userCoins: userCoins ?? this.userCoins,
    );
  }
}

final adProvider = NotifierProvider<AdNotifier, AdState>(AdNotifier.new);

class AdNotifier extends Notifier<AdState> {
  @override
  AdState build() {
    return AdState.initial();
  }

  /// Toggles the Ad-Free purchase status
  void purchaseAdFree(bool purchased) {
    state = state.copyWith(isAdFreePurchased: purchased);
  }

  /// Increments user coins after watching rewarded ads
  void rewardUser(int amount) {
    state = state.copyWith(userCoins: state.userCoins + amount);
  }
}
