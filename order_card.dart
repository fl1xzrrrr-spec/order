import 'package:flutter/material.dart';

import '../models/order.dart';
import '../utils/colors.dart';
import '../utils/money.dart';
import 'primary_button.dart';

class OrderCard extends StatelessWidget {
  const OrderCard({super.key, required this.order, required this.isTaken, required this.onOpen});

  final Order order;
  final bool isTaken;
  final VoidCallback onOpen;

  Widget _chip(String text) => Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
        decoration: BoxDecoration(color: fill, borderRadius: BorderRadius.circular(6)),
        child: Text(text, style: const TextStyle(fontSize: 12)),
      );

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        boxShadow: const [BoxShadow(color: Color(0x12000000), blurRadius: 12)],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(order.title, style: const TextStyle(fontWeight: FontWeight.bold)),
                    const SizedBox(height: 8),
                    Text('${order.date} в ${order.time}'),
                  ],
                ),
              ),
              const SizedBox(width: 12),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(money(order.work),
                      style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  Text(order.cardPayment, style: const TextStyle(color: grey, fontSize: 12)),
                ],
              ),
            ],
          ),
          const SizedBox(height: 10),
          Text(order.address, style: const TextStyle(color: grey)),
          const SizedBox(height: 10),
          Wrap(
            spacing: 6,
            runSpacing: 6,
            children: [
              _chip('${order.hours} час'),
              _chip('Доставка ${money(order.delivery)}'),
              _chip('Комиссия ${money(order.workFee)}'),
            ],
          ),
          const SizedBox(height: 10),
          PrimaryButton(text: isTaken ? 'Заказ принят · Детали' : 'Детали заказа', onPressed: onOpen),
        ],
      ),
    );
  }
}
