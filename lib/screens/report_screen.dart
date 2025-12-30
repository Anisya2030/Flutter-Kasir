import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../models/transaction_model.dart';
import '../services/transaction_service.dart';
import '../widgets/toast_helper.dart';

class ReportScreen extends StatefulWidget {
  const ReportScreen({super.key});

  @override
  State<ReportScreen> createState() => _ReportScreenState();
}

class _ReportScreenState extends State<ReportScreen> {
  final _transactionService = TransactionService();

  List<TransactionModel> _transactions = [];
  bool _isLoading = true;
  String _selectedFilter = 'today';
  DateTimeRange? _customDateRange;

  final _currencyFormat = NumberFormat.currency(
    locale: 'id_ID',
    symbol: 'Rp ',
    decimalDigits: 0,
  );

  final _dateFormat = DateFormat('dd MMM yyyy, HH:mm', 'id_ID');

  @override
  void initState() {
    super.initState();
    _loadTransactions();
  }

  Future<void> _loadTransactions() async {
    setState(() => _isLoading = true);
    try {
      List<TransactionModel> transactions;

      switch (_selectedFilter) {
        case 'today':
          transactions = await _transactionService.getTodayTransactions();
          break;
        case 'week':
          transactions = await _transactionService.getThisWeekTransactions();
          break;
        case 'month':
          transactions = await _transactionService.getThisMonthTransactions();
          break;
        case 'custom':
          if (_customDateRange != null) {
            transactions = await _transactionService.getTransactionsByDateRange(
              startDate: _customDateRange!.start,
              endDate: _customDateRange!.end.add(const Duration(days: 1)),
            );
          } else {
            transactions = await _transactionService.getTransactions();
          }
          break;
        default:
          transactions = await _transactionService.getTransactions();
      }

      setState(() => _transactions = transactions);
    } catch (e) {
      ToastHelper.showError('Gagal memuat laporan');
    } finally {
      setState(() => _isLoading = false);
    }
  }

  double get _totalRevenue {
    return _transactions.fold(0.0, (sum, t) => sum + t.totalPrice);
  }

  int get _totalTransactions {
    return _transactions.length;
  }

