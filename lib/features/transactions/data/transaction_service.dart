import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mobile/core/api/dio_client.dart';
import 'package:mobile/core/api/endpoints.dart';
import 'package:mobile/features/transactions/data/transaction_model.dart';

final transactionServiceProvider = Provider((ref) => TransactionService(ref.read(dioProvider)));

class TransactionService {
  final Dio _dio;

  TransactionService(this._dio);

  Future<List<Transaction>> getTransactions() async {
    try {
      final response = await _dio.get(Endpoints.transactions);
      if (response.statusCode == 200) {
        final List data = response.data['data'] ?? [];
        return data.map((json) => Transaction.fromJson(json)).toList();
      }
      throw Exception('Failed to load transactions');
    } catch (e) {
      rethrow;
    }
  }
}
