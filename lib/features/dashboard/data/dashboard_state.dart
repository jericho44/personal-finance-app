import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mobile/features/dashboard/data/dashboard_service.dart';

final dashboardProvider = StateNotifierProvider<DashboardNotifier, AsyncValue<Map<String, dynamic>>>((ref) {
  return DashboardNotifier(ref.read(dashboardServiceProvider));
});

class DashboardNotifier extends StateNotifier<AsyncValue<Map<String, dynamic>>> {
  final DashboardService _service;

  DashboardNotifier(this._service) : super(const AsyncValue.loading());

  Future<void> loadData() async {
    state = const AsyncValue.loading();
    try {
      final data = await _service.getDashboardData();
      state = AsyncValue.data(data);
    } catch (e, stack) {
      state = AsyncValue.error(e, stack);
    }
  }
}
