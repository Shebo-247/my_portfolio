import 'dart:convert';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:my_portfolio/features/work_process/model/work_process.dart';

class WorkProcessViewModel
    extends StateNotifier<AsyncValue<List<WorkProcess>>> {
  WorkProcessViewModel() : super(const AsyncValue.loading()) {
    loadWorkProcess();
  }

  Future<void> loadWorkProcess() async {
    try {
      state = const AsyncValue.loading();
      final String response =
          await rootBundle.loadString('assets/data/work_process.json');
      final List<dynamic> data = json.decode(response);
      final processes = data.map((json) => WorkProcess.fromJson(json)).toList();
      state = AsyncValue.data(processes);
    } catch (e, stack) {
      state = AsyncValue.error(e, stack);
    }
  }
}

final workProcessViewModelProvider =
    StateNotifierProvider<WorkProcessViewModel, AsyncValue<List<WorkProcess>>>(
        (ref) {
  return WorkProcessViewModel();
});
