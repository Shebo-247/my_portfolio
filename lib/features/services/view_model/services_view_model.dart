import 'dart:convert';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:my_portfolio/features/services/model/service.dart';

class ServicesViewModel extends StateNotifier<AsyncValue<List<Service>>> {
  ServicesViewModel() : super(const AsyncValue.loading()) {
    loadServices();
  }

  Future<void> loadServices() async {
    try {
      state = const AsyncValue.loading();
      final String response =
          await rootBundle.loadString('assets/data/services.json');
      final List<dynamic> data = json.decode(response);
      final services = data.map((json) => Service.fromJson(json)).toList();
      state = AsyncValue.data(services);
    } catch (e, stack) {
      state = AsyncValue.error(e, stack);
    }
  }
}

final servicesViewModelProvider =
    StateNotifierProvider<ServicesViewModel, AsyncValue<List<Service>>>((ref) {
  return ServicesViewModel();
});
