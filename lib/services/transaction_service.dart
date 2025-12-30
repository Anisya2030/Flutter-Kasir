import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:uuid/uuid.dart';
import '../models/transaction_model.dart';
import '../models/transaction_item_model.dart';

class TransactionService {
  final SupabaseClient _supabase = Supabase.instance.client;
  final Uuid _uuid = const Uuid();

  // Get current user ID
  String? get _userId => _supabase.auth.currentUser?.id;

  // Create new transaction
  Future<TransactionModel> createTransaction({
    required List<TransactionItemModel> items,
    required double totalPrice,
  }) async {
    if (_userId == null) throw Exception('User not logged in');

    final id = _uuid.v4();
    final now = DateTime.now();

    final data = {
      'id': id,
      'user_id': _userId,
      'items': items.map((item) => item.toJson()).toList(),
      'total_price': totalPrice,
      'created_at': now.toIso8601String(),
    };

    await _supabase.from('transactions').insert(data);

    return TransactionModel(
      id: id,
      userId: _userId!,
      items: items,
      totalPrice: totalPrice,
      createdAt: now,
    );
  }

  // Get all transactions for current user
  Future<List<TransactionModel>> getTransactions() async {
    if (_userId == null) return [];

    final response = await _supabase
        .from('transactions')
        .select()
        .eq('user_id', _userId!)
        .order('created_at', ascending: false);

    return (response as List)
        .map((json) => TransactionModel.fromJson(json as Map<String, dynamic>))
        .toList();
  }

  // Get transactions by date range
  Future<List<TransactionModel>> getTransactionsByDateRange({
    required DateTime startDate,
    required DateTime endDate,
  }) async {
    if (_userId == null) return [];

    final response = await _supabase
        .from('transactions')
        .select()
        .eq('user_id', _userId!)
        .gte('created_at', startDate.toIso8601String())
        .lte('created_at', endDate.toIso8601String())
        .order('created_at', ascending: false);

    return (response as List)
        .map((json) => TransactionModel.fromJson(json as Map<String, dynamic>))
        .toList();
  }

  // Get today's transactions
  Future<List<TransactionModel>> getTodayTransactions() async {
    final now = DateTime.now();
    final startOfDay = DateTime(now.year, now.month, now.day);
    final endOfDay = startOfDay.add(const Duration(days: 1));

    return getTransactionsByDateRange(startDate: startOfDay, endDate: endOfDay);
  }

  // Get this week's transactions
  Future<List<TransactionModel>> getThisWeekTransactions() async {
    final now = DateTime.now();
    final startOfWeek = now.subtract(Duration(days: now.weekday - 1));
    final startOfDay = DateTime(
      startOfWeek.year,
      startOfWeek.month,
      startOfWeek.day,
    );

    return getTransactionsByDateRange(startDate: startOfDay, endDate: now);
  }

  // Get this month's transactions
  Future<List<TransactionModel>> getThisMonthTransactions() async {
    final now = DateTime.now();
    final startOfMonth = DateTime(now.year, now.month, 1);

    return getTransactionsByDateRange(startDate: startOfMonth, endDate: now);
  }

  // Get total revenue for today
  Future<double> getTodayRevenue() async {
    final transactions = await getTodayTransactions();
    return transactions.fold<double>(0.0, (sum, t) => sum + t.totalPrice);
  }

  // Get transaction count for today
  Future<int> getTodayTransactionCount() async {
    final transactions = await getTodayTransactions();
    return transactions.length;
  }
}
