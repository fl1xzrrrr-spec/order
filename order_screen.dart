import 'package:flutter/material.dart';

import '../models/order.dart';
import '../utils/colors.dart';
import '../utils/money.dart';
import '../widgets/field_row.dart';
import '../widgets/info_field.dart';
import '../widgets/primary_button.dart';

const dispatcherPhone = '+7 000 000-00-00';

class OrderScreen extends StatefulWidget {
  const OrderScreen({super.key, required this.order, required this.isTaken, required this.onTake});

  final Order order;
  final bool isTaken;
  final VoidCallback onTake;

  @override
  State<OrderScreen> createState() => _OrderScreenState();
}

class _OrderScreenState extends State<OrderScreen> {
  late bool _taken = widget.isTaken;

  void _take() {
    widget.onTake();
    setState(() => _taken = true);
  }

  void _call() {
    showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Диспетчер'),
        content: const SelectableText(dispatcherPhone),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Закрыть')),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final order = widget.order;
    const gap = SizedBox(height: 10);
    final destination = order.destination;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: background,
        surfaceTintColor: background,
        centerTitle: true,
        leading: const BackButton(color: red),
        title: Text(order.isPlanned ? 'Плановые' : 'Текущие заказы',
            style: const TextStyle(fontSize: 15, color: grey)),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(order.fullTitle ?? order.title,
              style: const TextStyle(fontSize: 17, fontWeight: FontWeight.bold)),
          const SizedBox(height: 16),
          FieldRow(InfoField('Дата', order.date), InfoField('Время', order.time)),
          gap,
          FieldRow(
            InfoField('Цена за единицу работ', money(order.pricePerHour)),
            InfoField('Объем работ', '${order.hours} часов'),
          ),
          const SizedBox(height: 16),
          const Text('Информация о стоимости', style: TextStyle(fontWeight: FontWeight.bold)),
          gap,
          const InfoField('Форма оплаты', 'Наличный расчёт'),
          gap,
          FieldRow(
            InfoField('Оплата за работу', money(order.work)),
            InfoField('Комиссия за работу', money(order.workFee)),
          ),
          gap,
          FieldRow(
            InfoField('Доставка', money(order.delivery)),
            InfoField('Комиссия за доставку', money(order.deliveryFee)),
          ),
          gap,
          FieldRow(
            InfoField('Итого за заказ в т.ч. комиссия', money(order.work + order.delivery)),
            InfoField('Комиссия итого', money(order.workFee + order.deliveryFee)),
          ),
          gap,
          InfoField('Адрес', order.address),
          gap,
          InfoField(
            'О маршруте',
            destination == null ? 'Без второго пункта назначения' : 'Второй пункт: $destination',
          ),
          const SizedBox(height: 16),
          PrimaryButton(
            text: _taken ? 'Заказ принят' : 'Взять заказ',
            onPressed: _taken ? null : _take,
          ),
          const SizedBox(height: 12),
          const Text('Если у вас остались вопросы', style: TextStyle(color: grey)),
          const SizedBox(height: 8),
          OutlinedButton.icon(
            onPressed: _call,
            icon: const Icon(Icons.phone_in_talk),
            label: const Text('Позвонить диспетчеру'),
          ),
        ],
      ),
    );
  }
}
