import 'package:flutter/material.dart';

// =======================
// ORDER MODEL
// =======================
class Order {
  final String orderId;
  final String orderNumber;
  final DateTime dateTime;
  final String customerName;
  final int itemCount;
  final double totalPrice;

  Order({
    required this.orderId,
    required this.orderNumber,
    required this.dateTime,
    required this.customerName,
    required this.itemCount,
    required this.totalPrice,
  });
}

// =======================
// ORDER HISTORY PAGE
// =======================
class OrderHistoryPage extends StatefulWidget {
  const OrderHistoryPage({super.key});

  @override
  State<OrderHistoryPage> createState() => _OrderHistoryPageState();
}

class _OrderHistoryPageState extends State<OrderHistoryPage> {
  final TextEditingController _searchController = TextEditingController();

  List<Order> _allOrders = [];
  List<Order> _filteredOrders = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadOrders();
  }

  // =======================
  // LOAD LOCAL DATA
  // =======================
  Future<void> _loadOrders() async {
    setState(() => _isLoading = true);

    // simulate loading
    await Future.delayed(const Duration(seconds: 1));

    _allOrders = [
      Order(
        orderId: '1',
        orderNumber: '1001',
        dateTime: DateTime.now().subtract(const Duration(days: 1)),
        customerName: 'Ahmed Ali',
        itemCount: 3,
        totalPrice: 250,
      ),
      Order(
        orderId: '2',
        orderNumber: '1002',
        dateTime: DateTime.now().subtract(const Duration(days: 2)),
        customerName: 'Sara Mohamed',
        itemCount: 5,
        totalPrice: 420,
      ),
      Order(
        orderId: '3',
        orderNumber: '1003',
        dateTime: DateTime.now().subtract(const Duration(days: 3)),
        customerName: 'Omar Hassan',
        itemCount: 2,
        totalPrice: 180,
      ),
      Order(
        orderId: '4',
        orderNumber: '1004',
        dateTime: DateTime.now().subtract(const Duration(days: 4)),
        customerName: 'Mona Khaled',
        itemCount: 1,
        totalPrice: 90,
      ),
    ];

    _allOrders.sort((a, b) => b.dateTime.compareTo(a.dateTime));
    _filteredOrders = _allOrders;

    setState(() => _isLoading = false);
  }

  // =======================
  // SEARCH
  // =======================
  void _filterOrders(String query) {
    setState(() {
      if (query.isEmpty) {
        _filteredOrders = _allOrders;
      } else {
        _filteredOrders = _allOrders
            .where((order) =>
                order.orderNumber.toLowerCase().contains(query.toLowerCase()))
            .toList();
      }
    });
  }

  // =======================
  // FORMAT DATE
  // =======================
  String _formatDate(DateTime date) {
    return '${date.day}/${date.month}/${date.year}';
  }

  // =======================
  // ORDER CARD UI
  // =======================
  Widget _buildOrderCard(Order order) {
    return Container(
      margin: const EdgeInsets.only(bottom: 15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.all(16),
        leading: const Icon(Icons.person, color: Color(0xFF9B8AFB)),
        title: Text(
          'Order #${order.orderNumber}',
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 4),
            Text(
              order.customerName,
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w500,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              '${_formatDate(order.dateTime)} • ${order.itemCount} items',
              style: TextStyle(color: Colors.grey[600]),
            ),
          ],
        ),
        trailing: Text(
          '${order.totalPrice.toStringAsFixed(0)} EGP',
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 16,
          ),
        ),
        isThreeLine: true,
      ),
    );
  }

  // =======================
  // BUILD UI
  // =======================
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text('My Orders'),
        backgroundColor: const Color(0xFF9B8AFB),
      ),
      body: _isLoading
          ? const Center(
              child: CircularProgressIndicator(color: Color(0xFF9B8AFB)),
            )
          : Column(
              children: [
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: TextField(
                    controller: _searchController,
                    onChanged: _filterOrders,
                    decoration: InputDecoration(
                      hintText: 'Search by order ID',
                      prefixIcon: const Icon(Icons.search),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),
                ),
                Expanded(
                  child: _filteredOrders.isEmpty
                      ? const Center(child: Text('No orders found'))
                      : ListView.builder(
                          padding: const EdgeInsets.all(16),
                          itemCount: _filteredOrders.length,
                          itemBuilder: (context, index) =>
                              _buildOrderCard(_filteredOrders[index]),
                        ),
                ),
              ],
            ),
    );
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }
}
