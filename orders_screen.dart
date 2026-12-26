import 'package:flutter/material.dart';

import '../data/orders.dart';
import '../models/order.dart';
import '../utils/colors.dart';
import '../utils/money.dart';
import '../widgets/order_card.dart';
import 'order_screen.dart';

class OrdersScreen extends StatefulWidget {
  const OrdersScreen({super.key});

  @override
  State<OrdersScreen> createState() => _OrdersScreenState();
}

class _OrdersScreenState extends State<OrdersScreen> {
  final Set<Order> _taken = {};
  bool _unread = true;

  void _showNotifications() {
    setState(() => _unread = false);
    ScaffoldMessenger.of(context)
        .showSnackBar(const SnackBar(content: Text('Новых уведомлений нет')));
  }

  Future<void> _open(Order order) async {
    await Navigator.push(
      context,
      MaterialPageRoute<void>(
        builder: (_) => OrderScreen(
          order: order,
          isTaken: _taken.contains(order),
          onTake: () => _taken.add(order),
        ),
      ),
    );
    setState(() {});
  }

  Widget _list(bool planned) {
    final items = orders.where((order) => order.isPlanned == planned).toList();
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: items.length,
      itemBuilder: (context, index) => OrderCard(
        order: items[index],
        isTaken: _taken.contains(items[index]),
        onOpen: () => _open(items[index]),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final planned = orders.where((order) => order.isPlanned).length;

    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: background,
          surfaceTintColor: background,
          leading: IconButton(
            onPressed: _showNotifications,
            icon: Badge(
              isLabelVisible: _unread,
              smallSize: 8,
              child: const Icon(Icons.notifications_none),
            ),
          ),
          actions: [
            const Icon(Icons.credit_card, size: 20),
            const SizedBox(width: 8),
            Text(money(balance), style: const TextStyle(fontWeight: FontWeight.w600)),
            const SizedBox(width: 16),
          ],
          bottom: TabBar(
            labelColor: Colors.black,
            unselectedLabelColor: grey,
            indicatorColor: red,
            tabs: [
              Tab(text: 'Текущие заказы ${orders.length - planned}'),
              Tab(text: 'Плановые $planned'),
            ],
          ),
        ),
        body: TabBarView(children: [_list(false), _list(true)]),
      ),
    );
  }
}