  Future<void> _selectCustomDateRange() async {
    final picked = await showDateRangePicker(
      context: context,
      firstDate: DateTime(2020),
      lastDate: DateTime.now(),
      initialDateRange:
          _customDateRange ??
          DateTimeRange(
            start: DateTime.now().subtract(const Duration(days: 7)),
            end: DateTime.now(),
          ),
    );

    if (picked != null) {
      setState(() {
        _customDateRange = picked;
        _selectedFilter = 'custom';
      });
      _loadTransactions();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Laporan'), centerTitle: true),
      body: Column(
        children: [
          // Filter chips
          Container(
            padding: const EdgeInsets.all(16),
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  _buildFilterChip('today', 'Hari Ini'),
                  const SizedBox(width: 8),
                  _buildFilterChip('week', 'Minggu Ini'),
                  const SizedBox(width: 8),
                  _buildFilterChip('month', 'Bulan Ini'),
                  const SizedBox(width: 8),
                  ActionChip(
                    avatar: _selectedFilter == 'custom'
                        ? Icon(
                            Icons.check,
                            size: 18,
                            color: Theme.of(context).primaryColor,
                          )
                        : const Icon(Icons.date_range, size: 18),
                    label: Text(
                      _customDateRange != null && _selectedFilter == 'custom'
                          ? '${DateFormat('dd/MM').format(_customDateRange!.start)} - ${DateFormat('dd/MM').format(_customDateRange!.end)}'
                          : 'Custom',
                    ),
                    backgroundColor: _selectedFilter == 'custom'
                        ? Theme.of(context).primaryColor.withAlpha(51)
                        : null,
                    onPressed: _selectCustomDateRange,
                  ),
                ],
              ),
            ),
          ),
          // Summary cards
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              children: [
                Expanded(
                  child: Card(
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Icon(
                                Icons.receipt_long,
                                color: Theme.of(context).primaryColor,
                                size: 20,
                              ),
                              const SizedBox(width: 8),
                              const Text('Transaksi'),
                            ],
                          ),
                          const SizedBox(height: 8),
                          Text(
                            _totalTransactions.toString(),
                            style: const TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Card(
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Icon(
                                Icons.attach_money,
                                color: Colors.green.shade600,
                                size: 20,
                              ),
                              const SizedBox(width: 8),
                              const Text('Pendapatan'),
                            ],
                          ),
                          const SizedBox(height: 8),
                          Text(
                            _currencyFormat.format(_totalRevenue),
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: Colors.green.shade600,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          // Transactions list
          Expanded(
            child: _isLoading
                ? const Center(child: CircularProgressIndicator())
                : _transactions.isEmpty
                ? Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.receipt_long,
                          size: 80,
                          color: Colors.grey.shade300,
                        ),
                        const SizedBox(height: 16),
                        Text(
                          'Belum ada transaksi',
                          style: TextStyle(
                            fontSize: 18,
                            color: Colors.grey.shade600,
                          ),
                        ),
                      ],
                    ),
                  )
                : RefreshIndicator(
                    onRefresh: _loadTransactions,
                    child: ListView.builder(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      itemCount: _transactions.length,
                      itemBuilder: (context, index) {
                        final tx = _transactions[index];
                        return Card(
                          margin: const EdgeInsets.only(bottom: 12),
                          child: ExpansionTile(
                            leading: CircleAvatar(
                              backgroundColor: Theme.of(
                                context,
                              ).primaryColor.withAlpha(26),
                              child: Icon(
                                Icons.receipt,
                                color: Theme.of(context).primaryColor,
                              ),
                            ),
                            title: Text(
                              _currencyFormat.format(tx.totalPrice),
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            subtitle: Text(
                              _dateFormat.format(tx.createdAt.toLocal()),
                              style: TextStyle(
                                color: Colors.grey.shade600,
                                fontSize: 12,
                              ),
                            ),
                            trailing: Text(
                              '${tx.items.length} item',
                              style: TextStyle(
                                color: Colors.grey.shade500,
                                fontSize: 12,
                              ),
                            ),
                            children: [
                              Padding(
                                padding: const EdgeInsets.all(16),
                                child: Column(
                                  children: tx.items.map((item) {
                                    return Padding(
                                      padding: const EdgeInsets.symmetric(
                                        vertical: 4,
                                      ),
                                      child: Row(
                                        children: [
                                          Expanded(
                                            child: Text(
                                              item.menuName,
                                              style: const TextStyle(
                                                fontSize: 14,
                                              ),
                                            ),
                                          ),
                                          Text(
                                            'x${item.quantity}',
                                            style: TextStyle(
                                              color: Colors.grey.shade600,
                                              fontSize: 14,
                                            ),
                                          ),
                                          const SizedBox(width: 16),
                                          Text(
                                            _currencyFormat.format(
                                              item.subtotal,
                                            ),
                                            style: const TextStyle(
                                              fontWeight: FontWeight.w500,
                                              fontSize: 14,
                                            ),
                                          ),
                                        ],
                                      ),
                                    );
                                  }).toList(),
                                ),
                              ),
                            ],
                          ),
                        );
                      },
                    ),
                  ),
          ),
        ],
      ),
    );
  }

  Widget _buildFilterChip(String value, String label) {
    final isSelected = _selectedFilter == value;
    return FilterChip(
      label: Text(label),
      selected: isSelected,
      onSelected: (selected) {
        if (selected) {
          setState(() => _selectedFilter = value);
          _loadTransactions();
        }
      },
      selectedColor: Theme.of(context).primaryColor.withAlpha(51),
      checkmarkColor: Theme.of(context).primaryColor,
    );
  }
}
