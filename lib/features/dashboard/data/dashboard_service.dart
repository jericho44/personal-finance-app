import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mobile/core/api/dio_client.dart';
import 'package:mobile/core/api/endpoints.dart';

final dashboardServiceProvider = Provider((ref) => DashboardService(ref.read(dioProvider)));

class DashboardService {
  final Dio _dio;

  DashboardService(this._dio);

  Future<Map<String, dynamic>> getDashboardData() async {
    try {
      final response = await _dio.get(Endpoints.dashboard);
      if (response.statusCode == 200) {
        return response.data;
      }
      throw Exception('Failed to load dashboard data');
    } catch (e) {
      rethrow;
    }
  }
}
