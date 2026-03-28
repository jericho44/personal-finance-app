import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mobile/features/transactions/data/transaction_model.dart';
import 'package:mobile/features/transactions/data/transaction_service.dart';

final transactionsProvider = StateNotifierProvider<TransactionsNotifier, AsyncValue<List<Transaction>>>((ref) {
  return TransactionsNotifier(ref.read(transactionServiceProvider));
});

class TransactionsNotifier extends StateNotifier<AsyncValue<List<Transaction>>> {
  final TransactionService _service;

  TransactionsNotifier(this._service) : super(const AsyncValue.loading());

  Future<void> loadTransactions() async {
    state = const AsyncValue.loading();
    try {
      final list = await _service.getTransactions();
      state = AsyncValue.data(list);
    } catch (e, stack) {
      state = AsyncValue.error(e, stack);
    }
  }
}
