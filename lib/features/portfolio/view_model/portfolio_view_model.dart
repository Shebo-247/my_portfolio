import 'dart:convert';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:my_portfolio/features/portfolio/model/portfolio_item.dart';

class PortfolioViewModel
    extends StateNotifier<AsyncValue<List<PortfolioItem>>> {
  PortfolioViewModel() : super(const AsyncValue.loading()) {
    loadPortfolioItems();
  }

  Future<void> loadPortfolioItems() async {
    try {
      state = const AsyncValue.loading();
      final String response =
          await rootBundle.loadString('assets/data/portfolio.json');
      final List<dynamic> data = json.decode(response);
      final items = data.map((json) => PortfolioItem.fromJson(json)).toList();
      state = AsyncValue.data(items);
    } catch (e, stack) {
      state = AsyncValue.error(e, stack);
    }
  }

  List<PortfolioItem> getItemsByCategory(String category) {
    return state.value?.where((item) => item.category == category).toList() ??
        [];
  }

  PortfolioItem? getItemById(String id) {
    return state.value?.firstWhere((item) => item.id == id);
  }
}

final portfolioViewModelProvider =
    StateNotifierProvider<PortfolioViewModel, AsyncValue<List<PortfolioItem>>>(
        (ref) {
  return PortfolioViewModel();
});
